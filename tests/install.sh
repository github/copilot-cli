#!/usr/bin/env bash
# Offline installer regression tests; no Copilot subscription or downloads needed.
# Run from any directory: bash tests/install.sh [path/to/install.sh]
set -eu

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
installer="${1:-$repo_root/install.sh}"
installer="$(cd "$(dirname "$installer")" && pwd)/$(basename "$installer")"
test_root="$(mktemp -d)"
trap 'rm -rf -- "$test_root"' EXIT
original_path="$PATH"
export REAL_TAR="$(command -v tar)"
export REAL_CHMOD="$(command -v chmod)"
export REAL_MV="$(command -v mv)"
export REAL_MKTEMP="$(command -v mktemp)"

fail() {
  echo "FAIL: $case_name: $*" >&2
  cat "$case_dir/install.log" >&2
  exit 1
}

mkdir -p "$test_root/stubs"
cat > "$test_root/stubs/uname" <<'EOF'
#!/usr/bin/env bash
case "$1" in
  -s) echo "${TEST_OS:-Linux}" ;;
  -m) echo x86_64 ;;
  *) exit 1 ;;
esac
EOF
cat > "$test_root/stubs/curl" <<'EOF'
#!/usr/bin/env bash
set -eu
output= url=
while [ "$#" -gt 0 ]; do
  case "$1" in
    -o) output="$2"; shift 2 ;;
    https://*) url="$1"; shift ;;
    *) shift ;;
  esac
done
case "$url" in
  */copilot-*.tar.gz) cp "$FIXTURE_DIR/archive.tar.gz" "$output" ;;
  */SHA256SUMS.txt) exit 22 ;;
  *) exit 99 ;;
esac
EOF
cat > "$test_root/stubs/tar" <<'EOF'
#!/usr/bin/env bash
set -eu
case "$1" in
  -*x*)
    if [ "$FAULT" = extract ] || [ "$FAULT" = terminate ]; then
      destination=
      while [ "$#" -gt 0 ]; do
        case "$1" in -C) destination="$2"; shift 2 ;; *) shift ;; esac
      done
      [ -n "$destination" ] || exit 99
      printf 'partial executable\n' > "$destination/copilot"
      if [ "$FAULT" = terminate ]; then kill -TERM "$$"; fi
      echo 'injected extraction failure' >&2
      exit 2
    fi ;;
esac
exec "$REAL_TAR" "$@"
EOF
cat > "$test_root/stubs/chmod" <<'EOF'
#!/usr/bin/env bash
if [ "$FAULT" = chmod ]; then exit 1; fi
exec "$REAL_CHMOD" "$@"
EOF
cat > "$test_root/stubs/mv" <<'EOF'
#!/usr/bin/env bash
if [ "$FAULT" = rename ]; then exit 1; fi
exec "$REAL_MV" "$@"
EOF
cat > "$test_root/stubs/mktemp" <<'EOF'
#!/usr/bin/env bash
if [ "$FAULT" = staging ]; then
  case "${2:-}" in */.copilot-install.*) exit 1 ;; esac
fi
exec "$REAL_MKTEMP" "$@"
EOF
# Keeps successful fresh installs away from the shell-profile prompt.
cat > "$test_root/stubs/copilot" <<'EOF'
#!/usr/bin/env bash
exit 0
EOF
chmod +x "$test_root/stubs/"*

new_case() {
  case_name="$1"
  case_dir="$test_root/$case_name"
  export FIXTURE_DIR="$case_dir/assets"
  export PREFIX="$case_dir/prefix with spaces"
  export TMPDIR="$case_dir/downloads"
  export FAULT=none
  mkdir -p "$FIXTURE_DIR" "$case_dir/payload" "$PREFIX/bin" "$TMPDIR"
  printf '#!/bin/sh\necho old-version\n' > "$case_dir/original"
  printf '#!/bin/sh\necho new-version\n' > "$case_dir/payload/copilot"
  chmod +x "$case_dir/original"
  cp "$case_dir/original" "$PREFIX/bin/copilot"
  pack_fixture
}

pack_fixture() {
  "$REAL_TAR" -czf "$FIXTURE_DIR/archive.tar.gz" -C "$case_dir/payload" .
}

run_installer() {
  status=0
  PATH="$test_root/stubs:$original_path" VERSION=v0.0.0-test GITHUB_TOKEN= \
    bash "$installer" > "$case_dir/install.log" 2>&1 || status=$?
}

assert_clean() {
  shopt -s nullglob
  leftovers=("$PREFIX/bin"/.copilot-install.* "$TMPDIR"/*)
  shopt -u nullglob
  [ "${#leftovers[@]}" -eq 0 ] || fail 'temporary files were not cleaned up'
}

assert_preserved() {
  [ "$status" -ne 0 ] || fail 'installation unexpectedly succeeded'
  cmp -s "$case_dir/original" "$PREFIX/bin/copilot" || fail 'previous executable was changed'
  [ -x "$PREFIX/bin/copilot" ] || fail 'previous executable lost execute permission'
  if grep -q 'GitHub Copilot CLI installed to' "$case_dir/install.log"; then
    fail 'reported success after failure'
  fi
  assert_clean
  echo "PASS: $case_name"
}

assert_installed() {
  [ "$status" -eq 0 ] || fail "installation exited $status"
  cmp -s "$case_dir/payload/copilot" "$PREFIX/bin/copilot" || fail 'installed executable differs from archive'
  [ -x "$PREFIX/bin/copilot" ] || fail 'installed file is not executable'
  assert_clean
  echo "PASS: $case_name"
}

for fault in extract terminate chmod rename staging; do
  new_case "$fault"
  export FAULT="$fault"
  run_installer
  expected_status=1
  case "$fault" in extract) expected_status=2 ;; terminate) expected_status=143 ;; esac
  [ "$status" -eq "$expected_status" ] || fail "expected exit $expected_status, got $status"
  assert_preserved
done

for layout in missing empty directory symlink; do
  new_case "archive-$layout"
  rm -f "$case_dir/payload/copilot"
  case "$layout" in
    missing) printf 'not a binary\n' > "$case_dir/payload/other" ;;
    empty) : > "$case_dir/payload/copilot" ;;
    directory) mkdir "$case_dir/payload/copilot" ;;
    symlink)
      cp "$case_dir/original" "$case_dir/payload/link-target"
      ln -s link-target "$case_dir/payload/copilot"
      ;;
  esac
  pack_fixture
  run_installer
  assert_preserved
done

new_case upgrade
run_installer
assert_installed

new_case fresh-install
rm -f "$PREFIX/bin/copilot"
run_installer
assert_installed

new_case fresh-install-failure
rm -f "$PREFIX/bin/copilot"
export FAULT=extract
run_installer
[ "$status" -ne 0 ] || fail 'installation unexpectedly succeeded'
[ ! -e "$PREFIX/bin/copilot" ] || fail 'failed fresh install left a partial executable'
assert_clean
echo "PASS: $case_name"

for destination in directory symlink-to-directory; do
  new_case "destination-$destination"
  rm -f "$PREFIX/bin/copilot"
  mkdir "$case_dir/existing-directory"
  printf 'keep\n' > "$case_dir/existing-directory/keep"
  if [ "$destination" = directory ]; then
    "$REAL_MV" "$case_dir/existing-directory" "$PREFIX/bin/copilot"
    existing="$PREFIX/bin/copilot"
  else
    ln -s "$case_dir/existing-directory" "$PREFIX/bin/copilot"
    existing="$case_dir/existing-directory"
  fi
  run_installer
  [ "$status" -ne 0 ] || fail 'directory destination was accepted'
  [ "$(cat "$existing/keep")" = keep ] || fail 'existing directory contents changed'
  [ ! -e "$existing/copilot" ] || fail 'executable was moved inside the destination directory'
  assert_clean
  echo "PASS: $case_name"
done

new_case destination-symlink-to-file
rm -f "$PREFIX/bin/copilot"
cp "$case_dir/original" "$case_dir/link-target"
ln -s "$case_dir/link-target" "$PREFIX/bin/copilot"
run_installer
assert_installed
[ ! -L "$PREFIX/bin/copilot" ] || fail 'destination symlink was not replaced'
cmp -s "$case_dir/original" "$case_dir/link-target" || fail 'symlink target was modified'

echo 'All installer tests passed.'
