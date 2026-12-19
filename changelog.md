## 1.0.129 - 2026-12-18

- Save folder access for future sessions in the same repository with `/add-dir <dir> --save` or eligible permission prompts. View saved folders with `/list-dirs` and revoke access with `/remove-dir`.
- Load project skills from `.copilot/skills/` and MCP servers from `.copilot/mcp-config.json` in trusted workspaces.
- Disable built-in Computer Use by default when MCP sandboxing is enabled, and add `sandbox.computerUseBypass` (with managed settings and `/sandbox` dialog support) to opt in to running Computer Use unsandboxed.
- When you switch accounts, sandbox settings and --no-sandbox warnings no longer reflect the previous account's policy.
- Copilot CLI's built-in Node.js trust store no longer includes the eMudhra emSign Root CA - G1 root certificate
- Load Agent Plugins skills that use Copilot-specific frontmatter fields, and warn about unknown fields instead of skipping the skill.
- Ensure `/logout` clears the signed-out account's sandbox rules while keeping device-managed protections in place, even when the device policy can't be read.
- Show actionable errors for malformed settings.json and warnings for invalid settings. Non-interactive runs now exit with an error instead of silently ignoring malformed JSON.
- Programmatic tool calling handles MCP tools that return arrays or scalars and distinguishes an explicit JSON null from a missing result.
- Copilot Fusion shows progress messages and tool activity while the timeline is collapsed, so you can see the context before answering a question.
- Fix OAuth sign-in for Figma MCP and support custom callback paths via `auth.redirectPath` for remote MCP servers.
- Tool search recognizes already-loaded MCP tools and reports when MCP servers are still starting instead of treating their tools as unavailable.
- Prevent Copilot CLI from hanging or running out of memory when an MCP configuration points to an idle named pipe or a device file.
- Show a sandbox policy hint when a PowerShell pipeline reports success despite a blocked file read.
- Keep Anthropic prompt caching adaptive and show one-hour cache-write pricing where available, even when the CLI receives no experiment assignment.
- Copilot Fusion tries another available model instead of failing a turn when the selected model isn't supported for your account.
- With a BYOK Anthropic-compatible provider such as DeepSeek and thinking enabled, the turn that starts when a background shell command finishes no longer fails with `400 The content[].thinking in the thinking mode must be passed back to the API`.
- Autopilot with Assisted Permissions directs you to interactive confirmation instead of asking you to approve in chat when a blocked action requires it.
- PowerShell commands with ambiguous quoting or parsing now go through permission review instead of being automatically approved as read-only.
- Assisted Permissions prompts for confirmation before deleting a remote Git branch or tag when it can't verify that the deletion is recoverable.
- On macOS, the sandbox applies the most restrictive filesystem rule when multiple paths listed in your sandbox policy point to the same file.
- On Windows, Deno commands in the Copilot CLI sandbox can download and cache remote modules without setting DENO_DIR.
- After an interrupted managed MCP policy refresh, sending another prompt can recover the session without restarting once the policy is successfully applied.
- Conversations with mislabeled image attachments no longer fail when switching to Claude or resuming a session with Claude.
- Copilot Fusion runs fewer unnecessary repair passes by recovering valid review results that were previously discarded.
- The Environments screen now explains when your organization's remote-control policy blocks registering or adding an environment.
- Fix an “Access is denied” error when Copilot CLI launches PowerShell or Git inside a Windows AppContainer.
- The suggested resume command now reflects the permissions active when you exit, without restoring permissions you turned off.
- After you switch away from a session and return to approve a plan, Copilot implements it with the session model instead of the plan model.
- Plan mode more consistently blocks in-place edits to workspace files by GNU sed.
- Switching GitHub accounts with /user switch keeps other CLI sessions and their in-progress requests on their original accounts.
- Make Team plugin skills and agents available for the first prompt when they finish loading in time, and warn when plugins fail to load
- Prevent sandboxed processes from accessing the host SSH agent and give them a private temporary directory when no custom one is configured on Linux and macOS.
- Tool schemas that key a map by pattern usually keep their value types when sent to the model, instead of degrading to a text description; maps that already constrain their values another way still degrade as before
- Copilot Fusion can switch to another model instead of failing when the system prompt and tool definitions don't fit the selected model's context budget.
- Assisted Permissions can review MCP and custom tool calls that don't match an enterprise permission rule. Explicit ask rules still require your approval.
- In shared CLI sessions, Assisted Permissions can approve eligible MCP and custom tool requests without prompting when enterprise policy defaults to ask.
- On Windows, Assisted Permissions reviews ambiguous PowerShell commands instead of treating them as definitely read-only or relying on uncertain Git arguments.
- `copilot sessions list` displays a table that fits your terminal, and `--local` lists sessions faster when you have a large session history.
- When the sandbox blocks a host, Copilot now names the blocked host so you can allow it, instead of a bare proxy 403 from tools like NuGet.
- Copilot Fusion can ask for feedback when you switch tiers, and you can add written feedback after giving a thumbs-down.
- HydraFusion starts processing prompts sooner, with a shorter wait before the first model call.
- Show when MCP tools are waiting for sign-in or authorization, and time out unanswered sign-in requests sooner.
- When single sign-on (SSO) blocks all Connectors, the CLI explains how to authorize your GitHub token and reconnects automatically after you update your credentials.
- Request GitHub code search indexing only when a search needs it, not at session startup. Copilot can search a local checkout while the index is unavailable.

## 1.0.128 - 2026-12-16

- Add Agent Plugins 1.1 support, including portable hooks and skills, plus MCP profiles and extensions.
- Attach WAV, MP3, M4A, WebM, and Ogg recordings to prompts when using GPT-6.3 Astra.
- Let organizations configure new CLI sessions to prefer a user's saved model over the organization's default.
- Switch to an available Copilot model when your current model is retired or disabled for your account.
- Wait until active `!` shell commands finish before responding to background task completions.
- Avoid a second approval prompt in Assisted Permissions when you approve an eligible shell command that accesses paths outside your workspace.
- Copilot CLI can save and vote on memories even when a valid memory scope or vote direction matches a redacted value.
- Prevent repeated automatic context compaction when it does not free up space, and skip compaction when switching models in sessions without enough conversation history.
- Stop recurring schedules after eight consecutive access denials or invalid request bodies, with a warning that explains why
- Remote CLI sessions follow the host's approval and plugin policies instead of applying policies from your local machine.
- With device policy, Copilot enters the alternate screen after settings load. Terminal hosts that wait for alternate-screen entry must also handle process exit.
- PowerShell commands start faster on Windows. On PowerShell 7.6 and later, Copilot-launched shells no longer support debugger attachment through the default named pipe.
- The /model picker shows when models are loading and lets you retry if they fail to load.
- Improve pasting non-PNG images from the clipboard, including Windows bitmaps
- Assisted shell approval prompts summarize what long or compound commands do before you decide whether to run them.
- Assisted Permissions prompts less often for eligible read-only PowerShell commands and Git commands that use `git -C` to inspect workspace directories.
- Replace RUNNER_LOG_LEVEL_NONE, RUNNER_LOG_LEVEL_ERROR, RUNNER_LOG_LEVEL_WARNING, RUNNER_LOG_LEVEL_INFO, and RUNNER_LOG_LEVEL_DEBUG with RunnerLogLevel values.

## 1.0.127 - 2026-12-15

- Fix inflated context usage estimates after GPT's hosted tool search loads MCP tools.
- Restarting `copilot --host-environment` keeps projects added by connected clients available under the same IDs in the same workspace.
- .NET builds with SourceLink work in sandboxed shell commands without requiring access to your global Git config.
- Keep queued prompts from getting stuck when your organization's MCP policy refreshes successfully while a subagent is running.
- In manual permission mode, ACP sessions ask before running read-only shell commands (marked with `_meta["github.com/copilot"].readOnly: true`) unless a rule approves them or the client opts in with `approveReadOnlyShellCommands: true`, without prompting on built-in file reads.
- Preserve indentation and whitespace outside the requested changes when Copilot edits part of a line, including in files with Windows line endings
- Changing reasoning effort on newer GPT models keeps cached conversation context when supported and no longer interrupts the conversation if the update is rejected.
- Pending `run_program` calls with a description resume correctly after restarting Copilot CLI.
- Approving a tool for the session or a location dismisses other pending permission prompts covered by that approval.
- Autopilot no longer stalls on plugin launch prompts when Assisted permissions are enabled.
- Non-interactive runs no longer fail just because the model returns an empty final response after successfully using tools.
- On Windows, Assisted Permissions avoids unnecessary approval prompts for eligible PowerShell commands that use temporary files and folders.
- Show why Assisted Permissions automatic reviews fail in the session timeline and in non-interactive prompt mode (`-p`).
- When you sign in with Microsoft 365 Copilot, the /model picker no longer lists models disabled for selection.
- Use updated time zone rules for scheduled runs and displayed quota reset times in regions where local offsets changed.

## 1.0.126 - 2026-12-14

- Add GPT-6.3 Astra to the model picker for accounts with access.
- Use the `reasoningSummary` setting to choose automatic, concise, detailed, or no reasoning summaries in Copilot CLI.
- Copilot CLI in headless server mode reuses MCP OAuth sign-ins across processes that share the same COPILOT_HOME.
- When you hit an account-wide request limit, Copilot CLI asks you to wait instead of offering to switch or automatically switching to Auto.
- On Windows, /sandbox rejects new Enumerate-only path overlaps at save time, names the covering folder, and keeps your edits open. Existing overlaps no longer block unrelated changes.
- With sandboxing enabled, Copilot can now read text reference files bundled with active plugin skills.
- Restore built-in Windows PowerShell 5.1 commands such as Get-Content and Set-Location when running in the CLI sandbox.
- Switching back to your saved default model with /model now keeps its saved reasoning effort and context window, instead of resetting them to the model's defaults.
- /resume opens a session whose last model was added by an extension, instead of failing with "Previously registered provider model ... is no longer registered"; the model works again once the extension adds it.
- Signing in through the GitHub CLI no longer risks signing you out of gh when gh is slow to refresh its token.
- Directories added with /add-dir stay allowed across /clear, /new, /resume, and /restart
- Stalled MCP tool calls now time out instead of leaving Copilot CLI waiting indefinitely.
- Keep automatic tool approval with --yolo disabled when a required managed settings refresh fails before any policy is loaded.
- Fix conversation compaction failures when replaying tool searches with long argument names.
- Press Backspace immediately after a pasted file path becomes an attachment to remove the attachment and restore the path as plain text.
- Show server-provided explanations for connection failures when adding a remote MCP server with /mcp add.
- Reduce delays on the next prompt after your computer wakes from sleep or briefly loses its network connection.
- Installing or updating a plugin from a large marketplace no longer fails because the marketplace refresh stopped Git's checkout after 10 seconds without output; the checkout now gets the same 60 seconds as clone and fetch.
- Assisted Permissions can resume automatic approvals when its approval models become available again, without restarting the CLI session.
- Autopilot with Assisted Permissions no longer incorrectly blocks unrelated tool calls after certain automatic denials.
- Copilot Fusion uses earlier tool results when revising a response, helping it avoid repeating work such as starting a second worker for the same task.
- PowerShell commands on Windows report accurate exit codes in Constrained Language mode and still run if a shell initialization script fails.
- Copilot Fusion shows its fallback warning below the prompt it applies to, even when a model catalog warning appears during the turn.
- Sandbox errors now identify when host rules block a destination based on its resolved IP address, instead of incorrectly reporting a network reachability restriction.
- On Windows, sandboxed commands can run workspace Python virtual environments backed by trusted system-wide CPython installs, even when the base interpreter is not on PATH.
- On macOS, local Git commands such as `git status` work in the sandbox even when Git and GitHub CLI authentication are disabled.
- A permission prompt that must be scrolled to the end before approving no longer shows its Yes as the highlighted, selectable answer while Enter and 1 do nothing; it is drawn like the other unavailable answers until the end is reached.
- The mouse wheel over a permission prompt that must be scrolled to the end before approving now scrolls its content, so approval can be unlocked without a Page Down key.
- Prevent unresponsive MCP server sign-ins and token refreshes from leaving the CLI waiting indefinitely.
- Keep highlighted text readable on light terminal backgrounds when a busy startup delays color detection.
- Assisted Permissions asks for approval less often for eligible Git pushes alongside commands like `git ls-remote`, or when PowerShell merges error output into standard output.
- Assisted Permissions can automatically approve safe file listings that use shell wildcards, reducing unnecessary approval prompts.
- Update Browser Use to 0.4.0 with faster script execution, more reliable navigation, and preserved browser authorization across updates
- Programmatic tool calls show syntax-highlighted JavaScript and a summary when available in permission prompts and expanded timeline entries.
- Sandbox errors explain how to recover from unset or empty variables in denied paths, and /sandbox shows how to escape a literal $ as $$ when editing a denied path.
- Sandboxed shells now always isolate `GH_CONFIG_DIR` on all platforms (fixing `gh --version` on Windows with `sandbox.auth.gh` off) and deny overlapping grants to existing host `gh` config files. Users who previously relied on a readable `GH_CONFIG_DIR` with `sandbox.auth.gh` off must enable `sandbox.auth.gh: true` for GitHub CLI authentication. On Windows hosts that cannot enforce `deniedPaths`, launching from `%USERPROFILE%` with an existing `%APPDATA%\GitHub CLI` directory now fails closed; launch from a project directory or update Windows.
- Log out of an unavailable saved account directly from `/user switch` without changing which other account is active.

## 1.0.125 - 2026-12-11

- Let ACP clients send follow-up messages to Copilot during an active turn without cancelling or restarting it
- On macOS, sandbox settings let you allow Mach service lookups by prefix and global Mach service registration by name or prefix.
- Press `i` on a Connector in `/config mcp` to view its documentation and upstream MCP endpoints when available.
- On macOS, sandbox settings let you allow Mach service lookups by prefix and global Mach service registration by name or prefix.
- Press `i` on a Connector in `/config mcp` to view its documentation and upstream MCP endpoints when available.
- Add `copilot sessions list` to list local or remote sessions without opening the interactive CLI, with `--json` output for scripts.
- Prevent duplicate policy revocation warnings when switching GitHub accounts in the CLI.
- Keep your session on the GitHub account you switched to while reauthorizing a connector in your browser.
- Gemini sessions no longer fail with HTTP 400 errors when connected MCP tools use certain complex parameter schemas.
- `/chronicle reindex` no longer duplicates later messages or overwrites earlier ones in session history after a conversation rewind.
- Claude responses finish promptly once the model is done, even if the server keeps the stream open.
- /delegate, and the issue, pull request and gist screens of a remote or attached session, now use the account that --auth-token-env selects.
- On Windows, non-interactive Copilot commands use the account saved by `copilot login` when HOME differs from USERPROFILE.
- On Windows, Copilot CLI picks up a replacement plaintext login without restarting when HOME and USERPROFILE point to different directories.
- Reduce CPU usage in idle CLI sessions after opening the `@` file picker when builds or other tools update Git-ignored directories.
- Keep remote MCP servers connected when a subscription's OAuth access token expires and can be refreshed.
- Stalled MCP sign-in renewals for Microsoft Entra time out after 45 seconds instead of blocking later sign-in attempts for the same server.
- MCP tool calls no longer hang indefinitely while waiting for a server to start, restart, or reauthorize. Stalled waits time out, and cancellation takes effect promptly.
- /user switch lists only saved accounts and uses the selected account's saved credentials instead of an environment token.
- A shell command moved to the background by a message you send mid-turn no longer tells the agent you moved it yourself and to stop.
- Assisted Permissions no longer treats approval to list files outside allowed directories as permission to delete them.
- Prevent MCP servers from repository plugins and project agents from accessing your stored MCP secrets. User-configured servers keep access.
- /delegate, and the issue, pull request and gist screens of a remote or attached session, now use the account that --auth-token-env selects.
- On Windows, non-interactive Copilot commands use the account saved by `copilot login` when HOME differs from USERPROFILE.
- On Windows, Copilot CLI picks up a replacement plaintext login without restarting when HOME and USERPROFILE point to different directories.
- Reduce CPU usage in idle CLI sessions after opening the `@` file picker when builds or other tools update Git-ignored directories.
- Keep remote MCP servers connected when a subscription's OAuth access token expires and can be refreshed.
- Stalled MCP sign-in renewals for Microsoft Entra time out after 45 seconds instead of blocking later sign-in attempts for the same server.
- MCP tool calls no longer hang indefinitely while waiting for a server to start, restart, or reauthorize. Stalled waits time out, and cancellation takes effect promptly.
- /user switch lists only saved accounts and uses the selected account's saved credentials instead of an environment token.
- A shell command moved to the background by a message you send mid-turn no longer tells the agent you moved it yourself and to stop.
- Assisted Permissions no longer treats approval to list files outside allowed directories as permission to delete them.
- Prevent MCP servers from repository plugins and project agents from accessing your stored MCP secrets. User-configured servers keep access.
- Fix pasting into answer fields in Copilot's question dialogs with Ctrl+V, Alt+V, or Super+V.
- Keep enforcing your organization's Copilot policy in prompt mode when a policy refresh fails and no cached policy is available.
- Windows AppLocker publisher rules can now match the CLI's bundled ripgrep by product name and version.
- Show the MCP sign-in URL when the CLI cannot open the browser at startup, so you can finish signing in manually.
- When a session limit stops pending tool calls, choosing Cancel clears queued messages without showing a misleading prompt to retry.
- Prevent premature conversation compaction when model catalog records are unavailable or omit previously learned token limits
- On short terminals, sandbox bypass prompts show the command before the warning and make it clearer when you need to scroll before approving.
- `copilot --help`, `copilot login --help` and `copilot update --help` now describe what `--continue` resumes, which flags are saved to your settings, where `--assisted-approval` works, when `--extension-sdk-path` applies, the plaintext token prompt, and that a channel argument is saved.
- Warn in sessions, prompt mode and `copilot mcp list` when a plugin's MCP config is skipped as invalid, instead of its servers going missing with no message.
- Local sessions stay under their original repository in `/chronicle search` after GitHub MCP tools access a different repository.
- Stop retrying sooner when a model response repeatedly cuts off at about the same elapsed time, and explain why retries stopped
- MCP registry search works in repositories hosted outside GitHub, including Azure DevOps.
- Copilot Fusion avoids unnecessary rework after a task finishes successfully or pauses for your approval.
- Long-running Autopilot sessions with Assisted Permissions continue through occasional denials while still stopping when denials happen too often.
- Prevent unnecessary permission prompts when subagents read their own large tool outputs during code reviews and other delegated tasks.
- Show servers from your organization's configured registry in `/mcp search` and the `/mcp` Online tab when the registry policy allows all servers.
- Authenticated remote clients can create sessions on Copilot CLI hosts by default. Existing opt-outs stay in effect.
- HydraFusion and HydraFusion Max start follow-up turns faster by refreshing the model list in the background.
- Enable authorized telemetry by default for GitHub App installation tokens. To opt out, use --disable-client-telemetry instead of COPILOT_INSTALLATION_TELEMETRY=false.
- Assisted Permissions reports verified destination, commit SHA, fast-forward ancestry, and compound-command context for Git pushes, including fork remotes.
- Tightened automatic read-only shell approval so Bash heredocs, `case` statements, line continuations, ANSI-C quoting, brace ranges, number-base substitutions, parameter-expansion operators, unresolved wildcard options on file utilities, and unsafe PowerShell argument method calls now go through permission review.
- Authenticated remote clients can create sessions on Copilot CLI hosts by default. Existing opt-outs stay in effect.
- HydraFusion and HydraFusion Max start follow-up turns faster by refreshing the model list in the background.
- Enable authorized telemetry by default for GitHub App installation tokens. To opt out, use --disable-client-telemetry instead of COPILOT_INSTALLATION_TELEMETRY=false.
- Assisted Permissions reports verified destination, commit SHA, fast-forward ancestry, and compound-command context for Git pushes, including fork remotes.
- Tightened automatic read-only shell approval so Bash heredocs, `case` statements, line continuations, ANSI-C quoting, brace ranges, number-base substitutions, parameter-expansion operators, unresolved wildcard options on file utilities, and unsafe PowerShell argument method calls now go through permission review.
- When you add a user-level filesystem rule in /sandbox with a native absolute path, only the operating system running Copilot is selected by default.
- In `/sandbox` -> Filesystem, user-level paths configured in `common` now appear without an OS trailer, while per-OS entries continue to show their target operating systems.
- When you switch away from Copilot Fusion, the feedback question appears inline in the conversation. Keep typing without dismissing it.
- `/sandbox policy` shows the operating system the sandbox runs on, configured filesystem rules by OS, and locked managed rules separately from the rules in effect.
- Background task notifications have a 1-second batching limit by default. Set COPILOT_NOTIFICATION_BATCH_MAX_WAIT_SECONDS to customize the limit, even when connected.

## 1.0.124 - 2026-12-09

- Use voice dictation to answer free-text prompts when Copilot asks a question or requests more information.
- Set `voice.language` to tell voice dictation which language to expect instead of relying on automatic detection.
- Set sandbox filesystem rules separately for Windows, Linux, and macOS using `sandbox.userPolicy.filesystem.platforms` in your CLI settings.
- Set `oauthScopes` for remote MCP servers without specifying an `oauthClientId`.
- Computer Use is available on Linux. It turns on the desktop's accessibility setting and leaves it on, starts apps on XWayland under Wayland, and as root starts Chromium browsers without their sandbox
- Choose a Copilot Fusion tier when launching the CLI in ACP mode with `--fusion-tier` or `--auto-tier`.
- Keep chat input available when an approved project extension recovers without changes, instead of asking for approval again.
- Warn when the selected model does not support the reasoning effort in settings.json, and show what the CLI uses instead.
- A long-running session with enterprise managed settings no longer rejects the next prompt with "Managed settings could not be confirmed." after a routine hourly policy refresh.
- On Windows, plugin marketplace updates fail faster when a locked cache can't be replaced, without downloading a replacement they can't install.
- The `/model plan` picker shows the Enter shortcut when you can select Copilot Fusion, even if your saved Fusion tier is unavailable.
- Fix search progress labels and /share exports that could name a folder Copilot did not search.
- Show interleaved reasoning and commentary in the correct order in the live timeline, matching what you see after resuming the session.
- The CLI transcript no longer shows finished background commands as still running once their exit status is reported, even after you resume a session.
- `/chronicle reindex` no longer skips an entire session when a crash cut the last record of its transcript inside a multibyte character.
- The collapsed Search summary counts only matching lines, not surrounding context or separators.
- Copilot is less likely to guess what's in an image it couldn't read or process.
- /resume no longer lists an unnamed session you closed without sending a message because it was started with --allow-url or --allow-all-urls, or logged a startup warning.
- On Windows, Assisted Permissions avoids unnecessary approval prompts for eligible read-only commands when using Microsoft Store PowerShell or when PATH has an unused drive-relative entry.
- Actions approved by Assisted Permissions run in background CLI sessions without waiting for you to switch back.
- When you return to your session after previewing another in the Sessions sidebar, prompts no longer wait for the other session's MCP servers to reload.
- Avoid repeating temporary warnings within a session, such as skill budget warnings when skills reload
- When an agent is working, `/mcp auth` shows which server's sign-in is paused and when to retry instead of spinning indefinitely.
- Resuming a session no longer shows a stale `/chronicle reindex` progress banner.
- Copilot CLI starts in interactive and prompt modes even when it can't read your settings.json, leaving the file unchanged.
- Preserve captured output such as grids and dot rows in pytest reports instead of mistaking it for test progress.
- Preserve Yarn 4 workspace listings when Copilot chains `yarn workspaces list` and `yarn install` with `&&` in either order.
- Subcommands such as `copilot version` and `copilot plugin list` no longer log a false "Failed to inspect settings.json for unknown keys" warning when settings.json has no unknown keys
- Keep the selected /search match in view when navigating right after expanding a timeline row.
- Preserve the next shell command you type when Copilot CLI exits because of an unknown option or argument, a missing option value, or a value that is not one of an option's choices.
- Show the actual folders searched by grep and glob in the CLI timeline and raw transcript
- Pressing Esc or Ctrl+C right after accepting a sandbox folder grant stops the turn without losing the grant in the current session.
- Disabling the built-in GitHub MCP server with a differently cased name no longer causes a 15-second delay or a false failure message at startup or on MCP reload.
- Copilot keeps output from passing Rust tests run with `--nocapture` or `--show-output` instead of mistaking it for Cargo build progress.
- In /subagents, show shortcut hints only for actions available on the highlighted row.
- `/chronicle reindex` shows the progress banner before the completion summary, even when reindexing finishes quickly.
- Keep the functions and source lines where goroutines are blocked when condensing Go panic and deadlock output, and group only matching stacks from the same creation site.
- Sandbox proxy authentication works when the username or password entered in /sandbox contains a percent sign.
- Show a warning when a queued slash or shell command does not run because you switched to another session.
- Show model refusals and content filter notices in `copilot -p` even after blank streamed output, and put notices on a separate line after cut-off replies.
- On Linux, Copilot distinguishes folders blocked by the sandbox from missing folders when searching file names or contents.
- Show quota reset times in the configured time zone on Unix when TZ starts with a colon or points to a time zone file.
- Keep successful file reads and directory listings correctly labeled and counted in the raw transcript after their paths are deleted or replaced
- When an MCP server withdraws a sampling request or disconnects while its approval is open, the approval now closes instead of staying on screen and running a model call nobody receives.
- When the model API or proxy refuses a connection, the CLI retry notice identifies the refusal instead of reporting a server error.
- Remote sessions can start when the requested repository is already checked out on the host.
- /resume no longer lists an unnamed session you closed without sending a message after changing its mode, tool permissions or folder, or that ran a session-start hook.
- The ci-status statusline item checks GitHub less often while nothing changes - every two minutes while checks run and every ten once they have finished - instead of every minute, so many open sessions use far less of your GitHub API rate limit. It still checks a minute after each turn, a branch switch or a change in the checks.
- Resumed sessions include credits already used by background compaction, even if the session closed before applying its result
- When /clear interrupts prompt preparation, explain that the session changed instead of incorrectly reporting a plugin policy change.
- Assisted Permissions avoids unnecessary approval prompts for eligible Git commits and pushes chained with commands like `git --no-pager log -1`.
- Assisted Permissions in Autopilot can keep reviewing unrelated tool requests after repeated automatic denials, even when no one sends a new message.
- Autopilot with Assisted Permissions no longer stops when a background refresh blocks unapproved extensions from launching.
- Assisted Permissions avoids unnecessary approval prompts for routine work with temporary session files and reviews access to sensitive session metadata.
- Keep answer choices visible when Copilot asks a long question, and use Page Up and Page Down to read the rest.
- Signing in again with /mcp auth now reconnects an MCP server that rejected your earlier sign-in, instead of retrying with the rejected token until you restart the CLI.
- Use `/sandbox` to view and edit filesystem rules for Windows, Linux, macOS, or all operating systems without changing rules for other targets
- Show assistant notes directly in the concise timeline without expanding tool calls
- Set `COPILOT_BLIND_MODEL_LABEL` to display a custom label instead of "Model hidden" when running Copilot CLI with `--blind`.
- View images up to 20 MiB instead of the previous 10 MiB limit
- Use the arrow keys in the /model picker to see which Auto and Fusion tiers are unavailable and why.
- Auto-launch built-in, trusted project, repository-enabled plugin, managed, and SDK-host extensions without a launch prompt
- Assisted Permissions can ask for approval less often for routine read-only MCP calls and interactions within an app or browser page you've authorized.

## 1.0.123 - 2026-12-08

- Copilot CLI warns when skill information is shortened or omitted because it exceeds the prompt budget and points to `SKILL_CHAR_BUDGET` to adjust the limit.
- Opt in to programmatic tool calling in /settings. It is off by default, and changes take effect after restarting Copilot CLI.
- The footer no longer flashes the previous branch's pull request number or check counts when you switch branches or repositories.
- Keep valid generated session titles like "Bold Title in Android Apps", both when naming a new session and when running `/rename` without a name.
- On Linux and macOS, Copilot can find and open files with literal backslashes in their names even when glob and grep results are summarized.
- In sandboxed CLI sessions, grep and glob can now search extension SDK files and other session paths that were already readable with view.
- Steering the main conversation no longer causes sub-agents to stop waiting for their shell commands to finish, even if the main turn was waiting on an agent.
- Granting folder trust for the current session no longer triggers a false managed policy warning or leaves an extra session behind when resuming.
- Clear the Working indicator when a response finishes, even after conversation compaction.
- When the content filter stops a reply, the notice that the model returned no content now appears once instead of repeating.
- Keep distinct pytest warnings and tracebacks in compacted shell output, even when they share the same first line.
- Show failed tool calls and their error messages in `copilot -p` output and the raw transcript when a tool receives a non-text value where it expects text.
- Apply normal permission checks when Copilot accesses internal session files instead of automatically trusting them as workspace files.
- After you trust a folder, automatic MCP reloads no longer retry failed servers with unchanged configurations. Manual reloads still retry them.
- Pass the live session handle and workingDirectory directly on canvas callback contexts so extension canvases restore reliably on session resume.
- Dismiss Copilot Fusion feedback, session feedback, and Auto tier recommendation hints with Ctrl+X, then X.
- Session usage totals include completed background context summaries even if you close the session before the summary is applied
- Running Copilot CLI sessions keep their custom instructions when you start or resume another session.
- Keep the "Disabled tools" notice out of assistant replies in `copilot --acp` while still reporting unknown tool names.
- The /model picker shows the active context window in bold, so pressing Tab visibly switches it even when the terminal limits or adjusts colors.
- Prevent bursts of streamed output from taking hosted sessions offline. If the host stops unexpectedly, the CLI exits with an error so a supervisor can restart it.
- Hosted and shared sessions (host mode, session sharing and SDK hosts) no longer go offline when tool output, shell output or progress updates arrive faster than the host can acknowledge them.
- The built-in SQL tool preserves every column and its value in local query results, even when joins or aliases produce duplicate column names.
- The footer drops the previous branch's pull request tag as soon as you switch branches, instead of showing it next to the new branch until its lookup returns
- Hide the Enter shortcut hint in the /model picker when the highlighted model cannot be selected.
- The /model picker shows Tab and left/right arrow shortcuts only when they work on the highlighted row.
- The CLI footer now shows how much context is still in use immediately after `/rewind` or `/undo`, without waiting for the next prompt.
- Show a notice when Copilot needs your response while /ask or /btw is open, so you know to close the dialog and respond.
- Prompts you take back with Esc Esc before the model answers no longer appear in local session search or summaries.
- Ctrl+C pressed in Autopilot just after one turn ends and before the next continuation starts now stops the request, instead of only showing the exit hint while Autopilot keeps going.
- Hide the misleading Ctrl+C interrupt hint when Copilot is only waiting for background shells. Use /tasks to stop those shells.
- Review and approve or reject changes in your connected IDE when Copilot proposes creating an empty file or removing all text from a file.
- Pressing Ctrl+C before the CLI interface appears no longer leaves stray characters at the shell prompt.
- Preserve `npm pack` report details, including package size and file count, when Copilot runs it in the same shell command as `npm ci` or `npm install`.
- Directories added with /add-dir appear immediately when you open the file picker by typing @.
- Keep prompts and replies from a second terminal in session history when a background shell or agent task finishes in the first terminal.
- Image reads no longer show an incorrect line count in the CLI.
- Preserve existing editor keybindings in VS Code, Cursor, and Windsurf when /terminal-setup runs overlap.
- Keep grep matches tied to the correct files and line numbers when searching dated build logs that contain compiler warnings.
- Preserve leading asterisks in Markdown code blocks inside bulleted lists instead of turning them into bullets.
- Press Esc once to cancel tool approval prompts or close pickers like /model and /ide, even when a timeline row has focus.
- Copilot can create SQLite triggers in the session database, even when the same SQL batch contains other statements.
- Tool approval prompts and /share exports show large integer arguments exactly, without blanking the terminal or failing to export.
- A stopped subagent's own view (Enter on its `/tasks` row) shows the command it was running as interrupted instead of still running.
- Searching the Issues or Pull requests tab for a number with no issue or pull request shows no match instead of "Search failed." with the raw API error.
- Report the number of skills a plugin actually loads when you install or update it.
- Copilot reports the recorded exit code when listing completed detached shell commands, so it can tell whether a background command succeeded or failed.
- Expanded GitHub Code Search results no longer include a redundant result count or repeat the requested repository.
- Remote access now tells you when you need to sign in or when offline mode makes it unavailable, instead of pointing you to a setting that's already on or a command you can't use.
- `copilot -p` and sessions resumed with `--resume` now leave the skills listed in `disabledSkills` out of the skill budget warning and the skill list they report.
- Show previously missing status lines in `copilot -p` when Copilot sends a message to multiple agents or an agent group.
- Keep your place when you're scrolled up and a large update to a streaming reply redraws the text or table you're reading.
- Prompts sent after `/cd` wait for slow-starting MCP servers instead of failing after 30 seconds
- Collapsed tool summaries count each file once, even when Copilot reads it in chunks or reads it again.
- Show the correct ages for earlier turns in `/rewind` when resuming a session whose event log rotated.
- Pressing Ctrl+Z when Copilot was started without a job-control shell (for example `tmux new-session copilot` or `ssh -t host copilot`) no longer leaves the terminal unresponsive: the prompt comes back with its draft.
- `copilot --version` no longer fails with `Resource temporarily unavailable (os error 11)` when its output goes to a pipe that is full until the reader catches up.
- Custom agents using `file_search` now find both `README` and `README.md` with `README{,.md}` instead of silently omitting `README`.
- Keep Markdown task list checkboxes on the same line as their labels in prompt mode and /ask, even when blank lines separate the items.
- Show tool calls under the correct task in the focused timeline when the agent moves from one task to another.
- Ctrl+T toggles reasoning display even when pressed before the default model finishes loading at startup.
- Warn when entering Autopilot in another session if its permission policy may automatically deny tool calls.
- /delegate works with GitHub remotes that use SSH over port 443 (ssh.github.com).
- The `/settings` map editor (Env, Extra known marketplaces and other map settings) keeps each entry's name whole beside a long value, instead of cutting the name and moving that value out of line.
- Proxy auto-config scripts and `run_program` use the first occurrence of ambiguous local times when daylight saving time ends
- Resumed and shared Copilot Fusion transcripts show routing warnings and first-pass previews below the prompt they belong to when Copilot recalls memories.
- /search scrolls to the selected match after you expand a timeline row in a long session.
- Show prompts only in the queue while MCP servers start after `/cd`, instead of showing them as both queued and sent.
- Directories approved for the session at a permission prompt now appear in the @ picker.
- The session SQL tool no longer skips or splits statements incorrectly when quoted names or aliases contain apostrophes, semicolons, or comment markers.
- Copilot can accurately report which files it already changed when you cancel a multi-file patch partway through approval
- Keep the stashed draft when you press Ctrl+S during Ctrl+R history search and then select or run a match.
- After switching to Autopilot with Shift+Tab, setting an objective with /autopilot or /goal no longer incorrectly reports that the objective was inferred.
- Use a short session ID with `/resume` to reload the current session even before sending its first prompt.
- Show the reset date and an upgrade link when Copilot Free users run out of monthly chat requests in the CLI.
- The SQL tool returns results for valid queries without a space after SELECT, VALUES, or EXPLAIN, such as `SELECT*FROM todos`.
- When you try to enable Browser Use or Computer Use blocked by your organization, the CLI explains why the plugin stays off and confirms that your preference was saved.
- `/resume` explains why a saved session can't be loaded instead of reporting it as not found.
- Retry without images when the model rejects an oversized image, so the session can continue.
- Conversation compaction retries with less history when it hits the model's context limit, including during /compact and model switches.
- Signing in to an MCP server whose token never expires no longer asks you to sign in again every time Copilot starts.
- Install and update commit-pinned plugins when the requested commit is already cached and a stale Git shallow lock is present.
- Fix /rewind so it can rewind early turns in resumed sessions after compaction and restore their file changes when requested
- Fix sign-in failures for Microsoft Entra-protected MCP servers that advertise OAuth client ID metadata support.
- The ci-status statusline item's pull request lookup costs 1 GitHub rate-limit point instead of 5 in the usual case, so open sessions use less of your GitHub API limit.
- In ACP clients, Copilot shows clear labels when listing shell sessions or reading and stopping PowerShell sessions, and marks PowerShell output reads as read operations.
- Starting a turn no longer hangs when a plugin reload is stuck in another session on the same profile.
- Prevent repeated terminal warnings during CLI startup when managed policy fails to apply and the automatic retry also fails
- Assisted Permissions ask for approval before running commands or transferring files on remote hosts you haven't named, even for read-only commands.
- Assisted Permissions reviews unrequested searches for private keys and attempts to list or read personal credential stores instead of approving them without review.
- Assisted Permissions no longer gets stuck on accumulated automatic denials from earlier turns in long-running sessions.
- Assisted Permissions asks for manual approval less often on Copilot Free and Student plans when Auto selects a model that can't review permission requests.
- Assisted Permissions no longer treats a command that ran and failed as a prior permission denial when reviewing follow-up actions, such as installing a missing dependency.
- Path access prompts show the full shell command and what it intends to do before you approve access.
- Assisted Permissions avoids unnecessary approval prompts for routine actions like requested local Git merges and file renames, while still honoring your restrictions.
- Expand a completed "Asked user" timeline entry to see the full question and the options you were offered.
- On Windows, start a new local-model chat even if the previous session's model server is still shutting down.
- On supported Windows hosts, retry sandbox creation with narrower permissions when IT policy blocks it.
- When the sandbox blocks a command partway through, you can add the path and let Copilot continue without re-running the steps that already ran, and Copilot is told what happened
- Let agents load, inspect, configure, select, and navigate Session Log Viewer canvases
- Show loading and error messages in /subagents when looking up the complementary model, and let users back out with Escape.
- Reduce memory use in long-running Copilot CLI sessions while keeping older session history available on demand.
- Assisted Permissions asks for approval less often when Copilot chains or pipes read-only shell commands that stay within your workspace.
- Show Policy Helper diagnostics, and Policy Helper failures that let the session continue, as warnings.

## 1.0.122 - 2026-12-07

- Allow organizations to permit allow-all mode only with mandatory sandbox enforcement, while keeping external tools separately authorized
- Set `workspaceIndependent: true` in your MCP config to make tools from eligible local MCP servers available faster across workspaces.
- Local sessions keep the Copilot Fusion tier pinned by your organization when you attach from the Sessions tab.
- When you stop a foreground subagent from /tasks, the transcript shows its active tool calls as interrupted rather than still running, even after resuming the session.
- `/lsp list` shows the project-configured language server when it overrides a user-configured server with the same name.
- `/restart` preserves AI credit limits set or removed with `/limits` before the session's first prompt, even when session sync is off.
- When Copilot starts in plan mode, it warns if it can't use your configured plan model and keeps using the session model.
- Keep terminal status from showing Autopilot as running or completed after you cancel it between turns.
- Dismiss the folder trust menu as soon as you accept it, even while plugins are still reloading
- New prompts no longer wait for background subagents' shell commands or permission requests. /rewind keeps file changes with the turn in which they occur.
- When GitHub rejects a Microsoft (Entra) sign-in before its expected expiry, a later request renews it automatically, so you no longer need to run /login.
- Requests no longer fail with "GitHub CLI token lookup timed out after 5 seconds" when `gh auth token` is briefly slow; the request is retried instead.
- MCP tools that tool search already loaded no longer look unavailable later in a session with GPT models: the agent is told they are loaded and can be called directly
- When access to a Copilot Fusion tier is denied, the CLI explains why it used a fallback model and points you to /model to switch.
- `/mcp edit` and `/mcp delete` point to the custom agent definition for its MCP server instead of reporting that the server can't be found.
- Prevent HTML anchors and other invisible HTML from adding extra blank lines to replies in interactive sessions.
- Show "Waiting for background shells" when background agents finish or are stopped and only background shells are still running.
- Numbered checklists in the interactive timeline show each step's number alongside its checkbox.
- Plugin model provider names in `/model` are drawn as plain text, so escape sequences in a plugin's manifest can no longer restyle the picker or add a link to the dialog that adds the provider.
- When `--auto-tier` rejects a value in a local session, the CLI recommends only Auto profiles that can start the session.
- Restore slash commands such as /allow-all and /usage in sessions attached from the Sessions tab, and remove the false skills-loading warning when attaching.
- `/resume` accepts a short session ID even if you haven't sent a message in that session yet.
- Keep the model hidden with `--blind` when a rate limit switches the session to Copilot Fusion.
- Enter plan mode with the current session model and show a warning if the configured plan model can't be applied.
- `/copy` leaves out partial replies that were replaced after an automatic retry.
- The CLI no longer reports a reasoning effort that Auto ignores when switching models or selecting a custom agent.
- `/diff` shows patches for small deleted or renamed files that share a path with a directory containing many changes, instead of incorrectly reporting them as too large.
- `/memory on` now tells you when Copilot Memory is unavailable because you're signed out of GitHub and the session has no other way to store memories.
- Show that you declined a nested sub-agent's tool request instead of reporting that the sub-agent generated no response
- `/restart` preserves AI credit limits changed or removed with `/limits` in saved sessions instead of reapplying `--max-ai-credits`.
- Fixed-time `/after` reminders run at their scheduled time or shortly after your computer wakes if that time passed during sleep.
- Keep shell mode active when the agent finishes responding instead of automatically restoring a stashed prompt.
- Interactive replies display characters such as & and < correctly in HTML blocks instead of showing their escape sequences.
- Restore the Ctrl+E hint for changing environments after a Ctrl+X shortcut is dismissed.
- Copilot no longer reports stopped background shell commands as running after you remove them from `/tasks`.
- The CLI no longer shows a misleading retry notice when you cancel a model request while it is waiting to retry.
- In /settings, show an error below the input when a numeric setting is left blank or given a nonnumeric value, so you can correct it without closing the editor.
- Make highlighted rows in command, file, and path pickers readable in macOS Terminal and other light 16- and 256-color terminals whose palette has a light gray that reads on the highlight.
- Show accurate todo counts in the Autopilot goal panel when using a local time zone other than UTC.
- `/rewind` with Conversation + files restores edits to both files when Copilot changes a directory symlink's target between edits.
- Prevent duplicate MCP server loads and notifications at startup and when using /cd with repositories that disable MCP servers.
- `/restart` starts each configured MCP server only once and no longer shows an unnecessary reload notice.
- Keep stashed drafts when an agent turn ends during Ctrl+R history search and you select a match.
- Copilot CLI keeps policy-restricted actions blocked when a required managed-settings refresh fails, even without a local policy cache.
- Allow MCP OAuth sign-in and token refresh when servers omit the token type or return a quoted token lifetime
- Keep MCP servers connected by refreshing OAuth tokens even when the server returns a non-string ID token.
- On short terminals, permission prompts show how many lines are hidden and require scrolling to the end before approving.
- Update Browser Use to 0.3.0 with browser profile names in prompts, more reliable iframe and screenshot handling, and fixed back/forward navigation
- On Windows, Microsoft Entra sign-in windows show which MCP server is requesting sign-in.
- Set COPILOT_OTEL_FILE_EXPORTER_MAX_BYTES to opt in to size-based rollover for local OpenTelemetry exports. Archives are never deleted automatically.
- Show when Copilot CLI is reconnecting or hasn't received a response for a while, so you can tell when a request may still be running.

## 1.0.121 - 2026-12-04

- Use the new `transparentBackground` setting in `/settings` to keep your terminal's background and transparency while using the GitHub theme.
- Install marketplace plugins from HTTPS ZIP archives, with optional SHA-256 verification.
- Show follow-up questions that previously failed to appear when models such as Gemini used uppercase field types.
- Show rate-limit reset times 24 hours or more away in your local time zone instead of UTC.
- Keep background sub-agents available after /restart when no unfinished work in the current session needs to be stopped
- MCP servers stay connected when list-change subscription recovery is refused, so tools remain available.
- Path approval now reports sandbox startup failures immediately and keeps the current session's sandbox policy unchanged.
- Plugins from auto-updating marketplaces update in the same CLI session when you choose to trust and remember a new folder.
- Markdown exports and gists of Copilot Fusion sessions no longer include empty sections that show only a timestamp.
- Show /refine results or recovered drafts in the timeline instead of filling an unrelated session's input box after you close the original session or clear it and switch away.
- `/restart` restores sessions and MCP servers when `--additional-mcp-config` is supplied through shell process substitution (`@<(...)`).
- Keep sessions visible while their host reconnects, and refresh the list as soon as the connection returns.
- Keep recurring /every cron schedules on time after your Mac wakes from sleep
- In plan mode, Assisted Permissions no longer treats a request to make changes, such as creating a Git branch, as approval to proceed.
- Commands that create, modify, or delete Git branches or tags follow normal shell approval rules instead of being treated as read-only.
- Autopilot with Assisted Permissions continues to review unrelated tool calls after automatically denying a subagent's tool call.
- Restore colors and formatting in hook progress messages when CLI color output is enabled
- Prevent unchanged marketplace plugins from reinstalling at every startup when their manifest and marketplace catalog list different versions.
- Copilot CLI can continue responding to prompts and loading the model list after your Copilot plan changes, without requiring you to sign out and back in.
- PDF attachments are estimated from their decoded size like the Copilot API's own estimate, so large or scanned PDFs no longer trigger premature conversation compaction
- Keep progress updates and final answers separate in CLI sessions that use the Responses API.
- Autopilot continues past the first turn when a task needs more work with Claude Haiku 5.5.
- In Copilot Fusion sessions, expanded task details show the model the subagent actually runs on.
- Save feedback and debug log bundles without long delays when a log contains a password value with a missing closing quote.
- Keep Bash environment, mouse, and dynamic retrieval changes made in /settings when /restart follows a launch with the corresponding flags.
- `copilot -p` reports background agent failures before exiting instead of leaving users waiting for a follow-up.
- Keep live reasoning in the concise transcript to three lines without extra indentation or wrapping.
- `/rewind` with Conversation + files restores existing files Copilot edited through directory symlinks created or retargeted in the rewound turns.
- Show which MCP server made an approved sampling request and why it failed in the interactive CLI.
- On Linux, sandboxed shell commands honor COPILOT_CHILD_OOM_SCORE_ADJ and its default, helping keep the CLI session alive when memory runs low.
- Opening the /model picker in plan mode no longer switches models or shows duplicate model-change notices when the CLI starts with --model.
- Keep attached images, files, and GitHub references in the first prompt sent with /new, /clear, or /worktree new.
- On a clean working tree, /security-review checks committed branch changes when you scope the review to a file.
- Prevent Copilot CLI from freezing or running out of memory while attached to a hosted session.
- Saved MCP tool approvals no longer count as sampling approvals. The CLI asks before unapproved sampling and declines it in Autopilot.
- Ctrl+C or SIGTERM while `copilot -p` is starting up exits with status 130 or 143, respectively, instead of exiting 1 with a "Failed to load package index" error.
- Enter or replace an OAuth client secret and retry sign-in directly from the MCP authentication failure screen.
- Show MCP servers that need sign-in under 'need sign-in' instead of 'still pending' in the CLI startup summary.
- Hide /computer from slash command suggestions and /help in managed cloud sessions.
- Copying Markdown lists from the CLI preserves nested indentation.
- Skip repository settings that aren't regular files so Copilot CLI can start without hanging or running out of memory.
- Show a usage error instead of crashing when a global option has an invalid value before a subcommand like `mcp`.
- `copilot skill remove <name>` now deletes any project skill that `copilot skill list` shows, including skills in `.agents/skills`, `.claude/skills` and the current directory's own `.github/skills`, instead of failing with "No custom, personal, or project skill found"
- A recurring schedule stops, and says why, when the conversation becomes too large to send, instead of firing into the same error every interval
- Indexed search recovers from interrupted maintenance without excessive disk activity. New indexes reclaim unused disk space faster.
- Keep the prompt editor responsive when pasting long prompts.
- Prevent concurrent credential reads from causing false keychain errors when you sign in or out of Copilot CLI.
- Prevent non-interactive CLI runs from exiting before follow-up responses from completed background tasks are displayed.
- Open outgoing connection logs from /environments even while the main CLI log is busy, without losing connection records.
- Autopilot with Assisted Permissions can retry an action blocked after repeated attempts if you ask for it in a later message. The retry still requires permission review.
- Autopilot with Assisted Permissions can finish a task after denying an optional edit to a file with a long path, if review confirms the task is complete without the edit.
- `/settings` and `/config` share one dashboard across sessions. `/settings theme` and `/config theme` open the live-preview picker.
- Expandable timeline rows show chevrons and support keyboard navigation. Press Ctrl+X, then R to switch between the focused timeline and the full chronological transcript.
- Run /share and /export while a response is still generating
- Image attachments retain more detail when the selected model supports higher resolutions.

## 1.0.120 - 2026-12-03

- Add the repeatable `--extension-preload` flag to load trusted Node.js modules before extensions start in local CLI sessions.
- Use `--blind` with `--model` to hide the selected model in the terminal during blind evaluations.
- Approve a user-installed extension once for all repositories and folders, or only for folders under the current location's parent.
- Prevent duplicate MCP policy warnings when a plugin reload overlaps a directory change with `/cd`.
- Non-interactive runs with --remote now warn on stderr that remote control requires an interactive session, without changing stdout.
- `copilot sessions import` and `copilot memories import` accept JSONL files with version 1 written as `1.0` or `1e0`.
- After you stop Autopilot, your next message includes the exit status of background commands that finish afterward, even if they produce no output.
- Keep messages in order when you send a follow-up before the first prompt starts. Enter steers the first prompt's turn, and Ctrl+Q queues the follow-up behind it.
- Keep the current /search match selected and update its position in the results when rows above it expand or collapse.
- `copilot instruction list` now shows external instruction files that sessions load even when their `excludeAgent` string contains commas or surrounding whitespace.
- Copilot CLI automatically recovers from authorization errors caused by a plan change, so you can keep sending prompts and using /model without signing in again.
- On Windows, stopping a Codespaces tunnel no longer opens a console window when Copilot CLI is running without a console.
- MCP servers allowed by a recent registry policy stay available when GitHub API rate limits prevent the CLI from refreshing that policy.
- Up and Down keep navigating shell command history after you move the cursor with Home, End, or Ctrl+A without editing the recalled command.
- copilot -p --silent prints only the agent's response, no longer a sub-agent's reply ahead of it
- Pressing Ctrl+C or sending SIGTERM while Copilot CLI creates its session, finds the last session for `--continue`, or resumes a session no longer reports a launch error with exit status 1.
- Editing entries in /settings preserves other entries saved after the editor opened, such as plugins enabled in another session.
- Prevent `copilot -p` from exiting before it delivers the final reply when a background agent finishes and the main agent resumes work.
- On Windows, sandboxed pip commands can use package indexes configured in the machine-wide pip.ini when sandbox.allowDevToolAccess is enabled.
- Down can return to your unsent draft after you recall a prompt and move the cursor without editing it.
- When continuing a session in prompt mode, an unavailable organization-managed Auto tier is reported directly instead of suggesting you sign in again.
- Restore the --remote, --no-remote, --remote-export, and --no-remote-export CLI launch flags.
- /settings shows why repository or local settings could not be read when viewing a setting or saving a hook, without exposing internal request details.
- Preserve pasted text in drafts refined with /refine, even if you send another prompt while refinement is running.
- MCP commands show why a configuration file is unreadable or invalid without wrapping the error in internal SDK details.
- Running `copilot -p` now honors MCP sampling approvals saved for the current repository or directory.
- Identify the selected session in screen reader mode in the Sessions tab, `/session`, `/resume`, and the `copilot --resume` picker.
- Preserve empty environment variable values and empty list items when you confirm them in /config or /settings.
- Edits in /statusline and /settings preserve other settings when settings.json contains alternate spellings of the same key. Ignored spellings no longer block saves.
- Updating a plugin installed directly from a directory, repository, or URL keeps it disabled if you disabled it and reports it as up to date if nothing changed.
- Prompts blocked by a hook stay visible with their warning, even if you send another prompt while the hook is running.
- `/move` no longer makes private files and directories readable by other local users when the move fails partway through.
- `/env` correctly reports that no custom instructions are loaded when you start Copilot CLI with `--no-custom-instructions`.
- Plugin and MCP commands now identify which repository settings files could not be loaded and explain why.
- `/limits predict` suggests a session AI-credit limit after Copilot Fusion High selects a model and replies, without needing to resume the session.
- Quitting while a resumed session's first prompt waits for extensions to start no longer records the prompt as a failed execution
- `copilot lsp list` reports the JSON syntax error and its line and column when your LSP configuration file cannot be parsed.
- In non-interactive mode, ask the model once for a summary if it completes tool work but returns an empty final answer.
- Prevent failed workspace MCP servers from being launched twice after you choose Yes at the folder trust prompt, so your first request no longer waits for a second attempt.
- Expanded shell output in the concise transcript shows only the final progress update and keeps surrounding output visible.
- Use Ctrl+X then M to switch models when the Discover shortcut is visible beside Jump to latest.
- Saved copilot -p sessions record the device-managed context tier when the session starts on the managed model.
- Autopilot with Assisted Permissions continues to review unrelated tool calls after automatically denying a call before it starts.
- Switching between sessions no longer keeps old transcript copies in memory, which ran long-lived processes out of JavaScript heap.
- Pressing Esc in /settings waits for pending edits to finish before closing the dialog.
- Remove the option to switch back to the classic interactive transcript. The CLI now always uses the concise transcript, even if CONCISE_TRANSCRIPT is set to false.

## 1.0.119 - 2026-12-02

- Enable the Change session directory tool in Settings to let the agent move the session's tools to another existing directory mid-session without reloading project configuration.
- Automatically resume saved local Copilot CLI sessions when a terminal that supports the Program Resume Protocol (OSC 7577) restarts.
- Plugin updates report which plugins changed and which are already up to date, without reinstalling unchanged plugins.
- Prevent request failures when Auto selects a model that isn't listed in the current session and requires a different API endpoint.
- Prevent an editor shortcut pressed with /restart from opening an external editor over the restarted CLI.
- Press Up to recall, newest first, prompts you submitted with Enter and canceled with Ctrl+C before they were sent.
- Press Esc to close /settings after saving without waiting for MCP servers to reconnect. /mcp shows which servers are restarting.
- The concise transcript shows tool calls as awaiting approval instead of making them look like they are already running.
- Managed plugins from local directories no longer show redundant installation notices during update checks.
- Shell commands that start with `cd` into the working directory and then read `~-`, `$_` or the previous directory now see the values that `cd` sets, instead of the terminal's previous directory.
- Recover an unsent prompt instead of silently losing it when /clear or /reset closes the session while a prompt hook is running.
- Show sub-agent and tool calls interrupted with Ctrl+C as cancelled, not failed, in the concise transcript.
- Keep prompts and replies on their own rows after a prompt fails with an unavailable model or is blocked by a prompt hook.
- In offline mode, --model, /clear and /new work with a model that a custom provider lists itself instead of failing to start a session.
- Workspace MCP servers and tools load reliably after you accept the folder trust prompt during /cd.
- Signing in to an MCP server in another Microsoft Entra tenant asks which account to use when your default work account belongs to a different tenant, instead of reporting success with a token the server then rejects.
- Show sub-agent and tool calls interrupted with Ctrl+C as cancelled, not failed, in the concise transcript.
- Keep prompts and replies on their own rows after a prompt fails with an unavailable model or is blocked by a prompt hook.
- Workspace MCP servers and tools load reliably after you accept the folder trust prompt during /cd.
- On Windows, pnpm 12 installs and uv tool commands work in the sandbox, and dotnet builds start without waiting for the MSBuild server to time out.
- Copilot CLI automatically resumes a session waiting on a background agent when that agent fails, without requiring another prompt.
- Honor nested preferences in settings.json when keys use snake_case or UPPER_CASE, such as show_branch under footer.
- Install MCP servers that require credentials even when COPILOT_HOME is set to a relative path.
- In Mission Control sessions, Assisted Permissions now takes your answers to Copilot's questions into account when reviewing later actions.
- In ACP mode, Copilot CLI reports the current session mode before sending control updates when a session starts or resumes.
- Copilot Fusion keeps the plan or proposal you responded to in context when reviewing or revising its answer.
- Prevent duplicate messages in resumed sessions after the disk fills up while saving.
- ACP-compatible editors show the correct mode when you start or resume a Copilot CLI session.
- Prevent edits and patches from corrupting unchanged characters in edited lines of non-UTF-8 files.
- `/move` keeps uncommitted changes and the repository reachable when `GIT_DIR` or a `.git` file reaches the Git directory through symbolic links inside the work tree.
- The /settings list editor explains why it rejects an invalid change and continues to save later valid edits.
- Returning with `/cd` from a folder trusted for this session to a saved trusted folder now usually reloads MCP servers once; before, the first reload often left out that folder's own servers and a second reload followed.
- Restore active /every and /after schedules set before the first message when you resume a session with session sync off.
- Installing an MCP server from the registry again no longer overwrites the saved credentials of an earlier installation you renamed in `/mcp`.
- Changing one setting in /ide no longer undoes an IDE setting that another CLI session saved, or that was edited by hand, while the session was open.
- Files selected with the @ picker now attach to prompts and resolve in shell mode even when their paths start with @.
- Retry creating a custom agent with the same name after a disk write failure without deleting an incomplete file by hand.
- Saving or resetting a hook in the Repo or Repo (local) tab of /settings preserves changes made to other hooks while the dialog was open.
- Failed debug log exports no longer leave partial files at new paths. On Linux and macOS, they preserve existing archives when the disk is too full for the replacement.
- `/move` no longer widens the Unix permissions of the files and directories it moves when it can list them and reapply the changes, so private files stay private.
- `copilot -p --agent` can select custom agents provided by CLI extensions when extensions are enabled
- `/move` no longer deletes the repository and your untracked files when the Git directory is stored inside the worktree.
- Copilot CLI in ACP mode honors `--max-ai-credits` and stops sending model requests once the session reaches its AI credit limit.
- Repository hooks run when you use /cd to switch from a folder trusted for the current session only to one you've already saved as trusted or choose to save as trusted.
- Say when a permission prompt or agent question is waiting behind an open dialog like /tasks, instead of waiting with no sign on screen.
- `/move` preserves in-progress Git merges, single-commit cherry-picks and reverts, and squash merges in the new worktree.
- `/mcp search` keeps showing results instead of blanking the terminal when a registry entry has an invalid display name or star count.
- In Vim mode, change commands such as c0 at the start of a line now enter Insert mode without deleting text.
- Say when /clear or /reset drops a prompt that was still preparing, and put the prompt back in the input box if that is empty.
- Restore the selected custom agent when resuming a session, even if repository customizations refresh during resume.
- Use the administrator's pinned Fusion tier when the CLI starts on a saved model and switches it to Fusion.
- Numbered lists in responses show the numbers the model wrote, so a list written as 1, 3, 6 no longer displays as 1, 2, 3.
- Hooks from installed plugins and `--plugin-dir` plugins run again in a folder that is not trusted; folder trust still gates repository hooks
- In Vim mode, when a click in a multiline prompt moves the caret, the next j or k uses the new column instead of the column from the previous vertical move.
- After you trust a folder during `/cd`, the CLI shows any pending extension launch prompt instead of getting stuck on the folder trust prompt.
- Plugin listings outside Git repositories return faster when no plugin marketplaces are configured and no marketplace plugins are installed.
- Reduce background disk activity in idle Copilot CLI sessions that use indexed search.
- Restore OpenTelemetry trace and metric exports from `copilot -p` to configured files and OTLP/HTTP collectors.
- Keep the status message visible when you press Esc to close /settings while changes are still being applied.
- Avoid repeating identical MCP policy warnings when /cd prompts for folder trust.
- Repository indexing performs fewer background disk checks while waiting to retry and can finish deleting large index cache files on Windows and Linux.
- Preserve the original prompt when shortening conversation history, even if a later message repeats it.
- With content exclusion enabled on Linux and macOS, shell commands with paths starting with `//`, such as Perforce depot paths, are no longer blocked as UNC paths.
- When no managed plugins are active, the CLI installs newly required organization plugins without waiting for unrelated MCP servers to start.
- Prevent newly submitted prompts from appearing twice while the CLI loads conversation history.
- Preserve draft review comments in /diff when Git cannot read a file's changes.
- Assisted Permissions no longer auto-approves actions that match an explicit enterprise `permissions.ask` rule. These actions require human approval.
- Assisted Permissions can skip confirmation for eligible local Git commits that contain only changes made by Copilot's file tools in the current session.

## 1.0.118 - 2026-12-01

- Show a concise transcript by default: each run of tool calls folds into one row. Ctrl+O steps through collapsed, grouped and detailed views; /settings timelineExpansion sets one.
- Add an SDK session option to exclude session-owned extensions while keeping other extension sources available
- Set `COPILOT_ALLOW_PROCESS_SPAWN=0` before starting Copilot CLI to prevent its runtime from launching child processes, including shell commands and Git.
- Load the correct plugins when plugin settings change during activation, instead of leaving them unavailable for the session.
- Keep the selected custom agent active when the agent list refreshes, even if another agent has the same display name
- `/after`, `/every`, and `/loop` accept natural-language schedules with Auto selected, even before you send your first prompt.
- Choosing Default in /agent restores the administrator-managed model after using a custom agent that specifies its own model.
- Keep text you type during Copilot Free account setup in the prompt box when setup finishes.
- Keep failed tool logs in `copilot -p` from overwriting text or changing how the answer and shell prompt appear.
- When resuming a session, show warnings about missing directories, invalid URL rules or launch flags that could not be saved on separate lines and clear the resume spinner.
- Preserve your project's error.log and rotated error logs when you point --log-dir at your project's log directory.
- Preserve line endings on unchanged lines when Copilot edits files that mix LF and CRLF, so diffs show only the intended changes.
- Turning off IDE auto-connect in /ide takes effect immediately, even if your IDE opens the workspace later or comes back after a connection loss.
- A Copilot Fusion turn that completes no longer ends with a stale "Compacting conversation history..." notice for a compaction that already finished.
- When you edit repository settings with Ctrl+E in /settings, the CLI lists the top-level settings it couldn't save and keeps a copy of your edits.
- Prevent HTML comments and other HTML blocks with no visible text from adding extra blank lines to replies in the interactive CLI
- Prevent false MCP server startup errors when you answer a folder trust prompt after using /cd.
- Prevent failed tool output in `copilot -p` from changing terminal state while preserving text, colors, and links.
- Keep shell output and later timeline entries visible when `!` commands emit certain terminal control sequences, such as window titles or hyperlinks.
- The CLI footer clears the Autopilot limited badge when you switch from Manual Approval to Assisted Permissions.
- In /tasks, screen readers announce whether subagents are running or idle and when shell commands are running, and a subagent that runs again after going idle stays aligned with the other rows.
- CLI subcommands now honor your saved proxy settings when installing plugins, browsing marketplaces, adding skills from URLs, and checking for updates.
- In /config, Enter still opens the selected command and Esc still closes the screen after clicking the Account, Usage limits, or Terminal setup pane.
- Correctly read the first line of .github/allowed_models.txt when the file is saved with a UTF-8 byte-order mark.
- Prevent file edits that match across blank lines from joining the next line to the replacement or dropping the file's final newline.
- MCP sign-in after `/new` or `/clear` continues even if you finish signing in from a browser tab left open by an earlier session.
- Keep links clickable and prevent stray terminal escape characters from appearing on lines with URLs in shell output
- `/settings unset` preserves changes to other settings saved at the same time.
- Prevent streamed and sub-agent replies in `copilot -p` from clearing the terminal, moving the cursor, changing the window title, or writing to the clipboard.
- Refreshing an unchanged organization policy no longer triggers a false warning or delays setup of required plugins.
- Prevent false warnings about required organization plugins when using /restart or resuming a session.
- Show why CLI settings updates, MCP operations, and skill changes fail without exposing internal request details.
- Preserve the UTF-8 byte order mark (BOM) and indentation when Copilot edits the first line of a file with a BOM.
- Show Manual Approval instead of Allow All in the footer and status line after turning off Allow All granted through the individual permission flags.
- Keep words separated in the terminal window or tab title when the first message spans multiple lines.
- Up and Down keep walking prompt history past a recalled prompt that ends in an @ file or # issue mention, instead of getting stuck in the mention picker.
- Apply managed MCP deny rules written as patterns to tools whose names are too long to fit in their tool ID.
- Custom agents created with /agent load with the name and description you enter, including names like @reviewer.
- Keep later shell output and timeline entries visible when command output contains an unfinished terminal escape sequence.
- /move reports when Git worktree overrides leave uncommitted changes in the original worktree instead of saying the changes moved.
- Prevent `/mcp search` from blanking the terminal when opening a configuration form with non-text registry fields.
- Prevent control characters from failed shell commands from overwriting or splitting output in `copilot -p` and `/exit print`.
- Custom status line commands receive the current model's token usage (context_window.current_usage) when the model comes from providers.json.
- Keep the end of streamed `copilot -p` replies on the correct line when they contain trailing control characters or incomplete escape sequences.
- In /tasks, pressing x keeps the highlight on the stopped task so pressing x again doesn't stop another task.
- `copilot plugin update --all` reports the correct installed plugin count even when a managed policy names plugins you haven't installed.
- Fix CLI server mode startup when settings.json contains integers outside JavaScript's safe integer range.
- Keep matches grouped under the correct files when built-in grep finds date-stamped or versioned filenames, except in searches that ask for surrounding context without line numbers.
- Network errors in GitHub home tabs, gist uploads, /agent, and /delegate show the cause without an internal error marker.
- New ACP sessions honor `customAgents.defaultLocalOnly`, so remote organization and enterprise agents are no longer offered in them when the setting is enabled.
- `/restart` restores the session after `/cd` without losing relative startup paths for additional directories, plugins, or MCP configuration files.
- On Linux, `/sandbox` and `/sandbox config` explain when process launching is disabled instead of only suggesting that you install bubblewrap.
- Show the startup warning for deprecated nested OAuth settings even when your MCP configuration file contains comments or trailing commas.
- Command hooks can find scripts next to their hook file via `COPILOT_HOOK_DIR` even when the global `env` setting defines that variable.
- In Vim Normal mode, pressing End when the cursor is already at the end of the draft jumps to the latest output.
- Accepting the folder trust prompt no longer repeats an unchanged warning about MCP servers blocked by policy.
- copilot plugin enable and copilot plugin disable no longer report success for a plugin your organization's managed settings name but that is not installed; they say no plugin by that name is configured
- Keep repository settings warnings from disrupting the interactive UI when using /skills, /mcp, or /mcp enable.
- Browse cached plugin marketplace catalogs with COPILOT_OFFLINE=true without contacting the remote, even when the cache is stale.
- Enabling or disabling a plugin in the /plugin dashboard while the agent is working now takes effect when the current turn finishes.
- MCP OAuth sign-in works when the authorization server URL and issuer differ only by a trailing slash at the root, as with Google Workspace.
- Reduce the risk of losing session history when Copilot CLI repairs a session that is still open in another process
- Retrying MCP sign-in with `/mcp auth` now works even if you finish the canceled attempt in an old browser tab.
- Keep ACP turns running when the client returns an error instead of a permission decision, so Copilot can try another approach without granting permission.
- Keep nested agents indented under the correct parent in /tasks and prevent extra blank lines in narrow terminals.
- Sandboxed Python 3.13+ tools can make HTTPS requests through the credential proxy without disabling strict TLS verification.
- Explain when a shell command is blocked because content exclusion cannot evaluate a path, instead of incorrectly reporting an organization policy match.
- Subagents using a different model from the main session keep their built-in file editing tools when those tools are explicitly listed in --available-tools.
- Prevent large replies with terminal formatting from stalling the CLI.
- Keep the configuration form in `/mcp search` usable when a server provides an invalid input description.
- Show accurate line counts for large file creations and edits, even when the diff preview is truncated or the session is resumed.
- `/chronicle reindex` preserves saved checkpoint titles when rebuilding local session history.
- Markdown and HTML exports work for resumed sessions with unnamed images, and the /rewind picker shows those attachments as [Image].
- At startup, Copilot CLI shows a single warning that names the MCP servers blocked by your organization's registry policy and explains why.
- Prevent the CLI from submitting configured startup prompts and commands twice when a session starts.
- Page Down no longer skips unread reply lines near the bottom of the conversation, with or without pinned prompts.
- Keep saved extension approvals when resuming a session in a different folder, so you aren't prompted to approve them again.
- When you resume a session, parallel tool calls that are ready to proceed no longer get stuck waiting for responses to other tool calls.
- Consecutive toggles in /settings save the selected value even when an earlier refresh is delayed
- Use Up and Down after a Ctrl+R search match to navigate prompt history without applying hidden suggestions.
- Preserve changes to different MCP servers when `copilot mcp enable` or `copilot mcp disable` commands run at the same time.
- Show paths to additional CA certificates trusted by the sandbox in `/sandbox policy`, including certificates from managed settings.
- Show reasoning effort and context tier in the /tasks footer for subagents that start their own subagents.
- The detailed transcript shows match counts for grep and rg searches with automatically corrected flags, and shows clean results when expanded.
- Copilot Fusion shows shell commands interrupted with Ctrl+C as aborted instead of pending, including after you resume the session.
- Organization custom agents use their configured model when it is available and you haven't specified a model with --model.
- The Issues and Pull requests tabs become available without restarting Copilot CLI when you add a GitHub remote to the current repository
- Fix interactive turns failing when an MCP tool advertises a null anyOf in its output schema.
- Keep Git configuration and hooks read-only in sandboxed repositories granted write access through readwritePaths, even when automatic working directory access is disabled
- Git authentication for plugin marketplaces no longer opens an extra console window on Windows
- On Linux with non-setuid Bubblewrap 0.11 or later, sandboxed commands can start when a denied path under a read-only mount does not yet exist.
- Keep the current CLI session signed out after /logout instead of automatically signing back in with another available credential.
- Keep newer notifications in /settings visible for their full duration when an older notification expires.
- Group MCP server startup warnings into concise summaries instead of repeating them for each server. Open /mcp for details.
- PowerShell hooks that run many cmdlets complete faster, so they are less likely to hit the hook timeout.
- Assisted Permissions can skip confirmation for deleting unchanged Git-tracked files and for non-force pushes to eligible non-default branches in the session's repository.

## 1.0.117 - 2026-11-27

- Add sandbox.userPolicy.network.extraCaCertificates, in user or managed settings, to trust custom CA certificates for sandboxed commands through TLS-intercepting proxies
- Add explicit tool exposure so custom agents can opt in to tools
- Fix Page Down stalling at a pinned prompt in a 10-row terminal with tabs enabled.
- Approving an MCP server's tools for the session or for a location no longer also approves Copilot's built-in requests, such as shell commands or memory stores, when the server's name matches a built-in permission type. The approval still covers that server's tools, including after the session is resumed.
- Starting in autopilot now asks before launching each extension, instead of denying every extension with "no one to approve"
- Restore original binary skill assets when rejecting a Forge draft and preserve edits made after generation.
- `/mcp search` explains why a registry server can't be installed instead of showing an endless installation spinner.
- Quitting a local CLI session with /exit or Ctrl+D discards queued prompts so they don't run after the exit summary.
- Copilot CLI starts without plugins when it cannot read or parse config.json, leaving the file unchanged.
- Match MCP server names regardless of capitalization in `/mcp` commands and `--disable-mcp-server`, with exact matches taking precedence.
- Answering a permission prompt keeps the composer draft unchanged.
- On Linux and macOS, stop child processes of a GITHUB_ASKPASS sign-in helper that is still running when it times out.
- Keep existing repository settings files read-only for sandboxed commands and agent edits in writable Git worktrees on macOS and Linux.
- Git commits, branch creation, and stashing work again in linked worktrees the Copilot CLI sandbox can write to.
- Fix indexed search results for regular expressions that join groups of alternatives.
- Stopping Copilot CLI in ACP mode with Ctrl+C no longer reports a false shutdown error or exits with a failure status.
- Prevent repeated notices about organization-required plugins when resuming a session or when authentication refreshes.
- Use a recognizable Copilot CLI name for voice input in Windows microphone privacy settings.
- `copilot help extensions` no longer says your own and plugin extensions load with -p; an extension starts there only if its launch is already approved, by --allow-all-tools or --yolo or by an approval saved earlier
- Built-in searches no longer fail when Copilot sends flags such as line numbers and result limits, or a list of paths, as text.
- Resume shared sessions even when their selected model is unavailable, so you can choose a different model with /model.
- PowerShell hooks on Windows preserve native program exit codes, so exit code 2 is treated as a warning or denial rather than a hook failure.
- Show an error instead of silently switching providers when a repository pins a model to an unavailable provider.
- Only announce a new session checkpoint after automatic compaction if the checkpoint was saved.
- Trusting a folder for the current session reloads MCP servers once and shows a single reload summary.
- On Linux, Copilot accepts keyboard input again if the interactive shell opened with `$` is killed.
- Subagents respect the tool list in their custom agent file, even when the file has no prompt.
- Load connected Copilot Connectors when resuming a CLI session while GitHub sign-in is still finishing.
- Background agents can continue their conversations after restarting the CLI and resuming a session
- Pressing Enter more than once on the folder trust prompt trusts the folder and reloads plugins once, instead of restarting every extension for each extra key press
- Subagent details in /tasks show the reasoning effort the agent uses when the requested level isn't supported.
- Running tasks in `/tasks` stay on one line and keep their spinners visible in narrow terminals.
- Successful non-interactive CLI runs exit with code 0 when a session write fails temporarily but the final save succeeds.
- Remove extra blank lines below wrapped text in narrow terminals, including task descriptions and IDs in /tasks.
- Keep the MCP tool cache disabled across reloads when `COPILOT_MCP_TOOL_CACHE=false`, so Copilot neither reads nor writes tool snapshots.
- `/sandbox policy` identifies grants that point to broken symlinks and warns that they can prevent sandboxed commands from starting.
- Permission prompts and help clarify which approvals stay in effect when you resume the same session.
- Assisted Permissions no longer denies a shell command retry as a duplicate solely because the previous attempt ran and failed.
- Autopilot with Assisted Permissions can retry an automatically denied action once if you ask for it in a later chat message. The retry still goes through permission review.
- In plan mode, Assisted Permissions asks before actions like creating a Git branch or installing packages instead of automatically approving them before you approve the plan.
- --trust-folder from a subdirectory no longer runs the repository root's hooks when --add-dir names a folder in the same repository, including the root itself
- Assisted Permissions can avoid unnecessary confirmation prompts when Copilot stops a process it started in the same session by process ID.
- The /model picker shows service notices and marks retiring models so you can see warnings before choosing a model.

## 1.0.116 - 2026-11-25

- Add a build-time JSON Schema for extension manifests
- Click "Jump to latest" in the fullscreen timeline to return to the newest output and resume following it.
- Choose the context size for supported models in ACP-compatible editors without changing your saved defaults.
- Set environment variables for every process Copilot starts (shell commands, local LSP and MCP servers, hooks and extensions) with the env setting, with or without the sandbox
- Warn when a plugin and a standalone MCP server connect to the same endpoint, and show how to disable one in /mcp
- Warn when a plugin and a standalone MCP server connect to the same endpoint, and show how to disable one in /mcp
- `copilot help parallel-work` no longer says approving a plan can offer to continue in Autopilot with /fleet; plan approval no longer offers that choice
- Shell approval prompts in ACP clients show the command you're authorizing instead of its description.
- Configured HTTP hooks still run when TERM_PROGRAM contains invalid characters, so an invalid terminal name no longer blocks tool calls.
- /rewind reports files it cannot restore because a turn exceeded the file capture limit
- Keep Incoming connections settings in /environments on one line per row in narrow terminals, including in screen-reader mode
- PowerShell commands with digits in a parameter name, such as -n1 or -ExpectedSha256, honor allow rules again instead of requiring full-script approval.
- Choosing "Yes" in the folder trust prompt closes it without waiting for MCP servers to finish reconnecting
- Allow Swift tools in the Copilot CLI sandbox to write to the compiler module cache and SwiftPM shared cache on macOS and Linux.
- A prompt passed with -i, a repository startup prompt or a restored schedule now waits for the MCP servers that trusting the folder starts, for up to 30 seconds, so its first request includes their tools
- Show the selected preview model's name in /model switch notices and /exit print when settings.json is empty.
- Sub-agent events in a session's event log now record when they happened (`occurredAt`), not only when they reached the main session.
- Search falls back to ripgrep when another Copilot profile owns the repository's active index. On Windows, search helpers no longer use profile folders as their working directory.
- Switching models before your first prompt now skips compaction and completes successfully
- Assisted Permissions honors later chat approvals or withdrawals of earlier permission decisions, including session approvals
- Keep your place when reading older output in the terminal while a large reply arrives.
- Open the link when clicking anywhere on linked inline code or color swatches, including their shaded edges.
- Keep the selected MCP servers or Skills view visible in /config on very narrow terminals.
- Gemini reasoning summaries honor your saved visibility preference, and Ctrl+T shows or hides them and saves your choice.
- Built-in search keeps full filenames and correct line numbers when compacting matches from files with numeric suffixes.
- `/worktree` and `/move` preserve Git diagnostics when branch names, paths, or hook output contain HTML-like text.
- Cancel pending prompts without waiting for activity to refresh, and avoid showing idle sessions as busy after reconnecting to a host.
- On Unix, canceled foreground shell commands can finish cleanup even if they write to stdout or stderr during shutdown.
- Prevent repeated sign-in prompts when multiple CLI sessions refresh access to the same MCP server.
- The Ctrl+Y hint no longer stays hidden when a research report is created while the CLI starts watching for reports.
- Reduce memory growth in long sessions: text measurement caches kept a full copy of each streamed reply, which could exhaust the JavaScript heap.
- Keep the highlighted theme and its description readable in narrow terminals when screen-reader mode is on.
- Cancel pending prompts without waiting for activity to refresh, and avoid showing idle sessions as busy after reconnecting to a host.
- On Unix, canceled foreground shell commands can finish cleanup even if they write to stdout or stderr during shutdown.
- Reduce memory growth in long sessions: text measurement caches kept a full copy of each streamed reply, which could exhaust the JavaScript heap.
- Keep the highlighted theme and its description readable in narrow terminals when screen-reader mode is on.
- `copilot help billing` no longer says `--usage-output-file` writes an `agentMetrics` entry for each subagent; entries are per agent name, summed over its runs with `invocationCount`
- `/restart` keeps the custom agent chosen with `/agent`, or no agent after deselecting one, instead of switching back to the agent given with `--agent` at launch.
- Load workspace MCP servers from `.mcp.json` and `.github/mcp.json` even when those files contain comments or trailing commas
- Reduce delays before the final answer on long Copilot Fusion turns when progress updates pile up.
- Sandboxed shell commands can read the session plan without prompting you to bypass the sandbox.
- Preserve text styling such as bold, italics, and underlines after /restart when NO_COLOR is set, without re-enabling color.
- Keep the Home tab bar visible when a draft wraps in a short terminal.
- Copilot CLI starts normally when settings contain large integers, and `/settings show` displays their exact values without rounding.
- Keep /mcp search usable when a registry result has a missing or invalid description
- Pressing Escape cancels push-to-talk without restarting the microphone or inserting a transcript afterward
- `/diff` shows the patch for a small file or symlink that replaces a directory with many tracked files instead of incorrectly reporting it as too large.
- Prevent editor shortcuts pressed while submitting /exit or /quit from opening an editor when the CLI quits
- `--log-dir` puts extension process logs in the same directory as the CLI process log.
- Closed background sessions appear as saved in the Sessions tab and reopen with their conversation history when you press Enter.
- Pressing Ctrl+C to cancel a running queued extension command shows a cancellation notice without a misleading failure message.
- Keep shell output on separate lines in the interactive CLI when it contains an unterminated terminal control sequence
- `/init suppress` keeps init suggestions hidden in repositories where you suppressed them from another CLI session using the same profile.
- The Sessions browser now lists cloud sessions beyond the first page.
- Bun commands can use their caches and read their configuration in the CLI sandbox when developer tool access is enabled.
- Honor `--effort none` on the first request with GPT-5.4 instead of falling back to medium reasoning effort.
- Resuming a session no longer attributes an automatic Assisted Permissions denial to you.
- Skip individual slow-connection and sign-in warnings for organization-managed MCP servers (except Connectors) and flag their sign-in needs in the startup summary.
- Summarize MCP server status at startup when attention is needed, and wait for /mcp auth <name> before opening a browser for initial sign-in.
- Experimental extensions use Enabled/Disabled controls. Existing Load Only settings migrate to disabled with a one-time notice.
- When the sandbox blocks a command, Copilot now stops and, if your policy allows it, says you could disable the sandbox for the session, instead of asking you to hand execution back
- Assisted Permissions resolves routine requests faster on eligible plans and gives more specific reasons when it asks for approval
- Plan approval no longer offers the fleet option. You can still start fleet mode with /fleet.

## 1.0.115 - 2026-11-23

- Enable structured clarification questions in ACP editors that support forms
- Enable Windows sandbox package queries by default; set sandbox.userPolicy.capabilities to [] to opt out.
- Allow specific macOS Mach service lookups in sandboxed commands with sandbox.userPolicy.seatbelt.extraMachLookups, without enabling Keychain access
- Add Ctrl+X then A in /model to add and optionally switch to custom provider models in local sessions
- Add Gemini 4 Hydrogen to the model picker with Extra High reasoning support when available for your account
- /sandbox policy shows the GitHub account sandboxed gh commands use
- Add the showTimelineTimestamps setting to show start times, end times, and elapsed durations on timeline items
- Add support for GPT-6.2 Astra
- Manage configured provider models directly from /model
- MAI-Code-2-Flash is available in the /model picker under New models
- Allow native extensions to activate lazily when users invoke their declared slash commands
- Show the current model and reasoning effort in the footer when resuming a session.
- `/worktree new` reliably shows the worktree creation confirmation after switching to the new session.
- New and resumed ACP sessions honor your image generation setting, enabling image generation by default where supported.
- Allow sandboxed Git add and commit operations in repositories with many linked worktrees or large directories under .git
- SDK connection errors no longer overwrite the interactive prompt when the CLI runs with `--ui-server`.
- `/worktree` and `/move` show the Git reason when a worktree operation fails instead of an internal error wrapper.
- Keep detached terminals visible and other terminal statuses updating in shared sessions.
- The /agent wizard keeps text typed immediately after submitting the agent name in the description field, even while the name is being validated.
- Assisted Permissions keeps reviewing later requests after a message or an answer to an agent question of up to 128,000 characters, instead of asking for approval every time.
- In Assisted Permissions, approving a custom tool or memory request for the session also clears queued prompts covered by that approval.
- Assisted Permissions no longer prompts again for parallel tool calls already covered by an approval you granted while they were under review.
- Clients using `--ui-server` can attach to the resumed CLI session as soon as the server starts listening.
- Ensure that stopping an npm-installed Copilot CLI during startup does not leave it running in the background
- Organization-required plugins can install on the next attempt when a temporary policy change interrupts setup, without waiting for the usual retry delay.
- /delegate now explains that a login is needed instead of doing nothing when you are not signed in.
- On Unix, canceling a shell command now stops orphaned child processes that remain in the shell's process group.
- The Sessions sidebar shows Copilot Fusion sessions as working while they choose a model in the background.
- When you queue a switch from a specific model to Copilot Fusion, the CLI acknowledges the requested routing profile instead of showing the previous profile.
- Prevent a plugin initialization race from blocking new sessions or making existing sessions fail to resume
- On Windows, clean up child processes from Git commands, hooks, and language server checks even after their parent process exits.
- Keep the @ mention picker visible until an empty search finishes, so Ctrl+Y and Tab resume their normal actions when it closes
- Rapidly switching from Plan to Autopilot keeps the Autopilot confirmation visible before sending your prompt
- /diff shows staged files and their latest edits in repositories with no commits.
- Closing a session before its first prompt skips sessionEnd hooks from your user hooks directory, settings, repositories, and plugins.
- `/chronicle cost-tips` now counts the usage an SDK app session made before it was resumed in the CLI.
- Long sessions no longer keep up to thousands of past session events, including whole model requests, in memory that nothing reads
- When an allowed-model policy switches a sub-agent to its fallback model, the sub-agent's started, configured and completed events now name that fallback instead of the blocked model.
- Pressing Esc in a subagent opened from `/tasks` now returns to that subagent's row instead of the first row.
- The /session files description now says it lists the files in the session's files/ folder, not the files changed in the session
- copilot help sessions now says a bare --resume opens the session picker only when there is more than one session, and otherwise resumes the only local session or starts a new one
- Offer to retry a sandboxed command outside the sandbox when a Rust tool such as uv fails to create a directory the sandbox policy denies.
- A turn no longer waits for running background agents' undelivered updates before it ends, so new prompts and completion notifications are handled sooner
- An empty `--available-tools` value (`--available-tools=` or `--available-tools ''`) now gives the model no tools, as the flag's help says, instead of every tool as if the flag had been left out
- `copilot help config` no longer says `continueOnAutoMode` skips generic rate limit errors; a Copilot rate limit without a specific code also switches to auto mode
- `copilot help config` no longer says every large paste is collapsed or saved to a workspace file; in shell mode and after a slash command pastes are inserted in full
- `copilot help config` now says `disableAllHooks` leaves hooks from managed policy running
- The `disableAllHooks` setting description now says managed policy hooks still run when it is on, instead of saying it disables all hooks
- `copilot help monitoring` no longer says `NODE_EXTRA_CA_CERTS` is ignored by the OTLP exporter: like other HTTPS requests, it trusts the certificates in `NODE_EXTRA_CA_CERTS`, `SSL_CERT_FILE` and `CURL_CA_BUNDLE`
- `copilot help sandbox` lists Linux prerequisites and Alpine/musl limitations, clarifies organization policy and default filesystem grants, and corrects `/sandbox ca trust`.
- The /instructions picker now scrolls when its list is taller than the terminal, so every instruction file stays reachable and Enter always toggles the highlighted one, instead of files vanishing from the middle of the list along with the highlight.
- `copilot help lsp` no longer says no command-line flag adds a language server: it now says `--plugin-dir` loads a plugin's language servers for that run, shown by `/lsp list` but not `copilot lsp list`
- A catalogue-installed MCP server started for a session reconnects after `--resume` once managed policy settles, without opening `/mcp`
- `copilot help parallel-work` no longer says `subagents.maxConcurrency` and `subagents.maxDepth` apply on usage-based billing only: like their settings, it now says they are ignored on Copilot plans without usage-based billing
- `copilot plugin install` and `/plugin install` now show why a plugin's Agent Plugins manifest was rejected, instead of reporting skills as installed for a plugin that loads nothing.
- `copilot help providers-env` no longer says every BYOK model is text-only: well-known model IDs such as gpt-4o or o3 accept images by default, and `COPILOT_PROVIDER_VISION=true` or `false` overrides that
- `--max-ai-credits` passed with `--resume` or `--continue` now sets the resumed session's limit instead of being ignored when the session already had one
- Run extension exit cleanup with a two-second deadline, then bypass Node shutdown when an unsandboxed extension host on macOS or Linux detects that its parent process exited
- Sandboxed commands no longer start when a denied-path glob matches more than 100 paths; the error names the glob to narrow.
- Long tool titles wrap without losing characters or adding extra blank lines in narrow terminals
- Keep the /model picker's search box and keyboard hints visible as search queries wrap in narrow terminals
- Shell commands starting with ! written in the Ctrl+G editor preserve tabs when run.
- Keyboard navigation brings /agent and /rewind pickers back into view after scrolling up in the timeline
- Replies stay above the next prompt in the conversation, even when the CLI is busy.
- Escape or Ctrl+G closes completion menus in one press after opening command mode with Ctrl+X / from an empty prompt.
- Changing the log level in /settings now shows a notice that a CLI restart is required for it to take effect.
- Keep /sandbox filesystem path entries on one line in narrow terminals
- Cancelling a prompt while Auto chooses a model removes the unsent prompt from the timeline and shows the next prompt only once
- Pressing Esc on a hook permission prompt stops the turn instead of letting the agent continue.
- Tab and Ctrl+Y keep focus on your @ mention while suggestions load, instead of switching tabs or opening the plan
- /rewind preserves accumulated usage totals and keeps spent AI credits counted toward session limits
- Browse symbolic links to folders outside the workspace with Tab in @ mentions and the /sandbox path picker
- Clear the editor waiting notice when the editor exits so it no longer remains in your terminal after Copilot exits
- Interactive replies display common HTML character references like &amp; and &lt; as their intended characters while preserving code verbatim
- Navigating plan approval choices brings them back into view after scrolling up, and the Autopilot confirmation opens on screen
- Reopening a session immediately after /clear keeps the CLI responsive and preserves the session history
- Preserve repeated spaces in paths used by /collect-debug-logs, /skills add and remove, and /plugin install and marketplace add
- The /agent creation wizard shows the preview file path when Review content cannot open the generated agent in an external app.
- Rewinding a turn that invoked a skill keeps its instructions removed after compaction and session resume
- /move preserves files kept on disk after git rm --cached when moving changes to a new worktree
- MCP configuration forms preserve commas in environment variable values such as NO_PROXY lists
- Keep highlighted choices readable in voice setup, voice model, and session deletion dialogs across themes
- Claude Code hooks with an empty matcher now run for every matching event without preventing other repository hooks and settings from loading
- Trusting a folder for the current session shows the MCP server reload summary only once.
- Bring question forms back into view when you change a yes/no or numeric answer after scrolling up
- The /permissions picker shows Allow All as disabled, with a reason, when your settings or administrator policy prohibit it
- /session prune shows progress before its result, even when pruning finishes quickly
- Show a visible keyboard cursor in the Sessions sidebar when colors are disabled
- Switching sessions while a slash command prepares its prompt keeps the prompt and working indicator in the original session.
- Show a warning on stderr when an MCP server fails to connect in `copilot -p` text output
- The /settings Problems tab now reports misspelled nested settings and lets you open the settings file to correct them.
- /rewind restores images attached to prompts in imported sessions so resubmitting includes them
- MCP servers disabled for the session in /mcp stay off when other servers or plugins change
- /search keeps the selected match in view when resizing the terminal
- Hide unavailable command, file, session, and issue picker hints in Vim NORMAL mode
- Slash-command dialogs open on screen after scrolling up in short terminals
- Hide the cursor in Ctrl+R search, MCP form selections, and subagent message boxes when the terminal loses focus
- Autopilot keeps showing the current prompt and elapsed time after clearing the screen with Ctrl+L
- /rewind restores existing files changed by shell commands after pushd or PowerShell Push-Location.
- /restart preserves Plan or Autopilot mode selected before the first prompt
- Links containing apostrophes within words or paired square brackets in messages and command output now open the full URL.
- /restart preserves the reasoning effort and context window selected in /model, even when startup flags specify different values
- Tab moves between sections in the /ide dialog instead of switching home tabs.
- Resuming a session after /rewind to the first prompt preserves the AI credit status and provider breakdown in the footer and /usage
- Shortened paths in the @ file picker keep leading and trailing slashes when space allows, making absolute paths and folders easier to identify.
- After you kill a background shell from /tasks, Copilot is told you stopped it instead of that the shell was never created, and the killed shell can be removed from the list
- Bash tab completion offers shell names and update channels only where those arguments are expected.
- Failed shell commands show their full exit status in collapsed timeline rows when output contains tabs.
- Keep shell command output visible after Ctrl+C in the expanded default view and concise view
- Choosing Disable for user in /mcp keeps the server off even when started with --enable-mcp-server
- Stopped background agents' in-progress tool calls now show as interrupted, including when resuming a session
- Stopping background agents with Ctrl+C or Esc Esc also stops their attached background shells.
- /chronicle cost-tips shows the ready message after its progress messages
- Token counts in /usage and in the summary printed on exit round halfway values up again (1,250 tokens shows 1.3k, not 1.2k), and counts just under a million show 1.0m instead of 1000.0k.
- MCP servers disabled with /mcp disable stay off across automatic reloads when the choice cannot be saved to settings.
- Prompts sent just before /resume or /continue are processed before switching sessions.
- The error for a session file that cannot be resumed now names only the line of the malformed record and its column, instead of also saying "at line 1" for every record
- Repository context and /memory reflect Git remote changes without restarting the CLI
- Keep confirmation prompts focused when clicking empty space in the Sessions sidebar or double-clicking the current session.
- Keep /compact failure and cancellation messages out of other sessions after switching sessions or using /clear
- /diff correctly lists files and shows their patches in folders whose names end in ' b', including renames and mode changes
- Switching in /model to a providers.json model without reasoning effort levels no longer sends it the previous model's reasoning effort
- Declining folder trust after switching sessions returns to your previous session instead of quitting the CLI
- The editor selection chip shows the correct line range when you select whole lines in your editor
- Retry the package rename during an update when Windows reports a locked file, instead of failing the update after a single immediate retry.
- Denying an extension tool with "No, and tell Copilot why..." now preserves feedback and continues the turn without running the tool.
- Shell path access prompts no longer appear for quoted data passed to true, false, :, and printf
- Preserve shell mode for draft commands across session switches and Ctrl+S stashing, and restore stashed prompts as prompts
- Continue sessions with earlier PDF attachments when switching to or resuming on a model without native PDF support
- Skills with sibling symlinks keep their folder names and no longer hide other skills named after the symlinks
- Paths with globs, query parameters, or fragments in prompts stay as typed instead of invoking a matching skill
- Report successful sign-ins correctly even when managed account policy fails to refresh
- Keep your default model unchanged and show a message when compaction for a /model or /config model switch is cancelled or fails
- Preserve unmatched quotes and apostrophes in positional arguments passed to skills and custom slash commands
- Plan mode allows Bash commands that write only to /dev/null instead of blocking them as file changes
- Keep messages typed during /resume, /new or /clear session switches from being sent to the session being left
- File mentions outside the workspace select the exact filename typed when names differ only by case
- Load a worktree's repository hooks only after its folder-trust prompt is answered when opening it from the Issues or Pull requests tab
- The Sessions tab prevents deleting a session while it is opening, keeping the session intact and the CLI responsive.
- Report invalid tool names during session import before they cause GPT requests to fail
- Submit rapidly typed lines separately so prompt text after a shell command stays out of that command
- Show warnings when installing plugins whose MCP servers are skipped because of invalid configuration
- Memory changes made through /settings take effect immediately, even after using /memory on or /memory off in the same session.
- Honor trusted repository settings for denied URLs, disabled skills, model, reasoning effort, and context tier in copilot -p
- Saying No to a foreground sub-agent's permission request now stops the main agent's turn instead of letting it continue and ask again.
- Pressing Ctrl+C immediately after submitting a slash command cancels that command without stopping an ongoing compaction or model response
- /rewind shows image labels for image-only turns in the turn list and action menu
- Prevent enabling a skill in /skills from also enabling another plugin's same-named skill
- Show where to configure required settings that cannot be changed through `copilot config` or `/settings` when a settings update fails
- Avoid repeated sandbox permission prompts for files in the same patch after approving a shared directory grant
- Plugin language servers start correctly when their command or arguments use ${COPILOT_PLUGIN_ROOT}
- Read project instructions from .claude/CLAUDE.md at the repository root and in the working directory
- /mcp enable github-mcp-server reports when your organization's policy blocks the server instead of reporting success
- Allow /mcp disable, /mcp enable, and /mcp auth to wait for slow MCP startup instead of refusing server management
- Preserve an MCP server's timeout, working directory, and other settings not shown in the /mcp edit form when saving
- Keep ! shell commands in shell mode when cancelling the Autopilot permission dialog so they run locally instead of being sent to the model
- Keep /voice models rows on one line in narrow terminals, shortening model names while preserving the selection marker
- Treat punctuation-only @ mentions as plain text instead of attaching the working directory
- /move now names nested Git repositories left in the original directory and accurately reports whether uncommitted changes moved
- /keep-alive status shows why sleep prevention could not start during a busy turn instead of saying it is waiting
- Require confirmation in Assisted Permissions for detected SSH login-key installations, deploy-key registrations, and changes to live authorization files such as sudoers
- Ensure Copilot exits when the terminal closes while the `$` shell is open, allowing the session to resume without a session-in-use warning
- Keep MCP inference approval dialogs with their session when switching between sessions
- Tables in Autopilot's Task complete summary fit narrow terminals without splitting borders across lines.
- Keep mouse-selected text readable in the footer, prompt box, and dialogs when its color matches the selection background
- Shell reads that reach outside approved directories now ask for permission when the path goes through `~`, `~user`, an unset path variable, a PowerShell `FileSystem::` path or backtick escape, or a glob that matches a symlink
- Keep multiline feedback, the cursor, and key hints visible when sharing feedback with logs through /feedback
- Include the current IDE selection in prompts sent or queued while the agent is working
- Start normally instead of hanging when --log-dir points under /proc on Linux
- Show startup guidance to review /settings Problems when settings.json cannot be parsed
- Keep session picker search results visible on short or narrow terminals when collecting debug logs
- Run permission_prompt notification hooks for prompts shown after switching from Assisted Permissions to Manual Approval during a review
- Keep the requested setting highlighted when opening /settings with a setting name
- Keep the selected /search match when resizing the terminal
- Ctrl+C immediately after submitting a prompt cancels it, including prompts queued with Ctrl+Q or still resolving file mentions
- Report an error and exit with code 1 when copilot -p ends with a completely empty model response
- Using --continue with -p resumes the most recent session for the current directory or repository instead of an unrelated session
- Preserve whitespace in /share and /export output paths so files with different spacing are not overwritten
- Use administrator-configured models even when their IDs differ in capitalization from the model catalog
- Searching in /model highlights the best match so Enter selects it, with results ranked within each group
- Keep tables readable in /ask answers and plan approval cards when the Sessions sidebar is docked
- Preserve backslashes in Windows paths shown in assistant responses
- Keep plan approval controls and keyboard hints on screen when typed feedback wraps or the full plan is expanded
- Reject unknown model names in user and local `copilot config model` settings, with suggestions for close matches
- Keep /sandbox on the correct view when switching sessions, without showing another session's credential review
- Ctrl+C reliably stops Copilot during startup, even when pressed alongside other keys
- Show queued prompts and commands stopped by /restart or /update so you can send them again
- Preserve unrelated files in the extensions folder under a custom --log-dir during log cleanup
- Tabs in Sessions, Environments, and /plugin fit beside the Sessions sidebar without wrapping or clipping.
- Plugin hooks run correctly when their executable path uses ${COPILOT_PLUGIN_ROOT}
- In Vim mode, pressing Esc after a paste reliably exits insert mode, then double Esc interrupts a running turn or clears an idle draft
- Keep text typed while /rewind completes after the restored prompt
- /agent correctly marks the selected custom agent and shows it only once with its source when multiple agents share a name
- ACP clients respect permissions.disableBypassPermissionsMode when enabling Autopilot or allow-all mode
- Scope options in /config wrap cleanly and respond to clicks correctly in narrow panes
- Keep /help tables correctly sized when dragging the Sessions sidebar divider
- Preserve tabs in shell commands edited with Ctrl+G or recalled from history
- Keep highlighted options visible in /mcp add and /mcp edit forms on short terminals
- Keep ! commands in shell mode when typed with Shift+Tab so they run locally instead of being sent to the model
- Keep tables in the plan approval card readable in narrow terminals
- Windows glob paths in assistant replies retain escaped stars without unexpectedly italicizing surrounding text
- Recalling steering with Esc Esc consistently removes stale cancellation notices
- Allow /mcp add and /mcp edit to save servers that require custom authentication headers and reject unauthenticated requests with 403 or other 4xx errors
- Resolve ~ in --add-dir to your home directory when HOME is empty, allowing the CLI to start normally
- ACP permission prompts offer "Always allow" only when session-wide approval is permitted; otherwise, approval applies to one run only
- Keep /sandbox section tabs on one row without clipping in narrow terminals or beside the Sessions sidebar
- Form field tabs fit beside the docked Sessions sidebar and scroll to the selected field without wrapping or clipping labels.
- Show accurate override badges and save messages in /settings for merged deny lists, disabled servers and skills, and respectGitignore
- Fish shell completion offers filenames instead of repeating argument values after a completed shell or update channel
- Allow /terminal-setup to configure Shift+Enter in VS Code-based terminals when keybindings.json has a UTF-8 byte order mark, preserving existing bindings
- Show full background agent descriptions containing commas in Read timeline rows
- Keep the goal panel's todo total accurate after opening full-screen views or resizing the terminal
- Use the account home directory for path display and directory completion when HOME is empty
- Using /plan during a running turn queues the plan-model switch only once and shows a single model-change notice
- Keep Tab and Ctrl+Y from switching tabs or opening the plan while issue mention suggestions are loading
- Tool calls return a policy denial instead of hanging on named pipes when organization content-based exclusion rules apply
- Keep steps and keyboard hints visible in the /agent creation wizard as its height changes
- Show the Executing indicator and Ctrl+C hint for ! commands after switching sessions while another command is still running
- Avoid duplicate approval prompts in Assisted Permissions for eligible reads and shell commands that access paths outside allowed directories
- Create worktrees from the Pull requests tab when the GitHub remote is not named origin
- Show help when pressing Enter after `/model -h` instead of completing to a matching model
- Treat spaces-only number fields in forms as empty instead of zero, omitting optional answers and requiring a value for required fields
- Keep the built-in GitHub MCP server restricted to web_search when enabling it mid-session in Azure DevOps-only repositories
- /delegate shows the correct branch name when creating and pushing a branch for uncommitted changes
- Left, Right, and ? pressed immediately after pasting text edit the draft instead of toggling the Sessions sidebar or quick help
- Prevent Ctrl+Y from opening the plan while directory suggestions for /add-dir or /cd are loading
- Keep /delegate prompts unchanged while navigating the Sessions sidebar, so sidebar keys do not accidentally answer or cancel them
- Keep your system awake for the full requested duration with long /keep-alive timers, such as /keep-alive 30d
- Submit MCP forms successfully after clearing optional text fields whose constraints reject empty values
- Keep command and skill names readable in the / picker beside the docked Sessions sidebar
- Keep the title, key hints, and highlighted server visible in /mcp search on short terminals
- Keep /ide settings and connections unchanged when using keys in the focused Sessions sidebar
- Show extra instructions passed to /chronicle standup in the conversation
- Unsetting repository or local settings leaves missing settings files absent, keeping your working tree clean.
- Keep keyboard hints and the footer reachable when scrolling /delegate panels taller than the terminal
- Keep the "Session in use" prompt unchanged while navigating the focused Sessions sidebar
- Ctrl+C and Esc Esc act only on the current session, leaving shell commands in other sessions running
- Timeline errors keep consistent spacing when their text exactly fills a terminal row, and copying them no longer adds a trailing space
- Keep keyboard focus on open dialogs when clicking the Sessions sidebar or double-clicking the current session
- /keep-alive reports when sleep prevention stops unexpectedly during a busy turn on macOS and Linux
- Switching sessions with /tasks open shows the incoming session's task list instead of another session's shell details
- Esc and Ctrl+O respect newly pasted text, keeping shell mode active, clearing pasted drafts with double Esc, and leaving the timeline collapsed
- Switching sessions resets /permissions, /statusline, /chronicle and /sandbox dialogs instead of keeping another session's selection or page
- Keep permission prompts and dialogs focused when hovering into the Sessions sidebar with sidebar.hoverFocus enabled
- Show the host's error immediately when a message is rejected in an attached AHP session, instead of timing out after two minutes
- Hide Sessions sidebar focus and keyboard hints while a permission prompt, question, or dialog takes keyboard input
- Preserve pasted prompts when Ctrl+E is pressed immediately after pasting, instead of starting an unintended /diagnose request
- Pressing Esc after typing a reason on a tool or hook permission prompt stops the turn without an unnecessary retry warning
- Keep Assisted Permissions prompts and explanations readable on short terminals, with scrolling for hidden content
- Keep wrapped file names readable in collapsed tool rows by hiding trailing metadata when it cannot fit in narrow terminals
- Switching sessions resets /agent, /extensions, and schedule manager dialogs instead of carrying over another session's highlighted row
- Show session names containing combining accents or joined emoji in full when they fit the session list column
- /diff shows intent-to-add files and staged submodules before a repository's first commit.
- Keep the /agent creation wizard aligned with the bottom of the terminal when going back to an edited step
- The new-agent wizard starts fresh when switching sessions instead of reusing another session's step and answers
- Show reasoning only once when switching back to a session that finished in the background
- Switching sessions with `/lsp logs` open returns to the server list instead of showing the other session's selection or log.
- Switching sessions with /limits open shows the current session's limits without carrying over edits from another session
- Reset /rewind to the session's newest turn when switching sessions, preventing accidental rewinds caused by another session's selection
- Switching sessions resets /subagents settings and model menus to the first row instead of using the other session's selection
- Bring approval prompts, confirmation dialogs, and /permissions back into view when you change the highlighted option after scrolling up
- Keep slash-command argument suggestions on one line in narrow terminals so the highlighted choice stays visible
- Tab completes the highlighted slash command after you use arrow keys during Tab cycling
- Show full failure and denial reasons for Read, Create, and Edit tool calls when expanding the timeline with Ctrl+O
- Keep emoji and accented characters intact when shortening desktop and terminal notification text
- Keep command names and argument choices fully visible in completion suggestions beside the docked Sessions sidebar
- Show an ellipsis when voice status messages do not fit in a narrow footer
- Keyboard navigation brings /feedback, /ide, and /login dialogs back into view after scrolling up
- Bring tool approval prompts back into view when typing or pasting feedback after scrolling up
- Show an ellipsis when Ctrl+X shortcut hints are truncated in narrow footers, without leaving dangling separators
- Pressing Ctrl+C or Ctrl+D at the login plaintext-storage prompt declines storage and exits instead of hanging
- Skills added with HOME or COPILOT_HOME set to an empty string now save to the correct personal directory and load correctly
- Attach to live sessions that require a connection token from the Sessions tab
- Keep running servers discoverable across directories when HOME is empty, without creating .copilot/servers in your project
- Keep the background-work indicator and Ctrl+C hint visible after a ! command ends or is cancelled
- Typing into question forms, /feedback comments, or /agent wizard fields brings them back into view after scrolling up
- Display folder and branch names containing an unpaired flag letter without cutting off the end
- Keep /settings text, number, and map editor titles and input visible on short terminals
- Preserve full-width spaces when copying wrapped text with the mouse, including when colors are disabled
- Four quick Ctrl+C presses with sidebar.ctrlCClosesSession on and the Sessions sidebar open beside another session now close that session and then exit the CLI, instead of leaving a blank, unresponsive terminal
- Use image dimensions for more accurate context usage estimates and compaction timing in Claude, OpenAI, Grok and Kimi sessions
- Hide Remove for plugins loaded with --plugin-dir so it cannot uninstall or disable another plugin with the same name
- Ensure /share exports the full session history when run immediately after resuming a session
- /rewind restores files changed by shell commands after changing directories
- Show both sides of file-to-symlink changes in /diff, with accurate change counts and file status labels
- Keep column headers and selected rows aligned in the Sessions tab and /resume with screen reader mode enabled
- Show wrapped tool failure reasons only once in copilot -p output
- Keep completed question prompts and answers visible in the timeline and show the question that was actually asked
- Remove a plugin marketplace even when another local marketplace has missing plugins or an unreadable directory
- Hindi, Bengali, Thai, and other scripts wrap more accurately in prompts and replies, reducing text overflow and overlapping lines
- Keep masked environment variable names and hosts on one line in /sandbox in narrow terminals
- Keep long /search queries from pushing the search bar off-screen in very narrow terminals
- Resume promptly when overlapping background shell commands finish, without an extra wait of up to a minute
- Tab completion after `copilot ` in fish works without printing error stack traces
- Browser, chat, and worktree shortcuts on the Issues, Pull requests, and Gists tabs act on the highlighted item after terminal resizing or search page changes
- Scrolling lists in /settings show every character beside the scrollbar in terminals 22 columns wide or narrower
- Bring the highlighted row in /tasks, /every, and /subagents back into view when navigating with the keyboard after scrolling up
- Keep pull requests visible in the session footer on long paths and refresh them when a turn finishes while background work continues
- Rewinding with Conversation + files also restores files edited through symlinks created or re-pointed in the rewound turns
- Show "Server not found" for unknown server names in /mcp disable, /mcp enable, and /mcp auth while MCP servers are still starting
- Show the underlying error when --resume finds an existing session that cannot be loaded instead of reporting it as missing
- Keep /refine results in the original session's input box when you switch sessions while refinement is running
- Marketplace removal suggests --force only when it can remove the marketplace, not for marketplaces defined only in repository settings.
- Keep file names visible at the end of truncated paths in the /instructions picker.
- /move preserves uncommitted changes when a tracked file or symlink is replaced by a directory containing new files
- Show the actual token validation error in `copilot -p` when an unused environment variable contains a classic PAT, and include a failed result in JSON output
- Highlighted paths in the @ file picker and expanded tool descriptions wrap correctly to show their full text.
- Keep the pull request tag visible in the session footer when it fits alongside the branch on a separate row
- Escape dismisses resume errors without closing the Sessions picker while the session list is loading
- Allow cargo install to write Cargo's home directory when sandbox developer-tool access is enabled
- Offer a sandbox bypass prompt on Windows when a failing command has a captured COM or service-control refusal
- Read-only tools from third-party MCP servers now follow your permission rules and prompt for approval when needed
- Restore Windows shell access to network shares when Content Exclusion rules are enabled, subject to normal shell permissions
- Pending questions wait for your answer when switching from an Autopilot session to an interactive session
- Preserve your permission mode when restarting the CLI before the first prompt, and show a warning if it cannot be restored
- Keep /model table columns aligned for model names with wide or combining characters
- Clear the waiting notice when the configured external editor fails to launch
- Inline code inherits the surrounding text color in ANSI terminals, keeping it readable on light backgrounds
- `--continue` skips sessions open in another Copilot process and resumes the next available session, or starts a new one if none is available
- Pressing Enter with empty denial feedback now rejects the permission request without requiring text
- Configured background compaction thresholds now set when MAI-Code-2 models start a fresh context window, instead of being ignored
- Keep picker selections readable on light terminals and update prompt and picker colors when switching terminal themes mid-session
- Use your account home for settings and personal skills when HOME is set to an empty string
- Custom agents from the host are available to select immediately after you connect to a shared session
- `/mcp add` and `/mcp edit` save a remote server that accepts the HTTP headers typed into the form, such as an `Authorization` header, instead of asking for OAuth client credentials it does not need.
- An MCP tool call that keeps emitting progress notifications is now cancelled once it has run for ten times the server's configured `timeout` — 30 minutes at the 180,000 ms default that applies when no `timeout` is set — instead of continuing indefinitely and leaving the model waiting with no tool result and no error. A tool that legitimately runs longer than that needs its server's `timeout` raised, which raises the ceiling with it.
- Model switches can compact long conversations when source model capacity metadata is unavailable
- /remote on now reports that another host is running, or why remote access failed to start, instead of saying incoming connections are disabled while they are turned on
- Prompt hooks now block, rewrite, and add context to messages sent while the agent is working
- A custom provider header with a short value, such as "1", no longer turns every occurrence of that text in logs and error messages into **\*\***.
- /instructions excludes toggled-off instruction files outside Git repositories
- Multi-session exit summaries omit resume commands for unused sidebar sessions that cannot be resumed
- Shell permission checks resolve `$PWD` to the directory the command runs in, so `$PWD` paths are no longer denied or allowed based on the directory Copilot was started from
- OpenTelemetry spans and metrics name `openai` as the provider for a custom provider configured only by its base URL, such as `COPILOT_PROVIDER_BASE_URL` without `COPILOT_PROVIDER_TYPE`, instead of `github`
- Subagent session-limit messages reflect current usage and stop reporting a reached limit after you raise or remove it
- Pasted images and files are attached in the order their labels appear in your prompt, even after rearranging them
- Attaching a named pipe, socket or device whose name ends in an image extension (for example `shot.png`) no longer stalls the turn or blocks other sessions; it is skipped like any other unreadable image
- Quitting while the CLI is still starting no longer writes errors to the process log about requests the shutdown refused, including advice to clean up a local model download that never existed
- A `/exit` or `/quit` queued while the agent is working runs after that turn instead of staying queued when the turn finishes while the command is still being admitted, such as under a managed policy that requires sandbox enforcement
- A tool call whose arguments are nested very deeply no longer leaves its permission prompt unanswerable and the turn stuck: approving or denying it now runs or fails the tool as usual
- Show a warning when MCP tool name collisions hide tools from the model
- Fatal-error reports are written to the CLI logs directory instead of the current working directory
- `--connect` reports no match instead of a lookup failure when a non-UUID ID matches no remote session or task
- Saving /mcp add or /mcp edit preserves other servers added or restored while the form is open.
- With a session AI credit limit, the cost meter after each tool result is no longer labelled for the model as guidance from postToolUse hooks
- /diff respects Git's text and binary settings for untracked files, showing matching diffs and added-line counts
- A tool declared in an extension's `extension.json` is no longer offered to the model after that extension's process exits, and a call that still reaches it reports that the extension exited instead of an activation failure
- Stopping background agents closes their pending permission prompts and restores the input area
- Arrow keys bring the highlighted choice back into view in long question forms after scrolling up
- OpenTelemetry exports now set a random `service.instance.id` on the resource for every exporter, including file export, so concurrent sessions, even in separate containers, no longer write to the same metric streams.
- Rewinding a resumed session after a crash restores files changed by the last completed turn
- Installing a plugin that contains a link to a device such as /dev/zero or to a named pipe no longer hangs; the install fails right away and names the file
- SDK clients connected through --ui-server can resume a session the CLI has not loaded, instead of waiting forever and blocking later session loads
- MCP sign-in completes when you manually open the authorization URL if the CLI cannot launch a browser
- Deleting or pruning a session now removes the MCP OAuth access tokens it saved in the system keychain or token files, instead of leaving one item per session and server behind
- Single-setting writes now refuse to overwrite malformed settings.json files and report when changes are not saved.
- The /subagents table highlights the correct agent when switching between sessions in the same folder
- Rewinding to a prompt whose image or file attachment was moved or deleted no longer re-attaches it silently: the attachment is left out and a warning names the missing file.
- MCP servers that provide only prompts or resources stay connected and appear without errors in /mcp
- grep and rg commands no longer request path access for search patterns passed with option values
- A URL approved for the rest of the session is no longer asked for again after /cd when another CLI process has saved a new allowed URL in the meantime
- A sessionStart prompt hook or -i prompt is no longer silently skipped when sign-in finishes while a repository startup prompt is running
- /session prune says it has started before it deletes, and a second prune run while the first is still deleting no longer reports the first one's sessions as its own
- The MCP tool cache now removes entries older than 14 days when it writes, so sessions started in many different working directories no longer grow it without limit
- /user switch completes account selection after switching sessions while the account picker is open
- Startup and resume avoid premature MCP tool and organization plugin-check warnings, and organization settings initialization notices no longer repeat or replay from history
- Pasting followed by three Escape presses in Vim mode clears an idle draft even when rendering or paste preparation is slow.
- MCP sign-in can continue when a server grants the required scopes but omits an automatically requested refresh-token scope.
- Make direct workflow execution wait for project extension workflows to register
- `--usage-output-file` groups subagent usage by configured name instead of invocation ID and reports how many times each subagent was launched.
- Assisted Permissions can try another review model when the first stalls or fails, reducing unnecessary approval prompts.
- Assisted Permissions can reuse a one-time approval for an identical request in the same session, reducing repeat prompts.
- Long-running local sessions take up less disk space and resume faster.
- Update Browser Use to 0.2.1 with session-scoped tabs, preview display naming, and support for the matching browser extension
- Session mode checks no longer wait for unrelated pending events.
- Concise transcript groups each run of tool calls into one row that opens to its calls and each call to its details
- Group MCP startup warnings caused by sandbox network restrictions, show blocked hostnames, and point to /sandbox policy for guidance
- Assisted Permissions prompts show why automatic review failed, including model errors and guidance when no review model is available.
- Remove the AUTO_APPROVAL feature flag: only managed policy can disable Assisted Permissions, and a leftover AUTO_APPROVAL=false is ignored with a deprecation warning

## 1.0.114 - 2026-11-18

Fixes and changes

## 1.0.113 - 2026-11-17

- Administrators can disable built-in Browser Use with the managed setting features.browserUse, including in running sessions.

## 1.0.112 - 2026-11-13

- A failed /compact now shows the model provider's error message without an internal host-rethrow prefix
- A prompt the CLI does not send yet, such as one entered while managed account policy is still loading, keeps its pasted text, so pressing Enter again sends the paste instead of the literal [Paste #N - M lines] placeholder
- The /plugin manager no longer shows a repository plugin that did not load as enabled, and plugin lists no longer say its directory was not found when its source points outside the marketplace
- `copilot help sandbox` now says that on macOS, sandbox host rules block direct TCP connections to local ports, such as a build client reaching its daemon; localhost stays reachable only through the local proxy, as HTTP or a CONNECT tunnel from a proxy-aware client
- `copilot workflow run --help` now lists a Microsoft 365 account among the sign-ins that can run workflows, alongside usage-based billing and a custom model provider (BYOK) while signed out of GitHub
- The /subagents model picker reopens for the same agent and accepts input after switching away from a session and back
- Keep on/off states and model picker arrows visible in /subagents settings in narrow terminals
- Opening a sub-agent's view no longer writes escape sequences or control characters from its task prompt to the terminal
- /copy keeps its formatting when pasted into Word, Outlook or Teams, and keeps each message of a multi-message response as its own paragraph, table, list or quote
- Model-switch prompts stay with the session that raised them and reappear when you return to that session
- /settings list items display every character when typing or viewing saved values on terminals 20 columns wide or narrower
- Permission prompts and other dialogs at the bottom of the screen no longer stay scrolled down after the terminal gets shorter and then taller again, so the extension environment-variable prompt shows the variable names it lists
- /feedback warns when the additional logs path contributes no files to the feedback bundle
- Emoji and other Unicode characters display correctly under the search cursor in the Issues and Pull requests tabs
- Keep paths and variable names containing emoji or CJK characters correctly truncated and aligned in /sandbox
- Links with balanced parentheses now open the full URL when clicked in your messages, shell commands, and shell output
- Session limit dialogs stay with their session, leaving other sessions free for typing when you switch.
- `copilot mcp get` correctly reports unconfigured server names such as `toString` as not found in text and JSON output
- Sessions sidebar actions no longer create or switch sessions while the CLI exits, keeping the exit summary's resume commands valid
- Text and number editors in /settings keep typed values visible inside the dialog on narrow terminals.
- Tool previews keep emoji intact, display SQL and agent messages as plain text, and keep memory vote previews on one line
- The @ file picker keeps emoji and accented characters intact and preserves the @ prefix when shortening paths in narrow terminals
- /lsp logs error summaries fit the available width without splitting emoji, and server messages display as plain text
- Arrow keys and Tab follow the highlighted action after using j/k or Ctrl+N/Ctrl+P in the /environments add-connection dialog
- Pasted text stays in the correct position when you press Esc or Ctrl+C immediately after pasting in Vim mode
- Keep the Sessions tab responsive when queued commands open dialogs such as /login
- Ctrl+C reliably cancels newly queued prompts without running them or showing a submission failure.
- Show the welcome header and Getting started box when cancelling the session picker at startup.
- Prepare organization-required plugins once at startup, avoiding duplicate installations and repeated success or failure notices
- Tool permission prompts keep their title and selected answer visible in short terminals, with PgUp/PgDn to scroll command or file details
- MCP system prompt reviews display plain text without allowing terminal controls to restyle, link, or hide content
- /plugin clears the marketplace update badge and count when a re-check confirms no update is available
- Untrusted-folder warnings in prompt mode now identify skipped workspace MCP configuration in parent directories and the folder to trust to load it
- `copilot help environment` documents `COPILOT_MCP_TOOL_CACHE` again, the variable that turns off the MCP tool snapshot cache for every server
- Agent, code search and IDE tool rows in the timeline show model- and IDE-written text as plain text instead of passing its escape sequences and control characters to the terminal
- /model plan now refuses extra arguments instead of saving or clearing the plan model without them, and reads PLAN and --plan plan as the plan keyword
- Question rows in the timeline show the question text while awaiting an answer, after you decline, and when Autopilot answers.
- Count previously used AI credits toward the session limit when resuming a session
- Respect .gitattributes binary settings for untracked files in /diff and exclude their contents from added-line counts
- Show only relevant options in argument error usage lines instead of listing every CLI option
- Pasting into @ or # mentions and immediately pressing Enter, Tab, or Ctrl+Y no longer selects a file or issue from the previous results
- Keep the highlighted agent visible in /agent when the list is taller than the terminal
- Show URL-like names containing Markdown characters in /env without stray backslashes
- Keep your instructions visible in chat and session history when /pr fix conflicts or /pr fix all opens the merge-strategy picker
- MCP inspection commands warn when workspace MCP configuration is skipped because the folder is not trusted and explain how to trust it
- Show your organization's support link in prompt-mode warnings when device policy disables --yolo or --allow-all flags
- The session picker explains when --connect cannot find a remote session or task, or when the lookup fails
- Install plugins from repository paths containing @, including scoped package directories
- Keep the /diff search cursor visible in narrow terminals and show the match count when space allows
- Keep the highlighted choice visible when navigating long lists in Copilot questions and MCP forms.
- Opening the Sessions tab or sidebar while the CLI exits keeps the screen visible instead of blanking it
- Keep the ellipsis visible on truncated session names in the Sessions tab, even in narrow terminals
- Keep footer paths, branch names, and status text properly fitted when folder or branch names contain wide characters such as Chinese, Japanese, or Korean.
- /tasks includes sub-agent follow-up run time after resuming a session
- Running /exit or /quit twice quickly with the Sessions sidebar open exits the CLI instead of leaving a blank, unresponsive terminal
- Keep goal panel todo counts accurate when returning from full-screen views such as /help or /environments
- Keep the /settings record editor and typed keys inside the dialog on narrow terminals
- Hide the unavailable Update action in /plugin for disabled local-marketplace plugins whose folders cannot be found
- Show MCP server saves queued during an active turn as status messages instead of errors
- Keep highlighted conversation text readable when its color matches the selection, search match, or hovered row background
- Long plugin folder paths containing emoji display correctly when shortened in Enable and Disable dialogs
- Markdown tables in replies fit narrow terminals without splitting borders and rows across lines
- /env no longer lists instruction files disabled in /instructions as loaded
- Keep Autopilot objectives and subagent descriptions readable when their text contains terminal escape sequences
- Changing editorMode with /settings takes effect immediately after toggling /vim
- Show complete filenames in collapsed Read, Create, and Edit rows when they wrap in narrow terminals
- Keep /search match counts readable beside long queries and in narrow terminals
- /help tables stay correctly aligned when resizing the terminal with the Sessions sidebar open
- Keep highlighted permission prompt answers and typed replies readable on narrow terminals
- Keep the /model picker's details and keyboard hints displayed correctly after rescanning providers with no search matches
- Keep retry notices above the reply or final error when switching back to a session that retried in the background
- Issues and pull requests picked with # include their details when you send or queue a prompt while the agent is working
- Keep Vim undo and repeat commands scoped to the current draft after sending or queuing a prompt from INSERT mode
- Keep the prompt responsive after widening a narrow terminal when Left was pressed twice to open the Sessions sidebar
- Show the full server list and keyboard hints in /mcp auth after loading
- Keep the command description and exit status visible in collapsed failed Shell rows with long single-line output
- The built-in GitHub MCP server is no longer available when your organization's policy disables MCP servers
- Subagents now respect the session-wide AI credit limit set with --max-ai-credits
- /env displays configured names literally instead of interpreting them as Markdown blocks or emoji shortcodes
- `copilot mcp remove` and `/mcp delete` now say that a server passed with `--additional-mcp-config` comes from that option and cannot be removed, instead of calling it not found or a built-in server.
- /subagents keeps the cursor on the subagent you just configured after you press Esc in its settings menu, so Space no longer turns off a different subagent
- Screen-reader mode names the current /config section correctly on narrow terminals
- Pasting into /plugin, /skills, and /mcp search preserves text after the cursor, even when the paste ends with an incomplete escape sequence
- Prompt text displays fully and handles line breaks correctly when pasted after slash commands, typed, edited with Ctrl+G, or recalled from history.
- The model picker no longer runs past the top or bottom of the screen when its key hints wrap onto more lines, on narrow terminals and beside the docked Sessions sidebar
- Keep each retry's reasoning with its own answer after an interrupted response
- The session limit prompt shown before the final model call no longer rounds the used AI credits up to the limit, so it no longer says "Session limit almost reached" beside "used 300 of 300 AI credits"; it shows the same figures as the session limits line in the timeline, such as 299.6 of 300
- Keyboard navigation and word deletion in the prompt keep image attachments and pasted-text labels intact
- Rewinding to a message sent while the agent was working now restores the files the agent changed in reply to it
- Typing /compact again while a compaction is running no longer hides the running compaction's indicator, and Ctrl+C and Esc Esc still stop it
- A plugin in a local directory marketplace whose catalog path points at a file instead of a folder no longer stops every MCP server from starting; that plugin is skipped with a warning naming it and the path
- Team plugins install from marketplaces on a specific branch or tag, or in a repository subfolder
- Improve best-effort startup on macOS Ventura 13.5 or later without expanding official OS support
- Use each model's recommended context window by default, while preserving explicit context choices
- /chronicle cost-tips now includes Copilot App sessions, recommends cheaper models and reasoning settings based on your usage, and reports sooner when local usage is available

## 1.0.111 - 2026-11-13

- Add regular expression support to enterprise-managed Shell, Bash, and PowerShell permission rules
- Add --host-allow-session-creation to let remote clients create sessions on CLI hosts for one launch without changing saved settings
- Refresh /usage premium request usage so percentages stay current.
- Prevent duplicate MCP OAuth reconnects and keep servers in needs-auth after canceled authorization
- Markdown tables containing a wide symbol followed by the text variation selector, such as ⌛︎, render with correctly aligned rows
- The `footer.showCodeChanges` setting description now says it shows the lines added and removed by Copilot's file edits in this session, not pending changes
- The `/usage` activity graph now fits narrow terminals by showing fewer weeks, instead of wrapping every day row in two
- Shell output and custom status lines display correctly when terminal control sequences appear, without applying unintended text styles
- /rewind with Conversation + files no longer counts, lists or reports as restored a file that later turns had already put back or deleted again
- Interactive /plugin marketplace commands find repository-local marketplaces when the CLI starts in a subdirectory
- Keep selection labels readable and rows aligned in /environments when using --screen-reader
- /skills get without a skill name and the /mcp usage text name the get and remove verbs instead of the retired info and delete
- /diff shows a clear notice for binary files instead of garbled text or an empty pane
- The `/usage` activity graph hides its legend in narrow panes to prevent it from wrapping onto extra lines
- The $ shell shortcut reports launch failures once with a clear reason, including when Ctrl+G opens the editor at the same time.
- /mcp search installs registry servers with URL variables using the values you enter
- Custom status lines render terminal colors and formatting correctly, without stray characters after color resets.
- Hook approval dialogs show control characters in tool names and arguments as visible text instead of hiding or restyling them
- /session delete-all, /session prune, and /session delete preserve sessions running in the background in the same window
- Text that fits on one row stays on one row after resizing the terminal
- In `/workflows`, a run's Agents list no longer runs off the bottom of a short terminal: the selected agent stays on screen, and a long phase title stays on one row
- copilot plugin enable, disable, update and uninstall now fail and name config.json when it cannot be parsed, instead of reporting success without a change or that the plugin is not installed
- `--no-color` preserves text styling while disabling colors, even when `FORCE_COLOR` is set
- Pasted image paths attach correctly when you press Enter immediately after pasting in terminals that mark pasted input
- Keep the selected /share action visible when navigation keys cannot move the selection in short terminals
- MCP forms show validation errors immediately for answers edited in an external editor with Ctrl+G
- Running `copilot --continue` with no previous session shows the welcome header and Getting started box.
- Keep the Sessions tab responsive when dialogs open during navigation, and show pending dialogs where they can be answered
- Keep the highlighted confirmation option visible in the Sessions tab and /environments on short terminals
- Keep the /theme picker's title and border on screen in narrow terminals and beside the docked Sessions sidebar, dropping the preview instead
- The /share screen keeps the selected action visible in narrow terminals
- /ask and /btw show answers correctly beside the Sessions sidebar in narrow terminals
- Keep the /tasks title and borders visible when the task list is longer than the terminal can display
- `copilot -p "/compact" --silent` no longer prints the compaction result line to stdout, so `--silent` output stays limited to the agent's response
- Keep the prompt, tab bar, and status line visible when typing a multi-line draft during the startup animation on short terminals
- /diff shows staged renames under their new names, including edits made while renaming
- With experimental dynamic workflows, a workflow's own agent can no longer start or resume workflow runs, so a workflow can no longer start copies of itself without limit when all tools are allowed.
- With the high-contrast theme on a 16 or 256-colour terminal, the Sessions tab shows the status icon of the selected row instead of drawing it blue on blue
- Follow-ups typed while the agent is working now run in the order they were typed; one that reached the session between two turns is no longer overtaken by follow-ups typed after it.
- The /usage activity graph counts only the prompts you typed, not sub-agent or autopilot prompts, and its message total matches the days the graph draws
- Pasted escape sequences no longer change text colours or hide text in search fields
- copilot -p with --trust-folder, run from a subdirectory of a repository, now warns that the hooks at the repository root were not loaded and says how to load them
- Custom status lines display non-ASCII characters correctly even when commands write them in pieces
- Copying inline code from wrapped rows after resizing the terminal no longer includes extra non-breaking spaces.
- Queued slash commands now show an error when they fail instead of disappearing silently
- Prompts sent as a turn finishes now run without waiting for background agents to complete
- Dragging the sessions divider or scrollbar now ends cleanly when the left mouse button is no longer held.
- Allow your own scratch files under /tmp on macOS without path permission prompts unless --disallow-temp-dir is set
- Re-attaching an image or document after switching models or compacting a session sends its content to the model
- Show an error when /update cannot download a release instead of leaving the download progress message indefinitely
- Sessions started with /new or from the Sessions tab can be controlled from GitHub when remote sessions are enabled
- Expand ${COPILOT_PLUGIN_ROOT} in plugin hook working directories and environment values
- Push-to-talk preserves dictated text when held Space key repeats pause and resume
- OAuth sign-in for remote MCP servers works through proxies that require Kerberos (Negotiate) authentication
- Show permission prompts, questions, and confirmations directly in the sub-agent view so you can respond without leaving it
- Keep text after terminal control sequences visible in labels and output, and hide embedded image data
- Search in /skills, /mcp, and /plugin matches visible text instead of words hidden inside terminal escape sequences
- Clear the previous profile's routed model from the footer and custom status line when switching Copilot Fusion profiles
- Prevent @ file mentions and /sandbox path completion from selecting outdated suggestions when typing quickly
- The /sandbox Credentials tab counts masked environment variables separately from unmasked suggestions
- /resume keeps session rows aligned and columns visible with --screen-reader, and announces unread status once
- Show all rows of wrapped Japanese, Chinese, and Korean text without clipping the last row or leaving extra blank rows
- Resizing the terminal during a text-selection drag preserves the clipboard instead of copying empty lines or unhighlighted text
- Keep the @ file picker up to date when ignore files change above the working directory
- Autopilot confirmation hides Assisted Permissions when disabled by administrator policy and explains why they are unavailable.
- Keep /config view tabs and the selected view readable in screen-reader mode on narrow terminals
- Exiting the CLI on macOS and Linux now stops attached background shells even when they ignore termination signals.
- Sandboxed MCP startup errors identify refused filesystem operations even when the server prints a stack trace
- /mcp token counts exclude tools deferred by client-side tool search
- Preserve freshly pasted text when stashing or opening the external editor, and prevent Ctrl+D from exiting while a paste is pending
- Prevent the # issue and pull request picker from selecting outdated results when typing quickly
- /plugin Details shows repository-local plugins without a User scope label and keeps versions separate from descriptions
- Workspace MCP servers resolve relative working directories from their config's directory level, including after /cd or when launching from a subdirectory
- /mcp delete removes a server without restarting other connected MCP servers
- Keep Sessions sidebar and shell shortcut hints readable in narrow terminals by hiding hints that do not fit
- Queued Copilot Fusion routing-profile changes show an acknowledgement when the current turn ends, before the next prompt.
- Keep /diff responsive with large untracked files and show untracked symlinks by their target paths instead of their contents
- HTML exports and rich-text copies preserve generic types and placeholders written in angle brackets, such as Vec<String> and <file>
- Allow image generation when settings.json is empty or contains only whitespace
- Keep the current location highlighted and announced to screen readers in narrow /config views while the area list has focus.
- Installing MCP servers from the registry with optional fields left blank now preserves server defaults instead of saving placeholder text
- Show agent IDs in /subagents when custom agents share a name, so you can tell which agent you configure
- Keep /ask and /btw question headers in plain text when pasting colored terminal output or control characters
- Keep the terminal's own colors in editors opened with Ctrl+G and shells opened with $ when the CLI's theme changes
- MCP registry installs preserve npm launch arguments when the server already includes an install confirmation flag
- Keep text typed immediately after a paste separate, so pasted image paths attach correctly and text after long pastes remains editable
- Keep /config view tabs intact and the selected area visible on narrow terminals
- Editor shortcuts stay inactive while the CLI exits, keeping the terminal ready for the shell
- Show MCP servers that return an empty authentication challenge in the /mcp auth picker
- Pasting text into Ctrl+R history search ignores escape sequences so matches, colors, and cursor placement stay correct
- Pasting colored text into /plugin, /skills, and /mcp search matches the visible text and preserves dashboard colors
- Emoji stay readable under the cursor in /model search, and long /diff search queries scroll on one line
- Long search queries in the Sessions tab and /resume wrap correctly and keep the cursor aligned with typed text.
- /diff lists copied files correctly when Git copy detection is enabled and preserves files whose names end in spaces
- Keep Copilot model access when account lookups are rate-limited
- Keep the exit status of a collapsed failed shell row whole in narrow terminals, and show as much of the command description as fits beside it
- Deleting a session through the SDK while one of its client tools is running now cancels that tool's handler, instead of leaving it running after the session is gone.
- A GITHUB_ASKPASS helper that never answers no longer stalls startup for over five minutes; sign-in now fails after one helper timeout
- After `/code` hands a session off to VS Code, resuming that session in the same window and switching back no longer brings back the notice that it is open in VS Code Chat
- Keep Windows drive letters with their paths when wrapping command previews in approval dialogs
- A config.json that cannot be read, such as one with an extra closing brace or one cut short by an interrupted write, is no longer replaced at startup by a file holding only firstLaunchAt; its trusted folders, plugins, marketplaces and other saved state stay in the file
- MCP enable/disable and plugin commands work when settings.json is empty
- A remote MCP server that refuses or closes the first connection at session start, for example while it is still starting, is retried as planned instead of staying failed for the rest of the session
- With sidebar.hoverFocus off and sidebar.showCloseButton on, moving the mouse over a Sessions sidebar card no longer moves the selection onto it
- Copying an answer with the mouse keeps the blank lines inside blockquotes
- The "Compacting conversation history" counter keeps counting from when the compaction started after the queue manager is opened and closed, instead of restarting at 0
- A plugin whose plugin.json location holds a named pipe or a link to a device such as /dev/zero no longer hangs or exhausts memory when skills, prompts or plugin lists load it; the file is skipped like an unreadable manifest
- Shell tool results no longer keep terminal escape sequences or hyperlink targets when a sequence is split across two reads of the command's output, as happens with coloured output larger than one read
- After /compact, the runtime no longer keeps a CPU core busy until the next event, and the session's live event stream no longer skips events that arrive after a compaction removed earlier ones
- A permission_prompt notification hook no longer runs for a request that Assisted Permissions approves without asking
- Adding or changing a repository's GitHub remote while the CLI is running is now picked up straight away, so `/pr` no longer keeps saying the repository is not connected to GitHub until the CLI restarts.
- When an extension fails to load, its log now shows the full error report, including the file and line of a syntax error, the stack trace and any cause, instead of a single line.
- The Sessions sidebar row of the session you are in shows it working for the whole of a running turn, and screen readers hear "status working" instead of "status done"
- With Auto selected, the footer's context percentage and the status line's displayed_context_limit now use the window of the model Auto routed to, matching /context, instead of a fixed 200,000 tokens
- The standalone CLI now re-extracts its cached package when cli-native.node has gone missing from it, instead of failing on every start with Native addon "cli-native" not found
- A workflow run that a session filesystem SQLite provider committed but reported as postCommitAmbiguous now starts, instead of failing and leaving a pending run that cannot be cancelled or resumed
- An extension prompt asking for many sensitive environment variables on a short terminal now keeps the first listed name and the count of the rest on screen instead of scrolling every name out of view
- The CLI's selection copies inline code and color swatches without decorative padding when their background color is shown
- Context from multiple userPromptSubmitted hooks now reaches the model instead of only the last hook's context
- Show organization support links in policy guidance and managed settings notices
- Indexed search becomes available sooner after restarting, and its enabled notice appears only when the index can serve searches.

## 1.0.110 - 2026-11-12

- Experimental: answer git, ssh, and sudo password prompts from agent commands in a masked dialog (enable with /experimental on)
- Avoid unnecessary error popups during Microsoft Entra sign-in when an organization account is available
- Screen readers identify the current session and announce when sessions need attention or are idle in the Sessions list
- /usage model rows wrap at the terminal width instead of breaking at 100 columns
- The / command picker no longer lists, preselects or runs a skill for a word that the skill's description hides inside a terminal escape sequence; only words the description shows match
- Preserve keys typed just as the Ctrl+X shortcut window closes
- Keep session rows and the selection cursor visible in the Sessions tab in narrow or short terminals
- Preserve existing MCP configuration when /mcp add or /mcp edit encounters an invalid configuration file, and show a save error
- Hide empty Thought rows when reasoning contains only invisible characters
- Label partial responses and reasoning from interrupted or failed attempts as incomplete while preserving their text
- Starting `copilot` from a directory that has since been deleted now says the directory no longer exists and how to recover, instead of crashing with a Node stack trace, and `-C <directory>` now works from there.
- The workflow run tool no longer tells the model that a user reviews every run's limits when all tool permissions are pre-approved.
- /compact respects the session AI credit limit, preventing additional charges once the limit is reached
- Vim normal mode keeps j/k at line ends after $ or End and preserves the cursor column when using Up/Down across shorter lines
- Plugin listings show enabled local marketplace plugins with missing directories as enabled but not loaded, with an explanation
- /init suppress immediately hides the Getting started /init tip and keeps it hidden when returning to the folder.
- Copying wrapped prompt text preserves typed line breaks without adding newlines at visual wraps
- /worktree HEAD and /move HEAD create a worktree using the normalized branch name "head" instead of failing.
- /session prune and its dry run skip sessions open in other processes and report how many were skipped
- The /statusline preview keeps footer segments readable on narrow terminals
- Ctrl+S in the /mcp add and edit forms saves once, with a single success message and server reload.
- Ctrl+Y and /share research show their usual no-report messages instead of raw filesystem errors when the research folder cannot be read.
- /lsp list and /lsp reload report syntax errors in your LSP configuration instead of a misleading missing-key error.
- Unnamed sessions show their short ID in the Sessions tab and /resume list, keeping the same label after resuming
- Assistant replies no longer indent or wrap the row after an inline code span that ends exactly at the right edge
- With the Sessions sidebar docked, `/lsp logs`, the `/every` schedule manager, `/workflows` and the `/mcp add` form fit the pane beside it instead of being cut off at its edge
- Mouse selections in scrolled-up conversations copy only highlighted text when released over the prompt or status line
- Searches in /agent and the Sessions tab match visible text rather than hidden escape sequences.
- Ctrl+R history search highlights, scrolls to, and places the cursor on matches with decomposed accents.
- Installing, uninstalling, enabling or disabling a plugin, or adding or removing a marketplace, no longer erases your other plugin and marketplace settings when settings.json has an invalid value; the command now reports the error and leaves the file unchanged
- Slash commands that fail at an idle prompt now show an error with the command name and reason
- The slash-command picker underlines matching characters correctly in descriptions containing a capital dotted I.
- /cwd, /cd, and /add-dir use the path you type when you press Enter before directory suggestions update
- Pressing Enter twice on a permission prompt approves the request without showing a false retry warning
- Prompt text wraps without splitting words that fit on a line, wrapping early, or adding stray leading spaces and blank lines
- Keep accented and CJK characters intact when typing after keyboard shortcuts or pasting over slow terminal connections
- Read JSON-valued settings, such as hook definitions, with `copilot config <key>` and `/settings show <key>`.
- Ctrl+C stops a ! shell command even when pressed immediately after submitting it
- Memory changes in /settings take effect without restarting the CLI
- Preserve exact numbers, duplicate keys, and key order when displaying JSON tool results in previews and expanded views
- Warn when repository settings override the reasoning effort for new sessions after saving a default with /model --global or /model --repo
- /context shows loaded custom instructions as a separate token count instead of including them in System Prompt
- Make /restart work when the CLI is launched with an attached directory argument such as -Csub or -C=sub
- Show a single status entry when /compact is cancelled or has nothing to compact, without treating nothing to compact as an error
- Keep /config and /settings readable beside the docked Sessions sidebar by fitting the layout to the available pane width
- Show a warning when --yolo or --allow-all flags are ignored because bypass permissions mode is disabled, including in non-interactive runs
- Shell completion works after --effort, --no-remote-export, and bare --sync-session flags; regenerate your completion script to apply
- Report missing MCP servers as not found in `copilot mcp remove` and `/mcp delete` instead of suggesting a disable command that cannot find them
- Show the MCP reload notice only once when /new worktree, /fork worktree, or /resume opens a session in another directory
- Correct highlighting and emoji display in directory and agent pickers for names containing a capital dotted I.
- /skills reload reports the same skill count as /skills list.
- Allow `copilot mcp enable` for most servers even when mcp-config.json is invalid
- Dialogs and tables fit beside the Sessions sidebar without clipped text or columns, and /sandbox fits narrow terminals.
- Show custom agents marked user-invocable: false in /subagents so you can configure their models and turn them on or off
- Show which plugin rules are off by default in `copilot instruction list`
- Show names and file paths containing Markdown characters exactly as configured in /env
- Keep text selections visible without adding color when NO_COLOR is set
- Keep attachments and pasted text intact when clicking inside their labels in the prompt and typing
- A postToolUse hook that rewrites a shell command's output, for example to redact a secret, again changes what the Shell row and copilot -p print, not only what the model receives
- Apply URL rules saved in /settings to the active session without requiring a restart
- Keep /model details visible when the Sessions sidebar is docked
- Show changed files with non-UTF-8 filenames in /diff, including their patches
- Preserve blank lines when copying text from the prompt with the mouse
- Mouse scrolling and clicks in /settings and /config work correctly with the Sessions sidebar docked
- Keep typed text visible and the cursor aligned after completing folder or agent names containing control characters
- Show cancellation only once when interrupting a turn with Esc Esc while a /model switch is queued
- Removing a problem in /settings keeps the selection on the first remaining row instead of jumping to an unrelated one
- Keep tool results and assistant replies readable and aligned when they contain Unicode line or paragraph separators
- Make Enter, Up and Down respond immediately after editing a short /search query, and start new queries at the bottom match
- Remote MCP tools load and respond without timing out when server replies contain a truncated emoji
- Keep group headings visible when scrolling back to the first item in /settings lists
- /ask and /btw wait for sign-in to finish at startup and prompt signed-out users to run /login
- Scrolling or clicking the Sessions sidebar leaves Configuration search results unchanged.
- Preserve plugin enablement settings at startup when settings.json uses alternate key spellings and contains an invalid value
- Avoid a five-second delay on /exit and /cd when stopping a session-owned indexed search server
- Honor NO_COLOR for file-type badges and disable scrollbar thumb colors under NO_COLOR or TERM=dumb
- Keep shell output aligned and free of display artifacts when commands print Unicode line or paragraph separators
- Allow copilot mcp add and remove when mcp-config.json is a symlink to a file that does not exist yet
- Assistant replies with no visible content no longer display an empty bullet in the conversation.
- Keep plugins installed from remote marketplaces when a repository defines a local marketplace with the same name
- Keep emoji intact and wide session titles within the column limit in `/ahp sessions`
- Keep remaining MCP servers' tool token counts accurate in /mcp after disabling a server with tool search enabled
- Show refresh completion in the Installed view of /mcp, /skills, and /plugin instead of leaving the refreshing status on screen
- Canceling "Session limit reached" clears waiting messages instead of sending them and reopening the dialog for each one
- /mcp shows the correct repository or plugin origin for servers provided by custom agents
- Exiting shell mode with Ctrl+C clears the exit hint so the next press warns before quitting
- Keep the focused field and its options visible in MCP configuration forms when the terminal is resized
- Keep the Sessions sidebar help's status legend fully visible in narrower panes
- Several CLIs started at once after the user lookup expired no longer look the user up twice and wait for the second lookup before starting
- Once a session limit has blocked a prompt, every later prompt it blocks also reports the limit, instead of ending with no reply; in non-interactive sessions each blocked prompt fails with the session limit error
- Prevent /mcp add and /mcp edit from overwriting an existing MCP server when its name is already in use
- `copilot -p` now warns on stderr and in JSON output when it cannot start MCP servers, for example because the user's `mcp-config.json` cannot be parsed, instead of continuing without them silently
- A local model added and selected from /model mid-session no longer shows Copilot plan quota and AI Credits in the footer, /usage or the exit summary
- copilot plugin marketplace list, browse and update run from a subdirectory of a repository find the repository's relative directory marketplace under the repository root instead of under the current directory
- Preserve existing invalid MCP server configurations when installing a server with the same name
- On macOS 13 and earlier, the CLI now says it requires macOS 14 or later instead of exiting with a native addon loading error
- /remote on and /remote share now say that your organization has disabled remote control, instead of sending you to /environments to enable incoming connections, which that policy also blocks
- The exit summary shows AI Credits again when a providers.json is configured but a GitHub-hosted model is selected, matching /usage and the footer
- Honor the Assisted Permissions startup default when user settings contain an administrator-only restriction that does not apply
- An MCP sign-in that is waiting in the browser now stops when the server is blocked by the account's third-party MCP policy, instead of finishing the sign-in and saving tokens for a server that can no longer be used
- Search rows for grep and glob no longer count a postToolUse hook's additionalContext as results, so a search that matched nothing no longer reads 4 files found
- The `/settings` dialog and `/config` no longer show `streamerMode` to accounts that cannot use `/streamer-mode`; an account whose settings already have it on still sees the row, so it can turn it off
- Indexed search keeps reconnecting after occasional connection losses in long sessions instead of switching to ripgrep for the rest of the session
- Accepting or rejecting an IDE diff works even when another MCP server changes status
- A session reopened with `copilot --resume` is marked in use as soon as it opens, so `copilot -p --resume` and a second window no longer write into it while it sits idle
- Custom status lines preserve the first row's indentation so all rows align consistently
- Show control characters visibly in /settings list items instead of applying terminal styling or hyperlinks
- Markdown tables containing the wavy dash and similar wide symbols render with correctly aligned rows
- Show the sign-in prompt after /logout removes the last saved account with invalid credentials, without requiring a restart
- Wrapped text uses the full width of each row without inserting extra blank lines inside paragraphs
- `copilot mcp add` preserves existing invalid server entries and asks you to remove them before reusing their names
- Preserve plugin preferences and settings files at startup when settings.json contains invalid values or cannot be parsed
- Shell and Search results show accurate line and file counts and omit model-only cost guidance when an AI-credit limit is set
- Vim mode's j/k motions use the current cursor column after gg, ge, operators, or redo
- Display custom agent names and models as plain text in /subagents, keeping table columns aligned and preventing embedded terminal formatting or links
- A local MCP server whose reply contains a lone UTF-16 surrogate escape (such as a tool description cut inside an emoji) no longer fails after 60 seconds or hangs a tool call for 3 minutes; the reply is read with a replacement character
- Plugin toggles now honor repository-controlled live plugin settings and consistently use the same marketplace source across listing and activation.
- Show failed and cancelled compaction outcomes in the timeline, and explain memory-pressure compactions with restart and resume guidance.
- `/diff` on a feature branch now lists committed files whose names have accented or other non-ASCII characters, a double quote, a backslash or a tab, instead of leaving them out of the file list.
- copilot help network now quotes the certificate error Copilot reports for an untrusted proxy CA on Linux ("certificate verify failed", "unable to get local issuer certificate"), not a message it no longer produces
- `copilot help permissions` no longer gives `shell(gh pr create)` as a rule example, which never matches; it now uses `shell(gh pr)` and explains that only the first subcommand is part of a command's name.
- `/mcp reload` no longer says the servers were restarted when the MCP configuration could not be loaded
- MCP tool results that also carry a top-level key such as `skills`, `skill`, `tools` or `messages` now reach the model instead of failing the tool call
- /every and /after keep the line breaks and indentation of a multi-line prompt when a natural-language time is parsed from it, instead of merging lines and collapsing repeated spaces.
- "Thought for" durations update when each reasoning part ends and no longer include time spent streaming the answer
- Show forked sessions by name in the exit summary so their resume commands are easier to identify
- /share file and /share html reject directory paths instead of creating hidden or misplaced export files
- Allow copilot config to read and update settings.json files containing only comments
- Shortened paths preserve folder names containing backslashes on Linux and macOS
- copilot -p honors trusted repositories' includeCoAuthoredBy setting for commit trailers
- Startup auto-install now waits for managed settings before reporting missing plugin marketplaces
- Interactive prompts appear correctly after extensions switch a session out of autopilot.
- /move preserves edits to files marked assume-unchanged and reports submodule changes left in the original working tree
- Changing a setting in /statusline preserves other footer settings updated by another session while the picker is open
- Avoid unnecessary path access prompts for in-repository reads after shell commands that change directories
- Keep permanently approved URLs approved after /new or /clear without restarting the CLI
- JSON prompt mode emits a final result record when authentication fails or the prompt is blank
- Reject prompt options combined with subcommands instead of silently dropping the prompt and running the subcommand
- Pressing Enter after completing an empty directory path runs /add-dir or /cd reliably on Windows
- Use the exact directory name typed in /cd, /cwd, and /add-dir instead of a similarly named sibling directory
- Show control characters visibly in folder trust dialogs so folder names display without hidden formatting or extra lines
- Show when files or directories are too large to read or list instead of reporting misleading counts in collapsed tool results
- Warn when repository settings override a saved default model for new sessions, naming the model and settings file that still apply
- Treat empty or fully commented repository settings files as empty settings without startup warnings or parsing errors
- Keep the command description and exit status visible in collapsed failed shell rows with multi-line output
- Show pasted terminal text plainly in Ctrl+R search and session confirmations so escape sequences cannot recolor or hide text
- Sandbox settings show their effective defaults and toggle default-on options off on the first press
- Show settings-file errors without duplicate, misleading policy-update warnings when settings.json is invalid
- Hook changes saved from /settings apply to the next prompt without restarting the CLI
- IDE auto-connect follows your current folder after /cd, keeping editor selections and diffs in the correct IDE
- Expanded Shell output preserves text before and after diffs and shows file names for diff-only output
- Keep `copilot lsp list` output free of warnings when plugin language servers load successfully
- Deleting the active voice model now shows that voice mode is off and how to choose another model.
- Show the output size instead of an incorrect match count when search results are too large to list
- MCP server and skill enable/disable commands correctly report success for names supplied through --additional-mcp-config or --plugin-dir
- Keep dialog borders and padding aligned when a line ends with an invisible zero-width character
- List items in plan and task summaries stay on one line when they contain literal asterisks or sentences ending in numbers
- Show the enabled state enforced by your organization's managed settings for built-in plugins in `copilot plugin list` and `--json` output
- Apply changes to Disable bypass permissions mode in /settings immediately, without restarting the CLI
- /cd, /cwd, and /add-dir select the exact directory name you type when siblings differ only by case or accents
- Hide custom agents with built-in names from /subagents so their controls cannot change built-in agent settings
- Preserve first-line indentation in shell command output so expanded Shell rows correctly show spacing-sensitive results such as git status --short
- Shell commands terminated by a signal report the correct exit status, such as 137 for SIGKILL or 139 for a segmentation fault
- Show a confirmation when a model switch queued while the agent is working takes effect
- Show the output size instead of an incorrect line count in Shell summaries when command output is too large to display
- Footer context usage shows the same pre-request percentage as /context.
- Plan quota and Copilot usage stay visible in the status line, /usage and the exit summary while a GitHub-hosted model is selected, even when providers.json configures a custom provider; they are hidden only while a model from that provider is selected
- Prompt history is no longer hidden, and then erased by the next prompt, when the file that stores session mentions for past prompts is damaged or was written by a newer version
- The ctrl+y footer hint no longer misses a plan written right after the session starts, and it keeps updating when the plan file cannot be watched
- Hook events and other JSON settings can be saved from their editor in /settings; unset hook events now open as an empty list
- Resuming a session by name with --resume no longer sends the session name in telemetry; only a session ID is reported
- Exiting no longer writes dozens of errors to the process log about cleaning up a session that has already shut down
- /sandbox no longer replaces your saved sandbox settings with defaults when settings.json has an invalid value; it shows the load error instead, and a sandbox path saved from a permission prompt is refused rather than overwriting the sandbox block
- A prompt submitted while Compact and switch is compacting shows as queued again, instead of disappearing until the compaction finishes
- Disabling an MCP server updates its token count in /mcp without waiting for another model response
- On Linux, language servers that watch files are no longer told that files still on disk were deleted after two files or directories are swapped through a temporary name
- copilot -p in a trusted folder no longer sometimes runs without the repository's hooks when plugins finish loading at the same time
- `copilot mcp remove` and `/mcp remove` now delete an `mcp-config.json` entry that is skipped as invalid instead of reporting that the server was not found
- Resuming a session by ID or name with `/resume` now keeps the session you leave open in the background, so it still runs its sessionEnd hooks, records its shutdown and is listed when you exit
- `copilot -p` and other CLI runs that exit within a minute now apply process-log retention, so old logs are removed after 7 days and beyond the newest 50 instead of piling up one per run
- `copilot plugin marketplace add ./name`, `../name` and `~/name` now add the local marketplace directory instead of trying to clone a GitHub repository
- A shell command killed because the sandbox settings changed while it ran is now reported as failed instead of as a successful command with no output
- The warning for an unsupported --reasoning-effort value is no longer lost when the session's model changes while the CLI is starting
- `copilot help ''` prints the general help and exits successfully, just like `copilot help`.
- A `/compact` with nothing to compact no longer leaves a stale "Compacting conversation history..." row in the timeline
- An mcp-config.json that cannot be read or is not a JSON object now fails with an error that names the file and the actual problem, and a syntax error in a file with comments or trailing commas points at the real mistake instead of the first comment or comma
- Selecting an unavailable account in /user switch shows recovery guidance and a retry action
- Click anywhere in expanded reasoning to collapse it without scrolling back to the header
- Offer a session AI-credit limit top-up at 90% usage, before the agent loses access to tools
- Remove legacy remote steering; cloud sessions and remote connections now require an AHP environment

## 1.0.109 - 2026-11-10

- Add IPv4/IPv6 CIDR support for sandbox host allow and deny rules in settings.
- Add support for Claude Fable 5.2 in the model picker under New models
- copilot help input now says that Backspace at the start of shell input leaves shell mode and keeps the typed text, not only on an empty prompt
- /subagents keeps its Overridden and Status columns readable on narrow terminals and aligns agent names with wide characters
- Removing a built-in MCP server with `copilot mcp remove` or `/mcp delete` explains how to disable it instead
- Selecting a directory next to your home directory in `/cd ~` or `/add-dir ~` uses the correct full path
- Trusted-folder and worktree confirmations keep Windows path separators
- Hide empty assistant reply bullets when a response contains only whitespace
- Choosing "don't ask again" for parallel file operations approves all covered requests without prompting again
- Make /terminal-setup configure Shift+Enter in the correct location for VS Code, Cursor, and Windsurf on Linux when XDG_CONFIG_HOME is set
- The footer's AI credits now update as soon as `/compact` finishes instead of after the next turn
- Prompt mode with --output-format json emits a final result record with an exit status even when a run fails early
- Rate-limit errors now name the same mode as the switch dialog (Copilot Fusion mode or auto mode) instead of "auto model"
- In a multi-line prompt, Up and Down now start from the cursor after Left, Right, Backspace, Delete or a similar key that had nothing to act on at the start or end of the text, instead of jumping to the column of the previous Up/Down run
- Number keys keep working in shell and URL approval dialogs after pressing the number of the "No, and tell Copilot" option and moving back up
- `/cd .` and `/add-dir .` now keep the current directory in a git repository instead of selecting `.git`; the directory picker lists `./` first and still offers hidden directories below it
- In ACP mode, a preToolUse hook that answers ask now asks the ACP client to allow or deny the tool call instead of denying it as host policy
- /voice immediately reports an overly long socket path and how to fix it, instead of waiting before showing a generic error.
- File move permission prompts show both source and destination paths, and pure renames no longer show an empty diff.
- Session history keeps every turn when a second window works on a session another window still has open
- The `beepOnSchedule` setting description now says it controls the beep when a scheduled `/every` or `/after` turn finishes, and only while `beep` is on, instead of a beep when the prompt fires
- The `companyAnnouncements` setting description now says one message, picked at random, appears in the timeline as a Company announcement notice, not in the startup banner
- `copilot help config` no longer says turning off `compactPaste` shows every paste in full; pastes over 20 KB are still saved to a workspace file
- `copilot help config` now names the home screen tabs as they appear, Current and Sessions, instead of Session and Agents
- The `ctrl+h` entry in the keyboard shortcut help now says it deletes the previous word in local Windows terminals, where the terminal sends the same key for `ctrl+h` and `ctrl+backspace`
- The `footer.showModelEffort` setting description now says it toggles only the reasoning effort label next to the model name, which always shows, and that the effort shows briefly after it changes when the setting is unset
- `copilot help config` no longer names staff-only and internal settings, such as `taskbarPresence`, `showTipsOnStartup` and `streamerMode`
- The `ide.openDiffOnEdit` setting description now says the IDE diff opens for a file edit waiting for your approval, and that accepting or rejecting it answers that prompt, instead of a diff on every edit
- Text typed after /init now reaches the model as extra guidance for the generated instructions file and appears in the timeline, instead of being silently dropped.
- The `/init` usage hint now shows `[suppress|<instructions>]`, since text after `/init` guides what it writes, instead of listing only `suppress`
- The `inlineImages` setting description no longer says images render with Sixel graphics by default; Sixel is used only with experimental features on
- MCP tool results that return text as a base64 `blob` resource with a text MIME type, such as `text/plain` or `application/json`, now reach the model instead of arriving as an empty result
- `copilot help providers-env` and `copilot help environment` no longer say `COPILOT_PROVIDER_BEARER_TOKEN` always takes precedence over `COPILOT_PROVIDER_API_KEY`: it does for openai and azure, but anthropic sends both
- `copilot help providers-env` and `copilot help environment` now say `COPILOT_PROVIDER_MODEL_ID` and `COPILOT_PROVIDER_WIRE_MODEL` default to the `--model` value before `COPILOT_MODEL`, and that the wire model falls back to `COPILOT_PROVIDER_MODEL_ID`
- `copilot help providers-env` and `copilot help environment` now say `COPILOT_PROVIDER_TRANSPORT=websockets` works only with provider type openai and the responses wire API, instead of implying it works for azure and anthropic too
- `copilot help providers-env` no longer says COPILOT_PROVIDER_API_KEY_COMMAND output is always sent: it says the command does not run when COPILOT_PROVIDER_BEARER_TOKEN is set, and that a custom credential header's precedence depends on the provider type
- `copilot help providers-env` and `copilot help environment` now say that `COPILOT_PROVIDER_*` variables take precedence over a saved `providers.json`, unless `COPILOT_PROVIDERS_CONFIG` names the file
- `copilot help providers-local` now says Copilot looks for Ollama only on this machine, and that an `OLLAMA_HOST` on another machine is ignored
- Running /research again on the same topic, or on a topic that starts with the same words, now saves a new report instead of trying to write over the earlier one.
- The `sandbox.auth.git` setting description now says sandboxed git gets a masked credential that the sandbox proxy swaps for the real one only at that HTTPS origin, and that hosts other than GitHub use your own git credential helper, instead of saying the GitHub token is injected
- The `sandbox.userPolicy.network.proxy.url` setting description now says sandboxed traffic always reaches the configured proxy through the built-in local proxy, which keeps proxy credentials away from sandboxed commands, instead of saying traffic without host rules uses the proxy directly
- Sessions closed or disposed outside the sessions API no longer stay in memory in the CLI's embedded SDK server
- A collapsed grep or glob row now counts only the files or lines a search found, not the summary lines of a large result or an appended warning, which made an empty search read "3 files found".
- The search subagent's semantic_search tool now tells the model it returns up to 5 excerpts from GitHub's code index for the repository, instead of claiming to search the local workspace and return its full contents when small.
- The `/settings` value column, the footer's model name and the startup warning for an invalid `allowedUrls` or `deniedUrls` entry no longer pass control characters from settings.json to the terminal.
- The `subagents.maxConcurrency` and `subagents.maxDepth` setting descriptions now say the settings are ignored on Copilot plans without usage-based billing, instead of saying they apply only to usage-based billing users
- `copilot update --help` no longer calls stable the default update channel: with no channel argument and no `autoUpdatesChannel` setting, a prerelease build stays on prerelease
- A mistyped server in your own mcp-config.json is now reported at startup and in mcp list, and an mcp-config.json that cannot be used names the file and the real problem.
- On Windows, memory the runtime frees after a turn, a session resume or a closed session is now returned to the system instead of staying committed to the process
- copilot workflow run now explains that dynamic workflows need experimental features (or a non-disabled extension mode) and exits with status 2, instead of failing with an internal error
- Cancelled, denied, or failed memory votes now show "Memory update failed" in the timeline
- Unquoted prompts get accurate quoting guidance without suggestions that turn CLI options into prompt text.
- Keep selected skill problems visible while navigating long /skills problem lists
- Show parser errors for mistyped --prompt/--interactive options, and shell-neutral guidance instead of an unsafe -i suggestion for prompts with shell-sensitive characters
- Repository settings warnings point to the actual syntax error in files with comments or trailing commas
- Preserve file names, globs, and links in expanded JSON tool results instead of interpreting them as Markdown
- Display search patterns and tool errors in the concise transcript without letting escape sequences alter terminal colors or formatting.
- Preserve settings saved by other sessions when changing nested settings in /settings or /config
- Pressing Esc after reopening /help over another full-screen view returns to the prompt without leaving the CLI blank and unresponsive
- MCP dashboard now keeps runtime-only servers read-only on local sessions
- Warn when a collected debug bundle has missing or empty process logs
- /rubber-duck is offered on the default model from the start of a session, on Auto once a model has been picked, and after switching to an eligible model with /model
- Backspace at the start of shell input exits shell mode and keeps the typed text, so a prompt that enters shell mode while editing is no longer stuck there
- Clear the compaction indicator when background summarization finishes, even while a tool is still running
- Show an error when a selected or saved model is unavailable instead of silently switching to another model
- Sandbox denied paths on Linux now block access to developer-tool configuration files inside those paths.
- Use custom agents added to .github/agents/ during a session without reloading
- Start sessions faster with --session-id when you have a large local session history
- Preserve settings changes when another CLI session saves a different setting at the same time
- Prevent duplicate shell commands from staying pending when parallel sub-agents request approval, including after resuming a session
- IDE discovery and auto-connect work when the CLI cannot signal the IDE process, including across sandbox boundaries
- Connect to MCP servers that omit optional discovery cache hints, making their tools available to Copilot
- MCP servers can use stored secrets in the default profile without requiring --config-dir
- Resume sessions saved by earlier CLI versions with unreadable code-change line counts
- Ensure post-checkout hooks run Git commands against the intended repository when using --worktree
- Ctrl+C dismisses dialogs or exits reverse search without cancelling an ongoing /compact
- Resume sessions by name with --resume or /resume even when names contain special characters
- Repository scans skip nested filesystems, avoiding stalled-mount exit delays on Linux when statx is available
- Built-in file and text searches work on ARM64 Linux systems with 16 KiB or 64 KiB memory pages
- Canceling the Autopilot confirmation leaves picker-submitted slash commands unexecuted, and confirming runs them only once
- MCP servers disabled by repository settings now stop when you trust the folder, removing their tools from the session.
- The /mcp screen respects repository-disabled servers and no longer labels them as session-disabled
- Show error details when expanding failed search or diagnostics calls with Ctrl+O
- Continuing from the session credit limit dialog no longer shows a false "Session limit reached" notice.
- Hide inaccurate context percentages in /context and the footer when Auto uses Copilot Fusion High or Max.
- Preserve file contents when renaming files with case-only changes or moving them through symlinked directories
- Markdown session exports keep later transcript entries visible when task summaries, notifications, or handoff summaries contain HTML-like text
- Pressing Ctrl+C again after stopping a ! shell command shows the exit warning instead of immediately quitting the CLI
- Make `copilot mcp list` and `copilot mcp get` honor `--additional-mcp-config` and `--plugin-dir`, matching the servers used in a session
- Stopping a background agent from /tasks also stops attached background shells started by it and its subagents, while leaving detached shells running
- Plugin hooks, MCP servers, and extensions work when COPILOT_HOME or --config-dir is a relative path
- Show policy guidance, a settings link, and a request ID when access to the model catalog is denied at startup
- Keep repository-disabled skills disabled in /skills when trusting a folder for the current session only
- Esc and Ctrl+C cancel a pending prompt immediately while an MCP server's authentication refresh is still running
- CLI colors stay in sync when your terminal follows an OS light or dark theme change
- MCP servers start even when an unrelated setting in config.json has an invalid value
- Resuming an interactive session with --context now applies the requested context window tier instead of keeping the saved tier
- Repaint the Windows terminal at the correct size after rapid window resizing
- Keep images attached when editing text around image labels whose filenames contain `]`
- Declining folder trust after /new worktree keeps the CLI open in the original folder instead of exiting
- /rename without a name shows an error when the generated session name cannot be applied
- Include cross-file edits and references in the first LSP rename or reference search when a language server loads its project lazily
- Render Markdown in expanded subagent replies and prevent quoted terminal escape sequences from changing their appearance
- Preserve saved MCP server settings when editing a server overridden by --additional-mcp-config
- Completed sessions show Done instead of staying stuck on Working in the sidebar after switching sessions
- MCP allow rules now approve a tool named the way its MCP server advertises it (for example `--allow-tool 'server(weather.lookup)'` or a tool name longer than 64 characters), matching how deny rules already work
- Preserve long responses in session history and resumed sessions, even if a later continuation fails
- Recover instruction scoping when malformed frontmatter wraps list values over lines or quotes scoping keys
- A `sessionStart` or `preToolUse` hook that returns `"additionalContext": null` no longer sends the text `null` to the model; `null` is treated as absent, as it already was for `userPromptSubmitted`
- The session.usage_info event now reports isInitial as true only for the session's first usage report, as documented, instead of for the first model request of every message.
- Copying wrapped values from dialogs such as /session info preserves paths without inserting extra line breaks
- HydraFusion review and repair phases no longer fail instantly when an SDK app resumes the session with the same token while the turn is running.
- In-session /resume now explains why a cloud history session ID cannot be resumed
- Progress messages on client-owned background tasks are now capped at the 20 most recent, so a long-running SDK task no longer makes session.tasks.getProgress grow without bound or each progress update slower.
- Listing models before any session exists no longer keeps failing with 421 Misdirected Request after a plan change; the account's endpoint is re-resolved and the list is retried once.
- Local models with `persist: true` reuse their running server across runs when the CLI is launched without `HOME` or `COPILOT_HOME`, instead of starting a new server every time
- /mcp commands that take a server name (enable, disable, get, edit, remove, auth and add) now use the whole name typed after the subcommand, so a mistyped multi-word name reports that the server was not found instead of acting on a server named after its first word.
- Collapsed grep and glob rows no longer count the lines of the warning about unreadable files as results when part of the searched tree cannot be read.
- On Linux, language servers are now told about files created in a workspace directory that was deleted and recreated in one quick step, such as a build or code generator regenerating its output directories.
- Pasted text drops terminal color codes and invisible control characters so the model receives the text shown in the prompt
- The packaged CLI ignores its embedded Node.js flags, such as --no-warnings, when they are passed back to it as arguments, instead of failing with an unexpected argument error
- On Linux, a build writing many files into a large workspace no longer keeps a CPU core busy for seconds while language servers are watching files.
- Ctrl+G in a question from the agent opens your typed or "Other" answer in your editor again, instead of cancelling the question.
- In /sandbox, a path or host rule that settings.json lists twice now shows as one row, so deleting it no longer leaves the deleted row on screen or makes the next delete remove a different entry.
- /pr shows every reviewer when a team name contains | or Markdown characters, instead of cutting the Reviews row off at the first |.
- /lsp test no longer reports working stdio language servers as exiting immediately: the startup check keeps the server's input open while it watches, as a real client does.
- A repository whose remote uses GitHub's SSH-over-443 host (ssh.github.com) is now recognised as its github.com repository, so the session knows its repository instead of treating the folder as outside GitHub.
- /keep-alive busy restores sleep prevention on the next turn or session switch if its helper exits while a background session is working.
- Installing a plugin from a GitHub or git repository that uses Git LFS now downloads only the LFS files inside the plugin's own folder, so an LFS file elsewhere in the repository that the server cannot provide no longer makes the install fail.
- Selecting a custom agent with /agent no longer fails with "Agent discovery inputs were superseded" when something else refreshes the agent list at the same moment
- `web_fetch` returns a JSON or plain-text response as the server sent it when `<html` appears near its start, instead of stripping the markup or decoding it with an encoding that a quoted `<meta>` element names
- Indexed search now deletes the per-repository indexes it left in the cache for repositories and worktrees that no longer exist, including those written before version 1.0.108, which could grow to tens of gigabytes
- `web_fetch` rejects a negative `start_index` and a `max_length` below 1 with a validation error, instead of reading them from the end of the page past the 20000-character cap or naming continuations that skip the last page
- Pressing Ctrl+C right after pasting now clears the pasted text along with the rest of the prompt, instead of the paste showing up in the cleared prompt a moment later.
- Turning a language server on or off no longer erases the settings of other servers disabled by hand with "disabled": true in lsp-config.json, so re-enabling one later no longer breaks every user language server.
- A device Policy Helper's policy is applied again when a session without a GitHub sign-in is resumed, so settings it locks, such as repository hooks, stay locked
- Staff settings are saved to your own `~/.copilot/config.json` when the CLI starts without `HOME` or `COPILOT_HOME`, instead of a `.copilot` folder in the working directory
- When a model provider rejects a request with a generic error such as "invalid request body" or "Bad Request" and one attached image is corrupt, the corrupt image is now omitted and the turn retried with the readable images instead of failing.
- A prompt queued while the agent is working keeps its place in the queue when a model switch or queued command follows it quickly, so it runs on the model that was selected when it was submitted
- Subagent rows in the timeline draw the agent type and model as plain text on one line, so escape sequences or line breaks in them no longer restyle the row, turn part of it into a hidden link or split it.
- Changing directory with /cd from one indexed folder to another no longer leaves indexed search disabled for the rest of the session while the previous folder's index server is still stopping.
- Adding an OAuth MCP server with /mcp add no longer says "Server Saved" before anything is saved, and if saving the config fails after you sign in, the form now shows why instead of reporting success and losing the server.
- Changing the screen reader setting in /settings or /config now restarts the CLI or asks for a restart, and starting with --screen-reader offers to remember screen reader mode
- Sessions no longer fail to start when the environment holds a variable whose name or value is not valid UTF-8; such variables are skipped instead of crashing the CLI.
- Image and file labels remain whole when navigating or deleting them after an unfinished attachment label in the prompt
- `copilot instruction list` run from a repository subdirectory lists each plugin rule once instead of twice
- Interrupted `--worktree` checkouts stay intact, with manual recovery guidance that reminds you to preserve local changes and confirm Git has stopped.
- Indexed search no longer stops for the rest of a session after one transient shared-index error, such as another process briefly holding the shared index cache
- Resuming a session now restores its selected custom agent in /resume and prompt mode.
- Resuming a session with no name from the Sessions sidebar no longer appears to rename it to "Session 1"
- Keep your latest mode choice when switching sessions, instead of reverting to Plan mode
- Completed subagent rows in the timeline show the model name instead of a hashed model identifier.
- After /research, follow-up requests use normal session tool permissions.
- Sandbox path settings support environment variables while preserving authored expressions in settings and the editor.
- Use cache-aware background wait timeouts by default in interactive sessions
- Ask for confirmation before /share or /export follows symlinks when saving local files
- URL permission prompts let you approve every subdomain for the current session
- Read-only shell scripts ask for permission less often, while scripts that change git refs or read files through hidden paths now always get reviewed

## 1.0.108 - 2026-11-09

- Add `sandbox.userPolicy.filesystem.enumeratePaths` in `settings.json` for Windows enumerate-only directory grants
- Add /index commands and enable managed shared tgrep indexing by default for eligible repositories
- PDF attachments on Grok 4.7 and Grok 4.6 fall back to file references instead of failing the turn
- With the sandbox on, a running local MCP server is now restarted after `/cd`, so it follows the new directory's denied paths instead of keeping those of the directory the session left.
- A file attachment sent through the SDK that points at a named pipe, socket or device is now tagged as an error instead of stalling the turn until something writes to the pipe.
- The canvas tools now tell the model which instance IDs `open_canvas` accepts, instead of calling them free-form.
- /model now lists models when Copilot answers the model list request with 421 Misdirected Request, for example after a plan change, by re-resolving your account's endpoint as chat turns already do instead of showing "Error loading model list".
- Requests to OpenAI-compatible chat-completions providers no longer include an internal message field on skill and tool messages.
- Ctrl+C now stops a running /compact, as Esc Esc does, instead of only arming the exit hint and quitting the CLI on a second press.
- The /config help no longer shows literal backticks or uses a model outside the model list as its example.
- Your defaultMode setting now applies when you close the startup session picker while the session is still loading its model, instead of the session staying in its previous mode.
- A disabledSkills entry, skills.disable and skills.enable now match a skill name in any letter case, as invoking the skill does, instead of silently doing nothing when the case differs.
- Creating or resuming an SDK session, or replacing its tools, with two custom tools of the same name is now an error. Before, the model was offered the first definition while some SDKs ran the handler of the last one.
- Copilot no longer crashes with an unhandled exception at startup when it cannot save its first-launch timestamp, for example because the disk holding the Copilot home directory is full. The failure is logged and startup continues.
- The Getting started box no longer suggests /init in a folder where you ran /init suppress, in a repository that already has Copilot instructions, or outside a git repository.
- `copilot help config` now names the `.claude/rules` instruction files and the `.claude/settings.json` repository settings the CLI reads.
- copilot help input now says that esc esc also stops a running /compact, and that in shell mode a single esc or ctrl+c on an empty prompt leaves shell mode
- `/help` now describes `ctrl+d` (exits only on an empty prompt, otherwise deletes the next character) and `ctrl+z` on Windows correctly, and lists `ctrl+j`, `ctrl+v`, `ctrl+y` and the voice input keys.
- copilot help limits now quotes the rate-limit prompt as local sessions show it, "Switch to Copilot Fusion mode?", instead of "Switch to auto mode?".
- copilot help mcp now says that a directory's .github/mcp.json is ignored when the same directory has a .mcp.json, instead of implying the two files are merged
- copilot help monitoring now describes the github.copilot.sandbox.operation.count metric as counting every sandbox decision by kind, not only deduplicated posture changes.
- Pasting an image path again after clearing its `[image: ...]` label with Ctrl+U, Ctrl+K, Ctrl+W or an Up-arrow history recall attaches the image again instead of inserting the plain path.
- Backspace, an arrow key, Ctrl+U or Shift+Enter pressed right after a paste now acts after the pasted text instead of on the text in front of it.
- Picking an MCP server type by its number in the add or edit form now moves focus to the next field for that type.
- /permissions default in Autopilot now asks again how to handle permissions on the next prompt, as /permissions manual does, instead of leaving Autopilot to deny every tool request.
- A queued `/ask` or `/btw` that runs while another side answer is open now shows that it is still thinking, instead of showing the previous answer as its own finished answer for Ctrl+Y to copy.
- copilot --resume <name> and /resume <name> now find a session whose name has an accent typed precomposed or decomposed, whichever spelling the session was saved with.
- In /search, Up, Down and Enter bring a single match back into view after you scroll away, and a shorter terminal no longer leaves the current match off screen.
- /security-review help now says it reviews the branch diff when the working tree is clean, not only staged and unstaged changes
- Escape sequences in checkpoint titles, file names, Copilot home paths and generated agent names no longer restyle /session info or the /agent wizard.
- Long values in `/session info`, such as the log and session file paths, now wrap under their own column instead of back under the label
- Switching to another session no longer occasionally replaces that session's model with Auto while the model list reloads.
- `/share` usage no longer implies that `/share` alone exports a markdown file; it shows that a bare path must contain `/`, `.` or `~`.
- A path or URL route in a prompt, such as /docs/setup.md, no longer loads a skill named after its first segment (docs) as if you had invoked that skill.
- Subcommands of `/pr`, `/lsp`, `/skills`, `/plugin`, `/user` and `/collect-debug-logs` now match in any letter case, so `/lsp TEST my-server` runs the test instead of showing usage text.
- Help for `/experimental` and `/theme` now marks `/experimental on|off` and `/theme <mode>` as deprecated and points at `/settings`, and `/mcp disable` is no longer described as temporary: it is saved across sessions.
- A repository `sessionStart` prompt hook that runs `/clear <prompt>` or `/new` now starts one new session instead of starting another one in every session it creates.
- The duration shown on a sub-agent no longer counts the time its tool calls spent at permission prompts.
- The `/subagents` help no longer promises a default subagent model. It now says the command configures each subagent's model and settings and turns subagents on or off.
- Tab characters in replies, error messages, agent names and other text are now shown as spaces instead of being dropped, so tab-separated words no longer run together.
- The duration shown on a tool call no longer counts the time spent at its permission prompt, and it does not tick while the prompt is open.
- The `/update` channel choices now say that picking `stable` or `prerelease` also saves it as your update channel for future updates.
- Preserve input queued behind a paste when resizing the terminal
- Memory import reports malformed repository scopes without a false unsupported host error
- Show a warning when a selected custom agent's configured skills are missing or cannot be loaded
- Include session start, resume, and model-change events in `-p --output-format json` output
- Keep built-in agents selected with --agent active when opening /agent or refreshing available agents
- Interactive CLI sessions pass local MCP server environment values literally; use ${NAME} to reference a host environment variable
- Allow semantic code search to find renamed repositories when the checkout still uses the old name
- Use Ctrl+T to show and hide First Pass reasoning when Fusion is selected through a routing profile
- Keep the selected match in view when opening /search or /find instead of jumping to the bottom of the conversation.
- Allow the system to sleep again after a background MCP reload finishes when using /keep-alive busy.
- Keep the footer's plan hint visible when a nonempty plan is available
- Interactive Autopilot waits for your response to MCP input and consent requests instead of automatically declining them
- /mcp enable now respects repository settings that disable an MCP server
- Renaming files with the patch tool now succeeds without requiring changes to their contents
- File diffs in the concise transcript show terminal escape sequences as visible characters and preserve added and removed line colors
- Reduce CPU usage during builds in large worktrees when language servers watch for file changes
- Headless runs now report an error when resuming a session in use by another Copilot process, keeping its history intact.
- MCP deny rules now block a tool named the way its MCP server advertises it (for example `server(weather.lookup)`), not only its sanitized name, even with --allow-all-tools
- On Linux, language servers are no longer told that the files in a directory were deleted when the directory is renamed away and straight back.
- On Linux, language servers are now told when a directory is renamed (the old files deleted, the new ones created) while other directories in the workspace are being created and removed, such as during a package install.
- A canvas that was open when a session was resumed is now restored even if its extension restarts while the canvas is being reopened, instead of staying unavailable.
- When a preToolUse hook asks about several parallel tool calls, each call gets its own confirmation again: answering No with feedback to one no longer denies the others without asking.
- Attaching an empty PDF or Office document no longer fails the turn on models that read documents natively; the empty file is passed as a file reference instead.
- Connect to an already running /voice server even when its PID file is missing
- /limits unset now clears session AI credit caps for subsequent requests
- `/plugin install` from a repository, URL or local path now shows the same deprecation warning that `copilot plugin install` prints.
- Automatic updates are no longer skipped for a launch when signing in takes more than about a second
- /changelog <version> can retrieve release notes for versions not bundled with the CLI
- A turn that ends while the session event log cannot be written now still ends with `session.idle`, so `sendAndWait` no longer times out on a turn that completed.
- The grep and glob tools now return the matches they found when a file or directory under the search path cannot be read, with a note naming what was skipped, instead of failing with only the permission error.
- Apply reasoning effort changes made during a tool call to the next model request on supported models, without waiting for another prompt
- Since 1.0.104, Assisted Permissions judge calls are sent as agent requests and no longer count as separate premium requests
- Answer questions about Copilot CLI behavior from this build's own documentation and clearly say when docs do not cover a question.
- Keep successful command output and file diffs collapsed in concise transcript mode until expanded, while keeping running output and failure details visible.
- Show MCP form validation errors beside inputs, focus the first invalid field, and improve screen-reader labels and cursor positioning
- Since 1.0.106, Autopilot with Assisted Permissions no longer stops for permission prompts; the agent tries another approach and reports the actions it could not take
- Managed plugin assignments with state "defaultEnabled" now install and activate plugins by default while preserving user overrides.

## 1.0.107 - 2026-11-06

- Rex terminals render inline images using Kitty direct placements.
- Add /code command to open the current session in VS Code
- Add a Fusion tier setting to `copilot config`.
- Make /settings open the unified dashboard for all users and add global search across settings and local resources.
- Interactive CLI reports program status to supporting terminals, including when attention is needed.
- Add opt-in session management tools and @mentions for opted-in local sessions
- Add COPILOT_SESSION_CWD for launching and expanding LSP and local MCP server configs
- Add GPT-6.1 Terra as a selectable model under New models when available to your account
- Add a Sandbox extensions setting to run extension processes inside the sandbox
- Add MATS telemetry for Entra authentication through OneAuth, respecting client telemetry opt-out.
- An image removed from the prompt with Ctrl+U, Ctrl+K or Ctrl+W, or replaced by a recalled history entry, is no longer sent with the message, and Ctrl+S can stash the prompt afterwards.
- Pasted text containing NEL, Unicode line or paragraph separators now fills separate prompt lines, and pasted DEL and C1 control characters are dropped, instead of being kept in the prompt and cutting characters off the end of the row.
- In `copilot -p --plan`, the agent is no longer told to suggest Shift+Tab to leave plan mode, which only works in the interactive interface, and is asked to include the plan's key points in its reply instead.
- `copilot --resume <id>` no longer waits with no output and no end when the Copilot task service does not respond; the task lookup now gives up after 10 seconds and resolution continues.
- Sandboxed grep, rg, and glob now report Windows launch failures instead of silent no-match results
- Model picker shows context window size for flat, unpriced, and single-tier models
- Sandboxed local MCP servers respect relative filesystem permissions from the session directory, even when configured with a different working directory.
- PowerShell commands work on Windows when the CLI is installed in a long directory path
- Switching sessions while other sessions are busy no longer crashes the CLI and leaves a blank terminal
- Keep readable image attachments when retrying a prompt that contains a corrupt image
- MCP Entra authentication now falls back to the VS Code registration when Copilot CLI preauthorization is unavailable.
- Sandboxed local MCP servers now start correctly when configured with a relative cwd.
- On Windows, sandboxed sessions in nested Git directories can change to and write at the repository root
- Autopilot no longer starts implementing its own recommendation after a request that only asked for a review or analysis
- Suppress unnecessary MCP reload summaries when plugin servers remain unchanged
- A model request that Copilot's service answers with an empty 404 while under load is now retried instead of ending the turn with "Execution failed: 404".
- `copilot help config` now lists every setting the settings catalog offers, including the ones that were missing from its hand-written text, such as `askUser`, `effortLevel`, `planModel`, `toolSearch` and `worktreeBaseRef`
- ACP clients can switch a session started with --yolo out of autopilot, and allow-all stays on, instead of the switch failing as blocked by policy and a second attempt turning allow-all off.
- The @ file picker now underlines a name with a capital dotted I, such as İstanbul.txt, when the query is typed without the dot, and no longer shortens that row's matched folder.
- The @ file picker now underlines matches in names stored with decomposed accents or found by a query typed without accents, and no longer shortens such a row's matched folder.
- Up and Down in a multi-line prompt keep the column you started from when they pass through a shorter line, instead of leaving the caret near the start of the line.
- Ctrl+Y and /share research skip research folder entries that are not readable files, such as a broken link or a folder named like a report, instead of failing or offering them.
- Show each agent's selection ID in /agent when multiple agents share a display name.
- The edit tool now fails at once on a named pipe, socket or device instead of waiting forever for the other end of a FIFO, which stalled the turn.
- An empty plan.md no longer shows the ctrl+y plan hint or Plan: yes in /session, and ctrl+y opens the research report instead, matching /session plan.
- The footer keeps the "N scheduled", sandbox, YOLO and CI status items whole on narrow terminals by shortening the directory and branch first, instead of cutting the items off the end of the row.
- Pull request, issue and gist details, and their load errors, no longer let escape sequences in titles, names, branches, gist files or server messages restyle the terminal.
- Show the saved paused goal and continuation guidance when resuming an autopilot session.
- Issues and pull requests picked with # are no longer dropped from the message when another one is picked in front of them, and an issue picked twice is sent once.
- `copilot help billing` now says the footer shows the AI credits used in this session (nothing by default on the legacy billing platform), and that the `/statusline` `quota` item is off by default and `ai-used` is on.
- `copilot help config` now says `copyOnSelect` is on by default on macOS, that `/keep-alive` changes only the current session, that `logLevel` is set in the /settings dialog or settings.json rather than `copilot config`, and that `trustedFolders` lives in config.json and is filled by the folder-trust prompt.
- `copilot help environment` now says a `COPILOT_AUTO_TIER` value of "fast" is ignored with a notice rather than rejected, and that `USE_TGREP=true` does not override whether indexed search is available for your account or `USE_BUILTIN_RIPGREP=false`.
- `copilot help config`, `copilot help environment` and `copilot help acp` no longer name the hidden `--prefer-version`, `--server` and `--stdio` options.
- `copilot help limits` shows a status example at the real minimum AI credit limit and says the final-call warning appears when 10% or less of the limit remains
- `copilot help monitoring` now says an `http://` OTLP endpoint disables export only when an OTLP CA certificate or client certificate/key variable is set, not for every `http://` endpoint.
- `copilot help permissions` now documents glob patterns in `write(path)` and `read(path)` rules, lists the `read` and `memory` kinds, and explains that an unscoped `write` rule approves shell output redirection but not the command itself; it no longer says wildcard matching is coming in the future.
- `copilot --help` and `copilot help --help` now list the `acp` help topic, and `copilot help --help` no longer prints its description and topic list with stray indentation.
- Form and settings text fields show the control characters of a stored value, such as an MCP server command, instead of letting them recolor or hide its text.
- Issue and pull request details on the home screen hide HTML comments from the description, as GitHub does, instead of printing template instructions as text
- Issue and pull request details also hide an HTML comment that a blank line splits inside a `<details>` or other HTML block, instead of showing its opening and its text.
- Assistant replies keep angle-bracket words that are not HTML, such as `Vec<String>`, `Set<T>` and `<file>` placeholders, instead of silently dropping them from the sentence.
- Removing a local marketplace now refuses while one of its plugins is enabled, --force also clears that plugin, and /plugin marketplace remove accepts --force before the name.
- A follow-up sent while an earlier one is pending is no longer rejected with "Submission failed" when it mentions a file with a very long number after a colon (`@file:99999999999999999999`).
- The model picker keeps its Context and Reasoning column labels when a search or scroll hides the first model group.
- The /model picker shows token prices in terminals narrower than 64 columns, and the dot leaders start right after each price label.
- `--no-ask-user` and the `askUser` setting now say they remove the `ask_user` question form, and that the agent can still ask questions in its replies; they no longer say the agent stops asking questions.
- The /user switch, environment and /mcp auth pickers, the Run on: status and the Outgoing connections list no longer let escape sequences in names, paths or URLs restyle the terminal.
- Plugin rules with `alwaysApply: false` now stay out of the prompt until you enable them in `/instructions`; before, every session applied them until `/instructions` or `/plugins` was opened.
- /pr shows the pull request's title, labels and branch as written, so a title such as Fix **init**.py exports no longer loses its underscores and turns bold.
- /pr shows a closed or merged draft as Closed or Merged, keeps branch names and labels that contain a | intact, and counts a check run that failed to start or is waiting on an action as failing instead of pending.
- A repository hook file under .github/hooks that cannot be read, or a hook entry in it that is invalid, is now reported with the file and the reason, at startup and after `/cd` into the repository, instead of being skipped silently.
- `/session delete --yes=false` and a mistyped `--yes=<value>` no longer delete the current session, and `/session delete --local-only <id>` now previews that session.
- Completed /ask and /btw answers left open now reappear when you return to their session within the same CLI process.
- copilot skill remove and /skills remove now forget the removed skill's disabled state, so a skill added later under the same name no longer starts disabled.
- When `--ui-server` cannot start its server (port already in use or out of range), the session now shows why instead of starting without it silently
- Sessions where a tool returned a binary result of a type other than image or resource can be resumed again, instead of failing with "Session file is corrupted".
- The SDK's session.workspaces.updateMetadata now renames a session that already has a name, and both it and session.name.set reject names that session creation rejects.
- web_fetch now decodes an XML document (RSS, Atom or other XML) in the encoding its XML declaration names when the server sends no charset, so ISO-8859-1 and other non-UTF-8 feeds no longer reach the model with their accented characters replaced.
- When a Claude model declines a request after it has started a tool call, the fallback retry no longer fails with an unmatched tool_use error and keeps its fallback credit.
- Terminal setup configures every Windows Terminal settings file it finds and correctly detects existing Shift+Enter bindings.
- `copilot login --device-code` now refuses a cleartext `http://` host, as browser sign-in already did: the device code is exchanged for a bearer token there. Use an `https://` host instead.
- Keep /diff output intact for Unicode characters like emoji and supplementary symbols.
- Quick questions now report an explicit error when the model returns no answer text.
- Sandboxed local MCP servers now honor a configured npm_config_cache and can write to that cache when dev-tool access is enabled.
- Allow --continue and --resume to send prompts when resuming a session with no recorded model
- Model picker leaves more room for choices by budgeting each model's details separately
- Show the footer's copy shortcut hint only when copyOnSelect is disabled
- Show the MCP reload confirmation after /cd even when a plugin refresh happens at the same time
- Avoid false "MCP Servers reloaded" notifications during startup when no servers change
- Dismiss the model picker cleanly after resizing the terminal, without leaving stale picker text behind
- Keep the footer's model display up to date after a session resync
- Reduce the wait for the first prompt when multiple MCP servers are unresponsive
- Keep the highlighted microphone selected in /voice devices when refreshing the device list
- Show remote MCP servers that return a bare HTTP 401 in the /mcp auth picker so you can sign in
- Stopping an npm-installed copilot by signal now cancels the active turn and waits for shutdown instead of leaving it running
- Show the MCP reload confirmation after /cd even when a plugin refresh happens at the same time
- Sandboxed commands now grant expected dev-tool access when the tool is invoked via a literal quoted path.
- /chronicle cost reports count each newly recorded model call once, even when its usage event is received again
- Resumed sessions keep shell IDs unique so bash tool calls target the correct shell
- The lsp tool's documentSymbol operation no longer fails, losing every symbol, when a language server reports a symbol's children as null; that symbol is now listed without children
- The /tasks detail view shows recent output for detached shell tasks while they run and after they finish
- MAI-Code-1.1-Flash requests no longer fail with `unsupported_api_for_model` when the model is missing from the model list (for example as a HydraFusion constituent); they now use the Responses API.
- Sandboxed Go builds and tests on Windows reuse the build cache across commands for faster repeat runs.
- LSP rename asks for every file's write permission before changing anything, so declining one file leaves all files untouched. It also no longer corrupts a file the language server lists more than once, keeps inserts at the same position in order, preserves bytes that are not valid UTF-8, and says when it skipped a file create, rename or delete
- Ctrl+V, Alt+V, and Super+V paste clipboard text into the prompt when no attachment is detected
- A HydraFusion turn that cannot retrieve the model catalog now says so, instead of blaming the allowed-model policy
- Sessions without required recovery tools continue automatic compaction instead of failing rollover.
- Returning to an interactive session keeps pending questions instead of auto-answering after visiting an Autopilot session
- apply_patch no longer counts one extra line for each file it adds or deletes, so the timeline summary, permission prompt, /usage and exit summary show the real line counts
- `copilot config` now warns when a value of the wrong type makes settings.json ignored, instead of reading every setting as unset and reporting writes into that file as if they took effect
- Deleting text in front of Chinese, Japanese or Korean characters in the prompt no longer leaves the line garbled until the next edit.
- Markdown output no longer turns colon-delimited text such as file.ts:100:5 or crate::id::Id into emoji.
- A top-level SKILL.md in a skills directory now produces a warning in /skills explaining that subdirectories are resources, not separate skills, and how to load them.
- A message sent while the agent is working that mentions a file or directory (`@path`) is no longer rejected with "Submission failed" when an earlier one is still waiting.
- /keep-alive busy releases sleep prevention once all tracked sessions finish working, including background turns and standalone local-shell commands
- Git URL caches use short paths and diagnose path-length failures. Old caches are copied, not moved, and kept for older CLIs; delete the originals manually when no longer needed.
- ACP session/prompt and session/cancel stop only the active turn, keeping background tasks and shell commands running
- Long conversations now recover from oversized requests by trimming historical reasoning and retrying.
- Prompt before out-of-workspace access through dangling symlinks
- Rewinding and resubmitting a prompt now keeps image and file attachments.
- Sessions recover from unavailable program endpoints and continue answering prompts
- Skill calls explain when model invocation is disabled instead of reporting the skill as not found
- /memory now reports when Memory is disabled for the session by an experiment and clarifies /memory on behavior.
- Warn on stderr when the agent selected with `-p --agent` has frontmatter keys Copilot ignores, and log every agent file's warnings
- Auto mode falls back to a valid default when a saved Efficiency preference is unavailable.
- `/fork` no longer fails with "Failed to copy fork session database" when the session's session.db cannot be read; the fork is created without the todo list, and a fork that does fail no longer leaves a half-created session directory behind.
- Hook config files saved with a UTF-8 byte-order mark, as Windows PowerShell 5 and older Notepad versions write them, are now loaded instead of being skipped with only a log entry.
- /share html exports now keep a numbered list's first number and the checkbox and state of task-list items, and both these exports and rich-text copies keep the text inside a raw HTML block such as <details> instead of dropping it.
- /ide draws IDE and folder names as plain text, one row each, and keeps its title, highlighted row and key hints on screen with a long workspace list or on a short terminal.
- A warning about an invalid entry in an LSP config file now names the server it belongs to, so a file with several servers can be fixed without bisecting it.
- A tool call to an HTTP MCP server that fails with a server error or a dropped connection no longer shows an internal Rust type name in front of the reason.
- An image or file path pasted into a message that starts with an absolute path, such as /var/log/app.log, is now attached instead of being sent as plain text.
- `copilot plugin uninstall` now removes a plugin that `copilot plugin list` still shows after its installed files went missing, instead of reporting that it is not installed
- Question forms show control characters in a prefilled default answer instead of sending its escape sequences to the terminal.
- Pasting two images or documents that share a file name from different folders now attaches both instead of silently sending only the second.
- The /tasks dialog draws each task on one row, so a line break in a task description no longer adds a row that looks like another task, and escape sequences no longer restyle it.
- A ~/ entry in the skillDirectories setting now loads skills from your home directory instead of a folder named ~ in the current directory.
- Model loading now fails faster on unreachable network endpoints and shows connectivity guidance.
- ACP sessions now appear in session history, /chronicle, and session_store_sql results.
- PowerShell approval prompts now explain when full-script review is required for valid commands.
- Session persistence failures now show one error and one recovery notice instead of repeating on every retry.
- `copilot plugin install` now reports a plugin manifest field it ignored, instead of installing a plugin with no skills in silence.
- CLI falls back to direct networking when PAC/WPAD or system proxy resolution fails.
- Fix Windows mouse selection copy so pasted text matches the selected content.
- Box-drawing and block characters in prompts display as entered in the composer and timeline.
- Preserve the draft caret position after command mode so editing continues at the original cursor location
- Sandboxed Hugo commands can use Hugo and Go caches when developer-tool access is enabled
- Managed sandbox policy errors now tell you to contact your administrator and include the failed sandbox test command when it cannot start.
- Sandboxed commands on macOS can read files inside the default Xcode.app bundle.
- ACP mode now honors --agent so the selected agent persona, prompt, and tools are applied at startup.
- Unchanged cached MCP tools remain callable when another tool refreshes while permission is pending
- The Sessions tab and the home tab bar now respond to keys after Ctrl+X / runs /session over a draft with an open slash-command or @ menu, and one Escape closes /ide without clearing that draft.
- File diffs in permission prompts and /diff show control characters from the file as visible symbols instead of letting escape sequences restyle or hide lines.
- The footer draws a git branch name that holds control characters as plain text, so the branch can no longer recolour the footer or set the terminal window title.
- On narrow terminals the footer no longer leaves a stray separator where a hint did not fit or cuts the permission mode mid-name.
- A hook's permission message and the reason a hook queues as the next message no longer pass escape sequences to the terminal, so they cannot hide text or start a link in the hook prompt or the queued-message list.
- MCP, LSP and plugin.json config files saved with a UTF-8 byte-order mark, as Windows PowerShell 5 and older Notepad versions write them, are now loaded instead of being rejected or ignored.
- Command approval prompts and completion notices no longer pass escape sequences from a model-written description to the terminal, so that text cannot be hidden, recolored or made a link.
- `copilot plugin list` and `copilot plugin update` no longer pass control characters from a plugin's name, marketplace or version through to the terminal.
- When a `/settings` JSON value saved from your editor is not valid JSON, the error now shows any control characters it quotes from the file instead of letting them restyle the dialog.
- Changing a setting through `/experimental`, the status line picker, the subagent or extension pickers and similar commands no longer replaces a `settings.json` the CLI cannot read with just that one setting. The change is refused with an error and the file is left untouched.
- Searching a `/share html` export or an exported research report now highlights the text you searched for, instead of a shifted span or a broken emoji, when the conversation contains a capital dotted I (İ).
- Command output in the timeline no longer passes DEL and 8-bit C1 control characters to the terminal, so a file or command output can no longer change the window title or break the output rows; each one is shown as a space.
- Stopping an unknown shell ID fails without stopping a command and directs you to list active shell sessions.
- A failed tool call's error text, such as an MCP server's, no longer passes escape sequences to the terminal, so it cannot hide text or start a link in the failure row.
- The move of an older `$XDG_CONFIG_HOME/.copilot` directory into `~/.copilot` now also brings over your MCP servers, language servers, saved folder permissions, personal instructions, custom agents and skills, and no longer replaces a symlink in `~/.copilot` whose target is missing.
- Copying text on Linux no longer prints "Somebody else owns the clipboard now" over the UI when another app takes the clipboard
- Pressing Backspace to cancel command mode now preserves your draft text.
- Queue manager stays open when pending updates refresh concurrently
- Background Autopilot sessions auto-answer ask_user prompts without requiring you to foreground the session
- Warn when older messages are dropped for context limits and include compaction/truncation events in JSON output.
- /diff uses the active worktree after changing the session working directory
- Custom subagents with private MCP connections no longer start inherited servers excluded by their resolved tool list.
- Prompt for path access when long-option values like --name=/path reference files outside allowed directories
- Keep the Selected marker readable in /settings when screen reader mode is enabled
- Prevent /settings external editor save from overwriting concurrent settings changes
- Local models added from the /model picker now stay under their provider's section when grouped by vendor, instead of moving to Other models
- Unknown root options after a subcommand now suggest moving the option before the subcommand
- New files created with create and apply_patch now follow repository-declared line endings.
- Clicking tool calls in /tasks sub-agent details now expands and collapses their output
- SDK `extensions.discover()` now lists extensions from enabled plugins installed from a local directory marketplace, which sessions already load, and `extensions.enable` accepts them under plugin-only extension policy.
- LSP servers whose fileExtensions keys omit the leading dot (for example "java" instead of ".java") now handle file-based requests instead of reporting that no language server is available.
- Fix grouped grep results so files with names like 2024-01-15 stay correctly attributed in assistant responses
- Footer text selection highlighting stays aligned while transcript lines change
- Shell safety warnings no longer appear twice in the timeline during command approvals.
- Nested subagents inherit and can use MCP tools allowed by the session policy.
- --yolo and --allow-all now take effect when resuming a local session with --resume or --continue
- Expand failed tool-call entries to show complete error output in the timeline.
- Prevent over-limit turns from re-running the same tool calls and instead return the existing prompt-budget error
- Pressing Escape or Ctrl+G dismisses slash-command argument suggestions in one keypress
- Returning from /lsp logs detail keeps the LSP server list visible and preserves the selected server.
- Esc in a question form clears the text in the current field instead of discarding the whole form; press Esc again on an empty field, or Ctrl+C, to cancel
- Keep /diff comment boxes closed beside the scrollbar, and shorten wide or astral file names in their titles without drawing a replacement character.
- In /diff, a mouse click selects the line under the pointer after the view scrolls past wrapped lines, and the scrollbar shows when wrapped lines overflow the view.
- When an MCP server fails to connect, the warning now shows the server's error text as plain text, so escape sequences in it can no longer hide or recolor the warning or split it across extra lines.
- Question forms show control characters in field titles, descriptions and options, and in the answered question row, instead of letting escape sequences hide or restyle that text.
- In `/sandbox`, pressing Enter right after Tab opens a folder in the add-path picker now keeps that folder, and Esc after Tab on an empty path cancels at once.
- The SQL tools no longer hang the session on a query that never finishes: the query stops after 60 seconds with an error, and interrupting it frees the session for the next prompt
- Tool rows and the memory prompt no longer let escape sequences in text the model wrote hide words or add links. Search patterns and memory text show their control characters instead.
- The web fetch permission prompt shows control characters in the requested URL instead of letting escape sequences hide text, add a link or split the URL across lines.
- Commands prefixed with VAR=value or env no longer trigger path-access prompts for non-path API endpoints.
- Company announcements no longer appear twice when repo settings keep or override global announcements
- Attach @mentioned images in -p prompts and reject --attachment image files whose contents are not a valid image
- In copilot -p streaming mode, sub-agent replies now print as complete blocks instead of interleaving mid-token.
- Large-file view guidance references your available search tool, and apply_patch returns a clear error when deleting a missing file.
- Use explicit --model with custom agents unless the agent requires a specific model
- Tool results that arrive before their calls are now ordered correctly and no longer duplicated.
- Open extension picker updates failed extensions from "starting" to "failed".
- Fallback retries now succeed when Claude refusals end with reasoning blocks.
- Show one oversized-request warning with the total removed attachments instead of repeated warnings.
- Ctrl+C copies selected text in ask_user prompts without cancelling the prompt
- PowerShell commands that clear the screen with `cls` or `Clear-Host` no longer fail on Windows or skip the rest of the command
- Fix /cd refusal messages to show only the directory error reason, without internal request names
- Keep configured skills available on the first request during startup reconciliation.
- `includeCoAuthoredBy: false` is now honored in ACP mode (`copilot --acp`), so ACP clients no longer instruct the agent to add a Co-authored-by trailer to commits.
- Targeted /settings commands show the selected setting immediately
- A telemetry-disabled warning raised while resuming a session is saved to the session history, so later events no longer reference a missing parent.
- A BYOK provider key that is not a valid HTTP header value, such as key command output with a status line before the key, is no longer printed in the model error or saved in the session log.
- copilot mcp enable now fails with a clear message for a server the repository disables, instead of reporting success and changing nothing
- A prompt hook that returns an empty modifiedPrompt or modifiedTransformedPrompt no longer sends the model an empty prompt. A hook value that is ignored because it is empty or not a string now shows a warning naming the field.
- `copilot sessions import --name ""` is now rejected as an invalid name in both `--dry-run` and a real import, instead of passing the dry run and then failing with a persistence error.
- A ~/ directory in skillDirectories, COPILOT_SKILLS_DIRS or COPILOT_CUSTOM_INSTRUCTIONS_DIRS now resolves to your home directory, so its skills and instructions load.
- The `.vscode/mcp.json` migration notice now appears in repository subdirectories and after `/cd` into another workspace, and no longer appears for repositories already migrated to `.mcp.json`.
- Skill and background-agent timeline entries now show sanitized, readable errors and results
- Allow /mcp enable and /mcp disable for servers granted GitHub auth at startup
- Gemini models automatically defer tools behind search when requests exceed the 512-function limit.
- Removed repository hook configs no longer block later tool calls in the same session.
- In --autopilot, background task completions that arrive after a run stops are delivered with your next message instead of being dropped.
- Collect debug logs keeps the active invocation and ignores stale completion results
- Resuming a session with an unreadable event log now reports a load error instead of not found
- Copying text on native Windows no longer changes your console code page.
- Keep the selected task visible in /tasks when long lists exceed terminal height
- Signing in to a remote MCP server whose protected resource is a bare origin such as https://mcp.example.com no longer sends the resource with an added trailing slash, which authorization servers that compare it exactly rejected.
- Write remote session handoff cleanup failures to the debug log and show a clear error when no remote session is prepared
- Keep command-mode drafts after accepted commands so you can continue typing immediately.
- Empty sessions no longer flash into the session picker before disappearing
- An @file mention written inside parentheses, brackets, braces, angle brackets, quotes or backticks now attaches the file, and expands correctly in ! shell commands, instead of being silently ignored.
- Custom agents that share a built-in agent's name are no longer offered to the model as a second agent type, since delegating to that name always runs the built-in agent
- The details view in /skills, /plugin and /mcp no longer passes terminal control characters from a skill, plugin or server's metadata through to the terminal; its trust and data blocks now show them escaped.
- Wrapped lines in the `/ide` dialog now continue under their text instead of under the bullet or row number
- After choosing Go back on the startup session-in-use prompt, sessions opened later with `/resume` show the in-use warning again.
- Instruction files whose frontmatter is not valid YAML now keep an applyTo or paths list and excludeAgent, instead of applying to every file, to none, or to an agent they exclude
- A preToolUse hook that returns `"modifiedArgs": null` no longer makes the tool call fail with "Expected JSON object but got null"; null now leaves the arguments unchanged, as it does for the hook's other fields.
- Escape and Ctrl+G leave Ctrl+R reverse search in one press when it was started from a slash command, /cd path or command-mode draft, instead of clearing the draft.
- Pressing Enter on a search with no matches in the session browser or the custom agent picker, or Tab in the agent picker, no longer adds a space to the search text.
- Messages such as the /rename confirmation now show 8-bit control characters from the text they echo as spaces instead of sending them to the terminal.
- `copilot sessions import` now reports a second session header as "Only the first record may be a session header." and an unknown record type as unsupported, instead of asking for a record id and timestamp those lines never needed.
- When the editor opened with Ctrl+E in /settings saves the file and then exits with an error, the edit is now kept in a recovery file and its path is shown, instead of being deleted with a message saying the editor did not save.
- When signed out, the Issues and Pull requests tabs no longer offer a `/` search that could only fail with "Search failed."; `/` there now opens the slash-command picker, as on the Gists tab.
- Keep the /statusline dialog's preview and toggle descriptions inside its border when the sessions sidebar is open.
- The view tool now fails at once on a named pipe, socket or device instead of waiting forever for a FIFO writer, which left non-interactive runs hanging.
- Expanding a tool call with Ctrl+O now shows the values of object and array arguments instead of a `{…}` or `[N items]` placeholder, so MCP calls that take a nested parameters object can be inspected
- Command hooks receive COPILOT_HOOK_DEPTH so hook-launched sessions can stop recursive agentStop chains
- Remote HTTP MCP servers connect through proxies that require Kerberos (Negotiate) authentication.
- Reuse valid saved MCP OAuth credentials for anonymous connections and initial challenges without requiring another sign-in
- On the colorblind theme, unread sessions in the Sessions sidebar and its legend are marked with \* instead of the same blue dot as finished sessions.
- MCP reload now reports one settled connection summary per reconciliation
- Copilot Free signup completes when account setup overlaps model refreshes
- Resuming an autopilot objective no longer starts a duplicate continuation prompt
- /context shows updated usage details after switching models in an active session
- Repository disableAllHooks continues suppressing user hooks after trusted-workspace rebuilds
- Extensions no longer prompt for permission after their connection closes during initialization
- Permission prompts keep your current selection when options update during loading
- Entra sign-in uses the VS Code application registration again by default
- Preserve typed and pasted typeahead input across later cwd loading gates
- Copilot's built-in documentation tool now returns the installed CLI's own commands, flags and help topics instead of an error line about a missing README
- /add-dir and /cd now accept a directory wrapped in quotes, such as a path pasted from a shell or file manager, instead of reporting that it does not exist.
- Assistant replies, other rendered markdown and the expanded Read, Create, Edit and Search rows no longer pass escape sequences and control characters from their text to the terminal, so a reply or a file cannot restyle the timeline or hide its own lines
- The first `@` of a session now highlights the first suggested file instead of the working directory, so Tab or Enter inserts that file. A suggestion you pick with the arrow keys still stays highlighted while results update.
- The busy indicator shortens a long tool name instead of cutting off its elapsed time and output size
- A `!` shell command cancelled after it printed output now shows that output once, instead of repeating it above the cancellation message.
- Canvas windows no longer reappear or revert to an older URL after being closed or updated while a session is still loading
- Code blocks in assistant replies keep their lines and indentation after a line that starts with a triple-backtick code span, a fence line with a language inside another code block, or indented text right after a closing fence, instead of being joined into one line.
- Collapsed tool result previews no longer show a replacement character when an emoji falls where the preview is cut, and wide characters no longer overrun the preview width
- The autopilot completion check label now matches the decision autopilot acts on: a reviewer verdict with non-English text right after the verdict word no longer shows as passed.
- Confirmation dialogs such as "Enable autopilot mode" and "Confirm folder trust" keep their title, highlighted option and key hints on screen in a short terminal
- Ctrl+U and Cmd+Backspace at the start of a prompt whose first line is empty no longer add a blank line
- The terminal cursor no longer stays in an unfocused pane, such as the /config right pane after returning to the sidebar
- A directory name containing escape sequences no longer restyles the session picker Location column, the footer working directory or the /session info Directory row; the path is drawn as plain text
- A long name that wraps beside other text in a row, such as in /extensions manage or the /agent picker, no longer loses a character where it wraps.
- The Getting started box no longer suggests /model in sessions that use a model from your own provider, where /model is not available.
- HTML exports (`/export html`, `/share html`, research reports) and rich text copied with `/copy` keep inline `<br>` line breaks, including in table cells, instead of joining the lines
- The "Agent finished" desktop notification no longer shows a reply from an earlier turn or from another session when a prompt ends without a reply of its own, such as a prompt blocked by a hook.
- The /instructions picker no longer lets terminal escape sequences or line breaks in an instruction file name or plugin name restyle the list or draw extra rows.
- `copilot -p --output-format json` and `copilot workflow run` no longer write 8-bit terminal control characters (C1 and DEL) from model replies, tool output or workflow results raw: they are escaped in the JSON, which parses to the same values, and `workflow run` failure messages on stderr show them as spaces.
- A prompt that starts with a combining accent no longer hides the last typed character or puts the cursor one column too far right; the accent is drawn on the cell before it, as the terminal itself draws it.
- `--max-ai-credits` with `NaN`, `inf` or a number too large to represent now fails with an error that names the value you typed, instead of reporting it as "null".
- Local MCP servers start once per session when the first credential resolves
- An MCP tool title, or tool arguments the model writes, can no longer use 8-bit control characters to erase or redraw the tool approval dialog or the timeline row
- The "Agent finished" desktop notification now shows inline code such as `src/*.ts` as written, keeps spaced-out asterisks such as `2 * 3`, and no longer leaves part of a link's address behind when the address contains parentheses.
- Permission prompts show the control characters in a directory or file name instead of letting its escape sequences restyle the path or its line feeds split the row
- The `/permissions` picker keeps its title, the highlighted mode, the Assisted Permissions security statement and its key hints on screen on short terminals, such as 80x12 or 60x14, instead of pushing the title and the first modes above the top of the screen.
- Plugin rules whose `globs` is a comma-separated string, such as `"*.ts,*.tsx"`, now apply to the files those patterns match instead of never applying.
- In `-p` mode, a sub-agent's streamed reply now ends with a line break, so `--silent` no longer prints it and the main agent's answer as one line and the default output no longer glues it to the front of the task tool's row.
- Typing `?` in Ctrl+R reverse search or at a permission prompt no longer opens quick help, and pressing it twice no longer leaves a stray `?` in the prompt.
- `/remote on` tries again after an earlier attempt failed, instead of reporting "Remote control status: connecting." and doing nothing until the CLI is restarted.
- /rename and /session rename refuse a session name with a double quote or a control character, as --name and /fork already do, instead of storing it.
- A repository's .github/copilot/settings.json can no longer color, hide or add lines to the startup warning or the /settings Problems explanation that reports its invalid settings: keys and values from the file are shown escaped, and a setting's value containing a line feed is no longer shown in the Problems explanation.
- Show unresolved GitHub repositories in /chronicle reindex results when some sessions cannot be synced.
- copilot --resume and --continue now fail at once with the permission error when the session store cannot be read, instead of printing nothing and never exiting.
- Ctrl+C closes a Ctrl+R history search without clearing the prompt you were typing or arming "ctrl+c again to exit", so pressing it twice no longer quits the CLI.
- copilot sandbox ca trust --allow-host '\*' now reports an invalid host rule, like other invalid hosts, instead of an unrelated masked-credential error
- The /sandbox dialog now fits short terminals: it keeps its title, its tabs, the highlighted setting and its key hints on screen and scrolls the settings instead of cutting them off.
- A command scheduled with /after or /every that cannot be scheduled, such as /clear or /exit, now reports in the timeline that it cannot be scheduled when it fires, instead of silently doing nothing.
- With --screen-reader, /plugin, /skills and other labelled lists read their rows and their empty message instead of only the list name
- Under `--screen-reader`, the "User message" label on a sent message stays on one row beside the message instead of breaking into a column of two-letter pieces, and the "Search" label in `/search` and the model picker is now separated from the text you type.
- With `--screen-reader`, the session browser no longer reads the label of its Source tabs twice ("Source: source: current tab").
- With --screen-reader, the home screen no longer goes blank and stops responding in a very small terminal, such as 15 columns by 8 rows.
- A search path naming the working directory with a trailing slash is now shown as the current directory instead of an empty path
- /session delete refuses an unknown option such as --force with a usage error. Before, an unknown option placed before a session ID consumed the ID, and the command deleted the current session without asking.
- With context management tools on, session_history search now matches the conversation text, so a query that contains a line break, a quote or a backslash finds the message it was copied from, and read_item returns the message text instead of its JSON encoding.
- Escape sequences in a session name, branch or working directory no longer restyle rows in the Sessions tab and session pickers, or show up as stray text such as [31m on the Sessions sidebar cards; the text is drawn plain
- /session prune and /session delete-all reject malformed days, unknown flags and stray arguments instead of deleting sessions
- In /settings list editors, an item that wraps onto a second line no longer pulls its text one column left of the other items and against the selection marker
- The /settings value picker no longer draws its options over each other or over its border in short terminals, and keeps the highlighted choice on screen.
- /share file and /share html list a message's images as [Image: name] instead of leaving an image-only message blank, and the HTML page title comes from the first message with text
- Markdown session exports (`--share`, `/share file`, `/share gist`) now show shell commands, search patterns and file paths exactly as they ran: a `*` or `__init__.py` no longer turns into italic or bold text, and a heredoc no longer becomes headings, lists or a code block that swallows the sections after it.
- /share file and /share html no longer keep the quotes around a pasted output path in the file name
- /share research and /share html research add .md or .html to a file path given without an extension, as /share file and /share html already do, and the saved HTML report now carries a link to open it.
- Output from ! shell commands that print terminal hyperlinks or window titles, such as ls --hyperlink=always, is shown in full instead of disappearing along with every later shell result.
- Shell output that redraws a progress line in place, such as `git checkout` or `curl`, now shows the line's final state inside the output once the command finishes, instead of every frame on rows outside it.
- Pressing Enter on a slash command whose arguments follow a non-ASCII space, such as the ideographic space a CJK input method types, now runs the command with those arguments instead of dropping them: `/allow-all off` no longer turns Allow All on.
- Tab-indented files keep their indentation in the expanded file view, in expanded grep and glob results, and in the gist details screen, instead of rendering every line at column 0.
- `copilot workflow run` and `copilot -p` text output now redact `--secret-env-vars` values and recognized tokens in lines a workflow or extension logs, as the JSON output and the final result already did.
- Opening /theme in a terminal 6 columns wide or narrower, or narrowing the terminal while it is open, no longer blanks and freezes the whole session
- The /theme picker keeps the highlighted choice visible in short terminals by hiding the sample preview and scrolling the list.
- Error messages in the timeline no longer lose their last characters, or a wrapped line ending in a path, when they nearly fill the terminal width
- Timeline rows for file tools show the control characters in a file name instead of letting its escape sequences restyle the row or its line feeds split it
- Todo timeline entries show the right status for updates whose title or description contains the word where
- Text cut to fit the terminal, such as a setting value in `/settings`, a cell in the subagent table, or a long objective in the pinned goal panel under `--screen-reader`, now ends in an ellipsis instead of stopping mid-word, so a cut value no longer reads as a complete one.
- An unquoted -p or -i prompt that contains a command name such as update, login or help now gets the quoting hint instead of a parser error about an unknown subcommand.
- The /usage activity graph now places each month label over its own week in Japanese, Chinese and other locales whose month names use wide characters, instead of shifting each label further right.
- In Vim mode, typing an emoji or a math letter in NORMAL mode no longer inserts it into the prompt; it is ignored like any other key that has no command.
- In Vim mode, `t` and `dt` stop before an emoji or conjunct when the target character is part of it, instead of landing on it and deleting it, and `dF` deletes the whole emoji instead of splitting it.
- When `web_fetch` cuts a page at its 10 MiB limit, the model is now told the page was truncated even when the cut falls inside a script, style sheet or HTML comment.
- An invalid server entry in a trusted workspace `.mcp.json`, or a file that is malformed or unreadable, is now reported as an MCP warning in interactive sessions and in `copilot -p` (stderr, or a `session.warning` event with `--output-format json`) instead of the server silently missing; before, only `copilot mcp list` said why.
- /worktree and /move now run after you answer "Yes" to the folder trust prompt for the current session, instead of being refused as waiting for folder trust until the folder was remembered
- Page Up and Page Down move through the settings list again.
- Show "Operation cancelled by user" immediately when you press Ctrl+C, without waiting for cancellation cleanup
- One-line search fields keep emoji intact when moving the cursor and deleting text
- Restart keeps your current /model selection after switching models in-session
- /settings unset now directs hidden subagent array keys to /subagents
- Resumed handoff and compaction timeline text is sanitized to prevent style injection and extra label rows.
- Fix @ file picker match highlighting and path compression for case-expanding Unicode names
- Keep Unicode /diff comments and cursor visible in narrow terminal panes
- Show files with non-ASCII names in /diff local-changes output
- Autopilot says so when it runs with limited permissions because bypass-permissions mode is disabled and assisted approval is not in effect
- Tools that embed the CLI now attach to the session requested with --resume <session id> instead of a temporary one while it loads.
- Connector authorization stays actionable while plugin inventory is loading
- Plugin installs and uninstalls keep unrelated extension processes running in active sessions.
- Keep MCP registry forms and review summaries readable by sanitizing labels and truncating on grapheme boundaries
- /diff shows each file's own patch when file names include glob characters or start with a colon
- Keep @ file completion suggestions open when navigating folders with spaces
- Tool calls that finish after you abort now show their final completion status in the timeline
- Keep tab bar arrows and visible tabs on one row in narrow ask-user forms
- Fix /share messaging for sessions without a GitHub repository to clearly report creator-only access
- /context correctly separates custom instructions from the system prompt
- Tools run on the first prompt even when ambient GitHub login finishes after the turn starts
- Pressing Ctrl+C during startup on Windows now exits cleanly and runs shutdown before the TUI mounts.
- Auto model routing now preserves your selected Auto tier when account policy refreshes during startup
- `copilot help config` now says `autoUpdate` defaults to off in CI environments and that non-interactive `-p` runs start with memory off unless `--enable-memory` is passed
- Installing plugins from different GitHub or URL sources keeps separate cache directories.
- Keep previously approved directories accessible after turning allow-all off and changing cwd
- MCP servers no longer reload when plugin activation fingerprints change without changing active plugins or trust.
- Retry /voice on after a voice model load failure without toggling /voice off first
- Resuming a remote session locally no longer requires a clean working tree: uncommitted changes stay in place, and the branch checkout stops only if it would overwrite them
- Enforce listed choices in MCP enum and multi-select prompts so tool calls submit valid values.
- Non-vision models now get an explicit note when a tool returns an image that is not sent.
- Reopening a settings enum editor keeps the cursor on the saved value
- Terminal setup prompt defaults to No so pressing Enter on a first prompt does not change keybindings.
- `copilot plugin list` shows a plugin that managed policy enables as enabled instead of `[disabled]`.
- In cloud sessions, /chronicle standup now checks local history before reporting no recent activity
- Browser sign-in lets you press any key to copy the sign-in link and reopen your browser.
- Mouse wheel scrolls the timeline while the /ask quick question box is open
- Keep Markdown table layout stable while long link URLs stream in replies
- Backspace works correctly in Windows console editors opened with Ctrl+G
- ACP sessions include skills from live local marketplace plugins in /skills list and available commands.
- Ctrl+D while typing an answer in a question form now deletes the character under the cursor instead of declining the form and discarding the answer.
- Keep winget launcher symlinks intact when running `copilot update` on Windows
- Fix caret placement after rendering at the terminal's last column
- Plugin uninstall on Windows now explains when another app is using a plugin file and how to resolve it.
- Rejected prompt submissions are saved to command history so you can press Up Arrow to resend.
- Local plugins with matching directory names now install into separate cache directories.
- Keep the /settings and /agent search carets at the cursor when long queries wrap, so no query character is hidden.
- Rejected working-directory changes now keep tools and shell commands in the current directory
- Resuming a session no longer gets stuck as in use after a crashed process PID is reused.
- Keep externally edited prompt text in a recovery file when the editor exits with an error
- Submitting /ask or /btw while scrolled up keeps your place in the timeline
- Pressing Enter on /quit or /exit now exits immediately while a turn is running
- Running agents in /workflows now show their current activity in run details.
- Install PyPI MCP registry servers with pinned package versions
- MCP stdio requests fail immediately when a response exceeds the 16 MiB line limit.
- Large pastes saved in the same millisecond on one session now each get their own file instead of overwriting each other.
- When the session folder is deleted mid-session, a `!` shell command now says the working directory no longer exists instead of reporting `GenericFailure, No such file or directory`.
- Fix URL permission prompts to keep ${VAR} placeholders in extracted URLs
- Resumed renamed sessions now show the correct /share heading instead of New session
- MCP servers dashboard keeps your active search and selection while startup authentication resolves
- A remote session started outside a GitHub repository now says that it is not linked to one, instead of reporting success with no mention of it
- Clicking or hovering a timeline entry no longer targets the entry below it when a word-wrapped line above paints more rows than its width divides into
- With --screen-reader, failed and rejected tool calls, errors such as an unknown command, and warnings now begin with "Error:" or "Warning:" instead of reading like any other message.
- /resume <session-id> foregrounds an already running background session instead of showing it twice on exit
- An HTTP MCP server that accepts connections but never answers now holds startup for its connection timeout once, instead of three times over
- Saving MCP server changes preserves symlinked mcp-config.json files and updates the symlink target.
- Keep /skills add, remove, and reload in sync with session skills and report refresh failures immediately
- apply_patch keeps the line ending of every line it does not change in a file that mixes LF and CRLF endings, instead of rewriting the whole file to the ending of its first few lines.
- `COPILOT_PROVIDER_GHES_HOST` now accepts the instance's browser address, such as `https://ghes.example.com/`, instead of failing with a malformed `https://https//...` URL, and a value that is not a host name fails with an error explaining the expected format.
- Text pasted over several lines after `/clear`, `/new`, `/ask`, `/delegate` or `/diagnose` keeps its line breaks and indentation instead of reaching the model as one line
- A copilot -p run stopped by Ctrl+C or a signal now finishes writing the session's shutdown record (usage and code-change totals) before it exits
- A session.resume request whose params are not a JSON object now fails with an error instead of crashing the copilot --server process
- web_fetch now decodes pages in the character encoding they declare (Content-Type charset or a meta tag), so ISO-8859-1, windows-1252 and other non-UTF-8 pages no longer reach the model with their accented characters replaced.
- Session picker closes immediately after a /resume switch commits
- Fix clipboard copy on WSL by running clip.exe with compatible cmd.exe arguments
- Generated images now save correctly on filesystems without hard-link support
- Return the original refusal when an organization disables a Claude fallback model
- Blocked MCP server warnings now include the specific registry failure reason.
- Rewind keeps turns where agents edit files above the capture size limit
- Reopening a recently closed local session no longer stalls for up to 30 seconds
- Sources a tool returns for citations are kept with the tool result, so Claude can still cite them after a session is resumed
- Directories added with --add-dir or /add-dir now load skills from .agents/skills and .claude/skills, and custom agents from .claude/agents.
- Auto mode no longer repeats the same model explanation when routing checks keep the model unchanged.
- Detected az commands can access Azure CLI configuration in sandbox when allowDevToolAccess is enabled
- Settings array editor keeps the title, active input, and action hints visible in small terminals
- Show the device policy warning after token authentication when --yolo is disabled by managed policy
- Shell completion for --model suggests the fusion alias
- Keep Auto tier details current when provider labels repeat in the model picker.
- Linux and macOS ignore Windows-absolute deniedPaths, readonlyPaths, and readwritePaths entries in sandbox policies
- Sandbox proxy and runtime checks use allowLocalNetwork only for loopback; private-network destinations follow allowOutbound and host rules
- Pressing Enter in path-access prompts now grants one-time access by default
- Wrapped text no longer starts the next row with an extra leading space in CLI dialogs
- Timeline entries now show running shell calls correctly and summarize compact tool output more clearly.
- A recalled prompt stays in the composer when Up is pressed again, instead of being replaced by a prompt that is still queued
- Markdown tables render inline <br> tags as line breaks inside cells.
- Tool-result image previews appear only when their tool call is expanded
- Show Ctrl+C as the default interrupt shortcut in the busy status hint
- copilot update and /update persist explicit stable or prerelease channel selections for future update checks
- Keep your selected mode during session switches instead of reverting to an older mode
- CLI config commands now wait for SDK shutdown before exit and preserve the command exit status.
- Recall misspelled slash commands with Up to correct them while the agent is working
- Account switching now waits for managed policy checks before sending prompts
- Subagents respect includeCoAuthoredBy when composing git commit messages.
- Prevent generation-check lock timeouts from permanently breaking /tasks and subagent interactions in long sessions
- /add-dir now adds the directory exactly as typed when its name contains repeated spaces or tabs, instead of a similarly named directory with single spaces.
- /chronicle reindex skips a saved checkpoint it cannot read and indexes the remaining sessions, instead of silently leaving them out while reporting the reindex as complete.
- Tab completion of copilot config keys now works in bash after root options written as --option=value, and in bash and zsh after a bare --sync-session
- copilot config allowedUrls and deniedUrls now refuse a URL pattern the CLI cannot apply, as --allow-url and --deny-url do, instead of saving a rule that every start ignores
- MCP OAuth dynamic client registration now includes the scope the CLI will request, for authorization servers that limit a client to the scope it registered with
- When the session folder is deleted mid-session, bash, glob and grep now say the working directory no longer exists instead of reporting a bare OS error or a ripgrep failure.
- /diff now lists new files whose names contain accented or other non-ASCII characters, double quotes or backslashes by their real names, with their added badge, instead of git escape codes such as caf\303\251.md
- In the /every schedule manager, x now removes the highlighted schedule even after a one-shot schedule above it fires, instead of removing the next schedule in the list
- --excluded-tools is no longer ignored when --available-tools is also set; an excluded tool is now removed even if the allowlist names it.
- /extensions mode now reports when the chosen mode cannot be saved or applied, instead of closing as if the change was accepted while the previous mode keeps running.
- A file edit that fails on a missing file, a read-only file or a directory no longer sends the whole edit back to the model; the error names the command, the path and the cause.
- /fleet, /research, /review, /rubber-duck, /security-review and /blame keep a multi-line prompt's line breaks, indentation and spacing instead of flattening it into one line
- The grep tool's head_limit now trims the list of files in count and files-with-matches modes without altering per-file counts, and rejects zero, negative and fractional values instead of reporting no matches
- copilot help no longer crashes with a stack trace when its output is piped to a command that exits early
- /ide now reports when a settings toggle cannot be saved, instead of showing the change as applied while settings.json keeps the old value.
- A user message whose only content is an image, such as one brought in with `copilot sessions import`, is now shown in the conversation with its image when the session is resumed
- copilot sessions import and copilot memories import with --output json now escape C1 control characters from the imported file instead of writing them to the terminal raw
- @-imports in AGENTS.md, CLAUDE.md and copilot-instructions.md now follow Markdown code fence rules, so an import shown inside a nested code example is no longer pulled into the instructions and a real import after such an example is no longer dropped
- `copilot instruction list` reports a repository's own .github/instructions rule files as repository instructions when run from the repository root
- `/list-dirs` and `/add-dir` show a directory name that contains a line break on one row, with the break escaped, instead of splitting it into a row that looks like another directory
- --log-dir now expands a leading ~ to the home directory, instead of creating a directory named ~ in the current directory.
- Sign-in refuses a mistyped or non-https host (such as https:/tenant.ghe.com or ssh://tenant.ghe.com) instead of signing in against the scheme name as a host
- MCP detail view no longer shows a false 'not connected' error for uninstalled catalog entries, and shows connecting or disabled for installed servers in those states
- copilot mcp list, get and add with --json now escape C1 control characters from a server's command, arguments and environment variable names instead of writing them to the terminal raw
- A local MCP server that cannot start now names its missing working directory or command, instead of showing the same "No such file or directory" error, printed twice, for either case.
- `copilot plugin list` reports an invalid config file as one error line instead of crashing with a source dump
- `copilot plugin update --all` reports an invalid config file as one error line instead of crashing with a source dump
- copilot config proxyUrl now refuses a proxy URL that requests cannot use (an unsupported scheme such as socks:// or ftp://, a missing host, or an invalid port) and names the setting, instead of saving a value that made the CLI connect directly or fail every request
- The restore interrupted sessions picker no longer lets keystrokes reach the Sessions sidebar or app shortcuts underneath it, so typing in it cannot spawn sessions and Ctrl+D no longer quits the CLI.
- The /settings Problems tab now reports a settings value that is silently ignored, such as an out-of-range commandHistoryMaxSize, instead of saying there are no problems
- The /settings Problems tab shows unrecognised settings keys as inert escaped text, so a key in a repository settings file can no longer style the screen or forge extra rows
- The selected card in the Sessions sidebar now shows its working spinner, plan-mode dot and unread dot on 256-colour and light terminals with the GitHub theme, instead of drawing them in the card's own blue
- Keep resumed transcript position stable while older entries finish rendering.
- Keep /settings search results, selected values, and navigation visible when descriptions are long
- Mouse text selection in local tmux sessions also updates the host clipboard backend
- Vim mode word motions and operators (w, b, e, dw, cw) no longer split words at accented or other non-ASCII letters
- In Vim mode, ~ leaves ß and other letters without a one-letter uppercase unchanged, as Vim does, instead of growing the prompt and toggling the wrong letter next
- Update permission failures include actionable reinstall and PATH guidance
- /copy keeps successful plain-text clipboard copies and warns when text is sent only to the terminal
- Keep the /theme picker layout within the visible pane in split views
- Diff view keeps Unicode search highlighting accurate and preserves distinguishing filename suffixes in narrow layouts
- Commands like --help, version, mcp list, and skill list no longer fail when piped to head or grep -q
- Sessions and memories import now accept quoted ~/ paths, including session --working-directory values.
- SQL timeline now shows todo titles, correct dependency direction, and complete affected IDs.
- Vim mode motions and edits correctly treat pasted blocks and emoji as single units.
- Issue mention picker preserves Unicode titles and highlights matching text correctly
- copilot config now rejects commandHistoryMaxSize values outside 1 to 1000
- Preserve decimal precision when adjusting numeric form fields in MCP elicitation prompts
- Fix @ file picker to match Unicode file names across composed and decomposed spellings
- Keep the composer cursor hidden after closing /model while the terminal is unfocused
- Keep /chronicle command names and the active selection visible in narrow and short terminals
- MCP form string length validation now counts Unicode characters correctly.
- Backspace in Ctrl+R reverse search deletes full Unicode characters and keeps the last match visible
- Slash-command picker preserves command suffixes and highlights visible description matches
- Prompt mode now prints autopilot task_complete summaries when they carry the final answer.
- sessions import and memories import accept JSONL files with a UTF-8 BOM
- Cancelling /compact with Esc Esc shows "Compaction Cancelled" instead of a failure message
- In --screen-reader mode, sidebar header buttons click correctly and no longer shift layout on focus.
- VS Code terminal setup preserves empty or comment-only keybindings files and leaves malformed JSON unchanged.
- Keep rewind previews and restore actions inside the conversation pane on narrow terminals.
- Settings saved to config.json are no longer lost when another program briefly has the file open on Windows
- Trusted non-git folders now load skills from repo-enabled plugins.
- Prompt mode warns when untrusted folders skip repository hooks or workspace MCP servers.
- Remote export now blocks cloud session creation when org storage policy is disabled or unavailable
- Show per-file added and removed line counts in completed patch summaries
- Custom agents that declare `search` or `web` aliases now receive the corresponding search and web tools.
- Keep the original refusal response when a fallback model is unavailable during retry
- Sessions authenticated through GitHub CLI recover from expired access tokens without restarting or changing the selected account
- Recover prompt submission after startup model loading fails once model selection succeeds
- Gemini tool calls work when MCP server names include unsupported characters
- Read-only sandbox denials now correctly trigger bypass guidance for failed global installs.
- Autopilot no longer reopens the AI-credit pause dialog from delayed state updates
- Tool results preserve exact source text so follow-up edits and responses stay accurate.
- Pending-work resume now runs post-tool hooks for completed external tools and emits a safe result when post-tool processing fails.
- Bare `copilot -r` returns to Sessions after folder trust so saved session selection continues correctly
- Keep reverse search query and matched text visible for long history entries
- Keep Unicode file paths aligned in /rewind restore preview so filenames, action, and impact stay on one row.
- Keep the /share research report picker selection visible in short terminals while navigating.
- Prompt-mode Autopilot now waits for blocked Stop-hook continuations before exiting, so follow-up completions are delivered.
- Loading spinners preserve Unicode labels without splitting characters
- MCP authentication warnings no longer repeat during automatic reconnect attempts
- Double-press Escape reliably confirms interrupts even when synchronous UI commits are slow.
- Device-code sign-in no longer restarts after plaintext-storage consent
- Reduce request-size failures for Gemini and Kimi when tool screenshots are included
- Collapsed memory timeline entries show multi-line facts as a single preview row.
- Shared session pages preserve emoji in long titles without replacement characters.
- copilot mcp add rejects invalid --header names and control-character values before saving server settings
- External tool requests no longer time out after 30 minutes while waiting for host responses
- copilot login waits up to 2 minutes for keychain unlock prompts so token saving succeeds after slow unlocks.
- MCP OAuth renewal works when approved permissions are narrower than originally requested
- Saving prompt history preserves entries added from concurrent CLI sessions
- Voice model picker preserves your first arrow-key selection when it opens
- Keep marketplace plugin caches when refresh fails, so transient update errors do not remove working checkouts
- MCP policy warnings no longer list servers you have explicitly disabled
- Ctrl+X b now promotes attached sync shell tasks to the background.
- Changing reasoning effort or context tier on the same model no longer cancels running sidekick tasks.
- Sandboxed commands on macOS no longer create missing denied paths on disk
- Refresh MCP OAuth tokens when idle liveness probes receive invalid_token challenges
- Show a warning when a custom agent name conflicts with a built-in delegated agent
- Source-qualified custom agent tool filters now correctly enable the selected built-in, MCP, and custom tools.
- Installed plugins remain available after moving your Copilot home directory
- MCP OAuth sign-in retries with a fresh callback port when a saved port is refused
- Opening /diff now keeps an immediate Down-arrow keypress so selection moves on first input
- Sandbox denials now recognize Go-style open and dial unix permission errors and suggest the correct path grant.
- Selecting /agent no longer overrides an explicit --reasoning-effort or reports a model change when nothing changed.
- Fix sandboxed Git commands on Windows when Git for Windows is installed in a relocated layout.
- Cancelled /delegate sessions now display as Cancelled in tracking instead of Initializing.
- Scripts the CLI cannot fully parse now require explicit approval instead of being auto-approved.
- Status line waits for folder trust before running Git branch and change checks.
- Rejecting one tool permission in a parallel batch now cancels sibling prompts and carries your feedback for replanning.
- Autopilot resumes background task and subagent completion notifications after a /goal finishes
- Gemini 4 Argon now uses safer token estimates to reduce context-overflow request failures
- Tool-provided images now use canonical media types and convert unsupported GIFs to PNG so requests succeed.
- Gemini 400 invalid request body errors now name the MCP servers whose newly added or changed tools may have caused them.
- Improve incomplete chat-completions handling by surfacing clearer errors and limiting repeated retries
- Autopilot now explains when it stops after reaching its continuation limit and how to continue.
- Resuming a session with `copilot -p` now compacts its history before the new prompt when it is over the compaction threshold, so repeated prompt-mode runs keep the session compacted
- Trim edge separators from MCP namespace names so hosted tool search reliably resolves connector tools in Responses sessions
- Removing an MCP server now also clears its saved enabled or disabled state, so a server added later under the same name starts enabled.
- Assisted mode now reviews individual human messages up to 32,000 characters and fails closed before dispatch when the complete judge request exceeds model context
- Approving a command that uses a path outside the allowed directories also approves that path, for the run or the session you chose, instead of asking twice
- Image prompts continue without errors when vision is disabled by removing image attachments for non-vision models
- Make /restart work for sessions created with --worktree
- Pressing r in /voice models retries loading when the model catalog is empty
- MCP OAuth sign-in registers a new client once the saved dynamically registered client expires, instead of failing with invalid_client until the cache is deleted.
- Organization policies set through the Windows registry can disable Computer Use now.
- Prevent enterprise-disabled plugins from activating during managed-settings startup
- Report WebSocket quota and spending limit errors without retrying them as server failures
- Keypad arrow, Home, End, Page Up/Down, Insert and Delete keys now work in the prompt on terminals that report them with the Kitty keyboard protocol, for example Windows Terminal with NumLock off.
- Finished background sub-agents in /tasks show how long they ran instead of the time until their completion was logged.
- Prompt mode now honors MCP sampling requests when tools are pre-approved with --allow-all-tools or mcp-sampling rules.
- Show the unknown-flag error and suggestion when quoted -p or -i prompts are valid
- Custom agents stay available when runtime updates arrive before the startup agent list fetch.
- Run /pr fix conflicts and /pr fix all even if saving the merge strategy preference fails
- Keep binary attachments intact when retrying after rate limits
- Forked sessions keep SQL todo lists and dependencies after /fork
- CLI startup preserves installed shell completion files when their content is unchanged
- Restore terminal screen and input modes after the CLI process is hard-killed in npm installs
- Show /usage activity graph colors on 256-color terminals
- Sub-agents now honor managed bypass-disable policies for /allow-all.
- Environment variables now expand in /add-dir and /cd paths.
- Managed account policy refresh warnings appear once per outage while automatic retries continue.
- Signed-out sessions stop repeatedly rechecking credentials, reducing CPU use.
- Classic transcript now reflows to the final terminal width after rapid resize bursts under load
- Commands run through env with NAME=value now execute after approval
- Resuming a session at startup no longer shows the fresh-session header or startup tip
- grep tool accepts flag names without a leading dash in tool calls
- Generated images are readable from sandboxed commands and file tools via saved_to paths
- ACP /session cleanup, prune, and delete now work for eligible saved sessions.
- Reloading extensions now stops running extension processes when extensions.mode is disabled.
- MCP sampling requests in headless prompt mode now cancel immediately when no host can respond
- Prompts submitted during local /compact stay queued and send after compaction completes or is cancelled.
- ACP sessions now persist and refresh MCP OAuth grants from Copilot home to avoid repeated browser reauthorization.
- Running /restart after the working directory is deleted now shows a clear error and keeps the CLI running.
- On macOS console hosts, OneAuth sign-in dialogs now open in the foreground.
- Sandbox onboarding now points to /sandbox policy for outbound network status instead of claiming access is allowed
- Trusted non-repository folders apply enabledPlugins in prompt and plugin reload flows
- The CLI no longer stays running indefinitely after finishing when process teardown stalls
- Fix intermittent `Custom agent not found` errors during overlapping custom-agent reloads
- Show armed Ctrl+X leader hints while the footer is busy
- Show the managed-policy bypass-permissions revocation warning only once for unchanged restrictive policy refreshes
- Built-in browser hooks honor activation settings after reconciliation.
- Forked sessions keep file rewind available after resume and restore only post-fork file edits
- Managed plugins restore activation in existing sessions after policy changes during reload.
- MCP tools keep friendly server labels in output while identity-sensitive behavior uses the configured server key.
- Fix Windows Entra broker sign-in to avoid failures when interactive authentication requests overlap
- Interrupted prompt-mode runs now return non-zero exit status in both process and JSON output.
- Preserve Windows path separators in Markdown link targets so rendered links keep the correct local file path
- Improve MCP HTTP discovery reliability by waiting longer before legacy fallback
- Answered ask_user questions show selected option labels in recap messages
- Resume picker no longer shows a temporary startup session above saved conversations
- Use OneAuth as the default Microsoft Entra sign-in path on Windows and macOS
- Keep agent selection at startup and resume quiet, with the selected agent still shown in the footer
- Windows local model downloads install llama.cpp automatically and show engine installation progress.
- /memory show indicates when repository memory scope is unavailable
- Update the built-in browser-use plugin to 0.1.0 with improved setup and browser integration behavior
- Improve Claude token estimation so context budgeting and trimming decisions are more accurate.
- MCP content addressed only to the user is no longer sent to the model, and the interactive CLI shows such images inline, even in collapsed tool calls, or as saved files
- Managed-account policy refresh warnings now include Policy Helper findings and clear once policy resolves
- Support glob patterns in sandbox filesystem deny rules, resolved when each policy is built.
- Use the compact timeline format in `-p` output for tool activity while keeping assistant text unchanged
- Remote sessions let you switch `@` picks between remote workspace and this machine, and pasted images upload correctly.
- /pr completion suggests agentmerge while continuing to accept automerge for compatibility
- Cloud startup now shows repository-cloning progress before initial workspace context persistence finishes.
- Make /exit close the current session instead of the CLI when the Sessions sidebar is open (sidebar.exitClosesSession, on by default), plus opt-in Ctrl+C session closing (sidebar.ctrlCClosesSession, off by default, applies to the confirming second Ctrl+C on an idle empty prompt)
- /add-dir now explains that sandbox read-write grants are session-scoped, subject to managed-policy restrictions, and do not change saved sandbox settings
- The terminal freezes less while large sessions resume
- Resuming local sessions by ID starts faster by resolving local IDs before account lookups
- Plugin and marketplace changes keep the built-in GitHub MCP connection when your credentials are unchanged, and /clear and /new connect it once instead of twice
- Increase default subagent concurrency for non-usage-based billing sessions.
- Model picker no longer shows a Category column, leaving more space for model and pricing details.
- Align /mcp slash-command verbs with the CLI and add ls aliases to list commands.
- Improve account switching and /user list to show account availability and current status.
- Cybersecurity-risk refusals now explain that the session is intact and suggest /rewind and rephrasing the request, instead of a bare "Execution failed" error.
- Sessions search now matches session locations, including local paths and remote environment labels
- Offer a long-context switch option when changing to models with lower default token limits.
- Inline images now work in herdr panes with no setup: the CLI asks herdr's socket API whether its `experimental.kitty_graphics` renderer is on, replacing the `COPILOT_INLINE_IMAGES_HERDR=1` opt-in
- Improved inline image recovery through tmux and stopped queued uploads when images leave the live window
- Busy indicator now shows what a quiet turn is waiting on with elapsed time
- Stop /sandbox from adding a read/write drive root such as C:\ as a path grant on Windows, because it doesn't give sandboxed commands access to the files inside it. Read-Only still works.
- Reopen dismissed background sessions without a long timeout delay
- Respect OS proxy and PAC settings for CLI network requests when explicit proxy environment variables are not set
- Show cloud sessions as Cloud and keep disposable cloud environments out of Sessions tabs
- Improve @ mention workspace file search consistency for Unicode accented names
- New sessions no longer show startup tips under the header.
- Remove retired models from CLI model lists and model picker results

## 1.0.106 - 2026-11-05

- Rex terminals render inline images using Kitty direct placements.
- Add /code command to open the current session in VS Code
- Add a Fusion tier setting to `copilot config`.
- Make /settings open the unified dashboard for all users and add global search across settings and local resources.
- Interactive CLI reports program status to supporting terminals, including when attention is needed.
- Add opt-in session management tools and @mentions for opted-in local sessions
- Add COPILOT_SESSION_CWD for launching and expanding LSP and local MCP server configs
- Add GPT-6.1 Terra as a selectable model under New models when available to your account
- Add a Sandbox extensions setting to run extension processes inside the sandbox
- Add MATS telemetry for Entra authentication through OneAuth, respecting client telemetry opt-out.
- An image removed from the prompt with Ctrl+U, Ctrl+K or Ctrl+W, or replaced by a recalled history entry, is no longer sent with the message, and Ctrl+S can stash the prompt afterwards.
- Pasted text containing NEL, Unicode line or paragraph separators now fills separate prompt lines, and pasted DEL and C1 control characters are dropped, instead of being kept in the prompt and cutting characters off the end of the row.
- In `copilot -p --plan`, the agent is no longer told to suggest Shift+Tab to leave plan mode, which only works in the interactive interface, and is asked to include the plan's key points in its reply instead.
- `copilot --resume <id>` no longer waits with no output and no end when the Copilot task service does not respond; the task lookup now gives up after 10 seconds and resolution continues.
- Sandboxed grep, rg, and glob now report Windows launch failures instead of silent no-match results
- Model picker shows context window size for flat, unpriced, and single-tier models
- Sandboxed local MCP servers respect relative filesystem permissions from the session directory, even when configured with a different working directory.
- PowerShell commands work on Windows when the CLI is installed in a long directory path
- Switching sessions while other sessions are busy no longer crashes the CLI and leaves a blank terminal
- Keep readable image attachments when retrying a prompt that contains a corrupt image
- MCP Entra authentication now falls back to the VS Code registration when Copilot CLI preauthorization is unavailable.
- Sandboxed local MCP servers now start correctly when configured with a relative cwd.
- On Windows, sandboxed sessions in nested Git directories can change to and write at the repository root
- Autopilot no longer starts implementing its own recommendation after a request that only asked for a review or analysis
- Suppress unnecessary MCP reload summaries when plugin servers remain unchanged
- A model request that Copilot's service answers with an empty 404 while under load is now retried instead of ending the turn with "Execution failed: 404".
- `copilot help config` now lists every setting the settings catalog offers, including the ones that were missing from its hand-written text, such as `askUser`, `effortLevel`, `planModel`, `toolSearch` and `worktreeBaseRef`
- ACP clients can switch a session started with --yolo out of autopilot, and allow-all stays on, instead of the switch failing as blocked by policy and a second attempt turning allow-all off.
- The @ file picker now underlines a name with a capital dotted I, such as İstanbul.txt, when the query is typed without the dot, and no longer shortens that row's matched folder.
- The @ file picker now underlines matches in names stored with decomposed accents or found by a query typed without accents, and no longer shortens such a row's matched folder.
- Up and Down in a multi-line prompt keep the column you started from when they pass through a shorter line, instead of leaving the caret near the start of the line.
- Ctrl+Y and /share research skip research folder entries that are not readable files, such as a broken link or a folder named like a report, instead of failing or offering them.
- Show each agent's selection ID in /agent when multiple agents share a display name.
- The edit tool now fails at once on a named pipe, socket or device instead of waiting forever for the other end of a FIFO, which stalled the turn.
- An empty plan.md no longer shows the ctrl+y plan hint or Plan: yes in /session, and ctrl+y opens the research report instead, matching /session plan.
- The footer keeps the "N scheduled", sandbox, YOLO and CI status items whole on narrow terminals by shortening the directory and branch first, instead of cutting the items off the end of the row.
- Pull request, issue and gist details, and their load errors, no longer let escape sequences in titles, names, branches, gist files or server messages restyle the terminal.
- Show the saved paused goal and continuation guidance when resuming an autopilot session.
- Issues and pull requests picked with # are no longer dropped from the message when another one is picked in front of them, and an issue picked twice is sent once.
- `copilot help billing` now says the footer shows the AI credits used in this session (nothing by default on the legacy billing platform), and that the `/statusline` `quota` item is off by default and `ai-used` is on.
- `copilot help config` now says `copyOnSelect` is on by default on macOS, that `/keep-alive` changes only the current session, that `logLevel` is set in the /settings dialog or settings.json rather than `copilot config`, and that `trustedFolders` lives in config.json and is filled by the folder-trust prompt.
- `copilot help environment` now says a `COPILOT_AUTO_TIER` value of "fast" is ignored with a notice rather than rejected, and that `USE_TGREP=true` does not override whether indexed search is available for your account or `USE_BUILTIN_RIPGREP=false`.
- `copilot help config`, `copilot help environment` and `copilot help acp` no longer name the hidden `--prefer-version`, `--server` and `--stdio` options.
- `copilot help limits` shows a status example at the real minimum AI credit limit and says the final-call warning appears when 10% or less of the limit remains
- `copilot help monitoring` now says an `http://` OTLP endpoint disables export only when an OTLP CA certificate or client certificate/key variable is set, not for every `http://` endpoint.
- `copilot help permissions` now documents glob patterns in `write(path)` and `read(path)` rules, lists the `read` and `memory` kinds, and explains that an unscoped `write` rule approves shell output redirection but not the command itself; it no longer says wildcard matching is coming in the future.
- `copilot --help` and `copilot help --help` now list the `acp` help topic, and `copilot help --help` no longer prints its description and topic list with stray indentation.
- Form and settings text fields show the control characters of a stored value, such as an MCP server command, instead of letting them recolor or hide its text.
- Issue and pull request details on the home screen hide HTML comments from the description, as GitHub does, instead of printing template instructions as text
- Issue and pull request details also hide an HTML comment that a blank line splits inside a `<details>` or other HTML block, instead of showing its opening and its text.
- Assistant replies keep angle-bracket words that are not HTML, such as `Vec<String>`, `Set<T>` and `<file>` placeholders, instead of silently dropping them from the sentence.
- Removing a local marketplace now refuses while one of its plugins is enabled, --force also clears that plugin, and /plugin marketplace remove accepts --force before the name.
- A follow-up sent while an earlier one is pending is no longer rejected with "Submission failed" when it mentions a file with a very long number after a colon (`@file:99999999999999999999`).
- The model picker keeps its Context and Reasoning column labels when a search or scroll hides the first model group.
- The /model picker shows token prices in terminals narrower than 64 columns, and the dot leaders start right after each price label.
- `--no-ask-user` and the `askUser` setting now say they remove the `ask_user` question form, and that the agent can still ask questions in its replies; they no longer say the agent stops asking questions.
- The /user switch, environment and /mcp auth pickers, the Run on: status and the Outgoing connections list no longer let escape sequences in names, paths or URLs restyle the terminal.
- Plugin rules with `alwaysApply: false` now stay out of the prompt until you enable them in `/instructions`; before, every session applied them until `/instructions` or `/plugins` was opened.
- /pr shows the pull request's title, labels and branch as written, so a title such as Fix **init**.py exports no longer loses its underscores and turns bold.
- /pr shows a closed or merged draft as Closed or Merged, keeps branch names and labels that contain a | intact, and counts a check run that failed to start or is waiting on an action as failing instead of pending.
- A repository hook file under .github/hooks that cannot be read, or a hook entry in it that is invalid, is now reported with the file and the reason, at startup and after `/cd` into the repository, instead of being skipped silently.
- `/session delete --yes=false` and a mistyped `--yes=<value>` no longer delete the current session, and `/session delete --local-only <id>` now previews that session.
- Completed /ask and /btw answers left open now reappear when you return to their session within the same CLI process.
- copilot skill remove and /skills remove now forget the removed skill's disabled state, so a skill added later under the same name no longer starts disabled.
- When `--ui-server` cannot start its server (port already in use or out of range), the session now shows why instead of starting without it silently
- Sessions where a tool returned a binary result of a type other than image or resource can be resumed again, instead of failing with "Session file is corrupted".
- The SDK's session.workspaces.updateMetadata now renames a session that already has a name, and both it and session.name.set reject names that session creation rejects.
- web_fetch now decodes an XML document (RSS, Atom or other XML) in the encoding its XML declaration names when the server sends no charset, so ISO-8859-1 and other non-UTF-8 feeds no longer reach the model with their accented characters replaced.
- When a Claude model declines a request after it has started a tool call, the fallback retry no longer fails with an unmatched tool_use error and keeps its fallback credit.
- Terminal setup configures every Windows Terminal settings file it finds and correctly detects existing Shift+Enter bindings.
- `copilot login --device-code` now refuses a cleartext `http://` host, as browser sign-in already did: the device code is exchanged for a bearer token there. Use an `https://` host instead.
- Keep /diff output intact for Unicode characters like emoji and supplementary symbols.
- Quick questions now report an explicit error when the model returns no answer text.
- Sandboxed local MCP servers now honor a configured npm_config_cache and can write to that cache when dev-tool access is enabled.
- Allow --continue and --resume to send prompts when resuming a session with no recorded model
- Model picker leaves more room for choices by budgeting each model's details separately
- Show the footer's copy shortcut hint only when copyOnSelect is disabled
- Show the MCP reload confirmation after /cd even when a plugin refresh happens at the same time
- Avoid false "MCP Servers reloaded" notifications during startup when no servers change
- Dismiss the model picker cleanly after resizing the terminal, without leaving stale picker text behind
- Keep the footer's model display up to date after a session resync
- Reduce the wait for the first prompt when multiple MCP servers are unresponsive
- Keep the highlighted microphone selected in /voice devices when refreshing the device list
- Show remote MCP servers that return a bare HTTP 401 in the /mcp auth picker so you can sign in
- Stopping an npm-installed copilot by signal now cancels the active turn and waits for shutdown instead of leaving it running
- Show the MCP reload confirmation after /cd even when a plugin refresh happens at the same time
- Sandboxed commands now grant expected dev-tool access when the tool is invoked via a literal quoted path.
- /chronicle cost reports count each newly recorded model call once, even when its usage event is received again
- Resumed sessions keep shell IDs unique so bash tool calls target the correct shell
- The lsp tool's documentSymbol operation no longer fails, losing every symbol, when a language server reports a symbol's children as null; that symbol is now listed without children
- The /tasks detail view shows recent output for detached shell tasks while they run and after they finish
- MAI-Code-1.1-Flash requests no longer fail with `unsupported_api_for_model` when the model is missing from the model list (for example as a HydraFusion constituent); they now use the Responses API.
- Sandboxed Go builds and tests on Windows reuse the build cache across commands for faster repeat runs.
- LSP rename asks for every file's write permission before changing anything, so declining one file leaves all files untouched. It also no longer corrupts a file the language server lists more than once, keeps inserts at the same position in order, preserves bytes that are not valid UTF-8, and says when it skipped a file create, rename or delete
- Ctrl+V, Alt+V, and Super+V paste clipboard text into the prompt when no attachment is detected
- A HydraFusion turn that cannot retrieve the model catalog now says so, instead of blaming the allowed-model policy
- Sessions without required recovery tools continue automatic compaction instead of failing rollover.
- Returning to an interactive session keeps pending questions instead of auto-answering after visiting an Autopilot session
- apply_patch no longer counts one extra line for each file it adds or deletes, so the timeline summary, permission prompt, /usage and exit summary show the real line counts
- `copilot config` now warns when a value of the wrong type makes settings.json ignored, instead of reading every setting as unset and reporting writes into that file as if they took effect
- Deleting text in front of Chinese, Japanese or Korean characters in the prompt no longer leaves the line garbled until the next edit.
- Markdown output no longer turns colon-delimited text such as file.ts:100:5 or crate::id::Id into emoji.
- A top-level SKILL.md in a skills directory now produces a warning in /skills explaining that subdirectories are resources, not separate skills, and how to load them.
- A message sent while the agent is working that mentions a file or directory (`@path`) is no longer rejected with "Submission failed" when an earlier one is still waiting.
- /keep-alive busy releases sleep prevention once all tracked sessions finish working, including background turns and standalone local-shell commands
- Git URL caches use short paths and diagnose path-length failures. Old caches are copied, not moved, and kept for older CLIs; delete the originals manually when no longer needed.
- ACP session/prompt and session/cancel stop only the active turn, keeping background tasks and shell commands running
- Long conversations now recover from oversized requests by trimming historical reasoning and retrying.
- Prompt before out-of-workspace access through dangling symlinks
- Rewinding and resubmitting a prompt now keeps image and file attachments.
- Sessions recover from unavailable program endpoints and continue answering prompts
- Skill calls explain when model invocation is disabled instead of reporting the skill as not found
- /memory now reports when Memory is disabled for the session by an experiment and clarifies /memory on behavior.
- Warn on stderr when the agent selected with `-p --agent` has frontmatter keys Copilot ignores, and log every agent file's warnings
- Auto mode falls back to a valid default when a saved Efficiency preference is unavailable.
- `/fork` no longer fails with "Failed to copy fork session database" when the session's session.db cannot be read; the fork is created without the todo list, and a fork that does fail no longer leaves a half-created session directory behind.
- Hook config files saved with a UTF-8 byte-order mark, as Windows PowerShell 5 and older Notepad versions write them, are now loaded instead of being skipped with only a log entry.
- /share html exports now keep a numbered list's first number and the checkbox and state of task-list items, and both these exports and rich-text copies keep the text inside a raw HTML block such as <details> instead of dropping it.
- /ide draws IDE and folder names as plain text, one row each, and keeps its title, highlighted row and key hints on screen with a long workspace list or on a short terminal.
- A warning about an invalid entry in an LSP config file now names the server it belongs to, so a file with several servers can be fixed without bisecting it.
- A tool call to an HTTP MCP server that fails with a server error or a dropped connection no longer shows an internal Rust type name in front of the reason.
- An image or file path pasted into a message that starts with an absolute path, such as /var/log/app.log, is now attached instead of being sent as plain text.
- `copilot plugin uninstall` now removes a plugin that `copilot plugin list` still shows after its installed files went missing, instead of reporting that it is not installed
- Question forms show control characters in a prefilled default answer instead of sending its escape sequences to the terminal.
- Pasting two images or documents that share a file name from different folders now attaches both instead of silently sending only the second.
- The /tasks dialog draws each task on one row, so a line break in a task description no longer adds a row that looks like another task, and escape sequences no longer restyle it.
- A ~/ entry in the skillDirectories setting now loads skills from your home directory instead of a folder named ~ in the current directory.
- Model loading now fails faster on unreachable network endpoints and shows connectivity guidance.
- ACP sessions now appear in session history, /chronicle, and session_store_sql results.
- PowerShell approval prompts now explain when full-script review is required for valid commands.
- Session persistence failures now show one error and one recovery notice instead of repeating on every retry.
- `copilot plugin install` now reports a plugin manifest field it ignored, instead of installing a plugin with no skills in silence.
- CLI falls back to direct networking when PAC/WPAD or system proxy resolution fails.
- Fix Windows mouse selection copy so pasted text matches the selected content.
- Box-drawing and block characters in prompts display as entered in the composer and timeline.
- Preserve the draft caret position after command mode so editing continues at the original cursor location
- Sandboxed Hugo commands can use Hugo and Go caches when developer-tool access is enabled
- Managed sandbox policy errors now tell you to contact your administrator and include the failed sandbox test command when it cannot start.
- Sandboxed commands on macOS can read files inside the default Xcode.app bundle.
- ACP mode now honors --agent so the selected agent persona, prompt, and tools are applied at startup.
- Unchanged cached MCP tools remain callable when another tool refreshes while permission is pending
- The Sessions tab and the home tab bar now respond to keys after Ctrl+X / runs /session over a draft with an open slash-command or @ menu, and one Escape closes /ide without clearing that draft.
- File diffs in permission prompts and /diff show control characters from the file as visible symbols instead of letting escape sequences restyle or hide lines.
- The footer draws a git branch name that holds control characters as plain text, so the branch can no longer recolour the footer or set the terminal window title.
- On narrow terminals the footer no longer leaves a stray separator where a hint did not fit or cuts the permission mode mid-name.
- A hook's permission message and the reason a hook queues as the next message no longer pass escape sequences to the terminal, so they cannot hide text or start a link in the hook prompt or the queued-message list.
- MCP, LSP and plugin.json config files saved with a UTF-8 byte-order mark, as Windows PowerShell 5 and older Notepad versions write them, are now loaded instead of being rejected or ignored.
- Command approval prompts and completion notices no longer pass escape sequences from a model-written description to the terminal, so that text cannot be hidden, recolored or made a link.
- `copilot plugin list` and `copilot plugin update` no longer pass control characters from a plugin's name, marketplace or version through to the terminal.
- When a `/settings` JSON value saved from your editor is not valid JSON, the error now shows any control characters it quotes from the file instead of letting them restyle the dialog.
- Changing a setting through `/experimental`, the status line picker, the subagent or extension pickers and similar commands no longer replaces a `settings.json` the CLI cannot read with just that one setting. The change is refused with an error and the file is left untouched.
- Searching a `/share html` export or an exported research report now highlights the text you searched for, instead of a shifted span or a broken emoji, when the conversation contains a capital dotted I (İ).
- Command output in the timeline no longer passes DEL and 8-bit C1 control characters to the terminal, so a file or command output can no longer change the window title or break the output rows; each one is shown as a space.
- Stopping an unknown shell ID fails without stopping a command and directs you to list active shell sessions.
- A failed tool call's error text, such as an MCP server's, no longer passes escape sequences to the terminal, so it cannot hide text or start a link in the failure row.
- The move of an older `$XDG_CONFIG_HOME/.copilot` directory into `~/.copilot` now also brings over your MCP servers, language servers, saved folder permissions, personal instructions, custom agents and skills, and no longer replaces a symlink in `~/.copilot` whose target is missing.
- Copying text on Linux no longer prints "Somebody else owns the clipboard now" over the UI when another app takes the clipboard
- Pressing Backspace to cancel command mode now preserves your draft text.
- Queue manager stays open when pending updates refresh concurrently
- Background Autopilot sessions auto-answer ask_user prompts without requiring you to foreground the session
- Warn when older messages are dropped for context limits and include compaction/truncation events in JSON output.
- /diff uses the active worktree after changing the session working directory
- Custom subagents with private MCP connections no longer start inherited servers excluded by their resolved tool list.
- Prompt for path access when long-option values like --name=/path reference files outside allowed directories
- Keep the Selected marker readable in /settings when screen reader mode is enabled
- Prevent /settings external editor save from overwriting concurrent settings changes
- Local models added from the /model picker now stay under their provider's section when grouped by vendor, instead of moving to Other models
- Unknown root options after a subcommand now suggest moving the option before the subcommand
- New files created with create and apply_patch now follow repository-declared line endings.
- Clicking tool calls in /tasks sub-agent details now expands and collapses their output
- SDK `extensions.discover()` now lists extensions from enabled plugins installed from a local directory marketplace, which sessions already load, and `extensions.enable` accepts them under plugin-only extension policy.
- LSP servers whose fileExtensions keys omit the leading dot (for example "java" instead of ".java") now handle file-based requests instead of reporting that no language server is available.
- Fix grouped grep results so files with names like 2024-01-15 stay correctly attributed in assistant responses
- Footer text selection highlighting stays aligned while transcript lines change
- Shell safety warnings no longer appear twice in the timeline during command approvals.
- Nested subagents inherit and can use MCP tools allowed by the session policy.
- --yolo and --allow-all now take effect when resuming a local session with --resume or --continue
- Expand failed tool-call entries to show complete error output in the timeline.
- Prevent over-limit turns from re-running the same tool calls and instead return the existing prompt-budget error
- Pressing Escape or Ctrl+G dismisses slash-command argument suggestions in one keypress
- Returning from /lsp logs detail keeps the LSP server list visible and preserves the selected server.
- Esc in a question form clears the text in the current field instead of discarding the whole form; press Esc again on an empty field, or Ctrl+C, to cancel
- Keep /diff comment boxes closed beside the scrollbar, and shorten wide or astral file names in their titles without drawing a replacement character.
- In /diff, a mouse click selects the line under the pointer after the view scrolls past wrapped lines, and the scrollbar shows when wrapped lines overflow the view.
- When an MCP server fails to connect, the warning now shows the server's error text as plain text, so escape sequences in it can no longer hide or recolor the warning or split it across extra lines.
- Question forms show control characters in field titles, descriptions and options, and in the answered question row, instead of letting escape sequences hide or restyle that text.
- In `/sandbox`, pressing Enter right after Tab opens a folder in the add-path picker now keeps that folder, and Esc after Tab on an empty path cancels at once.
- The SQL tools no longer hang the session on a query that never finishes: the query stops after 60 seconds with an error, and interrupting it frees the session for the next prompt
- Tool rows and the memory prompt no longer let escape sequences in text the model wrote hide words or add links. Search patterns and memory text show their control characters instead.
- The web fetch permission prompt shows control characters in the requested URL instead of letting escape sequences hide text, add a link or split the URL across lines.
- Commands prefixed with VAR=value or env no longer trigger path-access prompts for non-path API endpoints.
- Company announcements no longer appear twice when repo settings keep or override global announcements
- Attach @mentioned images in -p prompts and reject --attachment image files whose contents are not a valid image
- In copilot -p streaming mode, sub-agent replies now print as complete blocks instead of interleaving mid-token.
- Large-file view guidance references your available search tool, and apply_patch returns a clear error when deleting a missing file.
- Use explicit --model with custom agents unless the agent requires a specific model
- Tool results that arrive before their calls are now ordered correctly and no longer duplicated.
- Open extension picker updates failed extensions from "starting" to "failed".
- Fallback retries now succeed when Claude refusals end with reasoning blocks.
- Show one oversized-request warning with the total removed attachments instead of repeated warnings.
- Ctrl+C copies selected text in ask_user prompts without cancelling the prompt
- PowerShell commands that clear the screen with `cls` or `Clear-Host` no longer fail on Windows or skip the rest of the command
- Fix /cd refusal messages to show only the directory error reason, without internal request names
- Keep configured skills available on the first request during startup reconciliation.
- `includeCoAuthoredBy: false` is now honored in ACP mode (`copilot --acp`), so ACP clients no longer instruct the agent to add a Co-authored-by trailer to commits.
- Targeted /settings commands show the selected setting immediately
- A telemetry-disabled warning raised while resuming a session is saved to the session history, so later events no longer reference a missing parent.
- A BYOK provider key that is not a valid HTTP header value, such as key command output with a status line before the key, is no longer printed in the model error or saved in the session log.
- copilot mcp enable now fails with a clear message for a server the repository disables, instead of reporting success and changing nothing
- A prompt hook that returns an empty modifiedPrompt or modifiedTransformedPrompt no longer sends the model an empty prompt. A hook value that is ignored because it is empty or not a string now shows a warning naming the field.
- `copilot sessions import --name ""` is now rejected as an invalid name in both `--dry-run` and a real import, instead of passing the dry run and then failing with a persistence error.
- A ~/ directory in skillDirectories, COPILOT_SKILLS_DIRS or COPILOT_CUSTOM_INSTRUCTIONS_DIRS now resolves to your home directory, so its skills and instructions load.
- The `.vscode/mcp.json` migration notice now appears in repository subdirectories and after `/cd` into another workspace, and no longer appears for repositories already migrated to `.mcp.json`.
- Skill and background-agent timeline entries now show sanitized, readable errors and results
- Allow /mcp enable and /mcp disable for servers granted GitHub auth at startup
- Gemini models automatically defer tools behind search when requests exceed the 512-function limit.
- Removed repository hook configs no longer block later tool calls in the same session.
- In --autopilot, background task completions that arrive after a run stops are delivered with your next message instead of being dropped.
- Collect debug logs keeps the active invocation and ignores stale completion results
- Resuming a session with an unreadable event log now reports a load error instead of not found
- Copying text on native Windows no longer changes your console code page.
- Keep the selected task visible in /tasks when long lists exceed terminal height
- Signing in to a remote MCP server whose protected resource is a bare origin such as https://mcp.example.com no longer sends the resource with an added trailing slash, which authorization servers that compare it exactly rejected.
- Write remote session handoff cleanup failures to the debug log and show a clear error when no remote session is prepared
- Keep command-mode drafts after accepted commands so you can continue typing immediately.
- Empty sessions no longer flash into the session picker before disappearing
- An @file mention written inside parentheses, brackets, braces, angle brackets, quotes or backticks now attaches the file, and expands correctly in ! shell commands, instead of being silently ignored.
- Custom agents that share a built-in agent's name are no longer offered to the model as a second agent type, since delegating to that name always runs the built-in agent
- The details view in /skills, /plugin and /mcp no longer passes terminal control characters from a skill, plugin or server's metadata through to the terminal; its trust and data blocks now show them escaped.
- Wrapped lines in the `/ide` dialog now continue under their text instead of under the bullet or row number
- After choosing Go back on the startup session-in-use prompt, sessions opened later with `/resume` show the in-use warning again.
- Instruction files whose frontmatter is not valid YAML now keep an applyTo or paths list and excludeAgent, instead of applying to every file, to none, or to an agent they exclude
- A preToolUse hook that returns `"modifiedArgs": null` no longer makes the tool call fail with "Expected JSON object but got null"; null now leaves the arguments unchanged, as it does for the hook's other fields.
- Escape and Ctrl+G leave Ctrl+R reverse search in one press when it was started from a slash command, /cd path or command-mode draft, instead of clearing the draft.
- Pressing Enter on a search with no matches in the session browser or the custom agent picker, or Tab in the agent picker, no longer adds a space to the search text.
- Messages such as the /rename confirmation now show 8-bit control characters from the text they echo as spaces instead of sending them to the terminal.
- `copilot sessions import` now reports a second session header as "Only the first record may be a session header." and an unknown record type as unsupported, instead of asking for a record id and timestamp those lines never needed.
- When the editor opened with Ctrl+E in /settings saves the file and then exits with an error, the edit is now kept in a recovery file and its path is shown, instead of being deleted with a message saying the editor did not save.
- When signed out, the Issues and Pull requests tabs no longer offer a `/` search that could only fail with "Search failed."; `/` there now opens the slash-command picker, as on the Gists tab.
- Keep the /statusline dialog's preview and toggle descriptions inside its border when the sessions sidebar is open.
- The view tool now fails at once on a named pipe, socket or device instead of waiting forever for a FIFO writer, which left non-interactive runs hanging.
- Expanding a tool call with Ctrl+O now shows the values of object and array arguments instead of a `{…}` or `[N items]` placeholder, so MCP calls that take a nested parameters object can be inspected
- Command hooks receive COPILOT_HOOK_DEPTH so hook-launched sessions can stop recursive agentStop chains
- Remote HTTP MCP servers connect through proxies that require Kerberos (Negotiate) authentication.
- Reuse valid saved MCP OAuth credentials for anonymous connections and initial challenges without requiring another sign-in
- On the colorblind theme, unread sessions in the Sessions sidebar and its legend are marked with \* instead of the same blue dot as finished sessions.
- MCP reload now reports one settled connection summary per reconciliation
- Copilot Free signup completes when account setup overlaps model refreshes
- Resuming an autopilot objective no longer starts a duplicate continuation prompt
- /context shows updated usage details after switching models in an active session
- Repository disableAllHooks continues suppressing user hooks after trusted-workspace rebuilds
- Extensions no longer prompt for permission after their connection closes during initialization
- Permission prompts keep your current selection when options update during loading
- Entra sign-in uses the VS Code application registration again by default
- Preserve typed and pasted typeahead input across later cwd loading gates
- Copilot's built-in documentation tool now returns the installed CLI's own commands, flags and help topics instead of an error line about a missing README
- /add-dir and /cd now accept a directory wrapped in quotes, such as a path pasted from a shell or file manager, instead of reporting that it does not exist.
- Assistant replies, other rendered markdown and the expanded Read, Create, Edit and Search rows no longer pass escape sequences and control characters from their text to the terminal, so a reply or a file cannot restyle the timeline or hide its own lines
- The first `@` of a session now highlights the first suggested file instead of the working directory, so Tab or Enter inserts that file. A suggestion you pick with the arrow keys still stays highlighted while results update.
- The busy indicator shortens a long tool name instead of cutting off its elapsed time and output size
- A `!` shell command cancelled after it printed output now shows that output once, instead of repeating it above the cancellation message.
- Canvas windows no longer reappear or revert to an older URL after being closed or updated while a session is still loading
- Code blocks in assistant replies keep their lines and indentation after a line that starts with a triple-backtick code span, a fence line with a language inside another code block, or indented text right after a closing fence, instead of being joined into one line.
- Collapsed tool result previews no longer show a replacement character when an emoji falls where the preview is cut, and wide characters no longer overrun the preview width
- The autopilot completion check label now matches the decision autopilot acts on: a reviewer verdict with non-English text right after the verdict word no longer shows as passed.
- Confirmation dialogs such as "Enable autopilot mode" and "Confirm folder trust" keep their title, highlighted option and key hints on screen in a short terminal
- Ctrl+U and Cmd+Backspace at the start of a prompt whose first line is empty no longer add a blank line
- The terminal cursor no longer stays in an unfocused pane, such as the /config right pane after returning to the sidebar
- A directory name containing escape sequences no longer restyles the session picker Location column, the footer working directory or the /session info Directory row; the path is drawn as plain text
- A long name that wraps beside other text in a row, such as in /extensions manage or the /agent picker, no longer loses a character where it wraps.
- The Getting started box no longer suggests /model in sessions that use a model from your own provider, where /model is not available.
- HTML exports (`/export html`, `/share html`, research reports) and rich text copied with `/copy` keep inline `<br>` line breaks, including in table cells, instead of joining the lines
- The "Agent finished" desktop notification no longer shows a reply from an earlier turn or from another session when a prompt ends without a reply of its own, such as a prompt blocked by a hook.
- The /instructions picker no longer lets terminal escape sequences or line breaks in an instruction file name or plugin name restyle the list or draw extra rows.
- `copilot -p --output-format json` and `copilot workflow run` no longer write 8-bit terminal control characters (C1 and DEL) from model replies, tool output or workflow results raw: they are escaped in the JSON, which parses to the same values, and `workflow run` failure messages on stderr show them as spaces.
- A prompt that starts with a combining accent no longer hides the last typed character or puts the cursor one column too far right; the accent is drawn on the cell before it, as the terminal itself draws it.
- `--max-ai-credits` with `NaN`, `inf` or a number too large to represent now fails with an error that names the value you typed, instead of reporting it as "null".
- Local MCP servers start once per session when the first credential resolves
- An MCP tool title, or tool arguments the model writes, can no longer use 8-bit control characters to erase or redraw the tool approval dialog or the timeline row
- The "Agent finished" desktop notification now shows inline code such as `src/*.ts` as written, keeps spaced-out asterisks such as `2 * 3`, and no longer leaves part of a link's address behind when the address contains parentheses.
- Permission prompts show the control characters in a directory or file name instead of letting its escape sequences restyle the path or its line feeds split the row
- The `/permissions` picker keeps its title, the highlighted mode, the Assisted Permissions security statement and its key hints on screen on short terminals, such as 80x12 or 60x14, instead of pushing the title and the first modes above the top of the screen.
- Plugin rules whose `globs` is a comma-separated string, such as `"*.ts,*.tsx"`, now apply to the files those patterns match instead of never applying.
- In `-p` mode, a sub-agent's streamed reply now ends with a line break, so `--silent` no longer prints it and the main agent's answer as one line and the default output no longer glues it to the front of the task tool's row.
- Typing `?` in Ctrl+R reverse search or at a permission prompt no longer opens quick help, and pressing it twice no longer leaves a stray `?` in the prompt.
- `/remote on` tries again after an earlier attempt failed, instead of reporting "Remote control status: connecting." and doing nothing until the CLI is restarted.
- /rename and /session rename refuse a session name with a double quote or a control character, as --name and /fork already do, instead of storing it.
- A repository's .github/copilot/settings.json can no longer color, hide or add lines to the startup warning or the /settings Problems explanation that reports its invalid settings: keys and values from the file are shown escaped, and a setting's value containing a line feed is no longer shown in the Problems explanation.
- Show unresolved GitHub repositories in /chronicle reindex results when some sessions cannot be synced.
- copilot --resume and --continue now fail at once with the permission error when the session store cannot be read, instead of printing nothing and never exiting.
- Ctrl+C closes a Ctrl+R history search without clearing the prompt you were typing or arming "ctrl+c again to exit", so pressing it twice no longer quits the CLI.
- copilot sandbox ca trust --allow-host '\*' now reports an invalid host rule, like other invalid hosts, instead of an unrelated masked-credential error
- The /sandbox dialog now fits short terminals: it keeps its title, its tabs, the highlighted setting and its key hints on screen and scrolls the settings instead of cutting them off.
- A command scheduled with /after or /every that cannot be scheduled, such as /clear or /exit, now reports in the timeline that it cannot be scheduled when it fires, instead of silently doing nothing.
- With --screen-reader, /plugin, /skills and other labelled lists read their rows and their empty message instead of only the list name
- Under `--screen-reader`, the "User message" label on a sent message stays on one row beside the message instead of breaking into a column of two-letter pieces, and the "Search" label in `/search` and the model picker is now separated from the text you type.
- With `--screen-reader`, the session browser no longer reads the label of its Source tabs twice ("Source: source: current tab").
- With --screen-reader, the home screen no longer goes blank and stops responding in a very small terminal, such as 15 columns by 8 rows.
- A search path naming the working directory with a trailing slash is now shown as the current directory instead of an empty path
- /session delete refuses an unknown option such as --force with a usage error. Before, an unknown option placed before a session ID consumed the ID, and the command deleted the current session without asking.
- With context management tools on, session_history search now matches the conversation text, so a query that contains a line break, a quote or a backslash finds the message it was copied from, and read_item returns the message text instead of its JSON encoding.
- Escape sequences in a session name, branch or working directory no longer restyle rows in the Sessions tab and session pickers, or show up as stray text such as [31m on the Sessions sidebar cards; the text is drawn plain
- /session prune and /session delete-all reject malformed days, unknown flags and stray arguments instead of deleting sessions
- In /settings list editors, an item that wraps onto a second line no longer pulls its text one column left of the other items and against the selection marker
- The /settings value picker no longer draws its options over each other or over its border in short terminals, and keeps the highlighted choice on screen.
- /share file and /share html list a message's images as [Image: name] instead of leaving an image-only message blank, and the HTML page title comes from the first message with text
- Markdown session exports (`--share`, `/share file`, `/share gist`) now show shell commands, search patterns and file paths exactly as they ran: a `*` or `__init__.py` no longer turns into italic or bold text, and a heredoc no longer becomes headings, lists or a code block that swallows the sections after it.
- /share file and /share html no longer keep the quotes around a pasted output path in the file name
- /share research and /share html research add .md or .html to a file path given without an extension, as /share file and /share html already do, and the saved HTML report now carries a link to open it.
- Output from ! shell commands that print terminal hyperlinks or window titles, such as ls --hyperlink=always, is shown in full instead of disappearing along with every later shell result.
- Shell output that redraws a progress line in place, such as `git checkout` or `curl`, now shows the line's final state inside the output once the command finishes, instead of every frame on rows outside it.
- Pressing Enter on a slash command whose arguments follow a non-ASCII space, such as the ideographic space a CJK input method types, now runs the command with those arguments instead of dropping them: `/allow-all off` no longer turns Allow All on.
- Tab-indented files keep their indentation in the expanded file view, in expanded grep and glob results, and in the gist details screen, instead of rendering every line at column 0.
- `copilot workflow run` and `copilot -p` text output now redact `--secret-env-vars` values and recognized tokens in lines a workflow or extension logs, as the JSON output and the final result already did.
- Opening /theme in a terminal 6 columns wide or narrower, or narrowing the terminal while it is open, no longer blanks and freezes the whole session
- The /theme picker keeps the highlighted choice visible in short terminals by hiding the sample preview and scrolling the list.
- Error messages in the timeline no longer lose their last characters, or a wrapped line ending in a path, when they nearly fill the terminal width
- Timeline rows for file tools show the control characters in a file name instead of letting its escape sequences restyle the row or its line feeds split it
- Todo timeline entries show the right status for updates whose title or description contains the word where
- Text cut to fit the terminal, such as a setting value in `/settings`, a cell in the subagent table, or a long objective in the pinned goal panel under `--screen-reader`, now ends in an ellipsis instead of stopping mid-word, so a cut value no longer reads as a complete one.
- An unquoted -p or -i prompt that contains a command name such as update, login or help now gets the quoting hint instead of a parser error about an unknown subcommand.
- The /usage activity graph now places each month label over its own week in Japanese, Chinese and other locales whose month names use wide characters, instead of shifting each label further right.
- In Vim mode, typing an emoji or a math letter in NORMAL mode no longer inserts it into the prompt; it is ignored like any other key that has no command.
- In Vim mode, `t` and `dt` stop before an emoji or conjunct when the target character is part of it, instead of landing on it and deleting it, and `dF` deletes the whole emoji instead of splitting it.
- When `web_fetch` cuts a page at its 10 MiB limit, the model is now told the page was truncated even when the cut falls inside a script, style sheet or HTML comment.
- An invalid server entry in a trusted workspace `.mcp.json`, or a file that is malformed or unreadable, is now reported as an MCP warning in interactive sessions and in `copilot -p` (stderr, or a `session.warning` event with `--output-format json`) instead of the server silently missing; before, only `copilot mcp list` said why.
- /worktree and /move now run after you answer "Yes" to the folder trust prompt for the current session, instead of being refused as waiting for folder trust until the folder was remembered
- Page Up and Page Down move through the settings list again.
- Show "Operation cancelled by user" immediately when you press Ctrl+C, without waiting for cancellation cleanup
- One-line search fields keep emoji intact when moving the cursor and deleting text
- Restart keeps your current /model selection after switching models in-session
- /settings unset now directs hidden subagent array keys to /subagents
- Resumed handoff and compaction timeline text is sanitized to prevent style injection and extra label rows.
- Fix @ file picker match highlighting and path compression for case-expanding Unicode names
- Keep Unicode /diff comments and cursor visible in narrow terminal panes
- Show files with non-ASCII names in /diff local-changes output
- Autopilot says so when it runs with limited permissions because bypass-permissions mode is disabled and assisted approval is not in effect
- Tools that embed the CLI now attach to the session requested with --resume <session id> instead of a temporary one while it loads.
- Connector authorization stays actionable while plugin inventory is loading
- Plugin installs and uninstalls keep unrelated extension processes running in active sessions.
- Keep MCP registry forms and review summaries readable by sanitizing labels and truncating on grapheme boundaries
- /diff shows each file's own patch when file names include glob characters or start with a colon
- Keep @ file completion suggestions open when navigating folders with spaces
- Tool calls that finish after you abort now show their final completion status in the timeline
- Keep tab bar arrows and visible tabs on one row in narrow ask-user forms
- Fix /share messaging for sessions without a GitHub repository to clearly report creator-only access
- /context correctly separates custom instructions from the system prompt
- Tools run on the first prompt even when ambient GitHub login finishes after the turn starts
- Pressing Ctrl+C during startup on Windows now exits cleanly and runs shutdown before the TUI mounts.
- Auto model routing now preserves your selected Auto tier when account policy refreshes during startup
- `copilot help config` now says `autoUpdate` defaults to off in CI environments and that non-interactive `-p` runs start with memory off unless `--enable-memory` is passed
- Installing plugins from different GitHub or URL sources keeps separate cache directories.
- Keep previously approved directories accessible after turning allow-all off and changing cwd
- MCP servers no longer reload when plugin activation fingerprints change without changing active plugins or trust.
- Retry /voice on after a voice model load failure without toggling /voice off first
- Resuming a remote session locally no longer requires a clean working tree: uncommitted changes stay in place, and the branch checkout stops only if it would overwrite them
- Enforce listed choices in MCP enum and multi-select prompts so tool calls submit valid values.
- Non-vision models now get an explicit note when a tool returns an image that is not sent.
- Reopening a settings enum editor keeps the cursor on the saved value
- Terminal setup prompt defaults to No so pressing Enter on a first prompt does not change keybindings.
- `copilot plugin list` shows a plugin that managed policy enables as enabled instead of `[disabled]`.
- In cloud sessions, /chronicle standup now checks local history before reporting no recent activity
- Browser sign-in lets you press any key to copy the sign-in link and reopen your browser.
- Mouse wheel scrolls the timeline while the /ask quick question box is open
- Keep Markdown table layout stable while long link URLs stream in replies
- Backspace works correctly in Windows console editors opened with Ctrl+G
- ACP sessions include skills from live local marketplace plugins in /skills list and available commands.
- Ctrl+D while typing an answer in a question form now deletes the character under the cursor instead of declining the form and discarding the answer.
- Keep winget launcher symlinks intact when running `copilot update` on Windows
- Fix caret placement after rendering at the terminal's last column
- Plugin uninstall on Windows now explains when another app is using a plugin file and how to resolve it.
- Rejected prompt submissions are saved to command history so you can press Up Arrow to resend.
- Local plugins with matching directory names now install into separate cache directories.
- Keep the /settings and /agent search carets at the cursor when long queries wrap, so no query character is hidden.
- Rejected working-directory changes now keep tools and shell commands in the current directory
- Resuming a session no longer gets stuck as in use after a crashed process PID is reused.
- Keep externally edited prompt text in a recovery file when the editor exits with an error
- Submitting /ask or /btw while scrolled up keeps your place in the timeline
- Pressing Enter on /quit or /exit now exits immediately while a turn is running
- Running agents in /workflows now show their current activity in run details.
- Install PyPI MCP registry servers with pinned package versions
- MCP stdio requests fail immediately when a response exceeds the 16 MiB line limit.
- Large pastes saved in the same millisecond on one session now each get their own file instead of overwriting each other.
- When the session folder is deleted mid-session, a `!` shell command now says the working directory no longer exists instead of reporting `GenericFailure, No such file or directory`.
- Fix URL permission prompts to keep ${VAR} placeholders in extracted URLs
- Resumed renamed sessions now show the correct /share heading instead of New session
- MCP servers dashboard keeps your active search and selection while startup authentication resolves
- A remote session started outside a GitHub repository now says that it is not linked to one, instead of reporting success with no mention of it
- Clicking or hovering a timeline entry no longer targets the entry below it when a word-wrapped line above paints more rows than its width divides into
- With --screen-reader, failed and rejected tool calls, errors such as an unknown command, and warnings now begin with "Error:" or "Warning:" instead of reading like any other message.
- /resume <session-id> foregrounds an already running background session instead of showing it twice on exit
- An HTTP MCP server that accepts connections but never answers now holds startup for its connection timeout once, instead of three times over
- Saving MCP server changes preserves symlinked mcp-config.json files and updates the symlink target.
- Keep /skills add, remove, and reload in sync with session skills and report refresh failures immediately
- apply_patch keeps the line ending of every line it does not change in a file that mixes LF and CRLF endings, instead of rewriting the whole file to the ending of its first few lines.
- `COPILOT_PROVIDER_GHES_HOST` now accepts the instance's browser address, such as `https://ghes.example.com/`, instead of failing with a malformed `https://https//...` URL, and a value that is not a host name fails with an error explaining the expected format.
- Text pasted over several lines after `/clear`, `/new`, `/ask`, `/delegate` or `/diagnose` keeps its line breaks and indentation instead of reaching the model as one line
- A copilot -p run stopped by Ctrl+C or a signal now finishes writing the session's shutdown record (usage and code-change totals) before it exits
- A session.resume request whose params are not a JSON object now fails with an error instead of crashing the copilot --server process
- web_fetch now decodes pages in the character encoding they declare (Content-Type charset or a meta tag), so ISO-8859-1, windows-1252 and other non-UTF-8 pages no longer reach the model with their accented characters replaced.
- Session picker closes immediately after a /resume switch commits
- Fix clipboard copy on WSL by running clip.exe with compatible cmd.exe arguments
- Generated images now save correctly on filesystems without hard-link support
- Return the original refusal when an organization disables a Claude fallback model
- Blocked MCP server warnings now include the specific registry failure reason.
- Rewind keeps turns where agents edit files above the capture size limit
- Reopening a recently closed local session no longer stalls for up to 30 seconds
- Sources a tool returns for citations are kept with the tool result, so Claude can still cite them after a session is resumed
- Directories added with --add-dir or /add-dir now load skills from .agents/skills and .claude/skills, and custom agents from .claude/agents.
- Auto mode no longer repeats the same model explanation when routing checks keep the model unchanged.
- Detected az commands can access Azure CLI configuration in sandbox when allowDevToolAccess is enabled
- Settings array editor keeps the title, active input, and action hints visible in small terminals
- Show the device policy warning after token authentication when --yolo is disabled by managed policy
- Shell completion for --model suggests the fusion alias
- Keep Auto tier details current when provider labels repeat in the model picker.
- Linux and macOS ignore Windows-absolute deniedPaths, readonlyPaths, and readwritePaths entries in sandbox policies
- Sandbox proxy and runtime checks use allowLocalNetwork only for loopback; private-network destinations follow allowOutbound and host rules
- Pressing Enter in path-access prompts now grants one-time access by default
- Wrapped text no longer starts the next row with an extra leading space in CLI dialogs
- Timeline entries now show running shell calls correctly and summarize compact tool output more clearly.
- A recalled prompt stays in the composer when Up is pressed again, instead of being replaced by a prompt that is still queued
- Markdown tables render inline <br> tags as line breaks inside cells.
- Tool-result image previews appear only when their tool call is expanded
- Show Ctrl+C as the default interrupt shortcut in the busy status hint
- copilot update and /update persist explicit stable or prerelease channel selections for future update checks
- Keep your selected mode during session switches instead of reverting to an older mode
- CLI config commands now wait for SDK shutdown before exit and preserve the command exit status.
- Recall misspelled slash commands with Up to correct them while the agent is working
- Account switching now waits for managed policy checks before sending prompts
- Subagents respect includeCoAuthoredBy when composing git commit messages.
- Prevent generation-check lock timeouts from permanently breaking /tasks and subagent interactions in long sessions
- /add-dir now adds the directory exactly as typed when its name contains repeated spaces or tabs, instead of a similarly named directory with single spaces.
- /chronicle reindex skips a saved checkpoint it cannot read and indexes the remaining sessions, instead of silently leaving them out while reporting the reindex as complete.
- Tab completion of copilot config keys now works in bash after root options written as --option=value, and in bash and zsh after a bare --sync-session
- copilot config allowedUrls and deniedUrls now refuse a URL pattern the CLI cannot apply, as --allow-url and --deny-url do, instead of saving a rule that every start ignores
- MCP OAuth dynamic client registration now includes the scope the CLI will request, for authorization servers that limit a client to the scope it registered with
- When the session folder is deleted mid-session, bash, glob and grep now say the working directory no longer exists instead of reporting a bare OS error or a ripgrep failure.
- /diff now lists new files whose names contain accented or other non-ASCII characters, double quotes or backslashes by their real names, with their added badge, instead of git escape codes such as caf\303\251.md
- In the /every schedule manager, x now removes the highlighted schedule even after a one-shot schedule above it fires, instead of removing the next schedule in the list
- --excluded-tools is no longer ignored when --available-tools is also set; an excluded tool is now removed even if the allowlist names it.
- /extensions mode now reports when the chosen mode cannot be saved or applied, instead of closing as if the change was accepted while the previous mode keeps running.
- A file edit that fails on a missing file, a read-only file or a directory no longer sends the whole edit back to the model; the error names the command, the path and the cause.
- /fleet, /research, /review, /rubber-duck, /security-review and /blame keep a multi-line prompt's line breaks, indentation and spacing instead of flattening it into one line
- The grep tool's head_limit now trims the list of files in count and files-with-matches modes without altering per-file counts, and rejects zero, negative and fractional values instead of reporting no matches
- copilot help no longer crashes with a stack trace when its output is piped to a command that exits early
- /ide now reports when a settings toggle cannot be saved, instead of showing the change as applied while settings.json keeps the old value.
- A user message whose only content is an image, such as one brought in with `copilot sessions import`, is now shown in the conversation with its image when the session is resumed
- copilot sessions import and copilot memories import with --output json now escape C1 control characters from the imported file instead of writing them to the terminal raw
- @-imports in AGENTS.md, CLAUDE.md and copilot-instructions.md now follow Markdown code fence rules, so an import shown inside a nested code example is no longer pulled into the instructions and a real import after such an example is no longer dropped
- `copilot instruction list` reports a repository's own .github/instructions rule files as repository instructions when run from the repository root
- `/list-dirs` and `/add-dir` show a directory name that contains a line break on one row, with the break escaped, instead of splitting it into a row that looks like another directory
- --log-dir now expands a leading ~ to the home directory, instead of creating a directory named ~ in the current directory.
- Sign-in refuses a mistyped or non-https host (such as https:/tenant.ghe.com or ssh://tenant.ghe.com) instead of signing in against the scheme name as a host
- MCP detail view no longer shows a false 'not connected' error for uninstalled catalog entries, and shows connecting or disabled for installed servers in those states
- copilot mcp list, get and add with --json now escape C1 control characters from a server's command, arguments and environment variable names instead of writing them to the terminal raw
- A local MCP server that cannot start now names its missing working directory or command, instead of showing the same "No such file or directory" error, printed twice, for either case.
- `copilot plugin list` reports an invalid config file as one error line instead of crashing with a source dump
- `copilot plugin update --all` reports an invalid config file as one error line instead of crashing with a source dump
- copilot config proxyUrl now refuses a proxy URL that requests cannot use (an unsupported scheme such as socks:// or ftp://, a missing host, or an invalid port) and names the setting, instead of saving a value that made the CLI connect directly or fail every request
- The restore interrupted sessions picker no longer lets keystrokes reach the Sessions sidebar or app shortcuts underneath it, so typing in it cannot spawn sessions and Ctrl+D no longer quits the CLI.
- The /settings Problems tab now reports a settings value that is silently ignored, such as an out-of-range commandHistoryMaxSize, instead of saying there are no problems
- The /settings Problems tab shows unrecognised settings keys as inert escaped text, so a key in a repository settings file can no longer style the screen or forge extra rows
- The selected card in the Sessions sidebar now shows its working spinner, plan-mode dot and unread dot on 256-colour and light terminals with the GitHub theme, instead of drawing them in the card's own blue
- Keep resumed transcript position stable while older entries finish rendering.
- Keep /settings search results, selected values, and navigation visible when descriptions are long
- Mouse text selection in local tmux sessions also updates the host clipboard backend
- Vim mode word motions and operators (w, b, e, dw, cw) no longer split words at accented or other non-ASCII letters
- In Vim mode, ~ leaves ß and other letters without a one-letter uppercase unchanged, as Vim does, instead of growing the prompt and toggling the wrong letter next
- Update permission failures include actionable reinstall and PATH guidance
- /copy keeps successful plain-text clipboard copies and warns when text is sent only to the terminal
- Keep the /theme picker layout within the visible pane in split views
- Diff view keeps Unicode search highlighting accurate and preserves distinguishing filename suffixes in narrow layouts
- Commands like --help, version, mcp list, and skill list no longer fail when piped to head or grep -q
- Sessions and memories import now accept quoted ~/ paths, including session --working-directory values.
- SQL timeline now shows todo titles, correct dependency direction, and complete affected IDs.
- Vim mode motions and edits correctly treat pasted blocks and emoji as single units.
- Issue mention picker preserves Unicode titles and highlights matching text correctly
- copilot config now rejects commandHistoryMaxSize values outside 1 to 1000
- Preserve decimal precision when adjusting numeric form fields in MCP elicitation prompts
- Fix @ file picker to match Unicode file names across composed and decomposed spellings
- Keep the composer cursor hidden after closing /model while the terminal is unfocused
- Keep /chronicle command names and the active selection visible in narrow and short terminals
- MCP form string length validation now counts Unicode characters correctly.
- Backspace in Ctrl+R reverse search deletes full Unicode characters and keeps the last match visible
- Slash-command picker preserves command suffixes and highlights visible description matches
- Prompt mode now prints autopilot task_complete summaries when they carry the final answer.
- sessions import and memories import accept JSONL files with a UTF-8 BOM
- Cancelling /compact with Esc Esc shows "Compaction Cancelled" instead of a failure message
- In --screen-reader mode, sidebar header buttons click correctly and no longer shift layout on focus.
- VS Code terminal setup preserves empty or comment-only keybindings files and leaves malformed JSON unchanged.
- Keep rewind previews and restore actions inside the conversation pane on narrow terminals.
- Settings saved to config.json are no longer lost when another program briefly has the file open on Windows
- Trusted non-git folders now load skills from repo-enabled plugins.
- Prompt mode warns when untrusted folders skip repository hooks or workspace MCP servers.
- Remote export now blocks cloud session creation when org storage policy is disabled or unavailable
- Show per-file added and removed line counts in completed patch summaries
- Custom agents that declare `search` or `web` aliases now receive the corresponding search and web tools.
- Keep the original refusal response when a fallback model is unavailable during retry
- Sessions authenticated through GitHub CLI recover from expired access tokens without restarting or changing the selected account
- Recover prompt submission after startup model loading fails once model selection succeeds
- Gemini tool calls work when MCP server names include unsupported characters
- Read-only sandbox denials now correctly trigger bypass guidance for failed global installs.
- Autopilot no longer reopens the AI-credit pause dialog from delayed state updates
- Tool results preserve exact source text so follow-up edits and responses stay accurate.
- Pending-work resume now runs post-tool hooks for completed external tools and emits a safe result when post-tool processing fails.
- Bare `copilot -r` returns to Sessions after folder trust so saved session selection continues correctly
- Keep reverse search query and matched text visible for long history entries
- Keep Unicode file paths aligned in /rewind restore preview so filenames, action, and impact stay on one row.
- Keep the /share research report picker selection visible in short terminals while navigating.
- Prompt-mode Autopilot now waits for blocked Stop-hook continuations before exiting, so follow-up completions are delivered.
- Loading spinners preserve Unicode labels without splitting characters
- MCP authentication warnings no longer repeat during automatic reconnect attempts
- Double-press Escape reliably confirms interrupts even when synchronous UI commits are slow.
- Device-code sign-in no longer restarts after plaintext-storage consent
- Reduce request-size failures for Gemini and Kimi when tool screenshots are included
- Collapsed memory timeline entries show multi-line facts as a single preview row.
- Shared session pages preserve emoji in long titles without replacement characters.
- copilot mcp add rejects invalid --header names and control-character values before saving server settings
- External tool requests no longer time out after 30 minutes while waiting for host responses
- copilot login waits up to 2 minutes for keychain unlock prompts so token saving succeeds after slow unlocks.
- MCP OAuth renewal works when approved permissions are narrower than originally requested
- Saving prompt history preserves entries added from concurrent CLI sessions
- Voice model picker preserves your first arrow-key selection when it opens
- Keep marketplace plugin caches when refresh fails, so transient update errors do not remove working checkouts
- MCP policy warnings no longer list servers you have explicitly disabled
- Ctrl+X b now promotes attached sync shell tasks to the background.
- Changing reasoning effort or context tier on the same model no longer cancels running sidekick tasks.
- Sandboxed commands on macOS no longer create missing denied paths on disk
- Refresh MCP OAuth tokens when idle liveness probes receive invalid_token challenges
- Show a warning when a custom agent name conflicts with a built-in delegated agent
- Source-qualified custom agent tool filters now correctly enable the selected built-in, MCP, and custom tools.
- Installed plugins remain available after moving your Copilot home directory
- MCP OAuth sign-in retries with a fresh callback port when a saved port is refused
- Opening /diff now keeps an immediate Down-arrow keypress so selection moves on first input
- Sandbox denials now recognize Go-style open and dial unix permission errors and suggest the correct path grant.
- Selecting /agent no longer overrides an explicit --reasoning-effort or reports a model change when nothing changed.
- Fix sandboxed Git commands on Windows when Git for Windows is installed in a relocated layout.
- Cancelled /delegate sessions now display as Cancelled in tracking instead of Initializing.
- Scripts the CLI cannot fully parse now require explicit approval instead of being auto-approved.
- Status line waits for folder trust before running Git branch and change checks.
- Rejecting one tool permission in a parallel batch now cancels sibling prompts and carries your feedback for replanning.
- Autopilot resumes background task and subagent completion notifications after a /goal finishes
- Gemini 4 Argon now uses safer token estimates to reduce context-overflow request failures
- Tool-provided images now use canonical media types and convert unsupported GIFs to PNG so requests succeed.
- Gemini 400 invalid request body errors now name the MCP servers whose newly added or changed tools may have caused them.
- Improve incomplete chat-completions handling by surfacing clearer errors and limiting repeated retries
- Autopilot now explains when it stops after reaching its continuation limit and how to continue.
- Resuming a session with `copilot -p` now compacts its history before the new prompt when it is over the compaction threshold, so repeated prompt-mode runs keep the session compacted
- Trim edge separators from MCP namespace names so hosted tool search reliably resolves connector tools in Responses sessions
- Removing an MCP server now also clears its saved enabled or disabled state, so a server added later under the same name starts enabled.
- Assisted mode now reviews individual human messages up to 32,000 characters and fails closed before dispatch when the complete judge request exceeds model context
- Approving a command that uses a path outside the allowed directories also approves that path, for the run or the session you chose, instead of asking twice
- Image prompts continue without errors when vision is disabled by removing image attachments for non-vision models
- Make /restart work for sessions created with --worktree
- Pressing r in /voice models retries loading when the model catalog is empty
- MCP OAuth sign-in registers a new client once the saved dynamically registered client expires, instead of failing with invalid_client until the cache is deleted.
- Organization policies set through the Windows registry can disable Computer Use now.
- Prevent enterprise-disabled plugins from activating during managed-settings startup
- Report WebSocket quota and spending limit errors without retrying them as server failures
- Keypad arrow, Home, End, Page Up/Down, Insert and Delete keys now work in the prompt on terminals that report them with the Kitty keyboard protocol, for example Windows Terminal with NumLock off.
- Finished background sub-agents in /tasks show how long they ran instead of the time until their completion was logged.
- Prompt mode now honors MCP sampling requests when tools are pre-approved with --allow-all-tools or mcp-sampling rules.
- Show the unknown-flag error and suggestion when quoted -p or -i prompts are valid
- Custom agents stay available when runtime updates arrive before the startup agent list fetch.
- Run /pr fix conflicts and /pr fix all even if saving the merge strategy preference fails
- Keep binary attachments intact when retrying after rate limits
- Forked sessions keep SQL todo lists and dependencies after /fork
- CLI startup preserves installed shell completion files when their content is unchanged
- Restore terminal screen and input modes after the CLI process is hard-killed in npm installs
- Show /usage activity graph colors on 256-color terminals
- Sub-agents now honor managed bypass-disable policies for /allow-all.
- Environment variables now expand in /add-dir and /cd paths.
- Managed account policy refresh warnings appear once per outage while automatic retries continue.
- Signed-out sessions stop repeatedly rechecking credentials, reducing CPU use.
- Classic transcript now reflows to the final terminal width after rapid resize bursts under load
- Commands run through env with NAME=value now execute after approval
- Resuming a session at startup no longer shows the fresh-session header or startup tip
- grep tool accepts flag names without a leading dash in tool calls
- Generated images are readable from sandboxed commands and file tools via saved_to paths
- ACP /session cleanup, prune, and delete now work for eligible saved sessions.
- Reloading extensions now stops running extension processes when extensions.mode is disabled.
- MCP sampling requests in headless prompt mode now cancel immediately when no host can respond
- Prompts submitted during local /compact stay queued and send after compaction completes or is cancelled.
- ACP sessions now persist and refresh MCP OAuth grants from Copilot home to avoid repeated browser reauthorization.
- Running /restart after the working directory is deleted now shows a clear error and keeps the CLI running.
- On macOS console hosts, OneAuth sign-in dialogs now open in the foreground.
- Sandbox onboarding now points to /sandbox policy for outbound network status instead of claiming access is allowed
- Trusted non-repository folders apply enabledPlugins in prompt and plugin reload flows
- The CLI no longer stays running indefinitely after finishing when process teardown stalls
- Fix intermittent `Custom agent not found` errors during overlapping custom-agent reloads
- Show armed Ctrl+X leader hints while the footer is busy
- Show the managed-policy bypass-permissions revocation warning only once for unchanged restrictive policy refreshes
- Built-in browser hooks honor activation settings after reconciliation.
- Forked sessions keep file rewind available after resume and restore only post-fork file edits
- Managed plugins restore activation in existing sessions after policy changes during reload.
- MCP tools keep friendly server labels in output while identity-sensitive behavior uses the configured server key.
- Fix Windows Entra broker sign-in to avoid failures when interactive authentication requests overlap
- Interrupted prompt-mode runs now return non-zero exit status in both process and JSON output.
- Preserve Windows path separators in Markdown link targets so rendered links keep the correct local file path
- Improve MCP HTTP discovery reliability by waiting longer before legacy fallback
- Answered ask_user questions show selected option labels in recap messages
- Resume picker no longer shows a temporary startup session above saved conversations
- Use OneAuth as the default Microsoft Entra sign-in path on Windows and macOS
- Keep agent selection at startup and resume quiet, with the selected agent still shown in the footer
- Windows local model downloads install llama.cpp automatically and show engine installation progress.
- /memory show indicates when repository memory scope is unavailable
- Update the built-in browser-use plugin to 0.1.0 with improved setup and browser integration behavior
- Improve Claude token estimation so context budgeting and trimming decisions are more accurate.
- MCP content addressed only to the user is no longer sent to the model, and the interactive CLI shows such images inline, even in collapsed tool calls, or as saved files
- Managed-account policy refresh warnings now include Policy Helper findings and clear once policy resolves
- Support glob patterns in sandbox filesystem deny rules, resolved when each policy is built.
- Use the compact timeline format in `-p` output for tool activity while keeping assistant text unchanged
- Remote sessions let you switch `@` picks between remote workspace and this machine, and pasted images upload correctly.
- /pr completion suggests agentmerge while continuing to accept automerge for compatibility
- Cloud startup now shows repository-cloning progress before initial workspace context persistence finishes.
- Make /exit close the current session instead of the CLI when the Sessions sidebar is open (sidebar.exitClosesSession, on by default), plus opt-in Ctrl+C session closing (sidebar.ctrlCClosesSession, off by default, applies to the confirming second Ctrl+C on an idle empty prompt)
- /add-dir now explains that sandbox read-write grants are session-scoped, subject to managed-policy restrictions, and do not change saved sandbox settings
- The terminal freezes less while large sessions resume
- Resuming local sessions by ID starts faster by resolving local IDs before account lookups
- Plugin and marketplace changes keep the built-in GitHub MCP connection when your credentials are unchanged, and /clear and /new connect it once instead of twice
- Increase default subagent concurrency for non-usage-based billing sessions.
- Model picker no longer shows a Category column, leaving more space for model and pricing details.
- Align /mcp slash-command verbs with the CLI and add ls aliases to list commands.
- Improve account switching and /user list to show account availability and current status.
- Cybersecurity-risk refusals now explain that the session is intact and suggest /rewind and rephrasing the request, instead of a bare "Execution failed" error.
- Sessions search now matches session locations, including local paths and remote environment labels
- Offer a long-context switch option when changing to models with lower default token limits.
- Inline images now work in herdr panes with no setup: the CLI asks herdr's socket API whether its `experimental.kitty_graphics` renderer is on, replacing the `COPILOT_INLINE_IMAGES_HERDR=1` opt-in
- Improved inline image recovery through tmux and stopped queued uploads when images leave the live window
- Busy indicator now shows what a quiet turn is waiting on with elapsed time
- Stop /sandbox from adding a read/write drive root such as C:\ as a path grant on Windows, because it doesn't give sandboxed commands access to the files inside it. Read-Only still works.
- Reopen dismissed background sessions without a long timeout delay
- Respect OS proxy and PAC settings for CLI network requests when explicit proxy environment variables are not set
- Show cloud sessions as Cloud and keep disposable cloud environments out of Sessions tabs
- Improve @ mention workspace file search consistency for Unicode accented names
- New sessions no longer show startup tips under the header.
- Remove retired models from CLI model lists and model picker results

## 1.0.105 - 2026-10-27

- Selecting Copilot Fusion High or Max in /model now works from long-context sessions

## 1.0.104 - 2026-10-27

- Managed model "fusion" now starts sessions on Auto and applies fusionTier settings
- Interactive and SDK Autopilot sessions keep waiting for attached background tasks instead of stopping after COPILOT_TASK_WAIT_TIMEOUT_SECONDS; `-p --autopilot` still honors it
- When a saved Auto preference is no longer available, Auto falls back to its default preference instead of failing each turn
- Assisted Permissions are available without enabling experimental mode.

## 1.0.103 - 2026-10-22

- Clicking a completed response code block copies its original code when enabled.
- ACP sessions now honor saved sandbox settings and --sandbox/--no-sandbox flags, including on resume.
- Cloud replies keep full text when the CLI reconnects after a dropped connection
- Sessions browser shows a session's recorded title instead of a generic Session N fallback when available
- Model-specific default Responses verbosity now applies correctly for GPT-5 models unless session verbosity is explicitly set
- Allow dnx commands to use existing .NET and NuGet sandbox grants when developer-tool access is enabled
- Windows dev-tool shims like npm.cmd now receive the same sandbox grants as npm.
- Gemini tool calls now avoid 400 schema validation errors for nullable and enum fields
- Resume sessions under mandatory managed model defaults without rejecting saved preferences
- Hash mention suggestions refresh automatically when the GitHub client becomes ready
- Reuse cached local MCP tool snapshots across registered Git worktrees in one repository
- Improve remote launch options with clearer hosting/connection flags and retire legacy --remote/--no-remote startup flags

## 1.0.102 - 2026-10-21

- Prompt mode now honors managed Auto model selection for -p and piped stdin runs
- Subagents honor custom and MCP tool approvals, avoiding duplicate permission prompts and allowing inherited workflows to run
- Plugin marketplaces accept git-subdir sources and long plugin descriptions
- Fish shell completion works when aliases include option aliases like --effort
- Chats no longer get blocked by organization plugin preparation while sending messages
- Long-running sandboxed commands continue running reliably past 10 seconds
- Replies cut off by a provider overload error retry with backoff and show the provider's message and request ID
- Sandboxed network traffic now honors NO_PROXY and ALL_PROXY when inheriting host proxy settings

## 1.0.101 - 2026-10-20

- Add native structured output for dynamic workflow subagents on supported models
- Add assistedApprovalInstructions setting to guide Assisted Permissions confirmation decisions
- Shell commands that create and then enter a directory now request path approval instead of being denied early.
- Headless and SDK sessions without an OAuth handler skip MCP connections when saved tokens require sign-in, while renewable grants still connect.
- macOS sandboxed commands can connect directly to localhost TCP services when local access is enabled and no host filters apply.
- Local models and loopback providers in providers.json no longer block Auto, your saved model or the default model when signed in to Copilot
- Explicit Entra MCP sign-in now recovers from rejected cached tokens by continuing to interactive sign-in.
- Switching only reasoning effort no longer forces compaction in over-budget sessions.
- Copy keys now reliably copy mouse selections even when pressed immediately after dragging.
- Cancel abandoned Microsoft sign-in flows so retries start cleanly
- Configured MCP inventory reads no longer fail when startup state is unchanged
- Google models now avoid repeated request rewrites when screenshot-heavy sessions exceed image limits, reducing extra token usage.
- Install Team-assigned plugins from Team-defined GitHub marketplaces
- Extension capability requests use explicit approval instead of the Assisted judge
- Shared MCP auth errors point to your client's sign-in settings; CLI authentication warnings still show /mcp auth.
- Switching from GPT models to Gemini no longer fails when earlier turns include custom tool calls
- Google model requests now respect registry image limits to avoid image-count request failures
- The first prompt no longer hangs silently when no model is selected at startup; the CLI now asks you to pick one with /model and keeps your prompt
- /usage now shows just the model name for BYOK and other rows without a provider label instead of "Unknown provider"
- Cancelling an admission-gated prompt now re-enables Enter without requiring extra typing while background work continues.
- Model picker marks your administrator-managed model as the default when it is available
- Preserve MCP PNG images that include ICC color profiles instead of omitting them
- Windows shell commands start reliably in restored sessions and clean up orphaned child processes
- Switching to HydraFusion compacts only when the routed model actually needs it
- CLI model lists refresh after endpoint updates instead of staying stale or empty
- Windows taskbar icon staging avoids concurrent temp-file collisions so icon presence remains stable across launches.
- Resuming a session shows the conversation sooner without waiting for placeholder environment setup
- Starting a session with sandboxed MCP servers now avoids unnecessary restarts and responds faster.
- Allow /config and /settings to set and unset showReasoning
- Permission approval prompts explain escalation causes and show a request-specific diagnosis command

## 1.0.100 - 2026-10-19

- Add --disable-client-telemetry flag to turn off client telemetry uploads from the CLI
- Add --trust-folder for one-off prompt-mode sessions started with -p or piped stdin
- Install verified Skills and plugins from GitHub install links via copilot plugin install "ghapp://air/install?..."
- Open /share without arguments to view a full-screen action menu for sharing the current session
- Sandbox host-rule traffic now honors HTTPS_PROXY and HTTP_PROXY when no sandbox proxy is configured
- Voice dictation no longer inserts language markers like <en-US> into transcript text
- Managed plugins update activation in existing sessions when managed policy changes
- Sessions no longer stall for minutes when an MCP server hangs while loading tools.
- Gemini tool calls no longer fail when array parameters define enum values
- Gemini chats no longer fail after earlier tool results contain no readable content.
- Sandboxed shell commands now explain credential-proxy certificate trust failures and can offer an approved rerun outside the sandbox.
- Keep saved /diff review comments when reopening an unchanged diff in the same session, with an explicit discard action.
- Plugin enable, disable, update, and uninstall actions now route reliably after plugin inventory refreshes.
- Reasoning-only max-token responses no longer loop indefinitely and now end with a clear error when no progress is made
- Show a clear warning and keep the active model display in sync when a saved model is automatically replaced on resume.
- Sandboxed commands on Linux start more reliably without intermittent loopback setup failures
- Back from MCP resource details stays on the list during live metadata refreshes
- Native chats can start and finish while optional managed plugin downloads continue in the background.
- Double Ctrl+C exits immediately even when the CLI UI is busy
- Catalog search reports proxy authentication requirements for CONNECT proxy challenges
- HydraFusion keeps a pass expanded while its review runs, passes that were not kept stay expandable until you switch sessions or resume, and passes from an aborted turn say whether they were kept
- Managed account policy and bypass-mode warnings stay accurate after switching accounts, even when a policy cache miss happens.
- Avoid false context exhaustion and rollover refusal when tool definitions are deferred
- Custom agents that declare the documented `search`, `web` or `todo` tool aliases, or name `github-mcp-server/web_search`, now receive the matching tools
- CLI help and version flags exit reliably after printing their output
- Enterprise-managed ask permissions in Assisted mode now allow safe actions without unnecessary confirmation prompts.
- Keep your selected Microsoft Entra account pinned during sign-in and token renewal
- Up from sessions sidebar header actions wraps to the last visible session
- Plan, autopilot, and shell mode badges stay visible while startup components load and the agent works. The badge replaces the mode suffix that used to trail the activity text (`Working - plan`), and the startup `Loading:` row now truncates its diagnostics to keep the status row on one line
- Sandboxed commands can write package and build caches when developer tool access is enabled.
- Windows CLI Git commands now recover from thread-access-denied startup failures.
- A skill `allowed-tools` rule keeps commas inside its arguments instead of being split apart. Where a list's structure is ambiguous, its unscoped rules now prompt instead of being granted.
- MCP resource dashboard stays interactive while inventory adapters refresh
- Retry image-bearing Responses requests with smaller payload limits when providers reject oversized bodies
- Complete usage reporting no longer shows partial status or phantom unattributed spend after resume when billing data is complete.
- Assisted permissions send nested PowerShell and bash -c commands that only expand plain-data environment variables, single-quoted PowerShell, and PowerShell variable and alias statements to the permission judge instead of requiring unnecessary manual approval
- Path-specific instruction files in the repository root .github/instructions are now applied automatically when the agent reads or edits a matching file
- Start git, shell commands, and MCP servers on Windows when process snapshot thread enumeration fails
- Use the unified Sessions browser by default for /sessions, /session, and /resume.
- Session browsing now caps account discovery at 500 records and respects Retry-After hints for automatic refresh timing.
- Prompt to update the sandbox proxy certificate authority when masked hosts change
- Show a clear notice when administrator-managed settings override your selected model
- Enable semantic code search by default for online sessions.
- Improve /login for Microsoft Entra by letting you choose a cached account or explicitly sign in with a different account
- Sandboxed git on github.com can use your configured GITHUB_TOKEN from credentials.envVars
- /sandbox can keep sandboxing enabled for the current session without enabling it globally
- Trusted repository plugins install and update automatically before chat runs.
- Rename the built-in browser plugin to browser-use and keep existing browser plugin preferences working after upgrade
- Sandbox allows local network access by default so commands can reach localhost and private-network services.

## 1.0.98 - 2026-10-14

- Add support for Gemini 4 Argon
- Command hooks complete reliably even when child-exit signals are lost under Node
- MCP status and /mcp commands stay synced to the active session after split-view session switches
- Resuming a session now respects abandoned pending-permission work and continues only active permission requests.
- Keep ordinary characters typed while the input box is still coming up at startup, instead of dropping them
- Expand /ask answers with Ctrl+E, copy the entire answer with Ctrl+Y, and reopen the last usable completed answer in the session with /ask or /btw.

## 1.0.97 - 2026-10-13

- Add agent-scoped declarative hooks for custom agents
- Remote plugin marketplace and plugin fetches retry once with your signed-in GitHub token after HTTPS auth fails.
- Streamed responses behind TLS-intercepting proxies complete when close_notify is omitted
- Fix parsing of GitHub SCP remotes with absolute paths so repository owner and name resolve correctly
- Discover all custom agents even when repositories define more than 100 or nest agent files deeply.
- Autopilot denies a preToolUse hook's "ask" decision instead of stopping on a permission dialog nobody is watching
- Keep Windows taskbar agent icons grouped across CLI updates by using a stable icon path
- Keep saved settings such as dismissed prompts, trusted folders and sign-ins when one entry in config.json is invalid, instead of resetting them on every launch
- In /config, managed permission rules are read-only and hidden unless set by your organization.
- Show billed AI Credits in /usage for token-billed sessions, including after resume
- File reads using a view_range that is not exactly two elements, such as a lone start line, now show their line range and line count in the timeline, and session exports no longer contain the literal text undefined
- Dragging to select text in the transcript no longer occasionally highlights and copies the row below the pointer.
- Power BI and Bluebird MCP servers accept their published resource scopes during sign-in
- Redact secrets safely in --output-format json output while preserving valid variable references
- Resuming suspended sessions now reports interrupted tool calls and avoids replaying canceled writes.
- Synchronous /task JSON output now includes failed child error and lifecycle events before completion.
- Explicit GitHub MCP tool and toolset selections use the correct endpoint, so requested write tools stay available.
- Cached MCP tool calls recheck their definition when a concurrent tool-list refresh changes the catalog.
- Skills and custom agents from --plugin-dir plugins now reach autocomplete and invocation instead of going missing.
- Fixed resumed sessions rebuilding plugin hooks from the wrong plugin list, so hooks from repository-local marketplace plugins now keep running after `--resume`, and hooks from plugins your configuration disabled no longer come back
- Keep /user switch new-session choices visible after account checks in short terminals
- Unavailable permission recovery attempts are now tracked per request, so unrelated calls no longer consume each other's retry budget.
- Background-shell wait status no longer animates when no foreground work is running
- Emergency memory relief in long sessions can now bypass its cooldown before V8 aborts, so a session that would have been killed by a JavaScript heap out of memory crash may survive with compacted history instead
- Inline images render by default on supported terminals without enabling experimental mode. Use `/settings inlineImages false` to turn them off

## 1.0.96 - 2026-10-12

- Interactive sandbox settings suggest possible environment secrets and let you add masking hosts before saving.
- Make model IDs in /model and /config model case-insensitive and save canonical IDs
- Keep /allow-all available during startup while enterprise policy is still resolving
- /add-dir grants sandbox access to added directories for the current session
- /user list shows the authentication source for each signed-in account
- Show retry progress messages before recovered responses after transient model failures
- Model completions no longer show an authentication warning when an account-owned catalog is unavailable while signed out
- Interactive sessions in git repositories reach the input prompt sooner
- Timeline now shows whether you, Assisted Permissions, policy, or unattended fallback made each permission decision.

## 1.0.95 - 2026-10-09

- Use native Microsoft Entra broker authentication on macOS when available, with browser fallback.
- copilot config supports sandbox credential injectHosts keys, with key completion in Bash, Zsh, and Fish.
- --context now applies to new and resumed ACP sessions instead of silently using the default or previously saved context tier
- Managed plugin setup retries hourly or after policy changes instead of on every message failure

## 1.0.94 - 2026-10-08

- Add Claude Haiku 5.5 to model selection and --model completions
- copilot mcp add recovers cleanly after interrupted MCP config initialization
- MCP enable/disable now works before server discovery without starting MCP servers
- Assisted permissions send visible shell code to the permission judge instead of requiring unnecessary manual approval
- Show a policy warning when startup bypass-permission flags are suppressed by managed settings
- Clicking a Sessions sidebar row now reliably switches sessions during split-view reconciliation
- Show update guidance when managed settings request a newer CLI version without blocking normal prompts
- Managed policy can disable Assisted Permissions and keep sessions in Manual Approval mode.

## 1.0.93 - 2026-10-07

- Add enterprise permissions.limitTo to enforce managed domain boundaries for network requests
- Run safe /user commands immediately during active turns, reject unsafe remote commands during active turns without opening dialogs, and queue commands advertised by relay hosts
- Plugin skill commands stay available after reloading enabled plugins
- Sandbox local-network allowlists now include localhost and loopback hosts.
- GitHub.com Connector users can expand GitHub CLI permissions in place and retry connections without switching sign-in methods.
- Honor --context long_context at startup and show accurate context allowance in /context
- Connecting a Connector without the required GitHub scope now prompts to update your authorization instead of failing with an authentication error
- Warmed language servers stay running across LSP requests when sandboxing is disabled
- Clicking a truncated compact shell command expands it
- Command sandboxing is available to all users via /sandbox and --sandbox.
- MCP server configuration changes apply between turns without restarting the session.
- Model picker updates the recommended list to prioritize GPT-6.1 Sol, GPT-6 Astra/Luna, and Claude 5.5 models.
- Read user settings only from ~/.copilot/settings.json; user-setting keys in ~/.copilot/config.json are ignored.

## 1.0.92 - 2026-10-05

- Add `copilot config` subcommands to list, read, set, and remove settings.
- Add a pre-conversation Ctrl+E environment picker to switch between local and cloud runs
- Entra-protected MCP servers can silently renew access-token-only credentials.
- Legacy HTTP+SSE MCP connections no longer hang indefinitely when a message POST is never acknowledged; the acknowledgement is bounded by the server's configured timeout
- Voice runtime install errors name why the download from nuget.org failed, not only the fallback feed's 401
- Compaction keeps your latest prompt when requests exceed context limits
- Large Anthropic requests rejected by provider size limits now retry after downscaling images or removing attachments
- Custom agent model entries keep model-bound reasoning effort only when that model is selected
- Shell tool calls now stream live stdout and stderr output reliably in the timeline
- Usage reporting preserves provider-reported reasoning token totals when available
- Sessions no longer slow to a crawl for minutes after the agent writes a very large file in one step
- Sandboxed shells now withhold ambient GITHUB_TOKEN unless explicitly configured.
- Plan usage reflects the current billing period after quota resets
- Custom agents launched through ACP task calls now resolve and run correctly
- Remote session resume now uses your configured GitHub auth for --resume and --connect
- Entra sign-in falls back to browser auth when no broker is available and shows a manual URL when auto-open fails
- `copilot sandbox ca` commands now respect `--config-dir` (including with `-C`).
- Search commands avoid sandbox bypass prompts when access is already granted
- Sandboxed uv commands can write to the uv cache by default when dev tool access is enabled
- pnpm commands run in sandboxed sessions without lock-file permission errors
- Pressing `n` repeatedly in the Sessions tab reliably creates each new session
- Reverse search updates results when command history finishes loading at startup
- MCP tools recover within the same turn when server instructions change
- Changing experimental mode with /experimental or /settings takes effect after restart even when launched with an opposing experimental flag
- Keyboard, paste, and mouse input now stay ordered and responsive during rapid interaction.
- Sandboxed shell commands offer a network bypass prompt whenever the proxy blocks a destination
- Sandboxed scripts that run Git now authenticate with masked credentials and SSH remote rewrites
- Sub-agents keep working after you replace your GitHub authentication credentials
- Sandboxed commands on Windows write temporary files to the granted temp directory, so tools that rename a temp file into place work
- Prompt-mode sessions fire a single sessionEnd hook after Stop-hook continuations complete
- Reconnect to remote MCP servers after idle Streamable HTTP sessions expire
- Messaging a running background agent now steers its active turn at the next processing opportunity.
- Context rollovers keep your latest requests in the recovery context.
- Hide the automatic sandbox CA setup prompt on Windows accounts that cannot self-elevate
- Copilot no longer describes a subagent as configured when the current session cannot run it. Previously a session that could not use rubber-duck still reported it as set up in /subagents, and asking for it failed instead of being skipped cleanly.
- MCP tools continue working after OAuth reauthentication when tool definitions are unchanged
- Select which account to use after Microsoft Entra sign-in, and let /logout sign out those OAuth sessions.
- Improve first-run startup by extracting the bundled CLI package in a child process
- Improve startup responsiveness when connecting many MCP servers at once
- Canvas actions can now return images to the model in invoke_canvas_action.
- Remove retired models from the model picker and supported CLI selections

## 1.0.91 - 2026-10-01

- Add `copilot sandbox ca` commands to check, create, trust, rotate, and remove proxy CA trust, including unattended Windows setup; `/sandbox ca install` becomes `create` and `trust`
- Session timelines now clear busy status after interrupted turns finish.
- Sandboxed commands run on Windows versions without filesystem enumeration support, with a warning that PowerShell's current location may be wrong
- Footer text selection stays on the same visible line when the footer grows or shrinks.
- Offer sandbox network bypass for Node/npm EACCES socket denials on Windows
- CLI shutdown flushes pending telemetry before exit, with a bounded delay when telemetry is still initializing.
- Complete, statically analyzable read-only shell pipelines can now enter execution-evidence review, while incomplete or unbound pipelines require explicit approval.

## 1.0.90 - 2026-09-30

- Add support for GPT-6.1 Sol in model selection
- Add --mcp-github-auth to scope GitHub account auth to approved MCP server origins
- Add session-scoped read-only directory approvals to path access prompts
- Permission prompts remain answerable after resuming interrupted sessions.
- Auto-approval now takes into account messages you type while the agent is working, as it already did for prompts sent while it was idle
- Compaction now returns a summary even when instructions ask for tool use.
- Copying selected text on Wayland now finishes as soon as wl-copy accepts it, instead of timing out and falling back to the in-process clipboard that can print "Somebody else owns the clipboard now" over the UI
- A narrow Sessions sidebar drops keyboard hints that do not fit instead of cutting one off mid-word
- MCP tools recover after transient discovery failures without restarting the session; unchanged catalogs remain available during recovery.
- "No supported model available" is no longer shown on launch or in the model picker when a configured provider already supplies a model
- MCP tool calls complete even when servers keep sending progress updates after responding
- A fresh launch no longer prints "Failed to read model provider attribution" errors while it signs in
- MCP OAuth sign-in to servers such as Datadog reuses a still-valid cached token
- Withdrawn running prompts stay removed after session resume
- Click anywhere on expanded tool calls in compact timeline to collapse them
- Holding Space and Ctrl+X V explain when voice mode is off or still getting ready

## 1.0.89 - 2026-09-28

- Left-clicking supported ask_user and elicitation form inputs focuses them and places the cursor at the clicked position
- Add support for Claude Code rule files in .claude/rules as custom instructions
- Sessions in the sidebar show a blue dot when they finished a turn you have not opened yet
- Auto suggests a routing tier and lets you switch with a shortcut or click
- Auto shows a quick feedback prompt after switching away to a manually selected model
- MCP pre-registered OAuth clients honor configured oauthScopes.
- In local sessions, Esc Esc in an empty chat input takes back a prompt whose turn the model has not started answering and removes it from the conversation
- Add GPT-6 Sol and GPT-6 Luna to the model picker when available
- Adding support for claude-opus-5.5
- Shell output no longer shows trailing command completion metadata.
- Timeline output stops auto-following while text selection is active
- server/tool and server/\* tool filters now match MCP tool names that contain a slash
- Queue exit commands while an agent response is still running
- Extensions no longer fail to load under enterprise managed settings while managed MCP policy is still being applied
- Fixed Git failures in applications launched from CLI shells when empty environment variables are dropped, on Git 2.36 or newer.
- Sessions sidebar saves opened and closed tabs as they change, rather than only on exit
- Agent shell commands in sandbox can access session files and logs
- Fix Auto tier selection to cycle correctly in /model and remove the unsupported Fast profile; a previously stored, exported, or resumed Fast preference now falls back to Balance instead of routing on it
- Run wrapped gh and git commands, such as `timeout 60 gh ...`, correctly in sandboxed sessions
- ACP sessions stay connected when clients pause reading large responses
- Gemini models no longer fail every request with 400 invalid request body when an MCP server exposes a tool whose schema puts a type or properties beside anyOf, such as a nullable discriminated union
- GitHub MCP tools connect correctly on first CLI startup after sign-in
- Ask-user forms keep custom Other answers separate across questions
- MCP config loading keeps valid workspace servers when sibling entries are invalid
- Delete old sessions succeeds when run directly in the CLI
- Claude requests above attachment size limits now recover automatically before sending.
- Listing shells shows running shells first, so a shell still running in the background is no longer hidden behind a long list of finished ones
- View tool honors line ranges when providers send flattened view_range arguments
- In local sessions, Up in an empty chat input recalls the pending message and leaves queued prompts in the queue
- PR creation now follows repository pull request templates, preserving required sections and checklist structure.
- Configure automatic indexed search activation with TGREP_FILE_COUNT_THRESHOLD
- Direct plugin installs can now be enabled and disabled. One already recorded as disabled now stops loading; re-enable it with copilot plugin enable
- Sandboxed commands on supported Windows versions can access localhost when Local network access is on
- Autocomplete model IDs in /model and /model plan argument pickers
- Show managed Connector consent progress with a copyable authorization URL during connect and reconnect.

## 1.0.88 - 2026-09-22

- Add optional OSC 777 terminal notifications for direct Ghostty and WezTerm sessions.
- Text selection now works in bottom-anchored dialogs, including login device codes
- Preserve /allow-all during managed-settings refresh failures, and remember exact session approvals for missing paths without granting their parent directory; exact grants are visible in /list-dirs and cleared by /reset-allowed-tools
- Sandboxed network denials from proxy tunnel failures now show bypass guidance
- Custom-agent startup now distinguishes model-list load failures from an empty catalog, preventing false unavailable warnings and silent required-agent deselection
- Pressing Enter in freeform ask_user prompts adds a new line; submit with Ctrl+Enter or Ctrl+S as a fallback
- A custom agent's `reasoning-effort` now applies when the agent is selected, instead of only its model. An explicit `--reasoning-effort` still wins, and a level the selected model does not offer is reported and left unapplied
- Deferred MCP tools whose registered name needed sanitizing or shortening are now listed under that name, so tool search can find them, and deferred MCP tools with no resolvable server name are now listed with the other tools instead of being left out of the reminder
- Prompt mode now warns when it stops waiting for background tasks and explains how to change the timeout limit.
- Resuming sessions no longer stalls when MCP permission prompts are pending
- MCP tools recover more reliably from transient listing, connection, and OAuth failures
- Hook commands without an explicit `cwd` again run in the project root instead of the session's current directory, so repo-relative hook scripts still resolve from a subdirectory.
- Enterprise managed settings now apply to sessions opened in ACP mode (`copilot --acp`), by AHP hosts (`copilot --ahp-host`), and by the published `--server` session, which previously ran with no managed MCP, permission, or plugin policy.
- GitHub MCP scope escalation now uses the CLI OAuth app's registered /callback redirect URI
- Agents from a plugin mounted with --plugin-dir now appear in server-mode sessions
- Session and subagent start hooks combine successful additional-context contributions within the hook-output limit
- Cached MCP tools stay scoped to environment-resolved server addresses and headers
- Session resume preserves pending conversation events when saving fails and explains that retrying is safe
- Support namespaced custom skills and ignored skill directories during skill discovery
- MCP and plugin views show server display names and plugin descriptions for clearer status.
- Resuming large local sessions keeps transcript memory bounded for smoother CLI performance.
- Prompt to update GitHub authorization when Connectors need reauthorization
- Indexed search supports glob filtering and --files listings with accurate ripgrep fallback behavior.
- Run /fork during active turns to branch work without waiting.
- In the Sessions tab, rows you can dismiss now take x then x again to confirm: a local session is permanently deleted, while a session backed by a server is only closed and its conversation is left on the server. The footer says which of the two the highlighted row will do, and shows no x hint for rows that cannot be dismissed.

## 1.0.87 - 2026-09-21

- Add user and managed startup defaults for the Auto routing tier, including strict and user-overridable organization policy
- Consecutive steering prompts in the same mode combine into one pending message. Press Up in an empty chat input to take it back for editing, including pasted text and attachments. The recall hint appears in the pending message. Ctrl+C stops the running turn instead of removing pending prompts one at a time. Ctrl+Q queued prompts remain separate. Use Ctrl+P to browse history without withdrawing prompts. Available for local sessions; commands and prompts already being processed cannot be recalled.
- A `worktreePathTemplate` setting decides where `/worktree`, `/move`, `/new` and `--worktree` create worktrees. Set for example `~/src/worktrees/{repo}/{branch}`; `{repoPath}`, `{repo}`, `{branch}` and `{branchSlug}` are supported. Unset keeps the current layout, `<repo>.worktrees/` with slashes in the branch name flattened to dashes.
- Number-key selection in the question dialog works for choices 10 and beyond
- Sandbox proxies work on Windows, and a proxy with a username and password works on every platform
- `/keep-alive` (and `/caffeinate`) no longer reports that sleep is prevented when the sleep inhibitor exits immediately on startup instead of acquiring the lock (e.g. no session bus on WSL/containers/headless); it now reports the failure.
- Prompt mode exits successfully when a child task fails but the parent recovers.
- Resume very large local sessions and continue with new prompts reliably.
- Keep --yolo enabled after startup policy checks for authenticated unmanaged sessions
- Empty strictKnownMarketplaces allowlists now hide and block built-in plugin marketplaces.
- Mouse-selected text is visibly highlighted in /help and /mcp show screens
- Tear down the processes an internal git command started when it times out, so a slow repository status check no longer leaves them running and consuming memory.
- MCP auth status warnings stay accurate during reconnects and startup refreshes
- Pull request badge and GitHub status tabs remain available after auth or branch refreshes
- A failing MCP server no longer removes other servers' tools
- `copilot mcp list` and `copilot mcp get` now report the built-in `github-mcp-server` when you are signed in, instead of showing it only in the interactive `/mcp` view
- MCP servers that advertise list-change capabilities but do not implement subscriptions now connect instead of failing
- Extension permission handlers approve subagent tool requests without leaving duplicate CLI prompts
- Secrets exported in the launching shell are no longer written to debug logs when a session is created or resumed
- Managed plugin commands load organization marketplace policy with environment, GitHub CLI, broker, and persisted authentication
- Session resume no longer hangs while reconnecting MCP servers
- Configure per-server MCP slow-connection warning thresholds with slowConnectionThresholdMs
- Show live elapsed time for execution subagents in timeline entries
- Enable the rubber-duck agent for every model family and for low-cost-tier session models
- Reduce allocation overhead when repainting blank terminal areas.

## 1.0.86 - 2026-09-17

- Custom agents can opt into repository instruction files (AGENTS.md, copilot-instructions.md, CLAUDE.md) by setting `include-custom-instructions: true` in their frontmatter.
- Resuming an active session without plugin-directory, discovery, or working-directory overrides preserves marketplace plugins and skills after reload. Configuration read or validation failures no longer discard active plugins; missing-file and intentional-removal behavior is unchanged.
- /sandbox policy now reports local-network access using your configured setting
- The status row now says it is waiting for background shells, instead of "Working", when a turn ends while an attached background shell such as a dev server is still running.
- Resume sessions even when transcript files contain recoverable corruption
- Expanded reasoning text in the compact timeline is no longer dimmed, so it is as readable as the rest of the timeline.
- Autopilot stops after accepted task completion instead of continuing unexpectedly

## 1.0.85 - 2026-09-16

- Vim mode is now available to everyone. Turn it on with `/vim` or by setting `editorMode` to `vim` for modal editing in the composer, with the current mode shown while you type.
- Add /settings options to opt in to context management tools for agents and subagents
- Set transcriptView to "concise" to group tool activity into expandable work summaries.
- Add /config to open a sidebar configuration screen in the CLI
- Add /sandbox Network host allow/deny rules without replacing your configured upstream proxy
- Add session and memory import commands for the semantic JSONL interchange format
- Add `copilot instruction list` and `copilot lsp list`, replacing `copilot plugins list --kind instruction` and `--kind lsp`
- Add `--json` to `copilot plugin list`, `copilot plugin marketplace list` and `copilot plugin marketplace browse`
- Add `enable` and `disable` to `copilot plugin`, `copilot mcp` and `copilot skill`, replacing `copilot plugins enable/disable --plugin|--mcp|--skill`
- Add support for GPT-6 Astra
- Managed sandbox sessions can now be disabled for the rest of the session from an approved bypass prompt.
- --add-dir rejects non-directory and inaccessible paths uniformly and aborts startup before session initialization
- Streamer mode masks internal model names in /model, the footer, and startup diagnostics without restarting model initialization on toggles
- Fixed the one-command sandbox bypass on Windows: when the sandbox container refuses a policy-blocked write for want of a privilege, approving the bypass now runs the command instead of stopping after the permissive retry, so it no longer takes disabling the sandbox for the whole session
- Respect terminal color themes even when palettes are incomplete
- Failed new-session handoffs stop unused clients from polling and preserve the current session, schedules, and unsent prompt.
- Earlier messages remain visible when switching back to a background session with frequent hooks.
- End and Ctrl+E move the cursor to the true end of a wrapped line, so typing or Ctrl+K no longer edits one character early inside a long word or URL. On such a line the landing spot is the wrap boundary, so pressing End or Ctrl+E again advances to the end of the next visual row
- `--share=~/notes.md` now writes the exported session to your home directory instead of creating a folder named `~` in the current directory
- Modified chords such as Ctrl+X, Alt+X or capital X no longer trigger the /tasks letter shortcuts; only unmodified a, f, x, r, b, j and k respond. Enter, Escape, the arrow keys and Ctrl+G / Ctrl+P / Ctrl+N are unaffected
- Scheduled prompts show an error when they fail at runtime
- CLI retries image prompts without images when providers reject image-limit requests
- Authenticated model lists refresh after startup auth hydration
- MCP servers no longer fail to load when the CLI is connected to a running IDE. The in-process IDE bridge was rejected by config validation, which failed the plugin reload and restricted the session
- `copilot init` now removes the `.github` directory it created when the run exits without writing an instructions file.
- MCP turns continue even if tool list refresh fails after a tool change
- MCP servers keep correct workspace source labels after trusting a folder
- An editor or shell that leaves mouse tracking on no longer leaves your terminal reporting clicks, during the session or after the CLI exits
- The /permissions picker marks Allow all when --allow-all-tools, --allow-all-paths and --allow-all-urls are all set
- Resumed sessions show completed reasoning as Thought instead of Thinking…
- copilot --help describes the --no-\* options again, and --no-auto-update says it runs the version bundled in the binary. --no-auto-login and --no-sandbox stay supported but remain hidden from help, as they were before the clap port
- Restore keyboard input and screen output on macOS and Linux when you return from an external editor that reset the terminal
- Model lists refresh after signing in, switching accounts, or signing out
- Fixed the thinking shape sent to Claude models classified as adaptive-only: they now stay adaptive instead of failing (turning thinking off lowers reasoning effort instead), and reasoning effort is capped at high whenever thinking is disabled
- Run sessionEnd hooks when /clear closes an interactive session
- Plugin agents expand ${PLUGIN_ROOT} placeholders in mcp-servers frontmatter
- Skills from directories added with --add-dir are no longer missing when a skills load races the directory registration
- A relative `--additional-mcp-config @<file>` path now resolves against the session working directory under `--resume=<id>` and `--worktree` instead of the launch directory, and `~/` expands.
- Windows sandbox denials of loopback and local network access prompt to re-run the command outside the sandbox
- Approved sandbox retries are labeled sandbox relaxed while network policy stays enforced, or sandbox bypassed when fully unsandboxed; failed bypasses explain that host permissions still apply
- Cancelling an MCP tool call now notifies the MCP server and cleanly ends the turn.
- Scrolling the wheel with mouse capture off no longer walks backwards through prompt history in terminals that report DEC private mode 1007 (alternate scroll), such as Ghostty
- MCP OAuth requests additional scopes when needed and retries the tool call
- Changing reasoning effort now takes effect before the next logical request in an active turn, while retries keep their original effort
- Automatic compaction now saves a checkpoint that appears in /session checkpoints
- Windows CLI artifacts run without requiring the Visual C++ Redistributable
- Keep terminal theme colors consistent at startup and during live appearance changes
- Interactive mode submits startup prompts even when model discovery is still loading.
- MCP tools with boolean property or array-item schemas work with Gemini instead of causing a 400 error
- An enterprise-managed sandbox policy delivered by MDM or a managed settings file no longer discards sandbox.allowBypass, so bypass prompts and /sandbox disable work as the policy intends
- The managed sandbox startup notice no longer says sandboxing can't be turned off when your organization's policy allows a session opt-out; it names /sandbox disable instead
- Viewing or attaching an image in a format the model cannot read, such as BMP or TIFF, no longer leaves the session unable to send any further message; the image is now reported as an unsupported format that you can convert to PNG, JPEG, WebP or GIF
- The YOLO status indicator reflects the active session after switching sessions
- Computer Use now stays in sync across /computer and whole-plugin /plugin toggles.
- Pressing Enter in the Sessions tab now foregrounds the highlighted session, even when a background refresh rebuilds the list at that moment, instead of sometimes opening a different session
- Indexed search on Windows prevents new disk-space leaks when updating indexes
- Keep long /ask responses visible after generation completes
- When session history is truncated or compacted just as a turn finishes, the "Working" indicator now clears instead of staying up for the rest of the session
- COPILOT_ALLOW_ALL no longer refuses to start the CLI on values such as 1, 0, yes or an empty string, and falsey values now disable automatic tool approval instead of enabling it
- Subagent launches honor explicit model, reasoning effort, and context tier preferences from applicable global and custom instructions
- A failed command whose EPERM or EACCES diagnostic names a sandbox-blocked path now offers to run outside the sandbox, even when the command line never named that path
- A write blocked by a read-only sandbox path, and a Node or Go network failure blocked by the sandbox, are now recognized as sandbox denials instead of surfacing as raw errors
- Report in-memory MCP servers as memory instead of local in copilot mcp list
- /compact no longer reports an empty model response when a valid summary was returned
- Streaming responses preserve message chunk ordering before final output.
- Retry responses keep the correct streamed message and reasoning after mid-stream model failures
- Workspace .mcp.json servers load correctly after trusting a folder on startup
- When image-heavy requests exceed model limits, user-provided images are prioritized over tool-generated images, newer messages are kept first, and the CLI reports any removals.
- Plugin-contributed agents discovered by the CLI can now be selected and run.
- Fixed same-turn MCP tool-list refresh after received change notifications, including modern subscription-based servers.
- The remote session timeline entry now advertises ctrl+o to show or hide the QR code, matching the key that actually toggles it
- Show when sandboxing is only enabled for the current session in /sandbox status and settings.
- Interactive --yolo startup remains available before authentication when no managed policy evidence is present
- Indexed search shows when enabled, works on Windows ReFS volumes, supports explicit cloud-sync overrides, and keeps refreshing on Linux when native file watches are exhausted.
- /copy includes task completion messages when available
- OAuth-authenticated MCP servers connect reliably during session startup
- `ctrl+h` no longer deletes a whole word in tmux, screen, and remote sessions that carry a Windows Terminal `WT_SESSION` from elsewhere. As an accepted tradeoff, `ctrl+backspace` now deletes a single character in those sessions — including a genuinely local Windows tmux or screen pane — where `ctrl+w` still deletes a word
- MCP servers now see the same copilot-cli client identity when you add a server and when a session connects, carrying the shipped CLI version instead of 0.0.0
- Interactive mode starts and submits the initial prompt when using --auth-token-env
- Use /settings taskbarPresence false to disable Windows taskbar session status. Loader-managed sessions restart immediately; standalone sessions require a manual restart.
- Pressing Escape once cancels MCP inference approval prompts once
- MCP reload summary shows servers still starting after timeout
- Initial prompts start immediately for Entra-authenticated sessions while token refresh runs in the background.
- Choosing approve-for-location now persists tool approval to avoid repeat prompts
- Large sessions resume without freezing the interface during context token counting
- Configured hooks keep running after an extension restarts instead of silently stopping and later denying every tool call; the extension's own callback hooks resume once it re-registers
- The `allowManagedHooksOnly` policy now also blocks extension-registered `preToolUse`, `postToolUse` and `postToolUseFailure` callbacks, which previously bypassed the managed-only lockdown that every other hook event already applied
- A PowerShell write the sandbox blocks offers to run the command outside the sandbox
- When you have more than one GitHub account in your credential store, a sandboxed gh command now acts as the account gh is logged in as instead of an arbitrary one.
- The `/rubber-duck` command is hidden after a model refresh removes its compatible critic
- Sandboxed runs now use relocated developer-tool caches from env vars and tool config files
- On Windows, a sandboxed command that runs git without naming it — a hook, a build tool, or an npm install that clones over HTTPS — no longer dies inside the credential helper's MSYS2 shell.
- Reduce metadata scanning time for large local session histories, with increased thread and memory use
- Pause and resume Agent Factory runs from the /factories dialog
- Apply managed Edit and Write rules to recognized native shell redirections and supported in-place sed operations
- Show active scheduled prompts in the CLI footer by default
- Use /worktree, /move, and --worktree without enabling experimental mode
- Make /collect-debug-logs and --collect-debug-logs available to all users
- /sandbox disable turns the sandbox off for the current session when your organization's policy allows bypass
- Shell completions are generated from the same grammar the CLI parses with, so `copilot <TAB>` offers root flags alongside subcommands and each subcommand offers only its own options
- Command-line parsing moved from Commander to a Rust grammar; error and help wording changed, `copilot login --host` now works, and `--max-autopilot-continues` no longer accepts scientific notation
- Show /sandbox filesystem paths as absolute paths; typing ~/path still expands to your home directory
- Move the /sandbox Filesystem paths into their own list, opened from a Paths row
- Show trust status, tier, and eligibility details for online resource catalogue results
- /usage shows per-model AI Credit consumption in usage breakdowns
- Improve /sandbox guidance and show /sandbox policy in command help
- On supported Windows sandbox policies, interactive shell commands now record blocked accesses. One approved escalation retries with file and process restrictions recording instead of blocking while network policy remains active, then falls back to the disclosed full bypass only if still blocked
- Speed up startup when resuming an existing local session by its exact UUID with `--resume`
- Replace `copilot plugins install --skill [--scope project]` with `copilot skill add [--project]`; the `--scope` spelling is gone
- Remove the cross-kind `--kind`, `--scope`, `--mcp` and `--skill` flags from `copilot plugins`; use `copilot mcp` and `copilot skill`
- `copilot plugins list --json` now emits a flat array of plugins instead of the cross-kind `{ plugins, errors }` object; scripts reading `.plugins` must be updated
- `copilot plugins list` is now an alias of `copilot plugin list` and reports only plugins, no longer MCP servers, skills, instructions or LSP servers

## 1.0.83 - 2026-09-04

- Show running Copilot sessions in the Windows 11 taskbar with live hover status cards
- Add Client ID Metadata Document (CIMD) support for MCP OAuth sign-in
- Custom agents can list several models in `model`, tried in order until one is available to you, and `model-policy: required` keeps model changes on that list
- Adding support for claude-fable-5.1
- Add Recent, Created, Name, and classic None sorting to the split Sessions sidebar, with the selected order saved across restarts
- Enterprise admins can pin sign-in to approved GitHub organizations with the forceLoginOrgs managed setting
- Add automatic HTTPS proxy mTLS client certificate support for model and web requests
- Detect the herdr terminal multiplexer instead of mistaking it for tmux, so the Kitty keyboard protocol, color scheme following, terminal progress, `/copy` and notifications work in herdr panes
- A session lock that is re-entered on the same thread now fails with a reported error instead of freezing the CLI.
- Kerberos proxy authentication reconnects when the initial challenge answers with `Connection: close`
- Sandboxed `gh` commands now authenticate as the account configured for the repository instead of the Copilot CLI login
- MCP tools remain callable after MCP server restarts
- Sandboxed file tools now read the same developer-tool paths as sandboxed shell commands, including token-bearing registry config such as ~/.npmrc; set sandbox.allowDevToolAccess to false to turn these grants off
- Stopping a timed-out shell command now lets queued messages run and sessions return to idle
- A follow-up prompt typed while autopilot is running no longer disappears from the timeline
- Restart provides clearer update guidance when automatic restart cannot be completed
- MCP servers configured by your agent stay available after built-in sub-agent turns.
- Anthropic sessions continue after temporary fallback instead of failing on invalid thinking signatures
- Long-running sessions on Linux return freed memory to the system instead of holding gigabytes of it
- Enterprise-denied MCP servers can no longer start before the managed allow/deny policy resolves; server startup now waits for the managed-settings fetch instead of racing it
- Host-provided plugin customizations can be read without redundant path permission prompts
- A relative `--add-dir` or `--plugin-dir` path now resolves against the session's working directory under `--resume=<id>` and `--worktree`, instead of the directory the CLI was launched from. Relative values are also resolved after `-C` is applied, so `-C` no longer has to precede either option on the command line
- MCP servers contributed by a plugin are no longer labelled "User" in the MCP dashboard, and a server from a bundled plugin is now shown as built-in and names the plugin it came from.
- The newest line of output stays visible above the input box instead of hiding behind it, except while a prompt is pinned to the top of the transcript
- Exporting a resumed session with --share or --share-gist writes the whole transcript instead of only the latest run
- On macOS and Linux, sandboxed commands can no longer reach services running on your machine. On macOS this also blocks a server the command itself starts on 127.0.0.1, so test suites that bind a local port will fail; turn on Allow local network in /sandbox to reach localhost again.
- Linux sandboxing now needs slirp4netns, nsenter, iptables, ip6tables, iptables-restore and ip6tables-restore on PATH. Install them if sandboxed commands start failing to launch.
- CLI starts without the interrupted-session restore prompt by default.
- Resuming large sessions keeps the input prompt responsive sooner.
- Linux sandboxes now restrict network egress to the configured proxy; proxy mode requires slirp4netns, util-linux 2.35+, iptables, and /dev/net/tun access
- `/mcp config` and the MCP add/edit/authenticate forms now open in the plugins dashboard instead of a separate MCP manager, so closing a form returns to the server list.
- File path autocomplete stays fast in large repositories
- Plugin list commands and /plugin now show bundled built-in plugins.
- Improve sandboxed Bazel and Bazelisk runs by granting required cache and output paths; macOS requires a future Bazel release or additional sandbox capabilities
- The collapsed autopilot goal panel now reads as a single-line pinned prompt, keeping the frame it shares with a pinned prompt instead of compressing into a bare band wedged against the chrome above it
- Improve /sandbox policy by grouping path grants by source and showing detected developer tools
- Remove retired Claude and Gemini models from /model picker results

## 1.0.82 - 2026-08-29

- A message typed while /worktree or /move is preparing the worktree no longer breaks the switch into it
- Ctrl+E expands the plan approval card to show the full plan again
- Show the specific authentication failure (such as 401 Bad credentials) instead of only the /login prompt

## 1.0.81 - 2026-08-27

- The plugins dashboard is available to everyone: run `/plugin`, `/mcp`, or `/skills`. Set `PLUGINS_DASHBOARD=false` to opt out of it and the `copilot plugins` command.
- Ship MCP 2026-07-28 support to CLI, SDK, IDE, and in-memory clients
- Hooks can now receive the current OpenTelemetry trace context and emit correlated spans: inputs gain `traceparent` (plus `tracestate` when the span has vendor state); command hooks also get env vars.
- Windows: remote MCP servers protected by Microsoft Entra ID can now sign in through the OS authentication broker (WAM), usually with no prompt at all. Other platforms, `--device-code`, and machines without the broker library keep the existing browser flow.
- Add xhigh reasoning effort support for Grok 4.6
- Startup now offers to restore sessions that were still open when their CLI went away, so a crash or a machine restart no longer means reopening each terminal by hand
- models.list now includes service-published infoMessages and warningMessages per model
- Add `copilot app` to open the GitHub Copilot app in the current directory
- Add defaultMode and defaultPermissionMode settings to choose startup mode and approval behavior for new interactive sessions
- Add --with-token to copilot login to read an auth token from stdin
- Add support for Gemini 3.7 Flash
- Add Ctrl+E in /sandbox to open settings.json in your editor
- Add per-agent usage metrics to --usage-output-file JSON output
- Repeated read_agent calls now consistently return the full turn history unless since_turn is provided
- Hook lifecycle events (`hook.start`/`hook.end`) from hooks inside a subagent are now recorded on that subagent's session and re-emitted on its parent, instead of being dropped on an internal session.
- Repeatedly resuming the same session no longer crashes while telemetry is being replaced
- An MCP server blocked by an enterprise policy now shows as blocked in /mcp instead of spinning as pending forever
- Fixed an indefinite "Loading…/Resuming…" hang at startup when a repository plugin activates a contributed extension (or another extension reload races the initial load), which previously left the environment stuck on "still waiting on extensions"
- Vim mode badge stays visible beside the activity indicator during turns
- The startup status finishes after extension configuration during plugin reconciliation
- Signing out of an account now clears its cached enterprise managed settings, so signing back in generally re-fetches the policy rather than re-applying the one cached before sign-out
- An enterprise managed-settings policy is no longer rejected when `permissions.disableBypassPermissionsMode` carries an unrecognized value; it is now logged and enforced as `disable`.
- Sandboxed builds on Windows create their scratch caches on first run, so cargo, go, Gradle, and ccache work without a warm cache
- On macOS and Linux, shell commands resolve the same tools a bash login shell does, including project environments activated from a profile
- Canvas windows open and refresh in the background instead of stealing focus from your terminal
- A prompt sent while the agent is working no longer leaves a second copy of itself stuck as `(pending)` at the bottom of the transcript after it has been answered
- Turning allow-all off from an ACP client now reaches the permission engine whenever there is a runtime override or auto-approval to revoke, so the setting can no longer report success while permissions stay enabled (a baseline granted by --allow-all-\* launch flags is still deliberately left intact)
- A failed tool call no longer stacks its `(MCP: server)` label one character per line down the timeline — the label and the error now share the row, with the longer side truncating
- Agents, skills and MCP servers contributed by installed plugins are no longer dropped in non-interactive (-p) runs, so --agent <plugin>:<agent> works headlessly without --plugin-dir
- Typing `$` and pressing Enter opens the interactive shell again, instead of clearing the prompt and doing nothing
- The prompt frame now renders in terminals it previously skipped, such as foot and alacritty, instead of a fixed list
- A prompt queued while the agent is working stays visible instead of vanishing when you send another one
- The sessions sidebar's keyboard cursor is visible again, and selected rows in the Select family, the diff viewer and custom picker rows now pair the selection fill with the text color derived for it.
- Keys sent to an unfocused terminal pane are no longer dropped: Enter and other keystrokes are handled even after a terminal focus-out report, so tmux and agent multiplexers can drive a background pane
- Compact the autopilot goal panel to its identity row on a short terminal (a paused goal keeps its resume note), with ctrl+x → g to expand or collapse it by hand
- Render the autopilot goal panel as a pinned prompt frame, drop its progress bar for the exact todo count, fold the subagent hint into the row it toggles, and keep its metrics on a narrow pane
- Resume large sessions faster by showing recent history first while older messages load.
- `x` is now the delete key everywhere: /sandbox config, /settings, /mcp, the sessions dialog and the diff comments summary move off `d`
- Auto mode now adapts model selection as your task evolves during a conversation
- /plugin now flags installed plugins and marketplaces that have a newer version upstream, and offers an Update action to pull it
- Show your last prompt as the inferred objective in the Autopilot status panel
- When --no-sandbox is ignored because enterprise policy could not be determined, the notice now says so, and no longer points at an administrator, instead of claiming a policy requires the sandbox. The unsupported-host warning says the same rather than contradicting it.
- Show model data retention warnings with links in the /model picker
- Path-sourced plugins in a local (directory-source) marketplace now load live from their real directory, so editing one takes effect on `/restart` or a new session — no `/plugin update`
- Skills and custom agents are discovered from directories added with --add-dir
- Use Ctrl+Space to toggle voice dictation.
- A session sandboxed by an enterprise managed policy now says so on the timeline, including when the policy arrives mid-session, instead of leaving the footer's sandbox chip as the only hint that commands are being restricted
- forceRemoteSettingsRefresh now fails closed: when set, the cached managed-settings policy is never served or used as a fetch-failure fallback (skipping both the 1h fast path and the 24h stale fallback), so a failed startup fetch blocks on the unconfirmed policy instead of reverting to a possibly-stale cached one. Concretely, until a fresh policy is fetched the session applies the restrictive undetermined-policy posture: non-default MCP servers are blocked, bypass-permissions mode cannot be enabled, and policy-gated plugin install/update mutations are blocked
- ACP clients receive subagent IDs, raw event subscriptions, and live title, mode, command, and plan updates
- Show each user instruction file separately in /instructions
- Managed settings now win per entry for enabledPlugins and extraKnownMarketplaces, so a plugin or marketplace your organization pins can't be overridden locally
- Use x to remove scheduled /every and /after prompts in Schedule Manager
- Update model configurations
- Removed the `PLUGINS_DASHBOARD` opt-out and the legacy skills picker it kept alive. `/skills`, bare `/mcp`, and `/mcp show` (with no server name) always open the dashboard; `/mcp config` still opens the dedicated MCP wizard.
- Removed `/plugins`; its resources moved to `/plugin`, `/mcp` and `/skills`, with `/subagents` and `/instructions` for agents and instructions.
- Enabling and disabling hooks and LSP servers is temporarily unavailable: those toggles existed only in the `/plugins` dashboard that this release removes.

## 1.0.80 - 2026-08-14

- Update model configurations

## 1.0.79 - 2026-08-10

- Add support for enterprise allow-auto-only policy so /allow-all auto works while full allow-all remains blocked.
- Allow enterprise-managed sandbox policy to enforce a proxy URL while credentials remain user-controlled
- Agent Plugins spec plugins can now ship extensions under a com.github.copilot/extensions/ directory
- Add support for the kimi-k3 model
- Combine `--plan` with `--mode autopilot` to plan first and then implement without waiting for approval
- Manage multiple concurrent sessions from the Sessions tab and sidebar
- Add /sandbox policy to show effective sandbox paths, denials, and network access
- Queue prompts, shell commands, and supported slash commands in local sessions to run in order after the current task finishes
- Set "autoUpdate": true on an extraKnownMarketplaces entry in your user settings to auto-update its plugins at session start
- A tool directory inside your workspace that is on PATH (.venv/bin, node_modules/.bin, an in-repo GOPATH) no longer turns that part of the workspace read-only in the sandbox
- The `/app` command now opens the current session in the GitHub Copilot desktop app instead of landing on Home with the wrong folder (requires GitHub Copilot app 1.1.3 or later)
- On macOS, a sandbox read-only path nested inside a writable one now stays read-only instead of inheriting the write permission from the wider path
- On macOS, sandboxed commands can use UNIX-domain sockets again, so tools that talk over a local IPC pipe (tsx, vite, esbuild, jest workers) no longer fail with `listen EPERM`
- Sandboxed commands work when the working directory lives on a Windows Dev Drive
- `/theme` now only shows its deprecation notice for a valid color mode, so a mistyped mode no longer suggests an invalid command or hides the notice from your next valid `/theme`.
- Sandboxed git now authenticates to Azure DevOps, GitHub Enterprise Server, GitLab, and other non-GitHub remotes you have stored HTTPS credentials for
- A rare internal delay no longer prints a diagnostic warning on top of the interactive UI
- A failed session-history load no longer leaves the timeline permanently empty: the failure was silently discarded, so the transcript stayed blank for the rest of the session with nothing logged. It is now retried, and reported in the transcript and the log if it still fails
- Resuming a long session no longer collapses the timeline's scroll range while history renders in the background: entries that had not finished rendering were published as if they did not exist, so the scrollbar and scroll position jumped until the background render caught up
- Sandboxed wrapper builds (make and friends) get the dev tool caches their recipes need, based on the build manifests in the working directory
- Sandboxed commands can reach the network again on recent Windows builds, where every outbound connection was blocked even with outbound access enabled and no proxy configured
- Plugin custom agents honor deferred-tool-loading frontmatter
- A sandbox that cannot start an MCP server now fails in seconds instead of stalling the session, and sandbox startup failures for both MCP and language servers now say the sandbox was at fault and how to fix or opt out of it
- Login links are clickable during web and device-code sign-in
- Compute /context attribution against the Auto-resolved model so token totals are accurate for Free/Student users
- Disabling an extension no longer breaks elicitation, canvases, or tool permission prompts for other extensions
- A prompt stashed with ctrl+s now stays with the session it was typed for, so switching away and back and pressing ctrl+s restores it instead of finding it gone
- On Linux, searches and most shell commands blocked by the sandbox now offer to re-run outside it
- The /sandbox configuration dialog shows where sandbox settings are stored in settings.json
- The /sandbox configuration dialog groups the git, gh, and (on macOS) keychain settings under a new Auth tab, and the settings keys moved from `sandbox.gitAuth`/`sandbox.ghAuth` to `sandbox.auth.git`/`sandbox.auth.gh`. There is no migration: the old keys are ignored in settings files, and SDK requests that still send them are rejected as invalid rather than ignored
- Added a `worktreeBaseRef` setting that controls whether `/worktree`, `/worktree new`, and `--worktree` start from HEAD or the remote default branch. All three now default to HEAD; previously `--worktree` started from the remote default branch.
- Model picker groups models into Recent, Recommended, New, and other sections, and Shift+Tab switches grouping views.
- Large monorepos now use tgrep ([trigram-indexed grep for fast regex search in large codebases](https://github.com/microsoft/tgrep)) instead of ripgrep
- Ask user multi-select prompts include an Other option for free-text answers
- Improve teleported subagent /tasks navigation with nested tree browsing, current/all and finished-task filters, and a live timeline you can steer
- Prompt pinning is off by default; set pinnedPrompts to true to enable it.
- Use `/worktree new` to start a new session in a new worktree
- Pin the current prompt one row higher, in the row the tab bar already reserves, so it keeps the shape of the prompt it copies while costing the timeline one row less
- BREAKING: the sandbox setting `allowDevToolCaches` is renamed `allowDevToolAccess`, since it grants dev-tool config and registries too, not just caches. The old key is no longer read and is ignored silently, so an existing `false` opt-out reverts to the default (on). Rename it in settings.json and in any managed/MDM policy.
- /sandbox tags inactive settings as (disabled) and explains why they are locked, and documents dev tool caches in copilot help sandbox
- Show "pending · ctrl+c to cancel" for in-flight steering prompts
- Make /model session-scoped by default, and use /config model to set defaults for future sessions.
- Pin the current prompt as a single line instead of a three-row framed block, so it reads as chrome and returns rows to the timeline; with the tab bar on it sits directly below the tabs and costs the timeline nothing

## 1.0.78 - 2026-08-03

- Timeline headers show how long each tool call took, right-aligned and ticking live while it runs (for calls of at least 5 seconds). On by default — disable with `/settings showToolDurations`.
- First-party plugins automatically update to the latest version at session start
- Add the experimental /new-worktree command to create a new worktree and start a new conversation in it
- Copilot login now defaults to the browser flow for local desktop subprocesses without a TTY, including IDE integrations, while remote and headless environments continue using device code
- Interactive shell shortcut now launches on Enter and shows an inline hint when "$" is armed
- Extension slash commands run their handler exactly once per invocation when several extensions are loaded
- Inline images no longer render with their first row repeated down the whole picture after the timeline scrolls
- A run whose prompt is piped over stdin now treats its `sessionEnd` hook the same way `-p` does: the hook fires once per completed agent turn with `reason` `complete` (or `error` if the turn failed), instead of once at shutdown with `user_exit`. As with `-p`, a piped run that exits before completing a turn fires no `sessionEnd` hook
- Split-view sidebar: the red close confirmation now reads `x again to close` (or `x again to exit CLI` on the last session) instead of `x close`, so a second press is clearly what closes
- Expose token usage in ACP prompt results and live usage_update notifications
- Added a forceRemoteSettingsRefresh managed setting that requires a fresh managed-settings fetch on startup; when the setting is in effect and that refresh cannot be confirmed, plugin mutations and read-only marketplace operations alike (including `plugins marketplace` list, browse, and refresh) fail closed rather than proceeding without the server-managed policy
- Disabling the sandbox from a bypass prompt applies only to that session; new sessions start sandboxed again
- Managed settings now fall back to the persistent cache whenever a server-managed settings fetch fails for any reason (network error, a non-success HTTP status, or a malformed/unparseable response), and fail open — starting without the unconfirmed server restriction rather than the prior fail-closed behavior — when no usable cached policy is available
- When the sandbox blocks a shell command and bypass is allowed, CLI offers to re-run it outside the sandbox without asking the model
- /rewind no longer requires git and restores only the files Copilot changed, skipping any file whose contents no longer match what Copilot last wrote, with a conversation-only or conversation + files choice
- Add /permissions to switch between approval modes.
- ACP mode supports closing sessions with the closeSession request.
- Ctrl+Q now enqueues the highlighted mid-text skill completion instead of the partial token
- Switching sessions no longer restarts MCP servers or rebuilds hook state, so a turn running in another session is never halted with a stale-hook error
- Refresh deferred MCP tools after OAuth authentication
- New sandbox setting `allowDevToolCaches` (on by default): grants sandboxed builds access to toolchain caches, registries, and installs so builds work without extra setup. Set false to opt out.
- Honor explicit GitHub MCP toolset/tool config: keep gh-overlap tools and stop steering to the gh CLI when you opt in
- Warn on startup about unknown top-level keys in user settings.json (e.g. a misspelled setting) instead of silently ignoring them
- Shell completion for --model now suggests auto and supported model names
- Render long session transcripts progressively to keep scrolling responsive
- Resuming a long session is dramatically faster and far lighter on memory, because its history is now read once at startup (in parallel, across CPU cores) instead of being re-read in full for every check the CLI runs before it can paint. In our benchmark a 230MB, 74k-event transcript came back in well under a second instead of about ten, at roughly a quarter of the peak memory; the exact gain depends on your machine's core count and disk
- The /allow-all auto safety-judge model is no longer user-configurable; the judge model is now selected automatically.

## 1.0.77 - 2026-07-30

- Unconditional autopilot approval now disables sandbox for the current session when bypass is allowed
- Ctrl+G opens your editor to edit ask_user freeform answers without closing the prompt
- Add a browser-based (web) OAuth login flow, now the default for `copilot login` on local interactive terminals (device code remains the default on remote/headless terminals). Use `--web-flow`/`--device-code` to force a mode, or pick one in the interactive `/login` command
- Support enforcing managed sandbox policy via macOS and Windows native MDM settings
- Allow reasoning effort to be omitted so the server can select the default

## 1.0.76 - 2026-07-29

- Add enable/disable controls in /plugins for plugins, instructions, agents, LSP servers, and hooks
- Add support for the grok-4.5 model
- Sandbox denied paths are enforced for relative and symlinked entries on macOS and Linux (Windows cannot deny per path)
- Unsent prompt text now stays with the session it was typed for (for the rest of the CLI session) instead of following you to the session you switch to
- Resuming a session now restores its autopilot or plan mode instead of reverting to interactive, so the autopilot-only `task_complete` tool stays available and the mode matches the session you left
- URL permission prompts now keep their sandbox-bypass warning and the model's reason when a host integration rebuilds the prompt, so an elevated fetch is no longer shown as an ordinary one
- When an update is auto-downloaded, the notification suggests /restart and drops the warning color
- /diff scrolls and syntax-highlights large multi-file diffs faster
- Split-view sidebar: hover-to-focus is now off by default (opt in with `sidebar.hoverFocus`), the active session card is accented by default (opt out with `sidebar.accentActiveSession`), and the closed-state `open sidebar` hint always renders in the neutral hint color
- `web_fetch` now follows HTTP redirects instead of failing, asking permission for the redirect target when it is on a different origin and showing where the redirect came from
- Add a directable queue manager (staff) to reorder, edit, remove, repeat, and immediately send queued messages
- New Sessions sidebar for managing multiple concurrent sessions: switch between them, spawn new ones, and see their status at a glance. Turn it on with experimental mode (`/experimental on`).
- Enterprise administrators can enforce a restrictive sandbox floor: managed settings tighten (but never loosen) the user's sandbox policy, and the `/sandbox` dialog surfaces the org-configured managed values with locked fields and managed filesystem paths so admins can confirm what is enforced.
- Sessions no longer fail every turn with "Holder terminated during creation" after a subagent finishes
- Startup tips only suggest /init in repositories that don't already have Copilot instructions
- A `userPromptSubmitted` hook returning a non-string value for `modifiedPrompt`, `modifiedTransformedPrompt`, or a handled `responseContent` no longer corrupts the session; the value is ignored, a type-only warning naming the field is logged, an empty-string replacement is rejected instead of blanking the model-facing content, a hook that sets `handled` without a usable `responseContent` is now diagnosed instead of silently falling through to the model, and a `null` `additionalContext` is treated as absent instead of being injected as the literal text `null`; hook output is also bounded at 10 MiB per invocation, so an HTTP or command hook returning an unbounded response can no longer exhaust memory or leave an oversized session behind
- Show recent shell output for large commands that write to a file
- The /instructions picker now respects --no-custom-instructions.
- Render inline images in Rio terminals that support Kitty graphics
- Sandboxed searches now offer an immediate bypass prompt and avoid duplicate bypass prompts.
- Voice mode pauses playing media before recording and resumes it afterward, where supported (macOS and Windows)
- Show the number of active scheduled prompts in the footer
- Add /limits predict to suggest a session AI-credit limit from similar sessions.
- Add configurable timed refreshes for custom status-line commands
- Queued messages list no longer shows a blank row or inflated count, and Ctrl+C removes your own newest queued message
- Changing the `mouse` setting mid-session now takes effect immediately, from both `/settings mouse on|off` and the `/settings` dialog, instead of being saved but ignored until the CLI restarted
- web_fetch routes through the configured sandbox proxy when outbound is allowed, and denies egress when network.allowOutbound is false (a proxy no longer overrides the user's outbound policy); when a proxied fetch fails it warns that curl/wget share the same proxy, and suggests requestSandboxBypass only when the sandbox proxy itself is unreachable
- Improve subagent delegation for small tasks and parallel work
- Queue mid-turn /model changes and apply them after the current response finishes
- Restore the early warning when unreclaimable system and tool context nears the limit, before automatic compaction is blocked
- Session working directory no longer reverts to the original checkout shortly after `/worktree` switches into a new worktree
- MCP tools load faster from definition-scoped snapshots, with process-wide and per-server cache opt-outs.
- Autopilot stays selected after task_complete by default; set stayInAutopilot to false to return to interactive mode after each task

## 1.0.75 - 2026-07-24

- Add support for Claude Opus 5

## 1.0.74 - 2026-07-23

- Typing `?` while the /search bar is open enters it as text instead of opening quick help
- Add support for Open Plugin Spec v1 plugin manifests and mcp.json configuration
- IDE integration reconnects reliably when the CLI reloads MCP servers or changes directory
- Multi-turn subagent timelines show every prompt and response in the correct order after reopening /tasks
- Subagent timelines identify whether prompts came from the main agent or another subagent
- Show a first-run splash to opt into the default sandbox
- Adding support for gemini-3.6-flash
- The `/mcp add` and `/mcp edit` wizard now preserves `=` characters in environment variable values (such as base64 padding), so secrets and tokens are stored correctly.
- Remote session uploads stop retrying permanent Mission Control 400/404 responses
- Show Tab in /settings footer to switch scope tabs
- Downscale oversized tool-result images so CAPI Responses requests continue
- When multiplexing sessions, a session's open dialog no longer leaks into another session; eligible pickers reopen when you switch back
- The `$` interactive shell shortcut now opens a shell even while the agent is working
- Fully honor the skill disable-model-invocation flag
- Warn when a participating language server reports a different symbol than the one requested
- Steering interrupts shell output waits without stopping the running command
- Increase the Responses request size limit
- Plan mode now allows session-folder planning artifacts while still blocking clear file mutations outside the session folder.
- Add `/model plan` (or `/model --plan`) to pick a model used while in plan mode; pass a model id, `off` to clear, or no id to open the picker. Reverts to the session model when you leave plan mode.
- Resume search matches session titles even when whitespace differs

## 1.0.73 - 2026-07-20

- Anthropic subagents continue working when additional directories are configured
- Resolve relative links in custom agent instructions from the agent file location

## 1.0.72 - 2026-07-20

- An `agentStop` hook that always blocks no longer loops indefinitely: the CLI now ends the turn after 8 consecutive blocks, and `agentStop` hooks receive a `stop_hook_active` flag so they can detect a forced continuation and self-limit
- Add opt-in git and gh authentication inside the OS sandbox
- Sandbox macOS keychain access now defaults off for tighter isolation; re-enable it in /sandbox if a command needs it
- Lifecycle and subagent hook commands run in the current session directory after /cd
- Deleting an MCP server with /mcp delete stops its running background process
- Toggling /sandbox restarts only local MCP servers and leaves remote servers connected
- Command approvals no longer carry over to another repository after you switch with /cd
- The GitHub tab's Open in web action now reliably launches your browser on Windows
- Preserve pasted prompt content when changing models through Ctrl+X /model
- Corrected the added-line count shown when creating a file so files ending in a trailing newline no longer report one extra line
- /worktree and /move no longer fail to create a worktree for an auto-generated branch name when many similarly-named branches or a leftover worktree directory already exist: the numeric-suffix search is no longer capped at 5 and now skips stale unregistered worktree directories (an explicitly supplied branch name still errors on a collision)
- /worktree <task> no longer intermittently runs the kickoff task in the main repo instead of the new worktree
- /worktree and /move now propagate folder trust to the new worktree before switching when the source is already trusted (avoiding a spurious folder-trust prompt in that case), /move addresses its git stash precisely so a concurrent stash can't misplace changes, and worktree creation skips a leftover directory instead of failing
- Show the exit resume hint for a renamed session with no messages when its workspace is only available as a cached snapshot
- Show a connected message after a slow MCP server eventually connects
- Add `update`/`uninstall` verbs to `/plugins`, let `enable`/`disable`/`remove` target plugins, MCP servers, or skills via `--plugin`/`--mcp`/`--skill` flags or a positional kind, and support installing skills with `/plugins install --skill`
- Add a /plugins help command plus skill, MCP, and marketplace management for full /plugin parity
- Session exports keep angle brackets intact in inline code and top-level fenced code blocks
- Show MCP server status correctly for names like constructor and **proto**
- Keep the session highlight on the nearest live row when closing a session, in both the Sessions split view and the standalone Sessions tab
- Pad inline hex color swatches once inside Markdown lists
- Type $ at the prompt to open an interactive shell in the current session directory (enable it with `/settings shellShortcut on`; off by default)
- Nested markdown lists render correctly in buffered output (`-p --stream off` and detail screens): sub-bullets are no longer glued onto the parent item's line or flattened, and are indented under their parent
- `copilot skill list` now strips terminal control characters from skill names and descriptions, so a crafted skill can no longer inject ANSI escape sequences into the listing output.
- Install skills from the CLI with `copilot plugins install --skill <file, URL, or directory>` (add `--scope project` to a file or URL install to install into the repository)
- Show default values in /settings and let booleans cycle back to default
- Require SSO for remote control when managed settings demand it
- Mask secret values in /settings show output
- Show hex color codes written as inline code (e.g. `#FF0000`) as color swatches, and add a renderHexColors setting (on by default) to toggle hex-color swatches
- Add /model --session (-s) to change the model, reasoning effort, or context window for just the current session, leaving global settings unchanged.
- Detect VS Code, Cursor, and Windsurf through parent processes in /terminal-setup
- The Sessions sidebar is now navigable with the keyboard and mouse (arrows open and focus it and move the selection, and Enter or a click switches to a session; press n to spawn a session or x twice to close one from the keyboard); /settings can disable it or stop restoring remembered sessions
- Add --plugin, --mcp, and --skill flags for plugin mutations
- Add skill removal support to `copilot plugins remove --skill`
- Wrap ask-user and elicitation inputs in the split-pane chat view
- Modified vim keys (Ctrl+K, uppercase J/K) no longer move the selection in tool-permission prompts and other text-input select menus; only unmodified j/k, the arrow keys, and Ctrl+P/Ctrl+N navigate.
- `/terminal-setup` now refuses to modify a VS Code keybindings.json that contains a JSON syntax error (instead of rewriting it and reporting success), matching its documented invalid-JSON handling.
- Reveal full file paths when expanding compact editing rows
- Make the plan-approval menu deterministic across models
- Keep /add-dir directories visible in the agent context across turns
- Multi-turn subagents are always enabled, so you can send follow-up messages to running agents
- Enable tool search for Claude Haiku 4.5+
- Emoji shortcodes like :tada: no longer render with a spurious trailing space in printed and PR/issue/gist output
- Deliver scheduled prompts as steering messages when the agent is busy

## 1.0.71 - 2026-07-16

- `copilot -p --autopilot` no longer hangs when a background shell or agent outlives the turn; it now honors the COPILOT_TASK_WAIT_TIMEOUT_SECONDS timeout the same way plain `-p` does.
- Reopening the /subagents model picker keeps each agent's reasoning effort and context tier
- Refresh memory context after 30 minutes in long-lived sessions
- Keep MCP tool lists up to date when servers change
- Avoid leaving long-running background git processes after exit
- Add a configurable maximum for Ctrl+R command history
- On startup, an invalid settings.json now shows a warning identifying the offending value instead of silently ignoring your settings
- /terminal-setup no longer skips setup on terminals without real kitty keyboard support
- Add /voice devices to choose and persist the microphone for voice mode
- Limit which built-in agents are available to tasks and subagents
- Add canvas support in the CLI for extension-driven interactions
- Enforce the sandbox filesystem policy on LSP file reads and rename edits
- Allow empty owner and author emails in marketplace metadata
- Keep all MCP Server Type options visible on short terminals
- Mark disabled skills in `copilot skill list` and its JSON output
- Plan mode now hard-blocks built-in tool calls that would modify the workspace, so the agent can no longer edit files or run mutating shell commands while planning (built-in mutators like opening a pull request are blocked; MCP and external tools are still allowed)
- Improve /chronicle cost-tips recommendations with richer cost profiles
- Highlight standalone hex colors inline in Markdown
- Persist GitHub MCP toolset/tool config via settings.json (githubMcpToolsets, githubMcpTools, etc.)
- Add `plugins marketplace` subcommands to list, add, and remove plugin marketplaces
- Persist sidebar sessions across restarts
- Add plugins marketplace browse and update commands
- Split /worktree and /move: /worktree now creates a new worktree and leaves your uncommitted changes behind, while the new /move carries them into the new worktree
- Add local and cloud cost profiles to /chronicle cost-tips
- Switching to autopilot mid-turn now auto-answers questions asked during that same turn
- Custom agents that request a shell tool by alias now also receive the matching read, list, and stop shell tools
- Slash commands and their autocomplete now match regardless of case (e.g. /SESSION works like /session)
- Show repo-enabled plugins in /plugin list and skill pickers
- Press ? twice to dismiss quick help and start a prompt with a literal ?
- Shell completions suggest positional-argument choices
- Show the /app launch message and download link immediately on Linux
- Validate --max-autopilot-continues rejects NaN, negative, and fractional values
- Honor NO_COLOR in the CLI even when chalk cached a color level
- Apply updated session options (shell flags, streaming, custom agent defaults) immediately after /settings changes
- Announce the focused /model row for screen readers
- Announce the focused picker row to screen readers
- Show selected custom agents once in /agent and keep their source label when the file name differs from the display name
- Clear the /model pricing banner when no models match
- Keep /share file session and /share html session from using the full-session selector as an output path
- Honor --context in fresh interactive sessions
- Fixed the model picker changing a hidden model's reasoning effort or context window when the search matched no results, and hid the inert key hints shown in that empty state
- Display plugin root skills as /plugin instead of /plugin:plugin
- Keep valid hooks in a config file when one hook entry is malformed
- Denying write(path) now blocks only the specified path
- Using --add-github-mcp-tool "\*" now enables all GitHub MCP tools
- Render empty untracked files without a phantom added line
- Show clean failure messages when copilot skill add fails
- Press Enter on a blank settings array item to show an error instead of saving an empty value
- Press Enter once to toggle booleans with a registered default in /settings
- Declining folder trust in /cwd keeps your live session open and returns to the previous folder
- Show a warning when a workspace MCP config is malformed or cannot be loaded
- Make bare `copilot mcp` and `copilot skill` print help and exit 0, matching `copilot plugin`. Consistent with `plugin`, the implicit `help <subcommand>` form is not supported for these groups; use `copilot mcp <subcommand> --help` (or `copilot skill <subcommand> --help`) instead.
- Show malformed allowed_models.txt policy errors cleanly in -p mode
- Resume synced sessions by name without a false multiple matches error
- Show an error when --name is used with --session-id for an existing session
- Show --plugin-dir plugins in copilot plugin list
- Keep backgrounded sessions alive when you switch away from them
- Link bare #number GitHub refs in -p --stream off output
- Show the startup banner only on the first launch when set to once
- Allow `copilot update` and `/update` to accept `stable` as a channel
- Surface --plugin-dir warnings in the terminal
- Surface the real load error for malformed custom agents
- Reject --continue when used with --resume
- Prompt mode now exits non-zero when a `--share` or `--share-gist` export fails
- Server mode reconnects OAuth MCP servers from cached tokens
- Keep stored Git credential helpers available for marketplace plugin installs
- The /model picker shows the Auto model description as markdown with a clickable Learn More link
- Keep sessions tied to their working directory across prompts, restarts, and workspace tools
- Always offer a custom answer in ask_user choice prompts
- Lower the default maximum sub-agent nesting depth from 6 to 4 to curb runaway recursive sub-agent delegation. Usage-based billing users can still adjust `subagents.maxDepth` (up to 128).
- Add a pinned prompts setting in /settings to control prompt pinning
- Add Repo and Repo (local) scope tabs to the /settings dashboard
- Interactive shell commands now fail with a retryable "reconfiguring" message instead of an "unknown shellManager handle" error after the shell manager is disposed, and a detached command's completion notification is no longer lost when the shell context is reconfigured while a read is in progress
- Reject custom-agent names that would create hidden files
- Reject malformed --allow-tool and --deny-tool patterns with an error message
- Show retained shell output in /tasks Shell Details for finished tasks
- Remove duplicate Error: prefixes from plugin command failures
- Shell completions stop suggesting subcommands as flag values
- Show singular message counts in /usage activity graph
- Keep /cd from switching to files or inaccessible directories
- Dismissing the quick-help overlay with ? no longer leaves a stray ? in the prompt
- --sandbox and --no-sandbox now show their "ignored" warning during interactive startup when the sandbox feature is unavailable (previously it was only visible in non-interactive mode)
- Show the full command with its arguments (not just the wrapper) in the /mcp server detail view
- Hide the inert navigate and view-log hints in the empty /lsp logs (LSP Services) panel
- Exit non-interactive prompt runs with a failure code when a prompt is blocked before responding
- Show the Auto discount in the redesigned inline model picker
- New sessions start in the default directory instead of the active session's cwd
- Fish completion only offers enum values for closed-choice flags
- Use targeted validation commands and lighter install guidance by default
- Use ctrl+x → x to close a session and ctrl+x → h to hide the split sidebar

## 1.0.70 - 2026-07-09

- Add GPT-5.6 model support
- Show a single Error prefix for mcp and skill command failures
- Show the real parse error when --agent selects a malformed custom agent
- web_fetch works through mandatory HTTPS proxies
- Hide / search on the Gists tab
- Treat superseded subagent runs as cancellations instead of failures
- Add paginated session.mcp.resources read/list/listTemplates RPCs for MCP server resources
- preToolUse hooks that exit with code 2 deny tool calls
- Create draft skills when Forge finds a clear workflow pattern
- Hide the GitHub App install nudge in remote terminals
- Pin plugins to an exact commit SHA using the `sha` field in plugin source configuration
- Add --sandbox and --no-sandbox flags to turn the OS-level shell sandbox on or off for the current session only, without changing your saved sandbox setting (useful with -p)
- Add /refine to rewrite a rough, stream-of-consciousness prompt into a clear one
- Add --repo and --local flags to /settings and /model
- Add a setting to show or hide timeline timestamps
- Let a trusted repository pin the model, effort level, and context tier and extend the URL/MCP/skill deny lists via .github/copilot/settings.json
- Expose SDK APIs to manage live MCP servers in running sessions
- Show the active user's models after /user switch
- Declining an extension's permission prompt no longer disables tool approvals for the rest of the session
- Avoid redundant background agent notifications after a blocking read_agent returns its result
- Startup auth errors recommend the real `copilot login` command
- Keep merge-semantics settings editable in /settings
- Re-sync managed plugins when their cache is missing or empty
- Copy the last assistant response even after command echoes
- Persist the last-logged-in user on every login so a restarted runtime client stays authenticated
- Hide /agent picker navigation hints when there is nothing to select
- Open the plan file or research report with Ctrl+Y in any mode
- Keep terminal color scheme changes in sync over SSH and remote shells
- Prefill /chronicle search so it can accept a query
- Show a distinct scrollbar thumb glyph in the /model picker on the no-color path (--no-color, non-color terminals) so the scroll position stays visible
- Skip launching a browser in remote terminals
- Arrow keys in /search and reverse search stay in search instead of switching tabs
- Restore tool event ordering so permission prompts appear after tool start
- Show only one cancellation message when streaming is aborted
- Keep /pr tables aligned in compact timeline view
- Show clear validation errors for empty or non-ASCII skill and command names
- Keep footer selection highlights aligned when the session bar is open
- Fail fast when marketplace plugin git auth needs a terminal prompt
- Dismiss other pending read and fetch sandbox-bypass prompts after you disable the sandbox
- Fix a crash on Windows triggered by desktop toast notifications
- Improve GPT-5.6 commentary guidance for tool-driven progress updates
- Highlight the sidebar toggle hint in the input footer
- Make markdown links and bare URLs in the timeline and tool output clickable
- Reclaim the blank line under the home tab bar: the timeline (and Sessions+Current split) sits flush under the tabs when a prompt is pinned, keeping one breathing line only while nothing is pinned
- Press Tab to switch the context window in /model
- Long-running sessions refresh enterprise managed settings hourly
- Mark locally-spawned MCP servers that run inside the sandbox in `/mcp list` (e.g. `connected (sandboxed)`)

## 1.0.69 - 2026-07-07

- Label built-in file edits with a (sandbox policy) badge instead of (sandboxed), since they follow the sandbox policy on a best-effort basis rather than running in the OS-level sandbox
- Reload installed plugin extensions without restarting a session
- Add a /plugins dashboard to manage installed plugins
- Open quick help from an empty prompt without leaving a stray ?
- Add minimal reasoning effort for gemini-3.5-flash
- Show a scrollbar in the /model picker list
- Show disabled servers as disabled in /lsp test
- Let built-in file edits bypass the sandbox when you approve it
- web_fetch now follows the active sandbox network policy (denying outbound or local targets the policy blocks) and, when the host opts in via sandbox.allowBypass, lets you approve a one-time bypass from the fetch prompt
- Show exact local assistant usage in Chronicle and session SQL
- Confirm before resuming a remote session from a different repository
- Delay read-only remote session creation until you send the first message
- Display reasoning-effort labels in the CLI footer
- Show descriptions for sandbox userPolicy settings in /settings
- Reject explicitly empty --name= values when starting a session
- Create delegate PRs against the current branch by default, with /delegate --base to choose another PR target branch
- Make /copy fall back to wl-copy on Wayland
- Improve /sandbox add-path suggestions so they open only when you ask for them
- Improve /chronicle cost-tips with more precise evidence-backed recommendations
- Hold Alt (Option on macOS) while scrolling to move one line at a time
- Resume and switch large sessions faster
- Speed up /diff rendering and scrolling on large diffs
- Keep the full /model picker on screen when the timeline is full, re-snapping as its details banner grows so the search box and hint bar are no longer clipped below the terminal
- Hide transient console windows when the CLI starts helper processes on Windows
- Auto-approval timeline entries now include the request subject, such as the command, path, URL, or tool name
- /allow-all auto now requires experimental mode (/experimental on or --experimental) instead of the AUTO_APPROVAL env var or feature flag
- Show /rubber-duck in pre-auth help and self-documentation
- Include files inside new untracked directories in /diff local edits
- A prompt taller than the screen stays scrollable when its top scrolls off, instead of collapsing to a pinned header
- Require Copilot login before ACP authenticate returns success
- Show the full assistant response in prompt mode when --stream is off
- Disconnect a repo-scoped plugin's MCP server when the repo disables it or the session leaves the declaring repository
- Prevent `copilot init` from hanging in non-interactive mode
- Reject empty --session-id= values instead of ignoring them
- Reject empty --resume= values instead of starting a new session
- Preserve emoji in truncated timeline tool arguments
- Show plain Shift+Enter in /terminal-setup output
- Keep session resume working when token timing includes fractional milliseconds
- Complete @-mentions for files whose names start with [DIR]
- Sign in to MCP servers through the CLI OAuth callback flow
- Reveal the full /user switch picker when the timeline is full so its hint bar is no longer clipped below the terminal
- Add /mcp list to show attached MCP servers and their status, and allow /mcp list and /plugin list to run while the agent is working
- Allow opening the /mcp manager while the agent is working to enable or disable servers mid-turn; add, edit, delete, and re-auth stay paused until the turn finishes
- Add auto allow-all mode that auto-approves requests an LLM judge evaluates as acceptable
- Add a `stayInAutopilot` setting (default false) that keeps the CLI in autopilot mode after an autopilot task completes
- Pinned prompts keep their full frame aligned while scrolling
- Suppress macOS pasteboard stderr during clipboard reads and writes
- Keep colons intact in rendered markdown output
- Warn when multiple plugins define the same MCP server
- Collect debug logs without truncating large files or dropping multiline secrets
- Find PRs from worktree branches when the local branch name differs from the PR head ref
- Skip the autopilot permission prompt when bypass mode is disabled by policy
- Allow WSL UNC paths for local files in the CLI
- Apply --reasoning-effort reliably when the CLI starts
- Keep slash-command picker rows intact in tab-expanding terminals
- Keep model switches working when tool call IDs include punctuation
- Double-press Esc now interrupts the running main turn (flushing queued messages), or stops background agents when the main agent is idle
- Prevent benign Windows crash reports when the CLI exits
- Wrap clipboard writes in tmux passthrough so copy reaches the outer terminal
- OAuth-gated MCP servers now register their tools after reconnect
- Keep CLI authentication working in one-shot sessions
- Ctrl+C dismisses ask_user and elicitation prompts like Escape
- Show Authenticate for cancelled MCP OAuth requests
- Keep /help from listing rewind/undo twice
- Keep MCP servers in needs-auth after OAuth cancellation
- Hide staff-only commands from pre-auth help and self-documentation
- Surface skill loading errors and warnings in `skill list`
- Browse and filter models more easily in the CLI model picker
- Resume sessions faster by removing quadratic work when rebuilding the timeline
- Warn when static context uses most of the prompt budget and block requests when little conversation room remains
- Improve CLI responsiveness when reading and writing session databases
- Improve slash-command and theme picker option descriptions
- Remove inert sandbox host lists and the Clear policy on exit toggle
- Add file and folder completion to /sandbox path entries
- Update a backgrounded session's branch label in the Sessions split view when its working directory changes
- Skip unnecessary MCP reloads when returning to an already-loaded session
- Prevent the tgrep indexer from running out of memory on large monorepos, and fall back to ripgrep if the indexer is killed instead of repeatedly restarting it

## 1.0.68 - 2026-07-01

- Add support for the kimi-k2.7-code model
- The focused field in the /mcp config form is marked with a "❯ " chevron, not color alone
- Keep IDE tools available during transient IDE disconnects, returning a clear error while disconnected and recovering automatically when the IDE reconnects
- Tab completion shows slash command aliases inline (e.g. /pr automerge|agentmerge)
- Stop hooks from erroring and denying every tool when a session's working directory or git worktree has been deleted
- Keep the footer model status in sync when reasoning effort or context tier changes
- Avoid duplicate skill and command parse errors from symlinked scan roots
- Update the Sessions sidebar branch after /cd and /worktree
- Find agents and instructions under Win32 extended-length paths on Windows
- Show descriptions for slash-command input choices
- Prevent terminal corruption when copying selected timeline text on macOS
- Fold symlinked sandbox paths into a single row
- Browse, resume, and switch between sessions from the agents screen
- Code review retries transient git failures when gathering changes
- Skip malformed plugin manifests and keep loading valid plugins
- Show plan budget details in the statusline and /usage for supported plans
- Render Thai and Devanagari text correctly in clipped output
- Keep file edits and patches within the sandbox filesystem policy
- Preserve wrapped OSC 8 hyperlink IDs in terminal output
- Let device-managed settings override server-managed settings
- Keep embedded /skill tokens in skill prompt context
- Let git commands work from repo subdirectories in the sandbox
- PowerShell variable references no longer trigger content-policy refusals
- Tell the agent when the working directory changes between turns so it uses the new directory for commands and relative paths
- Default to a steady vertical-bar cursor in interactive sessions
- Disable cursor blinking at startup without changing cursor shape
- Reject sandbox path edits that conflict with symlinks in other lists
- Keep the status line visible when the slash-command picker opens
- Custom agents keep their tool filters in nested subagents
- Preserve multibyte characters (emoji, accents, non-Latin text) in the /diagnose session log excerpt

## 1.0.67 - 2026-06-30

- Disabling the sandbox for the rest of the session now takes effect immediately, so shell and search commands stop re-prompting to bypass it mid-turn
- Subagent sessions keep parent tool restrictions
- Show warnings and errors when host custom agents fail to load
- Require session limits to be at least 30 AI credits
- Add Claude Sonnet 5 as a supported model
- Allow tool calls to continue when hooks time out
- Ctrl+Q now enqueues the highlighted slash-command argument completion
- MCP OAuth against Microsoft Entra servers behind a tenant vanity domain (e.g. Copilot Studio) no longer fails to refresh or re-authenticate (AADSTS9010010 / AADSTS90023)
- Prompt mode exit summary shows a resume hint to continue the session

## 1.0.66 - 2026-06-30

- Use a non-blinking block cursor during interactive sessions, restoring your terminal's default cursor on exit
- Add support for Claude Opus 4.8 Fast and deprecate Claude Opus 4.6 Fast
- MCP add/edit form accepts HTTP-style `Key: value` headers
- Keep LSP servers from starting twice during startup
- Avoid blocking commands that contain Windows-style path fragments
- Let Copilot read output from and stop detached background shell commands
- Large output handling now respects custom output directories and a disable setting
- Prevent PR description generation from crashing on empty assistant responses
- Render the timeline as a compact "highlight reel" with single-line tool and reasoning rows for all users
- Add @ file and # GitHub ref completions in relay sessions
- Show the correct session age when filesystem birthtime is missing
- Prevent duplicate final assistant messages for GPT models
- Terminal title updates work in more terminals
- Show a (sandboxed) badge on compact Search timeline entries
- Git commands work in sandboxed linked worktrees
- Show the current pull request link as a status-line item
- Show quota snapshots for WebSocket Responses requests
- Show accurate Anthropic reasoning token counts
- Let grep and glob retry blocked searches after sandbox approval
- Format terminal titles with the session title and GitHub Copilot suffix
- Skip synchronized output under tmux to avoid mouse pointer flicker
- Session limits now apply across the current conversation, reset on /clear, and use the sessionLimits option key.
- Hide excluded built-in agents from agent selection
- BYOK sessions using Anthropic models no longer hit HTTP 400 errors from adaptive-thinking mismatches — neither from injecting adaptive thinking on models that don't support it, nor from sending standard thinking to models that require adaptive. Thinking-mode selection for dual-mode models is unchanged.
- Allow skills with the same name from different plugins to coexist
- Let integrations read and write CLI user settings
- View LSP server logs in /lsp logs and read_agent
- Prompt to install gh CLI when it is missing in GitHub repositories
- Add GitHub attachment variants to prompt rendering
- Extension toggles preserve the selected mode
- Return to the prompt after cancelling attached shell commands
- Keep background git status checks from disrupting concurrent git commands
- Recover corrupted session history on load
- Preserve newlines in /after and /every scheduled prompts
- Keep multi-line /worktree tasks intact when starting them
- Make /cd path completion keep Enter, Escape, and Tab behavior in sync
- Keep session-store searches and context lookups responsive
- Show desktop notifications on macOS from the CLI
- Paste WSL images when Windows env vars are unavailable
- Keep selection on the adjacent task after removing one
- read_agent since_turn: 0 now correctly returns all turns including turn 0
- Filter non-JSON stdout lines from MCP servers during startup
- Perform tokenizer warmup in parallel on a background thread for better startup performance
- Show submit times next to user prompts in the timeline
- Improve /share to manage synced session visibility
- Expand @-style imports in AGENTS.md, CLAUDE.md, and Copilot instruction files
- Make /pr auto keep working through CI, review, and merge queue
- Clicking to expand a compact timeline entry holds it in place and reveals its content downward
- Configure subagent concurrency and depth limits in /settings (usage-based billing users)
- Add `/chronicle skills review` for reviewing proposed draft skill changes, with options to accept, reject, or defer each draft
- Add desktop notifications for attention prompts and idle sessions
- Make /share use Mission Control links for session sharing
- Snapshot creation retries transient HEAD lookup failures instead of crashing
- Keep `/chronicle reindex` responsive and show progress in the timeline
- Return to the last open GitHub issue, pull request, or gist view when switching tabs
- Resolve package argument placeholders when installing MCP registry entries
- Keep queued messages from getting stuck behind background work
- Retry managed settings fetch after transient connection-pool errors
- Stop showing broken-pipe errors when a sandboxed MCP server exits mid-request
- Properly recover MCP host-delegated connections when OAuth tokens expire or need broader scopes
- CLI git checks skip optional locks so status and branch lookups keep working in busy repositories
- Collapse multi-line sub-items into one inline line in compact timeline rows
- Inline hook settings now handle nested Claude-style hook groups correctly
- Keep the CLI responsive during secret filtering
- Search inputs match queries that have leading or trailing whitespace
- Keep idle agents available after you cancel a turn
- Show sandbox-bypass warnings and label bypassed commands
- /pr auto now starts a self-paced loop that fixes one thing per run and paces itself around CI to drive the PR to green; /pr automerge keeps going until the PR is merged. Manage or stop it from /loop or /every.
- Enable /rename in remote-hosted (cloud and relay) sessions
- Add toggle to enable or disable MCP servers in the CLI from MCP list view
- Add experimental response limits controls to CLI settings
- Let managed settings configure OpenTelemetry export
- MCP tools on OAuth-authenticated remote servers now recover automatically after a mid-session token expiry, matching the existing OIDC retry behaviour. A 401 during a tool call triggers a non-interactive reconnect, and servers needing interactive re-auth are retried at the start of the next turn.
- Add persisted dynamicRetrieval setting (and --dynamic-retrieval skills=<on|off> flag) to enable or disable embeddings-based retrieval of skills
- Let custom agents set reasoning effort in their definitions
- Pass a task to /worktree (e.g. 'fix the login redirect') to name the branch for that task and run the sentence as the first prompt in the new worktree
- Added runtime telemetry for the MCP host token-injection OAuth flow, recording when an OAuth broadcast is emitted to the host and how the host responds (token or cancelled) with response latency
- Show merge status for each pull request in the Pull requests tab, and refresh the cached statuses on demand by pressing r
- Fix a soft hang where the CLI stopped responding to input if a startup prompt (folder trust, screen reader, or Copilot free signup) opened while a non-Main home tab was focused
- Guide the agent to format cross-repository issue/PR references as owner/repo#number (reserving bare #number for the current repo) so they don't mislink to the current repository
- Keep /restart working when shutdown teardown takes too long
- Copy text to the clipboard on WSL when cmd.exe is not on PATH
- COPILOT_HOME and --config-dir stop loading skills from ~/.agents/skills
- Keep per-extension disabled selections when switching extension mode in /extensions
- Copying wrapped text from the scroll view keeps spacing correct
- Voice mode turns itself off when the engine fails to start at boot
- Quit cleanly with Ctrl+D during startup before authentication completes
- Keep framed user messages from clipping trailing characters at the right edge
- Inline images stop writing to the shell after exit
- Display descriptions for slash command subcommands
- Refresh MCP server headers automatically after authentication changes
- LSP commands and tools resolve project configs and server paths more reliably
- Add --allow-all-mcp-server-instructions to optionally include instructions from all MCP servers in system prompts
- Auto-accept opt-in MCP consent prompts in --yolo sessions while still showing system permission prompts
- Use the full terminal height in full-screen views
- Use clearer icons for shell and search timeline entries
- Match the terminal text color to the GitHub theme canvas
- Show the active agent mode in the working footer text
- /worktree keeps a valid branch name exactly as typed, e.g. feature/JIRA-123, instead of flattening it to a slug like feature-jira-123
- With no argument, /worktree names the branch from your uncommitted changes and recent conversation using your active model instead of a fixed small one
- Consolidate color palette settings under /settings theme
- Store CLI settings and session state more reliably

## 1.0.65 - 2026-06-24

- /cd now persists the working directory so resuming a session returns to it, and discovers custom agents in the new directory
- Commands with slash-prefixed string arguments (e.g. --body "/azp run") no longer trigger spurious filesystem permission prompts
- Fullscreen timeline stays anchored when older content is trimmed
- Resume open canvases automatically after restarting the CLI
- Add an opt-in status bar item showing CI check status (passing/running/failing) for the current branch
- Add a `copilot skill` subcommand (and a `/skill` alias for `/skills`) to list, add, and remove skills from a file, URL, or directory
- Prevent the GitHub background from flashing on startup with non-GitHub themes
- Prevent brief console windows from flashing on Windows when the agent runs hook commands or resolves command paths
- Include userPromptSubmitted hook additionalContext in the model-facing prompt
- Keep Windows paths intact when adding stdio MCP servers
- Stop MCP shutdown from waiting on in-flight server connects
- Restart the CLI without shutdown timeouts
- Remove syntax highlighting from shell commands in the timeline
- Keep custom-agent subagent model selections when using BYOK providers
- Parse /every schedules on the session's main model
- Render inline images reliably in tmux
- The ask_user freeform option wraps text and keeps the cursor aligned
- Save custom status line commands in /settings
- Show the streaming byte count separately from the cancel hint
- Handle wakeup misfires with a graceful message when no self-paced schedule is active
- Silent MCP OAuth refresh reuses the granted scope so reconnects stay signed in
- Up/down history and Ctrl+R reverse search now include past shell commands while in normal mode, so you can recall and re-run a shell command without first typing ! to enter shell mode

## 1.0.64 - 2026-06-23

- Path access prompt shows resolved symlink targets so you can see exactly what access is being granted
- Show the pay-as-you-go additional usage budget at launch, refresh it after a request is rejected for hitting the additional spend limit, and show a friendly message when the additional usage limit is reached
- Add websocket responses support for BYOK OpenAI-compatible providers
- Resumed sessions reproduce the original attached-file references even if those files later change on disk, avoiding prompt-cache resets
- Free-text search terms containing colons (e.g. `CLI:`) now return correct results in Issues and Pull requests search instead of being misread as invalid qualifiers by GitHub
- Support static OAuth client overrides, including client secrets, for MCP server authentication
- Preserve keystrokes typed while the CLI is still loading
- Add an option to bypass the sandbox for shell commands
- Add mouse click and double-click selection to paginated lists
- Link PR and issue references in markdown tables
- Use the GitHub theme by default and enable home tabs and prompt frame for all users
- Keep terminal output aligned after terminal resizes
- Content exclusion no longer blocks every file when the rules service is unreachable (offline or a transient network error). Access is allowed until rules can be fetched and retried in the background, matching the editor's behavior.
- Configure the rubber-duck subagent in /subagents, including a complementary model strategy that picks an opposite-family model
- /diff shows a session diff of Copilot's changes in non-git folders
- Set an HTTP(S) proxy with a user setting
- Resume sessions by name even when the name contains spaces
- Hide unsupported slash commands in remote-hosted sessions
- Add a setting to hide the conversation scrollbar
- Add inline image rendering in the CLI
- Add argument-hint frontmatter support for skills
- OpenTelemetry: chat spans after a successful compaction carry gen_ai.conversation.compacted=true, and the summary is emitted as a CompactionPart in gen_ai.input.messages
- PowerShell cmdlets (Select-String, Where-Object, ForEach-Object) no longer trigger spurious directory access prompts
- Non-interactive prompt output now stays at column 1
- Clear queued tool images when vision is disabled
- Changing the model now waits until the new model is applied
- Treat 2>/dev/null redirects as read-only in shell safety prompts
- Normalize edited text to LF when opening prompts in an external editor
- Skip computer-use consent prompts in full allow-all sessions
- Remote export keeps running after /clear and /session info keeps the task URL
- Keep the cursor on the adjacent session after deleting one in the session selector
- Use the correct Linux libc target when resolving and auto-updating SEA packages on musl hosts
- Allow required multi-select prompts to submit an empty selection when minItems is not set
- Keep the home session timeline visible after attaching and restoring
- The /settings search field supports readline editing keys and cursor movement
- OpenTelemetry GenAI spans now emit `gen_ai.usage.cache_read.input_tokens`, `gen_ai.usage.cache_creation.input_tokens`, and `gen_ai.usage.reasoning.output_tokens` per the GenAI semantic conventions spec (previously used incorrect underscore-separated names)
- Fix mouse wheel scrolling being broken in the terminal after the CLI exits by tearing down terminal modes in reverse order (mouse tracking is now disabled before leaving the alt screen)
- Fix the /rewind file-restore confirmation dialog being clipped at the bottom when it opens above a scrolled timeline; it now shows at full height once the file list loads
- Show --remote-export and --no-remote-export in --help output
- Wrap expanded compact timeline shell entries so long commands and descriptions stay visible
- Make links in markdown tables clickable
- Show per-model token totals in /usage and speed up large history scans
- OpenTelemetry GenAI chat spans emit `gen_ai.request.reasoning.level` for the configured reasoning effort
- Autopilot mode now returns to interactive mode after the agent calls task_complete, so you aren't left in autopilot for your next prompt
- Add /branch as an alias for /fork, matching Claude Code's command naming
- Experimental: adds a `--worktree [name]` (`-w`) flag (enable with `/experimental`) that creates or reuses a git worktree under `<repo>.worktrees/` and starts the session inside it
- Add tab completion for /agent names
- Add model family aliases like opus, sonnet, haiku, gpt, and gemini in the model setting
- Add Ctrl+Backspace binding in /terminal-setup for Windows Terminal
- Add SDK support for host-provided OAuth tokens for remote MCP servers
- Experimental: in the compact timeline, click a tool-call or reasoning row to expand or collapse just that entry (like ctrl+o / ctrl+t for one row), with a subtle highlight on the row under the mouse
- Apply MCP org policy when sessions create or reload MCP servers
- Fixed completed background command output being unavailable when requested later
- Keep task companion tools available to custom agents that use the task or agent alias
- Custom agents using a tools wildcard '\*' now respect deferredToolLoading opt-in switch
- Respect tmux color detection in WSL sessions
- Respect `deferTools` on MCP servers configured in custom agent frontmatter
- Ctrl+Q enqueues a prompt while a completion picker is open
- Sessions tab row label updates immediately when a session is renamed
- --continue and --resume select the most recent session for the current repository
- Shell session starts correctly when a nix-provided bash is first in PATH
- Marketplace plugins that declare MCP servers in marketplace.json now authenticate correctly with OAuth
- Content exclusion no longer blocks shell commands on command names or phantom paths
- Lone surrogates no longer break session resume or truncate prompts
- Expand Windows home-directory paths in slash-command completion
- Keep truncated tool output previews valid UTF-8
- CLI auto-updater downloads the correct musl Linux package on Alpine systems
- Copy the full last assistant turn, including multi-block responses
- Load workspace MCP servers in trusted server-mode sessions
- Stacked diffs use the same file order as the file tree
- Make /pr status and web confirmations link to the PR's repository
- Restore later file changes when rewinding to a turn without a snapshot
- Run queued ! shell commands locally instead of sending them to the agent
- Scheduled prompts manager dialog shrinks to fit its entries
- Keep the @-file picker populated when file search hits a symlink loop
- Display cache-write pricing for models that omit it
- Allow /update to restart sessions started with copilot -r
- Prevent pickers and dialogs from shifting or clipping as content loads
- Only render double tildes as strikethrough in markdown
- Allow /allow-all to work in relay sessions
- Restore clickable PR and issue links in compact timeline markdown
- Repo-scoped plugins no longer leak into global config across projects
- Keep /model working on resumed sessions after signing in
- PowerShell script blocks and interpolated `$()` sub-expressions no longer trigger content-exclusion refusals
- Exit message always shows the session ID in the resume command instead of the friendly name
- Wait for the remote sandbox to start before opening the cloud session
- Autopilot mode now auto-handles elicitation, ask_user, sampling, and permission prompts (including on launch with --autopilot and during continuation turns) instead of surfacing dialogs to the user
- Newly spawned sessions appear at the bottom of their group in the agents tab
- Attached images and PDFs persist across session resume even if the source file is later changed or deleted
- Allow disabling task and explore built-in subagents
- Session resume stays responsive while large histories load
- Code search and worktree listing are faster
- Use plain text labels instead of decorative emoji in CLI output
- Syntax-highlight shell commands in the timeline
- Preserve open canvas instances across reconnects and restarts
- Forward typed rejection feedback from preToolUse prompts to the model
- Show statusline picker checkboxes in green for enabled items and gray for disabled items
- Show shell timeline rows with a yellow $ prompt and Shell label
- Add a Folder column to the resume picker to show each session's working directory
- Automatically follow your system light and dark mode changes
- Use semantic mascot theme colors in the CLI banner
- Let footer dialogs scroll with the timeline in unified view
- Click filenames in /diff tree to jump to that file's first change
- Render inline code with themed chip styling in Markdown
- Show installed plugin MCP servers in `mcp` commands
- Remove terminal-reported color scheme support
- Add /diagnose command to analyze session logs
- Add /mcp registry installation for browsing and installing MCP servers
- Make `/security-review` available to all users without --experimental
- Discover MCP servers provided by installed plugins
- Add CSV output support for MCP tools
- Add /loop alias for the /every command
- Remove bogus Ctrl+Enter VS Code keybinding created by old /terminal-setup
- Images returned by tools stay visible to the model across later turns and after resuming a session
- Preserve Markdown blockquotes in /share exports
- Filter long streamed results correctly when content exclusion is enabled
- Show a friendly message when additional usage limit is reached
- Search tools handle Windows-style glob patterns correctly
- Prevent kill self-protection from flagging quoted pipes and paths ending in kill
- Azure CLI, PowerShell, and Developer CLI credentials work again for Azure auth
- Slash-command picker name column widened from 25 to 35 characters so fewer long skill names are truncated
- Wrap long lines in /diff view so content no longer truncates
- Improve /diff hotkey labels for branch, whitespace, and tree navigation
- Remove the legacy intent-reporting tool from the CLI

## 1.0.63 - 2026-06-15

- Blocked image attachments now explain what to do — enable vision via the "Editor preview features" policy, switch to a vision-capable model, or try a different image — instead of showing a confusing error.
- Options in `--help` output sort alphabetically, including options that have two long flags
- Auth validation errors (e.g., VPN or IP allowlist failures) are now shown in the sign-in banner with guidance to check network access
- Show fork-based pull requests in /pr and the branch PR badge
- Resume remote sessions when the local and remote repository names differ only by case
- Show the spill file path when read_bash output is too large
- Include recent local sessions in /chronicle standup
- Restore /responses WebSocket connections
- Retry transient 401 auth failures in HMAC and OAuth modes
- Press w in /diff to hide whitespace-only changes
- Add deferTools option to MCP server config to keep a server's tools always available, even when tool search is enabled
- Agent mode is tracked per session, so it no longer carries over when you create, clear, or switch sessions
- Pressing Enter opens the highlighted issue details
- Plan review menus work on strict OpenAI-compatible backends
- Prevent Windows crashes when the native runtime addon loads in a corrupted host process heap
- Recover from unreadable native document attachments by falling back to file-path uploads
- Keep reverse search aligned in the input footer while you search command history
- PostToolUse hook matchers (e.g. `Edit|Write`) are now honored instead of silently dropped, so formatters and linters run only after the tools they target
- Improve reliability of OpenAI, Anthropic, and Azure OpenAI requests
- Experimental: /rewind no longer requires git and restores only the files Copilot changed (leaving your own edits intact), with a conversation-only or conversation + files choice

## 1.0.62 - 2026-06-13

- Ask and elicitation dialogs now scroll together with the timeline instead of taking over the screen, so a tall dialog no longer hides the agent's output — scroll up to read earlier output, then back down to the dialog
- Keep blank lines between reasoning summary sections
- Show user-typed colon terms in the search chip
- Plugins can now ship extensions, making them installable via the plugin marketplace
- Add content search, match highlighting, and n/N navigation in diff view
- Add /app slash command to open the GitHub app or a browser fallback
- Configure subagent model, reasoning effort, and context tier via user settings or the /subagents (also /agents) picker
- PowerShell redirect paths no longer trigger content-exclusion refusals
- WebSocket transport closes cleanly outside the Tokio runtime
- Shell tool errors now explain when a shell ID was stopped, completed, or reclaimed
- Voice runtime download dialog no longer reopens in a loop after an install failure
- Make the MCP server config form easier to use with a picker-based flow
- Show 'YOLO' (allow all) indicator in the footer and add allow-all state to custom statusLine.command
- Press `/` on the Issues or Pull Requests tab to search GitHub with server-side filtering
- Add session-scoped extensions and canvases
- Allow SDK clients to configure session memory through session.create and session.resume
- Automatically authenticate through corporate forward proxies using Kerberos/Negotiate (SPNEGO)
- Add file tree sidebar and inline comment editor to the /diff view
- Honor max_output_tokens for BYOK Responses providers
- MCP server names with dots and slashes map to valid Responses API namespaces
- Editor commands like `code-insiders --wait` launch correctly on Windows
- Load skills from symlinked directories outside the configured root
- Recover gracefully from oversized inline images instead of failing the turn
- An image attachment rejected because vision is disabled by policy or unsupported by the current model no longer poisons the rest of the session. The image is stripped from conversation history after the 400 so subsequent prompts succeed.
- Shells promoted to background from /tasks keep running after the turn ends
- Hide internal disabled tool messages from background helper agents
- Sandbox tool loads correctly when mxc-sdk is provided by the host environment
- Custom agents in nested .github/agents and .claude/agents directories are now discovered when the session is started from a subdirectory of the repository root
- Approving a tool permission prompt no longer causes a second prompt for the same tool call
- View tool prompts now correctly state the 20KB truncation limit instead of 50KB
- Keep workspace MCP servers from restarting in a loop
- Keep custom agents on their configured model when using BYOK providers
- Recover from temporary content policy errors without restarting the session
- Autopilot continues cleanly in relay sessions and /plan shows the short prompt
- Git commands no longer flash a console window on Windows
- Claude-format plugin `preToolUse` and `permissionRequest` hooks now fire correctly for tool matchers like `Bash`, `Read`, and `*`, and Claude-format hook payloads carry the Claude tool name (`Bash` rather than `bash`)
- Terminal colors update live when the active theme changes mid-session
- Streamed assistant text no longer intermittently duplicates in the timeline
- grep skips missing search paths and continues with valid results instead of failing
- Remote MCP OAuth servers start only once per matching config instead of restarting for each subagent
- Nested subagents respect concurrency limits without blocking terminal input
- Plugin install works when the marketplace ref is a fully-qualified tag (e.g. refs/tags/v2.1.0)
- Press W to create a worktree from the expanded issue or pull request details view
- /every and /after can now schedule slash commands (e.g. /every 1d /chronicle standup)
- Model picker opens to the tab containing the currently selected model
- Shell commands run via lightweight process spawning instead of a pseudo-terminal; interactive input via write_bash is no longer supported
- Improve color contrast in GitHub themes to meet WCAG AA accessibility standards
- Show descriptions for ACP session config options
- Speed up branch and HEAD detection in warm sessions
- Light theme secondary background color is now rendered correctly

## 1.0.61 - 2026-06-09

- Polish /agents picker and Create New Agent wizard with consistent borders, headers, and styled inputs
- Fixed a bug where resuming a session could leave the screen blank
- Add /settings interactive dialog to browse and edit all user settings in one place
- Resuming a local session with memory disabled no longer crashes the UI to a blank screen
- /after and /every commands now appear in the /experimental slash command list
- Auto-load MCP servers from .github/mcp.json workspace config file
- /env output hides internal hooks and shows full file paths for hook sources
- Prevent crashes from malformed UTF-8, oversized string buffers, and terminal disconnect errors
- Add support for Claude Fable 5 model
- Gemini models work correctly with MCP tools that use nullable schema types
- Number-key selection in pickers (e.g. /agent) works for items 10 and beyond
- GitHub issue and PR references inside existing links no longer create broken nested autolinks
- Bash tool correctly handles multi-byte UTF-8 characters (em dash, curly quotes, etc.) in command input
- Symlinked directories now appear in @-file picker suggestions
- MCP OAuth re-authentication correctly uses the saved OAuth client ID for remote servers
- Pasted images no longer leak into the main prompt after a permission dialog closes
- Press '/' in the /agent picker to filter agents by name
- Configure home tab bar visibility, order, and hidden tabs via the `tabs` setting in settings.json
- grep and glob tools correctly handle single path arguments, preventing missed search results
- Hook progress status lines marked as temporary collapse in place instead of accumulating in the conversation timeline
- /fork shows a "Creating fork..." progress notification while the fork is being created
- /mcp search works correctly with external registries
- Use natural language with /every and /after to schedule tasks using cron expressions, calendar times, or relative durations
- Light theme secondary background color is now rendered correctly
- Search bar match count stays inside the prompt frame
- GitHub theme adapts to light terminals with an authentic GitHub Primer light color palette
- Add mTLS and private-CA support for OTLP telemetry export over HTTPS
- Fixed false positives in shell command validation that could block harmless commands containing words like "kill" in string literals or embedded documents (heredocs).
- Add full screen scrollbar
- Grep searches in large monorepos use an indexed search engine for significantly faster results
- `/sessions` now navigates to the Sessions tab instead of opening an overlay
- Add http/protobuf OTLP HTTP export via standard OTel protocol env vars
- Prompt mode surfaces model-load errors on stderr instead of exiting silently
- Add /worktree command (aliased /move) to create a new git worktree and switch into it, moving any uncommitted changes along
- Plugin install enforces managed marketplace policy even when settings cannot be fetched due to network errors
- `/help` now lists `$HOME/.copilot/instructions/**/*.instructions.md` alongside the other user-level instruction locations
- Colors render correctly in WSL and tmux sessions instead of falling back to a degraded palette
- Exit shell mode by pressing Esc or Ctrl+C on an empty prompt, in addition to Backspace
- Add `beepOnSchedule` setting to disable completion beeps for scheduled `/every` and `/after` runs

## 1.0.60 - 2026-06-05

- Tab completes `..` parent traversal in slash-command path arguments instead of switching tabs
- Add the max reasoning effort level for Anthropic models and make all effort levels available on every plan
- Screen no longer stays blank after waking from sleep inside a terminal multiplexer
- Input fields render background color correctly inside highlighted frames
- Cursor renders in the correct position in plan approval and review feedback prompts
- Worktree directory uses a flat name when PR branch contains slashes (e.g. `cli/foo` → `.worktrees/cli-foo`)
- Queue hint correctly shows ctrl+enter instead of ctrl+q when kitty keyboard protocol is active
- Status line progressively stacks across rows at narrow terminal widths instead of truncating elements beyond recognition
- Clipboard operations on X11 no longer corrupt the terminal display
- Add `builtInAgents.rubberDuckAutoInvoke` setting to control automatic rubber duck agent invocation (disabled by default)
- On Windows, executables are no longer discovered in the working directory when invoking by bare name (e.g. `git`). Add the working directory to `PATH` to enable discovery.
- Interactive shell commands no longer hang when producing large amounts of output
- MCP tools glyph in /context legend displays at the correct size
- Skill and slash command picker rows correctly display multi-line descriptions as a single line
- IDE picker now hides entries whose editor connection has gone away, so selecting one no longer fails with a connection error, and appends a process id to entries that share the same editor and folder so git worktrees of the same repo can be told apart
- Model picker fits within small terminal windows and mouse scroll works in the picker
- Show cache write tokens alongside cache read tokens in /usage display
- Repurpose ctrl+s to stash and pop the current prompt (Claude Code parity); the slash-command picker is still available by typing /
- /context separates Custom Instructions from the system prompt and cross-references per-server MCP tool token costs with /mcp
- Add `billing` help topic with an overview of AI credit usage features
- Add vim-style navigation keys (g, G, Ctrl+D, Ctrl+U) to the /diff view
- Show the Mission Control sharing status of synced sessions in the /session info view
- Add -r as a shorthand for --resume
- LSP server config accepts `bash`, `powershell`, and `cwd` keys; command launch default cwd stays project-root unless `cwd` is set, and `cwd` expansion now supports plugin vars like `PLUGIN_ROOT` while shell launches keep hook-matching cwd/env behavior
- Rewind picker shows working-tree diff stats (+added −removed) at each checkpoint
- Create a git worktree for a pull request directly from the pull requests screen
- Remaining requests percentage no longer shows a negative value for over-limit users
- Extension permission prompts respect --yolo and pre-approved locations on startup
- Custom agent instructions are no longer duplicated each turn, reducing context window usage
- Linux sandbox no longer fails when allowedHosts or blockedHosts are configured
- Session completion signal (terminal beep, autopilot continuation) now waits for background shell commands to finish
- Cmd+Backspace deletes the line before the cursor on macOS prompt input
- web_fetch blocks loopback, private, and cloud metadata addresses and no longer silently follows redirects
- Trusted folders and other config keys are no longer dropped when experiment assignments are cached concurrently
- Rewind no longer deletes ignored files when rolling back to a previous snapshot
- ACP allow_all config option correctly applies unrestricted permissions for tools, paths, and URLs
- --available-tools, --excluded-tools, and --reasoning-effort flags apply correctly in ACP mode
- LSP workspace/configuration response returns the correct number of entries, preventing strict servers like ty from panicking
- Extensions linked via directory symlinks are now discovered and loaded correctly
- Typing "help" at the prompt opens the quick-help overlay instead of sending it as a chat message
- Wide characters (e.g. CJK) render correctly in the terminal diff view without visual corruption
- Folder trust persists across git worktrees without re-prompting
- Force-removing a marketplace no longer causes its plugins to reinstall on next launch
- MCP OAuth re-authentication no longer fails with an address-in-use error when a login is already in progress
- Repository plugin overrides no longer change globally enabled plugin settings
- MCP allowlist now matches npm scoped servers whose registry entry drops the leading @ from the package identifier
- MCP servers registered via Azure API Center are no longer incorrectly blocked by the allowlist
- Local MCP servers sharing a serialized token broker (e.g. M365) reliably start instead of intermittently failing
- Prompt for approval before running commands that set dynamic-loader or git-config env vars (e.g. LD_PRELOAD, GIT_EXTERNAL_DIFF)
- MCP tools added or removed by a server mid-turn are now available immediately in the same turn
- BYOK file attachments larger than 5 MiB now send successfully via OpenAI Responses provider
- The /init suggestion is no longer shown when running outside a git repository
- Show session link in /session info table when remote exporting or steering
- /env command now shows hook counts and source provenance for active hooks
- Add missing keyboard shortcuts to /help content (?, ctrl+q, ctrl+r, ctrl+z, ctrl+y, shift+enter)
- Auto-link bare #number issue and PR references to the current git repository
- Error message for --cloud without experimental mode explains how to enable /experimental
- /tasks detail view shows the latest prompt after sending a follow-up to a background agent
- Enforce bypass permissions policy for --allow-all-tools, --allow-all-paths, and --allow-all-urls flags

## 1.0.58 - 2026-06-02

- Rubber Duck is now enabled by default
- Remote JSON RPC is now enabled by default
- Experimental schedule prompts with `/every` and `/after`
- Experimental new GitHub TUI theme
- Experimental new UI with easy access to issues, pull requests, and gists

## 1.0.57 - 2026-06-01

- Actionable error message shown when GitHub API rate limit is hit during `copilot update`
- Plugin slash commands (/plugin install, uninstall, update, marketplace add/remove/browse) now show immediate feedback while the operation is in progress
- Canceling a running shell command (Ctrl+C on a !command, or aborting an agent command — including in sandboxed and background-promoted shells) now terminates the whole process tree instead of leaving orphaned processes running
- Canvas providers can return file:// URLs in open results for local file previews
- Symlinked directories appear in /cwd completion suggestions
- In Azure DevOps-only repositories, the built-in GitHub MCP server now exposes only the web_search tool instead of being fully disabled
- Quota footer shows remaining requests as a rounded percentage
- /lsp show, /lsp test, and /lsp reload correctly discover project LSP config when the CLI is launched from a subdirectory
- MCP server timeout configuration is preserved after tools list changes
- /skills add and /skills remove correctly handle paths wrapped in quotes (e.g., from Windows Explorer "Copy as path")
- Running `copilot` with an unquoted multi-word prompt now shows a helpful "quote your prompt" hint instead of a raw commander error
- Default networking transport is now HTTP/1.1, improving reliability on some network paths. Opt into HTTP/2 with COPILOT_ENABLE_HTTP2=1.
- Plugins auto-installed from repository settings no longer leak into user global config
- Grep tool correctly handles tsx and jsx as file type filters
- COPILOT_HOME is honored for the server discovery registry directory
- Click a diff line with the mouse to select it in diff mode
- Ctrl+C and other modified keys work correctly inside tmux
- @-mention file search matches files regardless of query letter casing
- `copilot plugin marketplace list` now honors repo-level `extraKnownMarketplaces` settings from `.github/copilot/settings.json`
- Queued prompts in the footer are capped to a single line, preventing them from pushing session messages off screen
- MCP servers configured with npx --registry are no longer incorrectly blocked by policy
- Session no longer hangs indefinitely after an error occurs during internal event processing
- Installed plugins no longer include the .git directory from the plugin source repository
- New reasoning after tool calls appears at the bottom of the timeline instead of above earlier output
- Pasting text copied from a browser, editor, or terminal no longer leaves a stray empty line, broken box-drawing lines, or a misplaced cursor in the prompt
- preToolUse hook errors now deny the tool call instead of silently allowing execution
- Session resume works correctly after a crash that left partial data in the session log
- High-contrast diff backgrounds use darker colors to improve text readability
- Add showTipsOnStartup setting to control whether startup tips are shown
- Surface the underlying reason (e.g. GitHub API rate limit) when SDK auth-token validation fails, instead of the misleading "Session was not created with authentication info or custom provider" message.
- /diff defaults to branch diff when there are no unstaged changes

## 1.0.56 - 2026-05-29

- Free and Student users can select models other than Auto in the model picker
- ThemePicker side-by-side layout fits within a 120-column terminal without wrapping
- Model picker shows accurate total context window size per pricing tier
- Add `builtInAgents.rubberDuck` setting to enable or disable the rubber duck agent via `copilot config`
- Extended key reporting works correctly in tmux when Kitty keyboard protocol is unavailable
- Config and settings files are written atomically to prevent data loss when multiple CLI processes run concurrently
- BYOK provider configuration now applies correctly to ACP sessions
- MCP tools that return both human-readable `content` text and a `structuredContent` payload now surface both to the agent instead of dropping either side. When the text is the literal JSON serialization (per MCP spec §5.2.6) it is deduplicated; otherwise the two are concatenated.
- Fix /context small-token legend formatting and free-space grid rounding
- Reasoning effort picker respects model capabilities — options not supported by the model are no longer shown
- File paths in /env output display with correct formatting
- Reasoning text always displays above the assistant response in the conversation timeline
- Assistant responses render without single-word orphan lines in the terminal timeline
- Diff view uses a continuous scroll layout with sticky file and hunk headers, full terminal width, and theme-aware colors
- web_fetch tool prefers markdown content when available, using HTTP content negotiation for cleaner results from documentation sites
- Cursor stays at correct position after pasting text that contains tab characters
- Code review agent now uses the same model as the current session instead of a fixed default
- When gh CLI is on PATH, GitHub MCP server now omits redundant gh-replaceable tools by default, reducing token usage
- Context window tier selection now persists durably in session events and survives SDK-only resume paths so tier-derived limits are reapplied to request, compaction, and truncation logic without app-level repair
- Remote session URL correctly uses the repository owner/name instead of literal 'copilot'
- Trusted folder confirmation message clarifies that permissions may be remembered for the session

## 1.0.55 - 2026-05-28

- Free and Student plan users on token-based billing are restricted to Auto model selection, with an explanation shown in the model picker
- Report Claude thinking (reasoning) tokens in session usage summaries
- Add support for Claude Opus 4.8
- Loading spinner no longer hangs forever when launching in an untrusted folder
- MCP server configuration form saves the latest typed value when pressing Ctrl+S
- Show per-MCP-server token usage in /mcp and break out MCP tool tokens in /context
- Custom agents and skills are now discovered recursively in subdirectories
- Add `permissions.disableBypassPermissionsMode` setting to prevent enabling allow-all/yolo mode
- Update model selection behavior for select subscription plans
- The exit_plan_mode tool is only offered to the model while the session is in plan mode
- Native binary crash (e.g. SIGSEGV) now falls through to the JavaScript fallback instead of silently exiting
- Add /autopilot <objective> to keep autopilot focused, with /goal as an alias
- Detect PowerShell 7 correctly when pwsh.exe is installed as a Microsoft Store App Execution Alias
- Sessions with zero-sized CAPI billing batches resume correctly
- Cell-based terminal renderer is now enabled for all users by default
- Show a warning when remote controlled sessions are disabled by organization policy
- Extension log files are now captured per extension and surfaced in the extensions_manage tool to help diagnose failures
- Project extensions in .github/extensions are now discovered in non-git (folder-backed) workspaces
- Allow /statusline and /theme commands to run while the agent is executing
- MCP configuration now opens in its own dedicated screen, with scrollable server and tool lists when content exceeds the visible area
- Hook progress streaming shows real-time status messages from long-running hooks in the timeline
- pluginDirectories on session.create and session.resume RPC: SDK clients can mount Open Plugins-format directories per session.
- Delete remote sessions directly from the session picker
- Schedule manager hint bar text no longer wraps over dialog borders when entries are added
- `copilot update` and `copilot version` authenticate release API requests to avoid rate limit errors in shared-NAT environments
- Diff view keyboard shortcut hints display correctly when toggling between unstaged and branch diff modes
- Clipboard paste works correctly on Wayland compositors that do not support wlr-data-control (e.g. GNOME/Mutter)
- Interactive shell tool preserves parent terminal color settings so diff tools and other programs render with full color
- Canvas tools with optional object input schemas open correctly without validation errors
- Extension subprocesses no longer fail with "Invalid command format" when forked from an older CLI version
- Settings migration preserves user data when legacy snake_case keys exist from older CLI versions
- Support owner/repo#ref syntax when adding plugins from the marketplace
- Feedback dialog and /skills help text use Copilot-consistent log paths and terminology
- Progress indicators integrate natively with tmux 3.6b pane progress state
- --plugin-dir skills now take precedence over personal-home (~/.copilot, ~/.agents) skills with the same name. Order is now project > plugin-dir > personal > custom.
- Show a helpful message when remote controlled sessions are disabled by organization policy
- Reasoning token count now shown in session token summary for all users
- Terminal bell no longer sounds on turn completion unless explicitly enabled via config
- /resume picker no longer shows blank rows for sessions closed before sending a message
- Aborting a session no longer leaves the UI stuck in a Cancelling state when Task tool agents are running
- vote_memory tool calls are throttled per response and per interaction to prevent runaway voting bursts
- Upward auto-scroll now engages when dragging mouse selection past the top of the timeline
- Clipboard correctly copies CJK and supplementary-plane Unicode characters on Windows
- Increase selection background contrast across all color themes for better visibility
- /env now shows loaded extensions with their status and source
- Extensions launch correctly when the CLI runs as a single-executable application (SEA)

## 1.0.54 - 2026-05-24

Fixes and changes

## 1.0.53 - 2026-05-24

- Multiline prompts display fully without content clipping or selection offset
- /skills picker now correctly honors --config-dir when saving skill preferences
- Bash shell sessions no longer hang when PS0 or PROMPT_COMMAND is set in the environment

## 1.0.52 - 2026-05-23

- Non-interactive subcommands (plugin list, mcp list, help, version) no longer consume stdin
- Add vertical scrollbar with mouse drag support to the main conversation view
- Switching to Autopilot mode no longer triggers unexpected permission prompts for tool, path, or URL access
- copilot --continue from a session's saved directory now refreshes the saved branch and git context instead of leaving them stale
- Kill command safety filter no longer rejects valid commands that contain shell redirection like `kill -0 <PID> 2>/dev/null`.
- Sessions now resume in their saved working directory; pass -C <dir> to override. Flags whose values are relative paths (e.g. --attachment, --log-dir) resolve from the saved cwd.
- Context window tier selection (default ~200K vs 1M tokens) is now enforced end-to-end, so picking a tier actually constrains compaction, truncation, and token display
- AI Credits usage correctly displays after sessions using the Responses API
- Rendering no longer stutters when using tmux on Cygwin or mintty
- Slash command picker keeps (experimental) and (staff) labels orange when the row is selected
- Reasoning tokens display as a parenthetical on output token count in the token usage summary
- Sessions containing events with non-URL strings in URL/URI fields resume without a 'Session file is corrupted' error
- Requests that time out due to an HTTP/2 upload stall automatically retry over HTTP/1.1
- Sessions no longer fail to load on Windows when a process exits with a high-bit exit code (e.g., .NET unhandled exceptions)
- Timeline entry connector color matches surrounding elements when expanded
- Gray background bar no longer appears behind user messages on terminals without truecolor support
- Status line command supports plain shell commands in addition to executable script paths
- Automatically prune old process log files from ~/.copilot/logs/ at startup to prevent unbounded disk growth
- Polish /statusline picker with cleaner item descriptions and better spacing
- Picker checkboxes now use a single-cell ▣/▢ glyph for tighter, more consistent rows across pickers
- Custom agents support opt-in deferred tool loading via `deferred-tool-loading` in agent frontmatter, enabling tool-search discovery for agents with large tool lists
- Exit summary displays `AI Credits` label with correct spacing before the value
- /restart and /update preserve the current session ID after restarting
- Legacy nested `oauth.clientId` and `oauth.callbackPort` keys in MCP server configs are now migrated to the supported `oauthClientId` and `auth.redirectPort` keys instead of being silently dropped
- MCP OAuth re-authentication honors the configured redirectPort
- PowerShell division operator no longer triggers false 'Allow directory access' prompts on Windows
- /compact accepts optional focus instructions to shape the compaction summary
- General-purpose subagents use GPT-5.4 or GPT-5.5 when available
- /usage shows quota progress bars for session and weekly limits
- AI credits error messages updated with clearer language and a Manage budget link

## 1.0.51 - 2026-05-20

- `--session-id=<id>` resumes known sessions or tasks, and starts new sessions with a specific UUID
- /remote commands now respect organization remote control and view from cloud policy and show a clear error when disabled
- /remote command can now be used while the agent is working
- Customizable status line in the terminal footer displays session info such as model, context window, git branch, and more
- MCP tool loading at startup is faster for users with many HTTP-based MCP servers
- Settings file no longer accumulates unrelated config keys when settings are updated
- Add /security-review slash command to review code changes for security vulnerabilities
- Add preMcpToolCall hook for hook providers to control outgoing MCP request metadata
- Add /chronicle cost-tips subcommand for personalized token usage and cost reduction recommendations
- MCP servers using OAuth stay connected when authentication was performed in a separate session
- GFM tables and blockquotes inside list items render correctly without a floating top border
- Experimental mode indicator now appears persistently in the app header instead of as a one-time notification
- Loading indicator color matches the active mode (plan, autopilot, shell)
- Session naming works correctly for usage-based billing users
- Pressing Enter on a highlighted subcommand completion inserts the selection instead of submitting the partial command
- Use default release notes when publishing a release with no changelog entries
- Editor launched with Ctrl+G no longer steals keystrokes or requires double keypresses
- `/memory show` displays documentation links for learning about and managing Copilot Memory
- Add `terminalProgress` setting to enable or disable OSC 9;4 terminal progress indicators
- postToolUse hooks can now inject additionalContext into successful tool results
- Only show remote session startup failure when remote mode is explicitly requested via --remote or enabled in user configuration
- Shell tool calls succeed even when the model omits the `description` parameter
- Ensure input token usage includes cached, update token formatting to clarify
- Login prompt more clearly warns when token storage falls back to insecure plain text config file
- GitHub MCP web search tool is available immediately without requiring tool search
- Secret scanning now covers commit messages and PR descriptions, redacting secrets before they are published
- Input area grows responsively with terminal height instead of capping at 3 lines

## 1.0.49 - 2026-05-18

- postToolUse hook additionalContext is now injected as a system message for the model instead of being silently discarded
- Mouse clicks in the prompt correctly position cursor when input contains wide characters (CJK, emoji)
- Add /chronicle search subcommand to search all session content by keyword or topic
- /user switch reuses the fetched user list and shows a loading spinner on first open
- MCP servers using static OAuth clients correctly persist registration for token refreshes
- Add support for running the CLI on Alpine Linux (musl libc)
- Add /exit print option to print the session to the terminal before exiting
- Add /rubber-duck command to get an independent critique of the agent's current work
- Add /session id subcommand to display the current session ID and copy it to the clipboard
- Add `auth.redirectPort` config option for MCP servers to pin the OAuth callback to a fixed port
- Add /memory on|off|show slash command to enable, disable, or view memory status (persistent)
- Add `copilot plugin update --all` to update all installed plugins at once
- Add `/rubber-duck` command to invoke the rubber duck agent for an independent critique (experimental)
- Input prompt collapses to a single line when empty and grows naturally as you type
- File diffs are correctly reported to ACP clients for all edit tool types
- Repo hooks in `.github/hooks/` now load in prompt mode (`-p`) when the folder is already trusted
- Fix extra line in timeline entries
- Box drawing and block characters render correctly on Windows terminals not using UTF-8 code page
- MCP server configurations with no `args` field are now accepted and treated as an empty args list
- Document attachment paths are included in context so the agent can reference pasted file paths, including Windows Copy as path inputs
- MCP stdio servers now display type as 'stdio' instead of 'local' for consistency
- Progress bar indicator now displays correctly in tmux sessions
- Experimental slash commands are now annotated with "(experimental)" in the help dialog and command picker
- Auto-update downloads the smaller platform-specific package instead of the universal one when available
- Auto-link GitHub issue and PR references (owner/repo#number) in assistant responses
- Prompt mode (-p) automatically loads workspace MCP sources when the current folder is already trusted
- Experimental: /mcp search command to search and install MCP servers from registry
- Experimental: Tool search with deferred loading for MCP and external tools
- Add "None" reasoning effort option to disable model reasoning in the reasoning effort picker
- Add COPILOT_PLUGIN_DIR_ONLY environment variable to disable automatic plugin discovery, enabling deterministic plugin sets when using --plugin-dir
- Copying text from the scroll view joins soft-wrapped lines without extra newlines or indentation
- Cursor positioning in input fields works correctly with wide characters (CJK, emoji)
- Hooks (preToolUse, postToolUse, subagentStart, subagentStop) now fire correctly for sub-agent tool calls
- Plugins loaded via --plugin-dir now correctly register their agents as available task(agent_type=...) subagents in prompt mode
- Memory storage correctly limits available scopes when no repository context is present
- --plugin-dir and --additional-mcp-config now work in --server / --headless mode
- Content-filtered model responses now display an explanation instead of a blank assistant turn
- PromptFrame UI now renders inside tmux when the outer terminal is ghostty, WezTerm, or kitty (detected via `tmux list-clients`).
- MCP OAuth token lookups are correctly scoped to the active session
- Memory permission prompts now name who can see a stored memory: user scope or the specific `owner/repo` for repository scope. Timeline entries also show the scope (`(for user)` / `(shared with repository collaborators)`).
- Reduce PowerShell syntax errors on Windows by avoiding && chaining instructions when using legacy PowerShell 5.x

## 1.0.48 - 2026-05-14

- Model picker displays actual token prices instead of dot indicators for token-based billing users
- Instruction files with unquoted glob patterns in applyTo frontmatter (e.g. applyTo: \*_/_.ts) are now applied correctly
- Input text with CJK characters or emoji renders without blank gaps between lines
- /context shows correct token limits for all models instead of always showing 128k
- Auto-disable the built-in github-mcp-server in Azure DevOps-only workspaces when running in prompt/headless mode, matching interactive mode behavior
- Terminal cursor positions correctly on the input field instead of on decorative elements like the selected tab
- ACP clients receive updated config options when the active model is changed
- /ask dialog no longer prompts for follow-up replies it cannot receive
- Skill content injected to the model no longer includes YAML frontmatter metadata

## 1.0.47 - 2026-05-13

- /fork accepts an optional name and forked sessions display their origin in the sessions dialog
- Copilot Max subscribers see the correct models available to their subscription tier
- Support j/k keys for up/down navigation in the /diff view
- --resume supports Copilot cloud agent sessions where the agent hasn't pushed any changes to its branch

## 1.0.46 - 2026-05-12

- Display a warning when the CLI version is deprecated and premium model access may be lost
- PowerShell starts correctly when pwsh is installed as a .NET global tool shim
- Long lines in diff view wrap at terminal width instead of being truncated
- Read-only gh CLI commands (list, view, status, diff, etc.) are auto-approved without prompting for user confirmation
- Sessions no longer crash mid-turn with ERR_HTTP2_INVALID_SESSION errors

## 1.0.45 - 2026-05-11

- Add /autopilot slash command to toggle between interactive and autopilot modes
- Fall back to Windows PowerShell (powershell.exe) when PowerShell 7+ (pwsh) is not available on Windows
- OpenTelemetry output aligns with GenAI semantic conventions: MCP tool calls now use standard tool_call spans, and a new gen_ai.client.operation.duration metric tracks tool execution time
- Sessions with extension permission prompts can be resumed without a "Session file is corrupted" error
- agentStop hook now fires correctly when the agent stops via task_complete
- CLI starts faster on terminals with limited OSC color query support, shaving up to ~1.5s off startup time.
- Add /fork command to fork the current session into a new independent session

## 1.0.44 - 2026-05-08

- Path completion in /add-dir no longer flickers or gets intercepted by @ and # pickers
- Slash commands can now appear mid-input, and multiple skills can be invoked in a single message
- userPromptSubmitted hooks can now handle requests directly, bypassing the LLM and returning a response without making a model call
- Faster /user list and /user switch for multi-account users
- Add optional `prerelease` argument to `copilot update` and `/update` to fetch the latest prerelease build
- Shell commands via ! prefix work correctly with all shell configurations
- Shell aliases and rc file settings now work in ! commands
- Quota display correctly shows remaining usage for Free users instead of always showing 100% used
- Tool permissions granted in autopilot mode are preserved after /clear
- Effort level applies correctly when switching models via the /model picker
- Pressing Ctrl+C while a permission prompt is pending no longer causes the CLI to hang
- Project info remains visible in slash command picker when no results match
- Invalid URL entries in settings.json no longer crash CLI startup and are skipped with a warning
- Timeline shows the resolved model for rubber-duck sub-agents (e.g. Rubber-duck(claude-opus-4.7))

## 1.0.43 - 2026-05-06

- Add username toggle to /statusline picker to display the active account in the footer
- Auto mode uses server-side model routing for improved real-time model selection
- Resume prompt shows correct session name when multiple sessions are active
- Protect against RCE from malicious bare repositories nested inside a project
- MCP server child processes (e.g. started via npx or uvx) are now fully terminated when a session ends
- Show download progress when running the update command

## 1.0.42 - 2026-05-06

- MCP server failure warning now suggests a directly runnable `/mcp show` command when the server name contains whitespace
- MCP server failure warnings include stderr output to help diagnose connection errors
- Add -C <directory> flag to change working directory before starting, similar to git -C
- Exit message resume command shows session ID instead of auto-generated name when session has not been renamed
- Remote session export now supports non-GitHub repositories and repo-less directories
- Resuming a session no longer shows a false "session in use" warning after choosing "Go back"
- Enter key no longer gets permanently stuck after cancelling a request
- Suppress the exit summary when the session has no user messages and no saved session to resume
- CLI updates on Windows no longer fail with ENOENT when a transient EPERM occurs during package extraction
- Add rubber-duck agent for GPT sessions, powered by Claude (available in /experimental)

## 1.0.41 - 2026-05-05

- CLI starts faster by rendering the UI immediately while authentication resolves in the background
- Shell completions (bash, zsh, fish) are automatically installed on first run and updated after `copilot update`
- Tab-completing slash commands that accept arguments now adds a trailing space automatically
- Package extraction no longer crashes on Windows when antivirus or filesystem locks cause transient EPERM errors
- Remote session connection errors show your logged-in account and tailored remediation steps
- Markdown formatting renders in ask user prompt questions
- Add experimental MCP Tasks support: MCP tools with `taskSupport: "required"` run as non-blocking background agents trackable via `list_agents` and `read_agent` (available when experimental mode is enabled, e.g. via `/experimental on` or the `--experimental` flag)
- Extensions now load in prompt mode (-p). User extensions load by default; project extensions alnd management tools require GITHUB_COPILOT_PROMPT_MODE_EXTENSIONS=true.
- Assistant responses no longer contain spurious system notification XML tags
- Large output guidance correctly references the configured grep tool name
- Adding a plugin marketplace using a git SSH URL (e.g. git@github.com:owner/repo) now works correctly
- Slash command picker searches command descriptions and underlines matched characters
- Memory tool confirmation prompt now shows the scope (repository or user) when requesting permission to store a memory
- SQL todo timeline entries display more accurately for INSERT OR IGNORE/REPLACE and blocked status updates
- Streaming text and shimmer animations stay smooth on slow or busy hosts
- Add --attachment flag in non-interactive (-p/--prompt) mode to attach files (images or native documents) to the initial prompt
- @-mention completion works for ./ paths, no longer adds trailing space on directories, and shows project files before workspace roots
- Improve stability on Windows by working around a V8 crash in Node 24.x
- Session files containing Unicode line separator characters load correctly
- Reasoning effort picker hint text displays "Esc to cancel" with correct spacing
- Improve reliability of file edits by better recovering from fuzzy or misaligned edit blocks

## 1.0.40 - 2026-05-01

- PR branch decoration displays correctly in the footer regardless of model name length
- /clear and /new reset the active custom agent selection
- Assistant responses stream with smoother text output
- `copilot plugin list` shows the correct version after running `copilot plugin update`
- Add support for `client_credentials` OAuth grant type for MCP servers, enabling fully headless authentication without a browser
- Subagents correctly evaluate tool search support for their own model instead of inheriting the parent session's settings
- Switching sessions with /new or /resume no longer carries over pending messages to the new session
- CLI no longer hangs at 100% CPU when sending a large file attachment
- Resume session picker no longer shows duplicate entries for the same Mission Control-backed session
- Session resume selector displays summaries on a single line, truncated to fit the column width
- Print "Exiting…" to stderr immediately on Ctrl+C during prompt mode so shutdown progress is visible
- /research uses an orchestrator/subagent model for more thorough and reliable deep research results
- Autopilot mode now limits continuation messages to 5 by default (configurable with --max-autopilot-continues)
- Automatically clean up old CLI package versions from disk during auto-update
- Remote session statusline shows the remote working directory and branch instead of local context
- /update no longer re-submits the original -i prompt after restarting
- Detect Azure DevOps repositories and auto-disable the GitHub MCP server
- Session history, file tracking, and the /chronicle command are now available to all users
- Skills are available as slash commands in ACP clients, matching the CLI experience
- Resuming a session no longer falsely reports it as in use after a previous CLI process exited unexpectedly
- --config-dir now propagates correctly to plugin subcommands; --config-dir is deprecated in favor of COPILOT_HOME
- Mouse selection works while the /ask response dialog is open, so its content can be highlighted and copied
- Improve CLI startup speed by loading custom CA certificates asynchronously
- Remote control link shows the full URL in the timeline instead of 'Open in browser'
- ACP clients (e.g. Zed) now display the agent's live plan as it works through multi-step tasks
- Add toggle for custom statusLine.command visibility in the statusline picker
- ACP clients can now list and switch custom agents via the agent config option
- MCP OAuth tokens cache correctly when multiple servers share the same URL but use different static OAuth client IDs
- MCP tool names with dots or other invalid characters are now sanitized correctly
- Ctrl+C and double-Esc remove pending queued messages one at a time instead of all at once
- Slash command suggestions rank prefix matches above fuzzy matches
- Prompt mode (-p) now gates repo hooks and workspace MCP behind opt-in env vars (GITHUB_COPILOT_PROMPT_MODE_REPO_HOOKS and GITHUB_COPILOT_PROMPT_MODE_WORKSPACE_MCP) for secure-by-default behavior

## 1.0.39 - 2026-04-28

- Allow ACP clients to toggle allow-all permission mode via session configuration
- Add /compact, /context, /usage, and /env slash commands for ACP sessions
- Press ctrl+x → b to move the current running task or shell command to the background
- Transient pipe errors on child process stdio streams no longer cause crashes or trigger false crash reports
- `/remote` status output now shows actionable hints for each connection state
- Improve --resume session picker with better tab layout, status display, and progressive loading
- Slash command argument picker opens immediately at exact command boundaries without requiring a trailing space

## 1.0.37 - 2026-04-27

- Location-based permission persistence is now enabled by default, so approvals carry over across sessions for the same directory
- Add `copilot completion <bash|zsh|fish>` subcommand to generate static shell completion scripts for subcommands, flags, and known choice values
- Press `s` in the session picker to cycle sort order: relevance, last used, created, or name
- ACP model config options now include description and metadata for clients using the configOptions API
- Model and effort change notification no longer appears when re-selecting the same model or effort level
- Clipboard write no longer leaks X11 handles on Linux
- Pending message indicator displays correctly alongside prompt frames
- Fix detached HEAD detection always returning false after switch to git branch --show-current
- Skill picker list stays fully visible when skills have errors or warnings
- /ask responses now render markdown, including tables and formatted links

## 1.0.36 - 2026-04-24

- Subcommand picker shows a selection indicator (❯) next to the highlighted item
- Clearer error message with a direct link when multiple Copilot licenses are detected
- Fixed an issue where preToolUse.matcher was ignored. After upgrade, hooks with matcher run only for tool names that fully match the regex.
- `/keep-alive` is available without experimental mode to prevent system sleep while Copilot CLI is active
- /remote command shows current status and supports /remote on and /remote off to toggle remote control
- Disabled skills no longer appear in the slash command list
- Add a 'changes' statusline toggle to show added/removed line counts for the session
- Custom instruction files in .gitignored directories (e.g., .github/instructions/) now load correctly
- Require double Esc to cancel in-flight work, preventing accidental interruptions
- Saving debug logs or feedback bundles no longer overwrites existing archive files
- Custom agents, skills, and commands from ~/.claude/ are no longer loaded by the Copilot CLI
- Claude Opus 4.6 now uses medium reasoning effort by default

## 1.0.35 - 2026-04-23

- Slash commands support tab-completion for arguments and subcommands
- Shell escape commands (!) now use your $SHELL when set, instead of always invoking /bin/sh
- Permission prompts appear correctly in remote sessions for the CLI TUI
- Session selector shows branch names, idle/in-use status, and has improved search with cursor support
- Model change notification shows both the previous and new model name
- /update and /version commands now honor your configured update channel
- Session sync prompt uses clearer labels and explains GitHub.com cross-device sync
- Support COPILOT_GH_HOST environment variable for GitHub hostname, taking precedence over GH_HOST
- Press Ctrl+Y (in addition to Tab) to accept the highlighted option in completion popups (@-mentions, path completions, slash commands)
- Add /session delete, delete <id>, and delete-all subcommands, and x-to-delete in the session picker
- MCP server names with spaces and special characters are now supported
- Skill slash commands (e.g. /skill-name) passed as the initial prompt via -i are recognized correctly on startup
- Shell completion notifications are not duplicated when read_bash already returned the result
- --continue prefers resuming sessions from the current working directory instead of the most recently touched session
- Status line script now includes context window fields that match the model badge and /context output
- User settings are now stored in ~/.copilot/settings.json, separate from internal state in config.json
- Name sessions with --name and resume them by name with --resume=<name>
- Configure Copilot agent now has shell access on Windows
- Show a helpful error message with install instructions when clipboard utilities (wl-clipboard or xclip) are missing on Linux
- LSP server entries in lsp.json support configurable spawn, initialization, and warmup timeouts
- Context window indicator in the statusline is now hidden by default
- Move MCP OAuth into the shared runtime flow and clear associated OAuth state when removing an MCP server.
- Added a GitHub-style contribution graph to /usage that adapts to terminal color mode and falls back to distinct glyphs in no-color terminals
- Self-correcting custom tool calls in agentic loop
- Cursor movement, deletion, and rendering work correctly for emoji and multi-codepoint characters in the text input
- Tool availability detection works correctly on Windows
- Session token expiry during a turn is handled automatically without requiring you to resend your message
- Initial tab and arrow key navigation in /cwd and /add-dir path picker selects the correct item
- Transient I/O errors no longer appear as red error entries in the timeline when an IDE or extension disconnects
- Custom agents and skills in ~/.claude/ are no longer incorrectly loaded as Copilot project config
- Login command restores interactive input correctly after authentication
- Improve rendering performance when displaying large amounts of text in the timeline
- Sync task calls block until completion under MULTI_TURN_AGENTS instead of auto-promoting to background after 60s; sync no longer returns a reusable agent_id, use mode: "background" for follow-ups
- Tab navigation supports Home/End keys to jump to first and last tab
- Plugins take effect immediately after install without requiring a restart
- Add continueOnAutoMode config option to automatically switch to auto model on rate limit instead of pausing
- Auto mode no longer fails with an error when switching to a model that doesn't support the configured reasoning effort
- Pattern-specific instruction files (.github/instructions/\*.instructions.md) no longer include their full body in the system prompt on every session
- Extension shutdown errors no longer appear as error-level log noise on every session exit
- LSP refactoring tools now register correctly on the first turn when LSP configs are present
- Add HTTP hook support, allowing hooks to POST JSON payloads to a configured URL instead of running a local command
- Hide subagent thinking from the timeline
- Custom agent name is now visible in the statusline footer and can be toggled via /statusline
- Pressing Escape on startup dialogs no longer causes race conditions
- grep and glob tools now accept multiple search paths

## 1.0.34 - 2026-04-20

- Rate limit error message now says "session rate limit" instead of "global rate limit"

## 1.0.33 - 2026-04-20

- Resuming a remote session with --resume or --continue automatically inherits the --remote flag without needing to re-specify it
- Add /bug, /continue, /release-notes, /export, and /reset as command aliases
- Slash command picker suggests similar commands when you type an unrecognized or misspelled slash command
- Add /upgrade as an alias for the /update command
- Grep no longer times out on large repositories when content exclusion policies are enabled
- Non-interactive mode waits for all background agents to finish before exiting
- Skill picker correctly truncates CJK/Japanese descriptions and long skill names without wrapping
- Slash command picker selects the highlighted command when pressing Enter
- ctrl+t to toggle reasoning display is now listed in the /help and ? overlay
- Sub-agents in auto mode now inherit the session model
- Show usage limit warnings at 50% and 95% capacity, giving earlier notice before hitting rate limits
- Use j/k for vim-style navigation and x to kill tasks in the tasks dialog

## 1.0.32 - 2026-04-17

- Allow short session ID prefixes (7+ hex chars) with --resume and /resume instead of the full ID
- /feedback saves the bundle to TEMP when the working directory is not writable
- Select `auto` as your model to let Copilot automatically pick the best available model for each session
- Add --print-debug-info flag to display version, terminal capabilities, and environment variables
- Show warnings when approaching 75% and 90% of your weekly usage limit
- Attach supported document files to prompts for the agent to read and reason about
- Add --connect flag to directly connect to a remote session by ID
- copilot login --host now correctly authenticates with GitHub Enterprise Cloud (GHE) instances
- Current date and time in agent context now includes local timezone offset
- Terminal progress indicator stays visible while the agent is thinking
- Status line no longer shows stray Unicode glyphs in terminals like Neovim after /clear
- Rewind works correctly after using /cd to change directories
- Multiline input is preserved when using /plan and plan mode
- Backspace correctly exits shell mode only when the input is empty
- Mouse wheel scrolling works correctly in the /ask dialog
- Rate-limited sessions now pause queued messages and automatically retry instead of dropping them
- Tables render with correct column widths, emoji support, and stable borders during terminal resize
- Rate limit error messages now show specific context based on the type of limit reached
- Session idle timeout is now configurable via --session-idle-timeout; disabled by default
- Skills that exceed the token limit are still discoverable and invocable by name

## 1.0.31 - 2026-04-16

- Prompt frame no longer causes rendering issues on Windows and Ubuntu terminals

## 1.0.30 - 2026-04-16

- Feedback form links to the correct GitHub repository
- /undo shows an explanatory message when rewind is unavailable (e.g., not in a git repository or no commits yet)
- Plugin skills and commands are correctly discovered when using skills.discover
- Add /statusline command (with /footer alias) to customize which items appear in the status bar (directory, branch, effort, context window, quota)
- Remove --list-env flag that logged loaded plugins, agents, skills, and MCP servers in prompt mode
- Image paste from clipboard works again after regression in bracketed paste handling
- Both Ctrl+V and Meta+V trigger image paste on all platforms

## 1.0.29 - 2026-04-16

- Remote MCP server config now allows omitting the type field, defaulting to http
- Blinking cursor maintains stable width so text does not shift during blink
- Add --list-env flag to log loaded plugins, agents, skills, and MCP servers when running in prompt mode, helping verify environment configuration in CI pipelines
- Add support for Claude Opus 4.7
- Shell commands and MCP servers now receive COPILOT_AGENT_SESSION_ID as an environment variable
- Agent correctly identifies repository owner from git remote URL rather than local username
- Terminal state correctly restored after a crash exit on Windows

## 1.0.28 - 2026-04-16

- Permission prompts show correct repository path when working inside git submodules
- Background agent completion notifications are not sent redundantly when read_agent is already waiting for the result
- MCP migration hint now links to documentation with platform-specific instructions instead of embedding shell commands inline
- Azure resource IDs no longer trigger false path security warnings when running az CLI commands
- Rewind picker navigation simplified to arrow keys and Enter, removing the confusing 1-9 quick-select shortcut
- A clear error message is displayed when the configured editor cannot be launched
- Mascot plays a short blink sequence on startup instead of blinking continuously
- Connect to CLI remote control sessions from the —resume picker
- Support COPILOT_DISABLE_TERMINAL_TITLE environment variable to opt out of terminal title updates

## 1.0.27 - 2026-04-15

- Show a clear message when Copilot Pro trial is paused instead of a generic policy error
- Status bar shows @files and #issues hints while typing, and /help hint when the slash command picker is open
- Clipboard copy on WSL no longer leaks an invisible BOM character into pasted text
- Add /ask command to ask a quick question without affecting conversation history
- Add `copilot plugin marketplace update` command to refresh plugin catalogs

## 1.0.26 - 2026-04-14

- Escape key reliably dismisses ask_user and elicitation prompts without getting stuck
- Spurious directory access prompts no longer appear for arguments inside find -exec blocks
- Agent sessions no longer fail with unrecoverable errors when context compaction splits a tool call across a checkpoint boundary
- Single-segment slash-prefixed tokens (e.g. /help, /start) no longer treated as file paths in bash commands
- Anthropic BYOM correctly includes image data when viewing image files
- Permission prompt notification hook only fires when a prompt is actually shown to the user
- ctrl+o now expands all timeline entries, same as ctrl+e
- Remote tab correctly shows Copilot coding agent tasks and supports steering without requiring a pull request
- Rename "steering" to "remote control" in --remote flag and /remote command help text
- Avoid sending duplicate custom instruction files (e.g. copilot-instructions.md and CLAUDE.md with identical content) to reduce wasted tokens per turn
- Plugin hooks receive PLUGIN_ROOT, COPILOT_PLUGIN_ROOT, and CLAUDE_PLUGIN_ROOT env vars with the plugin's installation directory
- ACP server binds to localhost only, preventing unintended network exposure
- Installing a plugin named 'git' from a marketplace no longer fails due to incorrect URL parsing
- Enterprise login accepts hostnames without a URL scheme (e.g. 'github.example.com')
- LSP language servers correctly initialize on Windows using proper file URI paths
- Relative paths in file edit operations resolve against the session working directory
- Session scope selector in sync prompt is now more prominent and keyboard-navigable with left/right arrow keys
- Instruction files with specific applyTo patterns are consolidated into a table instead of inlining full content, reducing context window usage

## 1.0.25 - 2026-04-13

- Install MCP servers from the registry with guided configuration directly in the CLI
- Esc key works correctly after a failed /resume session lookup
- Persist resolved model in session history and defer model changes during active turns
- ACP clients can now provide MCP servers (stdio, HTTP, SSE) when starting or loading sessions
- The --config-dir flag is now respected when selecting the active model
- Add /env command to show loaded environment details (instructions, MCP servers, skills, agents, plugins)
- /share appends the correct file extension (.md or .html) when a custom output path is given without one
- /add-dir accepts relative paths (e.g. ./src, ../sibling) and resolves them to absolute paths
- Custom instruction files preserve special characters like & and <placeholders>
- Skill picker list scrolls correctly when the list exceeds the terminal height
- MCP client reports the correct CLI version during server handshake
- /logout shows a warning when signed in via gh CLI, PAT, API key, or environment variable, since /logout only manages OAuth sessions
- Alt+D now deletes the word in front of the cursor in text input
- /share html shows a file:// URL and supports Ctrl+X O to open the file directly
- Skill instructions persist correctly across conversation turns
- You can now remote control your CLI sessions using --remote or /remote
- MCP remote server connections automatically retry on transient network failures
- Share Research TOC sidebar anchor links navigate correctly within the page

## 1.0.24 - 2026-04-10

- preToolUse hooks now respect modifiedArgs/updatedInput, and additionalContext fields
- Custom agent model field now accepts display names and vendor suffixes from VS Code (e.g., "Claude Sonnet 4.5", "GPT-5.4 (copilot)")
- Terminal state (alt screen, cursor, raw mode) is restored correctly after CLI crashes like OOM or segfaults
- The --remote flag is respected when the session sync prompt appears on first run in a GitHub repo
- Redesign exit screen with Copilot mascot and cleaner usage summary layout

## 1.0.23 - 2026-04-10

- Add --mode, --autopilot, and --plan flags to start the CLI directly in a specific agent mode
- Agent no longer hangs on the first turn when the memory backend is unavailable
- Bazel/Buck build target labels (e.g. //package:target) no longer misidentified as file paths
- Ctrl+L clears the terminal screen without clearing the conversation session
- Slash command picker shows full skill descriptions and a refined scrollbar
- /diff, /agent, /feedback, /ide, and /tuikit work while the agent is running
- Display reasoning token usage in the per-model token breakdown when nonzero
- Remote tab correctly shows Copilot coding agent tasks and supports steering via the Tasks API
- Shell output with BEL characters no longer causes repeated terminal beeping
- Migration notice for .vscode/mcp.json now includes a jq command to migrate your config to .mcp.json

## 1.0.22 - 2026-04-09

- MCP tools with non-standard JSON schemas are now sanitized for compatibility with all model providers
- Better handling of large images from MCP and extension tools
- Improved rendering performance with a new simplified inline renderer
- Show a clear message to contact your organization administrator when remote sessions are blocked by policy
- Sub-agent activity no longer shows duplicated tool names (e.g. "view view the file...")
- Permission checks and other hooks now work correctly when using Anthropic models via BYOM/BYOK configuration
- Slash command picker appears above the text input for a more stable layout
- Custom agents can now declare a `skills` field to eagerly load skill content into agent context at startup
- Plugins can now display a post-install message with setup instructions after installation
- Remove .vscode/mcp.json and .devcontainer/devcontainer.json as MCP server config sources; CLI now only reads .mcp.json. A migration hint appears when .vscode/mcp.json is detected without .mcp.json.
- Plugins remain enabled across sessions and auto-install on startup based on user config
- Add sub-agent depth and concurrency limits to prevent runaway agent spawning
- Warn when resuming a session that is already in use by another CLI or application
- CLI no longer crashes on systems affected by a V8 engine bug in grapheme segmentation
- sessionStart and sessionEnd hooks fire once per session in interactive mode instead of once per prompt
- Plugin agents respect the model specified in their frontmatter

## 1.0.21 - 2026-04-07

- Add `copilot mcp` command for managing MCP servers
- Spinner no longer appears stuck when a long-running async shell command is active
- Enterprise GitHub URL input in the login flow now accepts keyboard input and submits on Enter
- Slash command picker no longer flickers or shifts the input while filtering
- Timeline no longer goes blank when content shrinks (e.g., after cancelling or tool completion)
- Plan mode timeline display shows user text without a redundant "Plan" prefix
- Reduce memory usage by automatically shutting down shell sessions that are no longer needed
- Hooks configured with PascalCase event names now receive VS Code-compatible snake_case payloads with hook_event_name, session_id, and ISO 8601 timestamps

## 1.0.20 - 2026-04-07

- Add `copilot help monitoring` topic with OpenTelemetry configuration details and examples
- Spinner stays active until background agents and shell commands finish, and user input remains available throughout
- Azure OpenAI BYOK defaults to the GA versionless v1 route when no API version is configured
- Reduce UI sluggishness during live response streaming
- /yolo and --yolo now behave identically and /yolo state persists across /restart

## 1.0.19 - 2026-04-06

- /mcp enable and /mcp disable now persist across sessions
- OpenTelemetry monitoring: subagent spans now use INTERNAL span kind, and chat spans include a `github.copilot.time_to_first_chunk` attribute (streaming only)
- Plugin hook scripts with missing execute permissions now run correctly on macOS
- Custom agent is properly restored when resuming a session where the agent display name differs from its filename
- Skip IDE auto-connect when session is already in use by another client
- Slash command timeline entries now include the command name (e.g., "Review", "Plan") for better context

## 1.0.18 - 2026-04-04

- New Critic agent automatically reviews plans and complex implementations using a complementary model to catch errors early (available in experimental mode for Claude models)
- Session resume picker correctly groups sessions by branch and repository on first use
- preToolUse hook permissionDecision 'allow' now suppresses the tool approval prompt
- Add notification hook event that fires asynchronously on shell completion, permission prompts, elicitation dialogs, and agent completion

## 1.0.17 - 2026-04-03

- Built-in skills are now included with the CLI, starting with a guide for customizing Copilot cloud agent's environment
- MCP OAuth flows now support HTTPS redirect URIs via a self-signed certificate fallback, improving compatibility with OAuth providers that require HTTPS (e.g., Slack)
- /resume session picker loads significantly faster, especially with large session histories

## 1.0.16 - 2026-04-02

- SQL prompt tags no longer appear when sql tool is excluded via excludedTools or availableTools
- MCP tool calls display tool name and parameter summary in the timeline
- MCP server reconnects correctly with valid authentication when the working directory changes
- Add PermissionRequest hook to allow scripts to programmatically approve or deny tool permission requests
- Remove deprecated `marketplaces` repository setting (use `extraKnownMarketplaces` instead)
- MCP servers load correctly after login, user switch, and /mcp reload
- BYOK Anthropic provider now respects the configured maxOutputTokens limit
- Remove deprecated `marketplaces` repository setting (use `extraKnownMarketplaces` instead)

## 1.0.15 - 2026-04-01

- Remove support for gpt-5.1-codex, gpt-5.1-codex-mini, and gpt-5.1-codex-max models
- Copilot mascot now blinks with subtle eye animations in interactive mode
- User switcher and `/user list` display accounts in alphabetical order
- Add mcp.config.list, mcp.config.add, mcp.config.update, and mcp.config.remove server RPCs for managing persistent MCP server configuration
- Add device code flow (RFC 8628) as a fallback for MCP OAuth in headless and CI environments
- Add `/mcp auth` command and re-authentication UI for MCP OAuth servers with account switching support
- Add postToolUseFailure hooks for tool errors and make postToolUse run only after successful tool calls
- Add /share html command to export sessions and research reports as self-contained interactive HTML files
- Autopilot no longer continues after pressing Escape or Ctrl+C to cancel
- Keystrokes typed while the CLI is loading are no longer lost
- Large tool output preview shows correct character count and up to 500 characters
- Add Home/End and Page Up/Page Down navigation to the diff viewer
- CLI exits immediately after a session ends instead of waiting up to 10 seconds
- Config settings askUser, autoUpdate, storeTokenPlaintext, logLevel, skillDirectories, and disabledSkills now use camelCase names (snake_case still accepted)
- Many settings keys now prefer camelCase names (snake_case names still work)
- Ctrl+D no longer queues a message; use Ctrl+Q or Ctrl+Enter to queue
- MCP servers that are slow to connect no longer block the agent from starting
- Pasting images from the Windows clipboard now works in WSL environments

## 1.0.14 - 2026-03-31

- Add a companion uninstall script for curl/wget installs and document scripted uninstall behavior
- Images are correctly sent to Anthropic models when using BYOM
- Model picker selection correctly overrides the --model flag for the current session
- Terminal output no longer clears or jumps on error exit
- Shift+Enter inserts a newline in terminals with Kitty keyboard protocol support
- Show underlying error details when a Git marketplace URL fails to clone
- Temp file operations no longer trigger unnecessary permission prompts on macOS
- Allow SDK session participants to respond to elicitation requests via handlePendingElicitation API
- Shell processes are cleaned up properly when a session ends
- SDK exit_plan_mode.requested event is now always emitted, regardless of whether a direct callback is configured
- MCP servers using Microsoft Entra ID authentication no longer show the consent screen on every login
- Grep and glob search results return promptly when a timeout is reached
- Keystrokes are no longer dropped when typing quickly in elicitation dialogs
- Clipboard copy on native Windows no longer includes a stray U+FEFF character at the start of pasted text
- Fixed --config-dir being ignored when resuming a session, causing paths to silently fall back to ~/.copilot
- MCP servers blocked by allowlist policy are now hidden from /mcp show
- Reasoning effort setting now applies correctly when using Bring Your Own Model (BYOM) providers
- Ensure clear error messaging when using classic PATs
- grep tool handles large files and long lines without running out of memory
- MCP server OAuth authentication works when the CLI runs in ACP mode
- Split $BROWSER on spaces
- Pasted text is no longer corrupted when mouse support is active
- Uninstalling a marketplace plugin removes its cached data from disk
- Reduce CPU usage during streaming by optimizing spinner rendering and task polling
- Reduce CLI startup time by running terminal detection, auth, and git operations in parallel
- MCP registry lookups are more reliable with automatic retries and request timeouts
- CLI starts faster due to V8 compile cache reducing parse and compile time on repeated invocations
- Remove support for gemini-3-pro-preview model

## 1.0.13 - 2026-03-30

- Shell processes are cleaned up properly when a session ends
- Reduce CPU usage during streaming by optimizing spinner rendering and task polling
- SDK exit_plan_mode.requested event is now always emitted, regardless of whether a direct callback is configured
- MCP servers using Microsoft Entra ID authentication no longer show the consent screen on every login
- Grep and glob search results return promptly when a timeout is reached
- Keystrokes are no longer dropped when typing quickly in elicitation dialogs
- Clipboard copy on native Windows no longer includes a stray U+FEFF character at the start of pasted text
- Fixed --config-dir being ignored when resuming a session, causing paths to silently fall back to ~/.copilot
- Reduce CLI startup time by running terminal detection, auth, and git operations in parallel
- /rewind and double-Esc now open a timeline picker that can roll back to any point in conversation history, not just the previous snapshot
- MCP registry lookups are more reliable with automatic retries and request timeouts
- CLI starts faster due to V8 compile cache reducing parse and compile time on repeated invocations
- MCP servers can request LLM inference (sampling) with user approval via a new review prompt
- MCP servers blocked by allowlist policy are now hidden from /mcp show
- Reasoning effort setting now applies correctly when using Bring Your Own Model (BYOM) providers
- Ensure clear error messaging when using classic PATs
- grep tool handles large files and long lines without running out of memory
- MCP server OAuth authentication works when the CLI runs in ACP mode
- Split $BROWSER on spaces
- Pasted text is no longer corrupted when mouse support is active
- Uninstalling a marketplace plugin removes its cached data from disk
- Remove support for gemini-3-pro-preview model

## 1.0.12 - 2026-03-26

- MCP servers defined in .mcp.json start correctly when the working directory is the git root
- Clipboard copy works correctly on Windows when non-system clip.exe shadows the system one in PATH
- /diff view correctly renders all lines when intra-line highlighting is present
- Plugin hooks now receive CLAUDE_PROJECT_DIR and CLAUDE_PLUGIN_DATA environment variables, and support {{project_dir}} and {{plugin_data_dir}} template variables in hook configurations
- Workspace MCP servers are now correctly loaded and visible to the agent
- /clear preserves MCP servers in the new session
- Model display header shows the active reasoning effort level (e.g. "(high)") next to the model name
- /session rename auto-generates a session name from conversation history when called without a name argument
- Remove --alt-screen flag and alt_screen setting; alt screen is now always enabled
- OSC 8 hyperlinks are now clickable in VS Code terminals
- PowerShell /flag arguments (e.g., /all, /enum-devices) are no longer mistakenly treated as file paths
- Trusted folder access prompts no longer appear incorrectly on Windows OneDrive paths and case-insensitive filesystems
- Status line payload includes session_name field alongside session_id
- @ file picker no longer shows .git directory contents
- Scroll position stays in place when the terminal is resized
- /yolo path permissions persist after using /clear to start a new session
- Emoji characters are selected and highlighted correctly in terminal text selection
- Sessions with active work are no longer cleaned up by the stale session reaper
- Resume session restores the previously selected custom agent
- CLI no longer crashes with out-of-memory errors when running shell commands that produce high-volume output
- Pressing Escape multiple times during autopilot cancellation no longer leaves the session stuck
- Read .claude/settings.json and .claude/settings.local.json as additional repo config sources
- Model picker opens in full-screen view with inline reasoning effort adjustment using ← / → arrow keys
- OTEL hook executions are now recorded as span events instead of child spans, reducing trace clutter
- User prompt appears in the conversation immediately after pressing Enter
- /allow-all (/yolo) now supports on, off, and show subcommands to enable, disable, or check allow-all mode
- Ctrl+Y in plan mode opens the most recent research report when no plan exists yet

## 1.0.11 - 2026-03-23

- Ensure models appear in picker correctly, display model names where possible
- Show a warning when MCP servers are blocked by policy (e.g. allowlist enforcement)
- Organization policy for third-party MCP servers is now enforced for all users
- Add ~/.agents/skills/ as a personal skill discovery directory, aligning with VS Code's GHCP4A extension default
- Extension hooks from multiple extensions now merge instead of overwriting each other or hooks from hooks.json
- sessionStart hook additionalContext is now injected into the conversation
- /clear now abandons the current session entirely, while /new starts a fresh conversation (keeping the old session backgrounded)
- GitHub MCP server user configuration is respected when connecting to remote hosts
- Terminal screen redraws correctly after process suspend and resume (Ctrl+Z / fg)
- MCP OAuth authentication works with MCP servers like the Atlassian Rovo MCP Server which support Dynamic Client Registration but host authorization metadata at a non-standard URL
- /cd keeps a separate working directory per session, restored when switching sessions
- Custom instructions, MCP servers, skills, and agents are now discovered at every directory level from the working directory up to the git root, enabling full monorepo support
- Startup 'Environment loaded' message now shows the number of loaded hooks
- Background agent progress (current intent and tool calls completed) now surfaces in read_agent and task timeout responses
- statusLine.command path now supports ~ and environment variables (e.g. $HOME, ${VAR:-default})
- /new and /clear commands accept an optional prompt to start the new session with a first message

## 1.0.10 - 2026-03-20

- Reduced memory usage when viewing large files in their entirety
- /login device flow works correctly in Codespaces and remote terminal environments
- Working directory is correctly detected when using --server mode with remote sessions
- Arrow keys work correctly in terminals using application keypad mode
- Repo hooks (.github/hooks/) now fire correctly when using prompt mode (-p flag)
- /copy writes formatted HTML to clipboard on Windows for pasting into Word, Outlook, and Teams
- SDK clients can register custom slash commands when starting or joining a session
- SDK clients can show elicitation dialogs to the user via session.ui.elicitation
- Add experimental support for multiple concurrent sessions
- Add --effort as a shorthand alias for --reasoning-effort
- Add /undo command to undo the last turn and revert file changes
- Markdown bullet lists render correctly in alt-screen mode when content contains hard line breaks
- Elicitation form shows Shift+Tab hint for navigating between fields in reverse
- Remote session URL displays as a compact clickable 'Open in browser' link instead of a duplicated raw URL
- Session history is no longer lost when exiting via /quit, Ctrl+C, or restart
- Hook matcher filters defined in nested hook structures are now correctly applied to inner hook items
- Plugins using .claude-plugin/ or .plugin/ manifest directories now load their MCP and LSP servers correctly
- /terminal-setup no longer shows a misleading error for WSL users
- Model picker reorganizes models into Available, Blocked/Disabled, and Upgrade tabs based on user plan and policy
- Workspace MCP servers from .mcp.json, .vscode/mcp.json, and devcontainer.json are now loaded only after folder trust is confirmed
- Config settings renamed to camelCase: `includeCoAuthoredBy`, `effortLevel`, `autoUpdatesChannel`, `statusLine` (old names still work)
- When copying assistant responses, the leading 2-space UI indent is stripped from selections where all selected lines share that indent
- Plugins loaded via --plugin-dir now appear in /plugin list under a separate 'External Plugins' section

## 1.0.9 - 2026-03-19

- Spurious I/O error messages (ENOTCONN, EIO) no longer appear in the timeline during SSH disconnects or terminal closes
- Add include_gitignored config option to include gitignored files in @ file search
- Copying text on WSL correctly preserves CJK and other non-ASCII characters
- Marketplace and plugin installs from shortened URLs (e.g., aka.ms links) now work correctly

## 1.0.8 - 2026-03-18

- Agent mode labels and borders display correct colors on non-truecolor terminals (tmux, SSH, screen)
- Alternate screen buffer is now enabled by default for a cleaner terminal experience
- Exit plan mode tool remains available when an extension subprocess joins an active session
- Repo-level hooks are loaded only after folder trust is confirmed, not before the trust dialog is shown
- Idle subagents no longer clutter the /tasks view — they are hidden after 2 minutes of inactivity
- Add extension mode setting to control extensibility
- MCP servers can be validated against configured registries using the experimental MCP_ALLOWLIST feature flag
- Allow --resume to accept a task ID in addition to a session ID
- Support defining hooks in settings.json, settings.local.json, and config.json
- Scroll works correctly in macOS Terminal.app and other terminals that don't support SGR mouse encoding
- Mouse scroll works correctly in tmux after returning from an external editor
- Ctrl-C in prompt mode now exits immediately instead of waiting for the request to complete
- Spinner animation no longer delays visible output from appearing in the timeline
- Dialog titles display consistently inside all dialog boxes

## 1.0.7 - 2026-03-17

- Improve color contrast across CLI themes for better readability and accessibility
- User messages display with a subtle background color for visual differentiation from assistant messages
- Add support for gpt-5.4-mini model
- Tab bar selected tab uses compact [label] style with cleaner spacing
- Add "customize" mode to system message config for section-level system prompt overrides
- Double-Esc clears input when text is present, or triggers undo when the prompt is empty, with a hint shown after the first Esc
- Session resume no longer fails with 'Session file is corrupted' for sessions created before 1.0.6
- Branch indicator distinguishes unstaged changes (\*), staged changes (+), and untracked files (%) in the header
- Add experimental SDK session APIs to list and manage skills, MCP servers, and plugins, with optional config auto-discovery from the working directory
- Add subagentStart hook that fires when a subagent is spawned, with support for injecting additional context into the subagent's prompt
- Pro and trial users now see all models they are entitled to in the model picker
- CLI restart no longer re-sends the -i/--interactive prompt to the new session
- Resolve an edge case where auto-update could leave an incomplete package on Windows

## 1.0.6 - 2026-03-16

- Autopilot continuation no longer gets permanently blocked after an error in a previous turn
- In autopilot, task_complete summary is now required and renders as markdown
- Input placeholder text is no longer read aloud by screen readers on every prompt submission
- Free tree-sitter WASM objects after shell command parsing to prevent memory leak
- /help dialog starts scrolled to the top in alt-screen mode
- Auto-update correctly recovers from race conditions on Windows
- CLI no longer fails to load on Windows after updating while another instance is running
- Reduce memory usage by eliminating redundant environment variable copies per child process spawn
- Remaining requests widget no longer shows inaccurate quota data for Copilot Free users
- Resolve session crashes caused by HTTP/2 connection pool race conditions when sub-agents are active
- CLI loads the latest version of itself after an auto-update
- Kill command validation no longer incorrectly blocks some legitimate commands. e.g. p.kill() in a python script
- Instruction file frontmatter applyTo field accepts both string and array values
- Improve streaming and tool-output memory usage
- Model can discover and use tools dynamically with tool search for Claude models
- Hooks fire correctly when resuming a previous session
- Prompt input in alt screen mode renders all lines without truncation
- Links and right-click paste no longer trigger twice when running in VS Code's integrated terminal
- Hook configuration files now work across VS Code, Claude Code, and the CLI without modification by accepting PascalCase event names alongside camelCase
- Native module prebuilds (e.g., conpty.node on Windows ARM64) load reliably on first launch
- Subagent elapsed time in /tasks view freezes when idle and resumes when active again
- Flags --enable-all-github-mcp-tools, --add-github-mcp-toolset, and --add-github-mcp-tool now take effect when using the SDK (ACP mode)
- Custom instruction file paths load correctly when using COPILOT_CUSTOM_INSTRUCTIONS_DIRS
- Command output is no longer lost when a command causes the shell to exit
- Plugins using .claude-plugin/plugin.json are discovered when loaded via --plugin-dir
- Fix handling of shift+enter on VS Code with old /terminal-setup config.
- Agent creation wizard shows the correct user agents directory path
- Support Open Plugin spec file locations for loading plugin and marketplace manifests
- Show friendlier error messages and provide keyboard shortcut to open event links in browsers
- Extension tools now work with the permissions system, use `skipPermission` per-tool to bypass permission prompts
- Hook config files now support Claude Code's nested matcher/hooks structure and optional type field
- Sub-agents launched by the task tool are assigned human-readable IDs based on their name (e.g., `math-helper-0`) instead of generic `agent-0` identifiers
- The create_pull_request tool now includes the PR URL in its output so the agent can share the direct link
- read_agent output includes inbound messages that triggered each turn in multi-turn agents
- Improve compatibility with the Open Plugins spec: support `.lsp.json`, PascalCase hook event names, `exclusive` path mode, and `:` namespace separator

## 1.0.5 - 2026-03-13

- Terminal title resets to default after running /clear or /new
- Add /extensions command to view, enable, and disable CLI extensions
- @ file mentions now support paths outside the project: absolute paths (@/usr/...), home directory (@~/...), and relative parent paths (@../...)
- Toggling experimental mode with /experimental on|off automatically restarts the CLI to apply changes immediately
- Right-click paste goes to the active dialog input instead of the main conversation input
- Introducing /pr to help create and view PRs, automatically fix CI failures, address review feedback, and resolve merge conflicts
- Block network (UNC) paths to prevent credential leakage via SMB authentication
- Send follow-up messages to background agents with the write_agent tool for multi-turn conversations
- Memory storage errors now indicate when repository doesn't exist or you lack write access
- Show a clear error when a classic Personal Access Token (ghp\_) is set in environment variables instead of silently exiting
- Diff view displays correctly on Windows instead of showing corrupted/overwritten text
- Fix Kitty keyboard protocol escape sequences appearing at shutdown
- Setting claude-sonnet-4.6 as the default model is now preserved correctly
- Plugin uninstall reliably removes files using the stored install path
- Add /version command to display CLI version and check for updates from within the session
- Add experimental embedding-based dynamic retrieval of MCP and skill instructions per turn
- Syntax highlighting in /diff with support for 17 programming languages
- Add preCompact hook to run commands before context compaction starts
- Request ID from the API now appears in the timeline when errors occur after retries are exhausted
- PR descriptions with backtick-formatted code render correctly on Windows/PowerShell
- Show a helpful error message when a file path is passed as a CLI command
- Session reports an authentication error instead of hanging when the token is invalid or expired
- View tool shows partial content for large single-line files (e.g. minified JS, large JSON blobs) instead of empty output
- /changelog supports `last <N>`, `since <version>`, and `summarize` to browse and summarize multiple release notes at once
- Hooks config files that omit the version field are now accepted by the CLI

## 1.0.4 - 2026-03-11

- Add `session.shell.exec` and `session.shell.kill` RPC methods for executing shell commands with streaming stdout/stderr output
- Custom agents from --plugin-dir plugins now load correctly in ACP mode
- Adaptive color engine with dynamic color modes and interactive theme picker. Gracefully degrades on limited-color terminals and Windows
- MCP OAuth re-authentication works reliably when callback port changes or when using Microsoft Entra ID
- Replace /pr open with /pr view [local|web] to view PR status locally or open in browser
- Enables OpenTelemetry instrumentation for observability into agent sessions, LLM calls, and tool executions
- Extensions can now be written as CommonJS modules (extension.cjs)
- Show loaded extensions count in the Environment loaded startup message
- Support disableAllHooks flag to disable all hooks from a configuration file
- Support Azure DevOps repository identification in session logs
- Session export header renders each field on its own line in shared gists
- Auto-update now retries without authentication token on SAML enforcement errors
- Autopilot mode stops continuing after API errors instead of looping indefinitely
- Status line context window percentage no longer inflates across turns by using the last call's input and output tokens instead of cumulative totals
- Kitty keyboard protocol is properly disabled on suspend when using alternate screen
- Only show reasoning headers when it's the only reasoning text available.
- Terminal properly resets when CLI crashes, preventing shell corruption
- /update command automatically restarts to apply updates instead of requiring manual exit
- OAuth authentication now handles Microsoft Entra ID and other OIDC servers reliably with proper resource indicators and refresh token support
- Show individual instruction file names in /instructions picker with [external] labels for injected files
- Path permission dialog offers a one-time approval option in addition to adding the path to the allowed list
- Add --reasoning-effort CLI flag to set reasoning effort level
- Hooks can now request user confirmation before tool execution with 'ask' permission decision
- Add configure-copilot sub-agent for managing MCP servers, custom agents, and skills via the task tool
- Interactive shell initialization no longer times out on slow machines
- Faster shell commands on Windows by skipping PowerShell profile loading
- Improve CLI help documentation to use standard --option=value format and comma-separated list syntax

## 1.0.3 - 2026-03-09

- Enable alternate screen buffer by default for staff users
- Extensions are now available as an experimental feature — ask Copilot to write custom tools and hooks for itself using @github/copilot-sdk
- Document GH_HOST, HTTP_PROXY, HTTPS_PROXY, NO_COLOR, and NO_PROXY environment variables in help
- Read MCP server configuration from .devcontainer/devcontainer.json
- Add --binary-version flag to query the CLI binary version without launching
- Add /restart command to hot restart the CLI while preserving your session
- Background task notifications display in timeline with expandable detail
- Type 'quit' to exit the CLI, in addition to 'exit'
- Add extraKnownMarketplaces repository setting to replace marketplaces
- Add Windows Terminal support to /terminal-setup command
- /reset-allowed-tools now fully undoes /allow-all and re-triggers the autopilot permission dialog
- Improved handling of batched queries in the SQL tool
- Login flow no longer hangs on Ubuntu when system keyring is unresponsive
- Terminal is properly reset when CLI crashes unexpectedly
- Table disables borders in screen reader mode to prevent announcing decorative characters
- MCP servers with non-conforming outputSchema are now accessible
- /plugin update now works for GitHub-installed plugins
- /add-dir directories persist across session changes like /clear and /resume
- Prevent env command from being treated as safe to allow without approval
- Placeholder text color displays correctly when wrapping in narrow terminals
- /plugin update now works with marketplaces defined in project settings
- Retry status messages now display to show progress during server error recovery
- Show loading spinner in diff mode while fetching changes
- Suppress /init suggestion when .github/instructions/ contains instructions
- Rename merge_strategy config to mergeStrategy for consistency
- Suppress unknown field warnings in skill and command frontmatter
- Trust safe sed commands to run without confirmation

## 1.0.2 - 2026-03-06

To commemorate GitHub Copilot CLI reaching general availability last week, we're incrementing the major version to 1.0!

- Type 'exit' as a bare command to close the CLI
- Ask_user form now submits with Enter key and allows custom responses in enum fields
- Support 'command' field as cross-platform alias for bash/powershell in hook configs
- Hook configurations now accept timeout as alias for timeoutSec
- Fix handling of meta with control keys (including shift+enter from /terminal-setup)

## 0.0.423 - 2026-03-06

- Users are prompted for shell commands with potentially dangerous expansion or substitution use cases, additional guardrails for malicious exploits
- Block /share gist for EMU and GHE Cloud users with clear error messaging
- Elicitation enum and boolean fields now require Enter to confirm a selection, with a ✓ indicator for confirmed values vs ❯ for the browsing cursor
- MCP servers can now request users to visit a URL for out-of-band interactions such as OAuth flows or API key entry
- Improve explore agent precision and large repository support with better context sharing
- Diff mode displays cleanly on Windows with CRLF line endings

## 0.0.422 - 2026-03-05

- Display request ID in authentication and authorization error messages to aid troubleshooting
- Load personal hooks from ~/.copilot/hooks in addition to repo-level .github/hooks
- Timeline now shows the question in a box and displays 'Making best guess on autopilot' when ask_user is auto-responded
- Add support for GPT-5.4 model
- Plugin cache automatically recovers from a corrupted or incomplete clone without manual intervention
- Show a clear, actionable error message when git is not installed and a remote plugin or marketplace is used
- Text selection persists after copying to clipboard in alt screen
- Scroll view no longer jumps to earlier messages when scrolling during response streaming or with popups open
- Add copy_on_select config option to auto-copy selected text to clipboard in alt screen mode
- IME candidate windows appear at correct cursor position in CJK input
- Add mouse scroll support to /diff in alt-screen mode
- Reduce memory usage in alt-screen mode for long sessions
- Diff mode now works correctly when git color.diff=always is configured
- Opening links on Windows correctly handles URLs with & query parameters
- @-mention file completion always reflects the current state of the working directory
- ESC key to cancel works correctly in tmux and other non-kitty terminals
- Click in the prompt input to reposition the text cursor
- Add /copy command to copy the last response to clipboard
- Links in alt-screen mode are rendered with underline styling for better visibility
- /delegate prompts for a target remote in multi-remote repositories and clarifies confirmation text
- GitHub MCP server stays enabled in repositories that have both Azure DevOps and GitHub remotes
- Colons in inline code render correctly inside markdown tables
- Pressing Ctrl+C on the help dialog now dismisses it cleanly
- Plugin-contributed LSP servers are now loaded, started, and shown in /lsp show
- Pressing Enter in required enum field now selects the highlighted option
- Hide noisy todo bookkeeping queries and show dependency details in timeline
- CLI no longer hangs for minutes when working in a directory with a large number of files
- Add --output-format json flag to emit JSONL in prompt mode for programmatic integrations
- Add exitPlanMode.request protocol method for SDK plan approval support
- Automatic notifications when background shell commands and agents complete
- GitHub MCP server connection status is accurately tracked and counted in the status indicator
- Press Ctrl+R to search command history with reverse incremental search (like Bash)
- Long diff lines no longer overflow and wrap in the diff view
- Add startup prompt hooks to auto-submit prompts or slash commands when a session starts
- Ctrl+K joins lines when cursor is at end of line, matching standard Emacs/terminal behavior
- Escape sequences split across input chunks no longer leak into text input
- Rename `launch_messages` config setting to `companyAnnouncements`
- Show a waiting message when the terminal is handed to an external editor
- Support enabledPlugins in config for automatic plugin installation at startup
- Improve key bindings in reverse history search: Ctrl+J to accept, Ctrl+G to cancel
- Rename repository config from `.github/copilot/config.json` to `settings.json`
- Support installing plugins from ssh:// URLs
- Session usage metrics (requests, tokens, code changes) are now persisted to events.jsonl after each session ends

## 0.0.421 - 2026-03-03

- Autopilot permission dialog appears on first prompt submission instead of on mode switch
- AUTO theme now reads your terminal's ANSI color palette and uses it directly, so colors match your terminal theme
- Add structured form input for the ask_user tool using MCP Elicitations (experimental)
- Plugin commands read extraKnownMarketplaces from project-level .claude/settings.json for Claude compatibility
- Git hooks can detect Copilot CLI subprocesses via the COPILOT_CLI=1 environment variable to skip interactive prompts
- Spurious "write EIO" error entries no longer appear in the timeline during session resume or terminal state transitions
- Python-based MCP servers no longer time out due to buffered stdout
- Error when --model flag specifies an unavailable model
- MCP server availability correctly updates after signing in, switching accounts, or signing out
- Display clickable PR reference next to branch name in the status bar
- Add --plugin-dir flag to load a plugin from a local directory
- Mouse text selection is automatically copied to the Linux primary selection buffer (middle-click to paste)
- Fix VS Code shift+enter and ctrl+enter keybindings for multiline input
- Use consistent ~/.copilot/pkg path for auto-update instead of XDG_STATE_HOME
- ACP clients can configure reasoning effort via session config options
- Click links in the terminal to open them in your default browser
- Support repo-level config via .github/copilot/config.json for shared project settings like marketplaces and launch messages
- Streaming output no longer truncates when running in alt-screen mode
- Right-click paste no longer produces garbled text on Windows
- Shell command output on Windows no longer renders as "No changes detected" in the timeline
- GitHub API errors no longer appear as raw HTTP messages in the terminal when using the # reference picker
- Markdown tables render with proper column widths, word wrap, and Unicode borders that adapt to terminal width
- MCP elicitation form displays taller multi-line text input, hides tab bar for single-field forms, and fixes error flashing on field navigation

## 0.0.420 - 2026-02-27

- Auto-update now also updates the binary executable, not just the JS package
- Plugin and marketplace git repos update correctly after force-pushes and tag-based installs
- 502 bad gateway errors are retried automatically and no longer crash the session with raw HTML output
- Copy hint shows cmd+c in Ghostty on macOS and right-click as an alternative for all terminals
- Type # to reference GitHub issues, pull requests and discussions

## 0.0.419 - 2026-02-27

- Add /chronicle command with standup, tips, and improve subcommands powered by session history (experimental)
- Scrolling left or right no longer triggers unintended mouse button presses
- Add Ctrl+F/Ctrl+B as page down/up shortcuts for scrolling in alt-screen views
- Add --mouse/--no-mouse flag and mouse config to disable mouse mode in alt screen
- Home and End keys jump to the top and bottom of the alt-screen scroll buffer
- Add Ctrl+G keyboard shortcut for editing prompts in external editor and dismissing UI elements
- /mcp enable works for built-in servers that were auto-disabled before configuration
- CLI spinner stops and final agent response is visible after agent finishes work
- AUTO theme now uses the terminal's actual ANSI color palette for more accurate colors on any terminal theme
- MCP server env vars referenced in command, args, or cwd fields are automatically included in the server environment
- /diagnose shows a helpful message when no session has been started yet
- MCP server names now support dots, slashes, and @ characters, enabling npm-style names like @modelcontextprotocol/server and io.github/server

## 0.0.418 - 2026-02-25

🎉 Copilot CLI is now [generally available](https://github.blog/changelog/2026-02-25-github-copilot-cli-is-now-generally-available) 🎉

- Agent protected from accidentally killing itself
- Remove --disable-parallel-tools-execution flag and parallel_tool_execution config option
- Plugin agents specified as file paths in plugin.json load correctly

## 0.0.417 - 2026-02-25

- Add /research command for deep research with exportable reports
- MCP servers no longer intermittently fail to load when opening a new session
- Plugin agents and skills are available immediately after install without restarting
- Plugin skills and commands load from custom paths declared in plugin.json
- Alt+backspace correctly registers as backspace instead of delete

## 0.0.416 - 2026-02-24

- Expand `--help` content with descriptions, examples, and sorted flags
- Block third-party MCP servers when the Copilot MCP policy does not allow them
- Streaming response size counter updates continuously during tool calls and reasoning, and resets between requests
- Status line automatically switches to a two-line layout on narrow terminals, keeping CWD, branch, and model info readable at any terminal width
- Undo operations now always require confirmation

## 0.0.415 - 2026-02-23

- Skill files saved with a UTF-8 BOM (common on Windows editors) now load correctly instead of failing with a frontmatter parse error
- Custom agents support the `model` field to specify which model to use, and unknown fields now warn instead of blocking agent load
- Plan approval menu shows model-curated actions with a recommended option highlighted first, including autopilot+fleet for parallelizable work
- Env loading indicator no longer hangs indefinitely on MCP startup error or session resume
- Add show_file tool for presenting code and diffs to the user
- Add env loading indicator showing skills, MCPs, plugins, ... being loaded
- MCP tool results with giant single lines are truncated correctly
- /plugin marketplace add and /plugin install support local paths containing spaces
- `/mcp show` groups servers into User, Workspace, Plugins, and Built-in sections and makes all servers navigable
- Agent now knows which model is powering it when asked
- Ctrl+A/E cycle through visual lines in wrapped input; Home/End navigate within a visual line; Ctrl+Home/End jump to text boundaries

## 0.0.414 - 2026-02-21

- Explore agent can now use GitHub MCP tools when available
- Show permission elevation dialog when accepting a plan with autopilot to prevent auto-denied tool errors

## 0.0.413 - 2026-02-20

- Fix issue where Copilot API URL wasn't respected
- Display heading content from reasoning for gpt models
- Increase LSP request timeout from 30s to 90s to reduce timeout failures
- Fixed alt-screen timeline entries not updating when tool calls complete (particularly sub-agent calls)
- ctrl+insert can now be used to copy selected text in the alt-screen view
- Fix read_bash, write_bash, and stop_bash in-progress icon showing filled dot instead of empty circle
- Enable alt-screen mode by default when running with `--experimental` flag
- Improve code search speed in large repos
- Session info renders in the main view footer in alt-screen mode
- Skill files with YAML array syntax for allowed-tools now load correctly
- Support remote plugin sources (GitHub repos and git URLs) in marketplace.json plugin entries
- Automatically migrate users from claude-sonnet-4.5 to the current default model on startup
- Ctrl+A, Ctrl+E, and Ctrl+U navigate to logical line boundaries (newlines) instead of visual wrap boundaries
- Add configurable status line support to display dynamic session information via custom shell scripts

## 0.0.412 - 2026-02-19

- Improve quick help accessibility: screen reader-friendly tab labels, reordered layout, and grouped `help commands` output
- Hide custom agents with `user-invocable: false` from the `/agents` picker
- Config file syntax errors now show a warning instead of silently crashing
- Sign Windows native prebuilds with Authenticode to prevent antivirus quarantine of native modules
- Allow `/reset-allowed-tools` to run during agent execution
- MCP servers with invalid tool schemas no longer lose all tools
- Alt-screen mode no longer consumes increasing memory over long sessions
- Add `/mcp reload` command to reload MCP configuration
- Skills support `disable-model-invocation` frontmatter field
- /fleet orchestrator validates subagent work
- Deprecate gpt-5 model
- Windows slash flags (e.g., `xcopy /E /I`) are no longer treated as file paths
- Show a warning in the timeline when skills fail to load at startup, with a prompt to run /skills for details
- Eliminate banner character flash on startup when banner is disabled
- Edit plan in terminal editor with ctrl+y
- Terminal editor is now supported on Windows
- Configure LSP server request timeouts in lsp.json
- Add `/update` command to view changelog and update instructions
- Add exit_plan_mode tool with plan approval dialog for reviewing and accepting plans
- Support ~/.copilot/instructions/\*.instructions.md files for user-level instructions across all repositories
- Add double-click word and triple-click line selection in alt-screen text selection
- Edit the prompt in your preferred terminal editor with ctrl+x ctrl+e
- Prevents spurious error messages from appearing in terminal on Windows
- Typing `?` in an AskUser prompt no longer triggers the quick help overlay
- Improve SQL tool timeline entries
- Reduce memory usage in alt-screen mode during long sessions
- /fleet mode dispatches more subagents in parallel for faster execution
- Instructions picker opens as a full-screen alt-screen view when alt-screen mode is enabled
- Skills picker opens as a full-screen alt-screen view when alt-screen mode is enabled
- Command files no longer require YAML frontmatter — plain markdown files work with name and description derived automatically
- Session picker opens instantly without a loading flash when multiple sessions exist
- Mouse event coordinate fragments no longer appear in input field
- Add cross-session memory: ask about past work, files, and PRs across sessions (experimental)
- Add `--bash-env` flag to source BASH_ENV in shell sessions
- Restore `ctrl+x /` as alternate shortcut to run commands while preserving input
- /clear preserves agent mode (autopilot, plan, or interactive)
- MCP error messages include the server name
- Text selection in timeline no longer spills into prompt area when dragging

## 0.0.411 - 2026-02-17

- Improve error messaging and guidance when access denied by policy
- Custom agents use `disable-model-invocation` instead of `infer` (backward compatible)
- Add support for Claude Sonnet 4.6 model
- Memory storage shows subject, fact, and citations in timeline
- Tab completion respects the highlighted slash command selection
- Support MCP servers from Windows On-Device Registry
- Text selection now works in footer area in alt-screen mode
- Support `--alt-screen on` and `--alt-screen off` syntax
- Add `include_coauthor` config option to disable Co-authored-by trailer in git commits
- SDK APIs for plan mode, autopilot, fleet, and workspace files
- Autopilot mode and /fleet command now available to all users
- Alt-screen viewport auto-scrolls when dragging selection to edge
- Interactive shell commands complete on all versions of Windows
- Reduce memory usage in alt-screen mode during long sessions
- Session picker no longer flashes when using --resume in alt-screen mode
- Terminal bell rings once when agent finishes, not on every tool completion
- Custom instruction files are recognized regardless of casing
- PowerShell commands with syntax errors no longer hang
- Improve text selection responsiveness in --alt-screen mode
- Cursor shows when suspending and hides when resuming

## 0.0.410 - 2026-02-14

- Fixed high memory usage caused by rapid logging
- Shell mode pastes raw text instead of paste tokens
- Reduce memory usage from encoding streaming chunks
- Fix alt-screen and timeline URL rendering to preserve long links without truncation
- Reduced memory growth in long sessions by evicting transient events after compaction
- Fixed high memory usage when loading large sessions
- Fixed high memory usage during shell commands with rapid output
- Add `/init suppress` to control init suggestions per repository
- Show IDE file selection indicator in the status bar when connected to an IDE
- Add repo-level settings to disable individual validation tools
- ACP server supports loading existing sessions
- Page Up/Page Down keyboard scrolling in alt-screen mode
- Add Ctrl+Z suspend/resume support on Unix platforms
- Support tilde (~) expansion in MCP server cwd configuration
- Support ctrl+n and ctrl+p as arrow key alternatives
- Exit CLI with ctrl+d on empty prompt
- Fix unknown option '--no-warnings' error
- Shift+Enter inserts newlines in terminals with kitty keyboard protocol
- MCP server list selection adjusts correctly after deletion
- Shell mode removed from Shift+Tab cycle, accessed only via `!`
- Improve /tasks dialog with consistent icons and typography
- Exit from alt-screen no longer replays full session history
- MCP server errors and loading issues surface in timeline
- Reduce input jitter with frame coalescing and smoother alt-screen animations
- Extend skill name validation to support underscores, dots, and spaces; make name and description optional in skill frontmatter with sensible fallbacks
- Add Copilot co-authored by trailer to git commits created

## 0.0.409 - 2026-02-12

- /diff uses full screen in alt-screen mode
- Quick help overlay: press `?` to see grouped shortcuts and commands, navigate with arrow keys
- Theme preview appears above theme list in screen reader mode
- Add `list_copilot_spaces` tool to default GitHub MCP config
- Subagents return complete responses
- CLI now integrates with VS Code, use /ide for more information.
- Permission prompts with long diffs are scrollable in alt-screen mode
- Include default plugin marketplaces (copilot-plugins, awesome-copilot) for easier plugin discovery

## 0.0.408 - 2026-02-12

- Add `/streamer-mode` to hide preview model names and quota details for streaming
- Makes shellId more flexible to not error when a number is passed
- Background tasks hint updates when detached shells are killed or removed
- Add mouse text selection in --alt-screen mode
- ! commands with large output no longer crash the CLI
- Fix duplicate/ghost lines appearing when resizing the terminal in alt-screen mode
- MCP servers respect the `cwd` working directory property
- Add substring matching to slash command autocomplete
- Change run command shortcut from ctrl+p to ctrl+s

## 0.0.407 - 2026-02-11

- Improve authentication error messages in prompt mode
- Quota exceeded error links to Copilot settings with actionable guidance
- Theme picker shows live preview of diffs and markdown, adds colorblind and tritanopia theme variants
- Add `/on-air` mode to hide model names and quota details for streaming
- Show agent type and description in read_agent timeline entries
- `/tasks` shows Recent Activity for background agents
- Add experimental alternate screen buffer mode: --alt-screen
- Interactive programs that query terminal state work in shell
- Subagents fall back to session model when default model blocked by policy
- Expose session context in session.list SDK response
- Keyboard shortcut hints display consistently with bold styling throughout the CLI
- Add `tools.list` RPC to query available built-in tools
- Streaming responses automatically retry when interrupted by server errors
- Add option to approve tool permissions permanently for a location
- Add `/instructions` command to view and toggle custom instruction files
- Ctrl-b and ctrl-f cursor movement now available on all platforms
- Ctrl+d now favors deleting character after cursor, with queueing moved to ctrl+q (or ctrl+enter)
- Editing MCP servers shows existing configuration values
- `--resume` creates new sessions with provided UUID
- Add workspace-local MCP configuration via `.vscode/mcp.json`
- Skill changes from `/skills` commands take effect immediately
- /session usage string only shows available subcommands
- Slash commands which take prompts now work when immediately followed by a new-line
- Remove unintended characters from status bar
- Autopilot mode works with custom agents that specify explicit tools
- Updated node-pty to fix file descriptor leaks
- Windows slash flags (e.g., `dir /B`) are no longer treated as file paths
- Diff mode no longer flickers when navigating files
- /mcp disable and /mcp enable show clear error when server name doesn't exist
- MCP servers using Microsoft OAuth configure automatically without manual client ID setup
- Tab cycles modes forward, Shift+Tab backward; shell is now a mode
- Ctrl+P runs slash commands while preserving input (replaces Ctrl+X → /)
- Terminal title works on all TTY terminals, not just select few
- Help text notes auto-update is disabled in CI environments by default
- Terminal tab shows session title when idle
- ask_user tool asks one question at a time for clearer interaction

## 0.0.406 - 2026-02-07

- Add support for Claude Opus 4.6 Fast (Preview)
- Markdown formatting displays in non-interactive mode output
- Display warning when user has no Copilot subscription
- Commands from plugins are now translated into skills
- Add `/changelog` command to view release notes
- plugin marketplace add accepts URLs as sources
- `--no-experimental` flag disables experimental features
- CLI interface renders without extra blank line
- `/mcp show` displays enabled/disabled status for MCP tools
- MCP tool responses now include structured content (images, resources) for richer UI display in VS Code

## 0.0.405 - 2026-02-05

- Plugin and marketplace names support uppercase letters
- `/experimental` shows help screen listing experimental features
- Fix SQL tool disconnects
- Plugins can bundle LSP server configurations

## 0.0.404 - 2026-02-05

- Add support for claude-opus-4.6 model
- `/allow-all` and `/yolo` execute immediately
- MCP servers shut down concurrently for improved performance
- Cancel --resume session picker to start a new session
- MCP server configurations default to all tools when tools parameter not specified
- Add `/tasks` command to view and manage background tasks
- Enable background agents for all users
- Simplify and clarify `/delegate` command messaging
- GITHUB_TOKEN environment variable now accessible in agent shell sessions

## 0.0.403 - 2026-02-04

- Windows Task Manager displays correct application name
- Introduce security check preventing use of modules outside of application bundle
- ACP model info includes usage multiplier and enablement status
- Fix logic checking user organization membership
- Stop MCP servers before updating plugins
- Detached shell processes work on vanilla macOS installations
- Escape key consistently aborts permission dialogs regardless of selection
- Plugin skills work in prompt mode
- Config files preserve custom fields when CLI updates them
- Reasoning summaries enabled by default for supporting models
- Support comma-separated tools in custom agent frontmatter
- Skills with unknown frontmatter fields now load with warnings instead of being silently skipped

## 0.0.402 - 2026-02-03

- ACP server supports agent and plan session modes
- MCP configuration applies to ACP mode
- Agent creation wizard styling improvements
- Custom agents with unknown fields load with warnings instead of errors
- Custom agents receive environment context when run as subagents
- Plugins can provide hooks for session lifecycle events
- Plugin update command works for direct plugins and handles Windows file locks
- Stop MCP servers when uninstalling plugins

## 0.0.401 - 2026-02-03

- Support `.agents/skills` directory for auto-loading skills
- Improve handling of chat history when switching between model families
- MCP tools returning structuredContent now display correctly in CLI
- Support Claude-style .mcp.json format without mcpServers wrapper
- Inserting new line with shift+enter keybinding in VS Code integrated terminal
- Large multi-line pastes work correctly
- ACP terminal-auth passes correct arguments to login
- Arrow and special keys work reliably when held down
- Slash command ghost text appends correctly
- Add `copilot login` subcommand and support ACP terminal-auth
- Add agentStop and subagentStop hooks to control agent completion
- CLI handles unknown keypresses gracefully
- /diff displays accurate line numbers with dual column layout

## 0.0.400 - 2026-01-30

- Add MCP server instructions support
- Timeline displays user responses to `ask_user` tool prompts with username
- Ordered lists display with numbers instead of dashes
- Add theme picker with `/theme` command and GitHub Dark/Light themes
- Fix support for pasting large content on Windows Terminal
- Better handle large results from grep and glob tools to avoid memory issues
- CLI now sends DELETE requests to remove MCP servers when shutting down
- Fix not being able to arrow key out of text inputs in select lists
- ACP server supports changing models during a session
- ACP server support permission flags: --yolo, --allow-all, etc. and permissions config
- Show progress indicator in terminal tab when thinking
- Remove bundled LSP servers (TypeScript, Python)
- Improve compatibility with remote MCP servers that use OAuth
- Markdown table headers display in bold
- Add autopilot mode for autonomous task completion (experimental)
- Add fuzzy search to model picker
- Freeform text input in list pickers works correctly
- Add `copilot plugin` subcommand for non-interactive plugin management
- CLI is more responsive in sessions with many messages
- Shell path detection more accurately handles spaces, quotes, and Windows switches
- Diff mode file list uses carousel navigation, showing up to 5 files at a time
- Holding backspace continues deleting text
- Better support for UNIX keyboard bindings (Ctrl+A/E/W/U/K, Alt+arrows) and multiline content in various text inputs
- Add `launch_messages` config for startup announcements
- The Code Review tool handles large changesets by ignoring build artifacts and limiting to 100 files

## 0.0.399 - 2026-01-29

- Compaction messages show clearer command hints to view checkpoint summaries
- Press Ctrl+X then / to run slash commands without losing your input
- Improve `/diff` command with better visual indicators and scroll acceleration
- Add `/allow-all` and `/yolo` commands to auto-approve all permissions during a session
- Add Copilot option for agent creation wizard to generate name, description, and instructions based on initial agent description
- Add LSP (Language Server Protocol) tool for code intelligence (requires experimental flag)
- Sessions get AI-generated names from first message
- Skills remain effective after conversation history is compacted
- /usage now includes token consumption from sub-agents (e.g., the general-purpose agent)
- Support `.claude/commands/` single-file commands as simpler alternative to skills
- Skills load correctly on Windows
- Add `/diff` command to review session changes
- Undo/rewind to previous states with double-Esc

## 0.0.398 - 2026-01-28

- Fix a regression that caused "Invalid session id" errors for agent shell calls
- CLI header uses middle-truncation for paths in narrow terminals, preserving first and last folders
- Skills from parent directories are now invocable and work in non-git directories

## 0.0.397 - 2026-01-28

- `/mcp show <server-name>` displays server details and available tools
- Header layout adapts better to narrow terminal widths
- Plan mode input text is more readable
- Content pasted into the prompt over 30 KB is automatically saved to workspace files
- Homebrew tools work correctly on macOS with zsh as default shell
- Add --acp flag to start as Agent Client Protocol server
- Directories now appear in @mention autocomplete
- Session summary displays accurate line counts

## 0.0.396 - 2026-01-27

- Skill names can include uppercase letters
- Ctrl+E moves cursor to end of line when typing without expanding timeline
- `/skills add` works with directories that contain SKILL.md directly
- Subagent timeline entries display with bold, capitalized names
- Timeline entries show filled circle for success status
- Improve horizontal alignment of UI elements
- Simplify compaction timeline entries
- Create custom agents through interactive CLI wizard
- Tool filtering flags now apply to subagents
- Error messages consistently reference /login and /logout commands
- Add `copilot version` and `copilot update` commands
- preToolUse hooks can deny tool execution and modify arguments
- Fix PTY leak in bash session handling
- `/plugin install` supports GitHub repos, URLs, and local paths
- Add `/experimental` command and `--experimental` flag to opt into experimental features
- Add `/init` command to generate Copilot instructions
- Reorder model picker list for better organization
- Plugins can provide custom agents
- Open plan files in VS Code on WSL and devcontainers
- /diff shows changes from entire repository when run from subdirectory
- /skills add correctly counts skills when directory path has trailing slash
- Undo/rewind shows accurate count of affected files
- Pre-releases on GitHub now show detailed changelog notes

## 0.0.395 - 2026-01-26

- Select escape item shows blinking cursor to indicate text input
- `/mcp show` displays all configured MCP servers including defaults and servers from additional configuration.
- `/mcp show` displays servers from installed plugins
- Rewind shows clear warning in non-git repos or repos without commits
- Cursor hides when terminal loses focus
- Formatted text and links display correctly when wrapping
- Load local shell configuration in agent sessions
- Plugin skills are now usable by the agent
- CLI handles missing tree-sitter files gracefully instead of crashing
- Completed tool calls display in prompt mode
- Add commenting to /diff mode for line-specific feedback

## 0.0.394 - 2026-01-24

- Deduplicate identical model instruction files to save context
- Exit summary displays accurate usage metrics instead of zeros
- Getting git branch works in repositories with no commits
- Add support for GitHub Enterprise Cloud (\*.ghe.com) in /delegate command
- Directory path uses consistent muted text color with git branch and model display
- Plugin skills work in agent responses
- Timeline hides startup messages to reduce noise
- Fixed timeline entry regression where read_agent and other tools showed incorrect content
- Git status updates on-demand instead of polling every 15 seconds
- SDK supports infinite sessions with automatic context compaction
- Memory loading errors are handled gracefully without user warnings
- `/delegate` command accepts optional prompt, uses conversation context
- Auto-update no longer removes old CLI package versions
- Improve task completion with clearer detached process guidance
- Simplified bottom bar by hiding some keyboard hints
- Queue slash commands alongside messages using Ctrl+D
- Press `/` to search sessions in `/resume`

## 0.0.393 - 2026-01-23

- Show conversation compaction status as timeline messages instead of header indicator
- Memory loading no longer warns when outside a Git repository
- Add support for GHE Cloud (\*.ghe.com) remote custom agents
- Plugin uninstall now works correctly
- Expose MCP server and tool names in tool.execution_start events for better error handling
- Add Esc-Esc to undo file changes to any previous snapshot

## 0.0.392 - 2026-01-22

- Add `/plugin` command for plugin marketplace management
- Add /rename command as alias for /session rename
- Add /plugin update command to update installed plugins
- Edit tool now displays diffs when expanded in timeline

## 0.0.390 - 2026-01-22

- Preserve extended thinking after compaction
- Custom agents with MCP servers avoid unnecessary restarts
- Enable steering during plan mode

## 0.0.389 - 2026-01-22

- Improve `/session` command visual hierarchy and colors
- Subagents receive correct tools when using different models
- grep and glob tools now find hidden files and dotfiles
- Add MSI installer for Windows
- Remove Node version requirement from npm package
- MCP servers can now authenticate using OAuth 2.0 with automatic token management and refresh
- Display progress messages from MCP tools in timeline
- Plugins can bundle MCP servers that load automatically when installed
- Invoke skills using slash commands like /skill-name
- Add `/diff` command to review changes made during the current session
- Show warning when repository memory fails to load
- Subagents no longer hang on user input requests
- Rate limit errors now show retry timing in user-friendly messages
- Messages sent during `/compact` are automatically queued
- Add `/models` as alias for `/model` command
- Change license to MIT License
- Reduce padding in welcome header
- Shell commands (!) can run in parallel while agent is working

## 0.0.388 - 2026-01-20

- Add `/review` command to analyze code changes
- Make session event messages more concise and visually clean
- Clean up old package versions during auto-update check to free disk space
- `--enable-all-github-mcp-tools` flag now enables read-write GitHub MCP tools
- `/share gist` shows helpful error on GitHub Enterprise Cloud with data residency
- Remove commit hash from CLI header
- Redesign CLI header with branded mascot and streamlined welcome message

## 0.0.387 - 2026-01-20

- Skill tool handles large directories without exceeding context limits
- Add ask_user tool for interactive clarification questions
- Add plan mode with dedicated panel for viewing implementation plans

## 0.0.386 - 2026-01-19

- Background compaction preserves tool call sequences correctly
- Add `/resume` command to switch sessions

## 0.0.385 - 2026-01-19

- The store_memory tool is only included when memory is enabled for the user
- Input placeholder now says "Type" instead of "Enter" to avoid confusion with Enter key
- Cursor now correctly positioned at end of line when navigating history with down arrow
- The new memory feature gracefully handles Copilot running without a repository
- Control-C message now displays for 5 seconds instead of 1 second
- Display current intent in terminal tab title
- Combine all custom instruction files instead of using priority-based fallbacks
- Enable infinite sessions with automatic long-running context management through compaction checkpoints
- MCP server management when swapping between custom agents with /agent
- Press Escape to cancel manual `/compact` command
- Model switching from Codex to Opus preserves conversation history correctly

## 0.0.384 - 2026-01-16

- Add `&` prefix shortcut for delegating prompts to run in background (equivalent to `/delegate`)
- Tab completion cycles correctly based on typed prefix, not completed text
- Allow users to configure the reasoning effort for gpt models
- MCP servers now start correctly for custom agents
- Shell commands now display error output when they fail
- Fixed bug causing model call failures after compaction in some scenarios
- Login flow respects OAuth slow_down interval and includes debug logging
- Custom agent discovery now follows symbolic links to agent definition files
- Add additional prompting for custom agent delegation
- Add `/cd` as an alias for `/cwd` command
- Files created by the CLI are available for @-mention
- Enable extended thinking for Anthropic Claude models
- Screen reader mode shows static text instead of animated spinners during login
- Selecting 'approve for session' now auto-approves pending parallel permission requests of the same type
- Reasoning view setting persists across sessions
- Provide clearer error messages when repository is not found or access is denied
- Inject repo memories in the prompt and add memory storage tool to remember facts across sessions
- Show delay time when Copilot reads shell output with a delay
- Support proxy URLs without scheme (e.g., localhost:9999)

## 0.0.382 - 2026-01-14

- Add support for GPT-5.2-Codex model
- Add `--config-dir` flag to override default configuration directory location

## 0.0.381 - 2026-01-13

- Add --allow-all and --yolo flags to enable all permissions at once
- Ghost text and tab completion show correct alias when typing slash commands like '/q' for '/quit'
- Add `/new` as an alias for `/clear` command
- Shell mode history navigation now filters by prefix - typing `!git` and pressing up arrow cycles only through previous git commands

## 0.0.380 - 2026-01-13

- Retrieving models handles network errors from firewalled routes gracefully, raises errors appropriately
- Bash command text aligns with output in timeline events
- Large output hints now suggest appropriate tools for different content types including JSON
- The `--agent` flag now works in interactive mode
- Provide inline feedback when rejecting tool permission requests so agents don't have to stop due to denying permissions
- web-fetch tool now rejects file:// URLs and suggests using view tool instead
- Terminal escape sequences no longer appear as text input
- Auto-compaction runs in background without blocking the conversation.
- Abort signals now propagate to sub-agents, allowing task cancellation to stop all nested agent work
- Custom agent tool aliasing for the task tool
- Allow reading files >10MB when using view_range parameter
- Sessions with large conversation history load faster on startup
- Send messages while Copilot is thinking to steer or queue
- Keyboard shortcuts: Ctrl+O now expands recent timeline, Ctrl+E expands all timeline (Ctrl+R unbound for future use)

## 0.0.377 - 2026-01-08

- Large file messages now encourage incremental reading with view_range instead of discouraging all reading

## 0.0.376 - 2026-01-08

- Loading remote sessions using GraphQL ID or session picker
- Task tool subagents can now process images
- Downgrading CLI version no longer requires manually clearing downloaded packages
- Large tool outputs are written to disk and models are encouraged to use efficient search tools

## 0.0.375 - 2026-01-07

- Add Ctrl+T to toggle reasoning summaries for supported models
- Add --share and --share-gist flags for session sharing in non-interactive mode
- File edits no longer hang when approving multiple concurrent edits
- Responses with reasoning no longer cause duplicate assistant messages
- Shutdown MCP servers after subagent execution completes
- SVG files are now treated as text files instead of binary images
- Fix 'Connection Error' issues due to subscription-based route used in chat completions

## 0.0.374 - 2026-01-02

- MCP server type help text displays correct options
- Model picker shows clearer message with settings link when models are unavailable
- Add auto-compaction at 95% token limit and `/compact` command
- Built-in subagents for exploring and managing tasks
- Built in `web_fetch` tool for fetching web content

## 0.0.373 - 2025-12-30

- Tab completion for path arguments in slash commands like `/cwd` and `/add-dir`
- Enable Copilot Spaces tools in GitHub MCP Server
- GitHub URL resolves correctly for GHE
- Kill command filtering now allows commands when 'kill' appears as an argument
- Device code authorization polling begins immediately instead of waiting for clipboard and browser

## 0.0.372 - 2025-12-19

- Enable disabled models directly in CLI when selecting or specifying them
- Add `/context` command to visualize token usage
- Add `--resume` flag to continue remote sessions locally
- Add URL permission controls which affect common shell commands which access the web
- Long commands no longer show duplicate intention headers when wrapping

## 0.0.371 - 2025-12-18

- Normal text respects terminal's default foreground color
- Update skills help text to reference correct ~/.copilot/skills/ directory

## 0.0.370 - 2025-12-18

- Disabled MCP servers are now properly ignored when using --disable-mcp-server
- Shared sessions correctly render nested markdown codeblocks
- Log levels now output all messages of that level and higher severity
- Load CA certificates from system and environment variables
- Improve `/model` error messages to show available and unavailable models
- Model picker uses two-column layout with aligned multipliers and clearer visual indicators
- Add STDIO type as synonymous for Local for MCP servers in CLI configuration UI
- Diff display uses your configured git pager (delta, diff-so-fancy)
- Use platform-specific executable from npm install when available
- Publish SHA256 checksums for CLI executables in releases
- Add --available-tools and --excluded-tools to filter which tools the model can use
- Ensure animated or non-animated banner is displayed based on banner and screen reader preferences
- Fix truncation logic for codex models

## 0.0.369 - 2025-12-11

- Add support for GPT-5.2

## 0.0.368 - 2025-12-10

- PRU usage rates now displayed correctly
- Fix checkmark and x icon rendering
- Add grep tool Codex models
- Numpad keys work in prompts with Kitty keyboard protocol

## 0.0.367 - 2025-12-04

- GPT-5.1-Codex-Max is now available in GitHub Copilot CLI

## 0.0.366 - 2025-12-03

- Add `infer` property to control custom agent tool visibility
- Add CLI executables to GitHub release artifacts
- Add apply_patch toolchain for OpenAI Codex models

## 0.0.365 - 2025-11-25

- Add `--silent` option to suppress stats output for scripting

## 0.0.364 - 2025-11-25

- Add syntax highlighting for diffs
- Fix light theme markdown rendering

## 0.0.363 - 2025-11-24

- Opus 4.5, GPT-4.1 and GPT-5-Mini are now available in GitHub Copilot CLI
- Image data paste now prioritizes pasting contents of image files instead of their file icons.
- Improved timeline rendering of shell tool names
- Add support for GITHUB_ASKPASS environment variable for authentication
- MCP servers work in `--prompt` mode

## 0.0.362 - 2025-11-20

- Fix issues with image drag and drop on Windows
- Shell commands are no longer included in Bash and PowerShell history files
- Paste image data from your clipboard directly into the CLI
- Cleanup and update prompts and tool instructions to be more fluid

## 0.0.360 - 2025-11-18

- Fix file operations timing out while waiting for user permission

## 0.0.359 - 2025-11-17

- Support adding images to context via drag & dropping and pasting paths to image files. Improved how image slugs are rendered in the input box
- Add `/share` command to save session as markdown file or GitHub gist
- Fix a bug where cached tokens were displaying as zero at the end of the session
- Enable `USE_BUILTIN_RIPGREP` environment variable to optionally use ripgrep from PATH
- Fix an issue where sourcing custom agents from the remote repository's default branch led to confusions about whether the local copy of the agent was being used
- Fix custom agents configuration issues
- Improve `Ctrl+C` performance
- Improve tool argument parsing safety
- Distinguish tool names from paths and improve tool success/error icons
- `copilot -p` will no longer interactively prompt for permission requests
- Remove unnecessary whitespace from tool descriptions

## 0.0.358 - 2025-11-14

- Recovery release to fix availability of GPT-5.1, GPT-5.1-Codex, and GPT-5.1-Codex-Mini models

## 0.0.357 - 2025-11-13

- Recovery release to fix an issue with image resizing

## 0.0.356 - 2025-11-13

- GPT-5.1, GPT-5.1-Codex, and GPT-5.1-Codex-Mini are now available in GitHub Copilot CLI

## 0.0.355 - 2025-11-12

- Enabled the CLI agent to read its own `/help` and README to answer questions about its capabilities
- Improved parsing of VS Code-formatted custom agents with the `.agent.md` suffix
- Sanitize tool names to fix issues with special characters
- Bundled `ripgrep` and added `grep` and `glob` tools for more performant searching of codebases
- Fixed malformed tool call handling before it reaches the UI
- Prevent double line wraps in markdown messages
- Fixed a bug where the file selector was used in multi-line input that led to unexpected up/down arrow behavior
- Fixed a bug where remote MCP server configuration in custom agents was not fetched properly
- Added more detail and improved the styling of the `/session` command's output
- Removed the internal `NODE_ENV` variable from the shell tool's environment
- Fixed a memory leak when using the interactive shell tool
- Improved line number formatting in file view output
- Lowered the default shell tool timeout and updated prompt language to not imply that timeout means failure
- Ensured that we query the terminal background color before rendering
- Ensured that the agent won't run `pkill` on its own PID
- Fixed a bug where `copilot` would not quit after an abort signal
- Ensure `!` commands on Windows use PowerShell when available
- Fixed a bug in Windows Terminal where keyboard input was not accepted

## 0.0.354 - 2025-11-03

- Exit with nonzero code when `-p` mode fails due to LLM backend errors (auth failures, quota exhaustion, network issues)
- Support for MCP server tool notifications
- Support for `COPILOT_GITHUB_TOKEN` environment variable for authentication (takes precedence over `GH_TOKEN`)
- Improved shell command safety with better heredoc handling outside of commands
- Diff hunk lines now properly fill the width of the diff box
- MCP servers in GitHub Actions environments automatically use `GITHUB_WORKSPACE` as working directory
- `/delegate` command now works correctly when no local changes exist
- Custom agents with special characters in filenames no longer fail
- Better error messages when using unsupported models with `/model` command
- Alternative model providers now work correctly when using different OpenAI base URLs

## 0.0.353 - 2025-10-28

- Added support for custom agents. Custom agent definitions are pulled from `~/.copilot/agents`, `.github/agents` in your repository, or your organization's `.github` repository. You can explicitly invoke an agent with the `/agent` slash command interactively or `--agent <agent>` noninteractively. Agents are also provided as tools that the model can call during completion of a task
- Added a `/delegate` command to delegate a task asynchronously to Copilot coding agent. Any unstaged changes will be committed to a new branch, a PR will be opened in your GitHub repository, and Copilot will complete work in the background.

## 0.0.352 - 2025-10-27

- Improve handling of MCP tools containing slashes
- Improve error message from `/model <model>` command when using an unsupported model

## 0.0.351 - 2025-10-24

- Improved our path detection heuristic to avoid various annoying, unnecessary permissions requests:
    - Running many standard bash/PowerShell commands that are known to be readonly (Fixes part of https://github.com/github/sweagentd/issues/7372)
    - Commands like `npm test -- --something` in PowerShell
    - Shell redirections like `> some_file.txt` in paths you've already granted write permissions, `> /dev/null`, and `2>&1` (Fixes https://github.com/github/copilot-cli/issues/211)
    - Arguments to `gh api` like `gh api /repos/user/repo/ec` (Fixes https://github.com/github/copilot-cli/issues/216)
- Improved prompting for Sonnet 4.5 to reduce the number of intermediate markdown files left in the workspace
- 👀 ...see you at [GitHub Universe](https://githubuniverse.com/)!

## 0.0.350 - 2025-10-23

- To conserve context window space, we've limited the list of tools available to the default GitHub MCP server. In our tests, the model will use the [GitHub CLI, `gh`](https://github.com/cli/cli) (if installed) in lieu of missing MCP tools. We added an `--enable-all-github-mcp-tools` if you wish to turn on all available tools.
  Default available tools are: - Code & Repo navigation - get_file_contents - search_code - search_repositories - list_branches - list_commits - get_commit - Issue Management - get_issue - list_issues - get_issue_comments - search_issues - PR Management - pull_request_read - list_pull_requests - search_pull_requests - Workflow Info - list_workflows - list_workflow_runs - get_workflow_run - get_job_logs - get_workflow_run_logs - Misc search - user_search
- Bundled `sharp` dependency into the CLI package -- we're one step closer to implementing https://github.com/github/copilot-cli/issues/16, and this fixes some startup blockers on Windows (fixes https://github.com/github/copilot-cli/issues/309 & https://github.com/github/copilot-cli/issues/287)
- Fixed a bug where input tokens were not tracked properly (Fixes https://github.com/github/copilot-cli/issues/337)
- Fixed a bug where MCP tools with arguments would fail with streaming enabled
- Added additional debug logging that will help us investigate https://github.com/github/copilot-cli/issues/346

## 0.0.349 - 2025-10-22

- The model can now call multiple tools in parallel. Each tool must be confirmed in advance. This behavior can be disabled with the `--disable-parallel-tools-execution` flag
- Added `/quit` as an alias of `/exit` (fixes https://github.com/github/copilot-cli/issues/357)
- Fixed a bug where every streamed output chunk was sent back to the model as part of the conversation (fixes https://github.com/github/copilot-cli/issues/379)
- Ensure that environment variables are expanded before running path permission checks
- Fixed a bug where Ctrl+K deleted to the end of the visual line in the input box rather than the logical line
- Added the temp directory to the paths that the model has access to by default (fixes https://github.com/github/copilot-cli/issues/306)

## 0.0.348 - 2025-10-21

- Copilot's output now streams in token-by-token! This can be disabled with `--stream off`
- Made improvements to the memory footprint of Copilot CLI, especially when dealing with shell commands that produce very large outputs
- Ensured we preserve comments in VSCode config files when using `/terminal-setup` (fixes https://github.com/github/copilot-cli/issues/325)
- Bundled `node-pty` into the CLI package -- we're one step closer to implementing https://github.com/github/copilot-cli/issues/16
- Fixed an issue where local tool calling broke sessions (fixes https://github.com/github/copilot-cli/issues/365, https://github.com/github/copilot-cli/issues/364, https://github.com/github/copilot-cli/issues/366)
- Added our LICENSE.md to our Node package (fixes https://github.com/github/copilot-cli/issues/371)
- Added debug logging to authentication status changes to get to the bottom of https://github.com/github/copilot-cli/issues/346

## 0.0.347 - 2025-10-20

- Fixed more bugs where incorrect PRU consumption stats were displayed on the frontend
  For more information, see https://github.com/github/copilot-cli/issues/351#issuecomment-3423735333
- Fixed a bug where pasted input content that was backspaced away was still sent to the model
- Improved line wrapping and alignment when rendering file diffs

## 0.0.346 - 2025-10-19

- Fixed a bug where model sourced from configuration file was not accounted for correctly in estimating premium request usage
  For more information, see https://github.com/github/copilot-cli/issues/351#issuecomment-3419045411

## 0.0.345 - 2025-10-18

- Fixed a bug where premium requests were being overcounted for some users (https://github.com/github/copilot-cli/issues/351). If you were affected, we are working on refunding your overcharged premium requests!

## 0.0.344 - 2025-10-17

- Enabled GitHub MCP server in prompt mode
- Added support to the bash tool for executing detached processes
- Added list of supported models as part of `copilot help config` text
- Fixed session abort handling to properly clean up orphaned tool call when pressing <kbd>Esc</kbd> or force-quitting
- Enforced minimum Node version requirement at launch
- Simplified messaging for `/terminal-setup`

## 0.0.343 - 2025-10-16

- ```
  Added new model:
  Run slash model to equip
  Haiku 4.5.
  ```
- Added a flag to augment MCP server configuration to temporarily add or override server configuration per session: `--additional-mcp-config` (fixes https://github.com/github/copilot-cli/issues/288)
    - You can pass MCP server configuration in two ways:
        - Inline JSON: `copilot --additional-mcp-config '{"mcpServers": {"my-tool": {...}}}'`
        - From a file (prefix with @): `copilot --additional-mcp-config @/path/to/config.json`
    - You can also pass the flag multiple times (later values override earlier ones): `copilot --additional-mcp-config @base.json --additional-mcp-config @overrides.json`
- Improved our prompts to ensure the agent uses Windows-style paths on Windows (fixes https://github.com/github/copilot-cli/issues/261)
- Added a prompt for users to run `/terminal-setup` if needed to enable multi-line input
- Various visual improvements:
    - Added a shimmer effect to the "Thinking..." indicator
    - Removed the box around user messages in the timeline
    - Increased the contrast of removed intraline highlights in diffs
    - Allow cycling through slash commands (from the bottom of the list back to the top)
    - Aligned permission/confirmation prompts to ensure all use the same visual style

## 0.0.342 - 2025-10-15

- Overhauled our session logging format:
    - Introduced a new session logging format that decouples how we store sessions from how we display them in the timeline. The new format is cleaner, more concise, and scalable, and will allow us to more easily implement new features down the line.
    - New sessions are stored in `~/.copilot/session-state`
    - Legacy sessions are stored in `~/.copilot/history-session-state` -- these will be migrated to the new format & location as you resume them from `copilot --resume`
- Enabled the Kitty protocol by default. Multi-line input is now supported via Shift+Ctrl on terminal that support the Kitty protocol. Multi-line input is also supported in VSCode and its forks by running the `/terminal-setup` command (fixes https://github.com/github/copilot-cli/issues/14)
- Enabled non-interactive GHE logins by respecting the `GH_HOST` environment variable for PAT and `gh` authentication modes (fixes https://github.com/github/copilot-cli/issues/296)
- Improved debug log collection convenience by adding a persistent `log_level` option in `~/.copilot/config`. Possible values: `["none", "error", "warning", "info", "debug", "all", "default"]`
- Added debug logging when calls to `/model` result in Copilot API errors. This should help us diagnose some policy/model access edge cases like https://github.com/github/copilot-cli/issues/268 and https://github.com/github/copilot-cli/issues/116
- Added `gradlew` to the list of commands whose subcommands can be allowlisted (fixes https://github.com/github/copilot-cli/issues/217#issuecomment-3393844685)
- Fixed a bug where sessions could enter a stuck state after a failed MCP tool call (fixes https://github.com/github/copilot-cli/issues/312)
- Made the output of `--help` text more concise

## 0.0.341 - 2025-10-14

- Added `/terminal-setup` command to set up multi-line input on terminals not implementing the kitty protocol
- Fixed a bug where rejecting an MCP tool call would reject all future tool calls (fixes https://github.com/github/copilot-cli/issues/290)
- Fixed a regression where calling `/model` with an argument did not work properly
- Added each model's premium request multiplier to the `/model` list (currently, all our supported models are 1x)

## 0.0.340 - 2025-10-13

- Removed the "Windows support is experimental" warning -- we've made some big strides in improving Windows support the last two weeks! Please continue to report any issues/feedback
- Improved debugging by including the Copilot API request ID for model calls errors and stack traces for client errors
- Fixed an issue where consecutive orphaned tool calls led to a "Each `tool_use` block must have a corresponding `tool_result` block in the next message" message (fixes https://github.com/github/copilot-cli/issues/102)
- Added a prompt to approve new paths in `-p` mode. Also added `--allow-all-paths` argument that approves access to all paths.
- Changed parsing of environment variables in MCP server configuration to treat the value of the `env` section as literal values (fixes https://github.com/github/copilot-cli/issues/26).
  Customers who have configured MCP Servers for use with the CLI will need to make a slight modification to their `~/.copilot/mcp-config.json`. For any servers they have added with an `env` section, they will need to go add a `$` to the start of the "value" pair of the key value pair of each entry in the env-block, so to have the values treated as references to environment variables.

    For example: Before:

    ```json
    {
        "env": {
            "GITHUB_ACCESS_TOKEN": "GITHUB_TOKEN"
        }
    }
    ```

    Before this change, the CLI would read the value of `GITHUB_TOKEN` from the environment of the CLI and set the environment variable named `GITHUB_ACCESS_TOKEN` in the MCP process to that value. With this change, `GITHUB_ACCESS_TOKEN` would now be set to the literal value `GITHUB_TOKEN`. To get the old behavior, change to this:

    ```json
    {
        "env": {
            "GITHUB_ACCESS_TOKEN": "${GITHUB_TOKEN}"
        }
    }
    ```

## 0.0.339 - 2025-10-10

- Improved argument input to MCP servers in `/mcp add` -- previously, users had to use comma-separated syntax to specify arguments. Now, the "Command" field allows users to input the full command to start the server as if they were running it in a shell
- Fixed a bug when using the Kitty protocol that led to text containing `u` to not paste correctly. Kitty protocol support is still behind the `COPILOT_KITTY` environment variable. (Fixes https://github.com/github/copilot-cli/issues/259)
- Fixed a bug when using the Kitty protocol that led to the process hanging in VSCode terminal on Windows. Kitty protocol support is still behind the `COPILOT_KITTY` environment variable. (Fixes https://github.com/github/copilot-cli/issues/257)
- Improved the error handling in the `/model` picker when no models are available (fixes https://github.com/github/copilot-cli/issues/229)

## 0.0.338 - 2025-10-09

- Moved Kitty protocol support behind the `COPILOT_KITTY` environment variable due to observed regressions (https://github.com/github/copilot-cli/issues/257, https://github.com/github/copilot-cli/issues/259)
- Fixed a wrapping issue in multi-line prompts with empty lines

## 0.0.337 - 2025-10-08

- Added validation for MCP server names (fixes https://github.com/github/copilot-cli/issues/110)
- Added support for Ctrl+B and Ctrl+F for moving cursor back and forward (fixes https://github.com/github/copilot-cli/issues/214)
- Added support for multi-line input for terminals that support the [Kitty protocol](https://sw.kovidgoyal.net/kitty/keyboard-protocol/) (partially fixes https://github.com/github/copilot-cli/issues/14 -- broader terminal support coming soon!)
- Updated the OAuth login UI to begin polling as soon as the device code is generated (this will _more solidly_ fix SSH edge-cases as described in https://github.com/github/copilot-cli/issues/89)

## 0.0.336 - 2025-10-07

- Enabled proxy support via HTTPS_PROXY/HTTP_PROXY environment variables regardless of Node version (Fixes https://github.com/github/copilot-cli/issues/41)
- Significantly reduced token consumption, round trips per problem, and time to result. We'll share more specific data in our weekly changelog on Friday!
- Improved file write performances (especially on Windows) by not relying on the shell to fetch the current working directory
- Fixed a bug where `/clear` did not properly reset the context truncation tracking state
- Hid the "Welcome to GitHub Copilot CLI" welcome message on session resumption and `/clear` for a cleaner look
- Improved the alignment of tables where the scrollbar is present
- Improved the output of `--help` by making it more concise
- Added a prompt for users who launch with `--screen-reader` to persistently save this preference
- Potentially improved flickering in some cases; we're still working on this!

## 0.0.335 - 2025-10-06

- Improved visibility into file edits by showing file diffs in the timeline by default, without the need to Ctrl+R
- Improved slash command input by showing argument hints in the input box
- Improved the display of the interface in windows less than 80 columns wide
- Reduced the number of colors and improved the spacing of Markdown rendering
- Added a warning when attempting to use proxy support in an environment where it won't work (Node <24, required environment variables not set) (A more permanent fix for https://github.com/github/copilot-cli/issues/41 is coming ~tomorrow)
- Updated the context truncation message's color from an error color to a warning color
- Fixed a bug where `copilot` logs might not have been properly created on Windows
- Fixed a bug where Powershell users with custom profiles might have had issues running commands (Fixes https://github.com/github/copilot-cli/issues/196)
- Fixed a bug where prompts were truncated after pasting and other edge cases (Fixes https://github.com/github/copilot-cli/issues/208, https://github.com/github/copilot-cli/issues/218)
- Fixed a bug where users would see a login prompt on startup despite being logged in (fixes https://github.com/github/copilot-cli/issues/202)
- Fixed a bug where some SSH users in certain environments were unable to get the OAuth login link and had their processes hang trying to open a browser (fixes https://github.com/github/copilot-cli/issues/89)

## 0.0.334 - 2025-10-03

- Improved the experience of pasting large content: when pasting more than 10 lines, it's displayed as a compact token like `[Paste #1 - 15 lines]` instead of flooding the terminal.
- Added a warning when conversation context approaches ≤20% remaining of the model's limit that truncation will soon occur. At this point, we recommend you begin a new session (improves https://github.com/github/copilot-cli/issues/29)
- Removed the on-exit usage stats from the persisted session history
- Added the current version to startup logs to aid in bug reporting
- Removed cycling through TAB autocomplete items if an argument is present. This prevents running `/cwd /path/to/whatever`, hitting `TAB`, then seeing `/clear` autocomplete

## 0.0.333 - 2025-10-02

- Added image support! `@`-mention files to add them as input to the model.
- Improved proxy support for users on Node.JS v24+. See [this comment](https://github.com/github/copilot-cli/issues/41#issuecomment-3362444262) for more details (Fixes https://github.com/github/copilot-cli/issues/41)
- Added support for directly executing shell commands and bypassing the model by prepending input with `!` (fixes https://github.com/github/copilot-cli/issues/186, https://github.com/github/copilot-cli/issues/12)
- Added `/usage` slash command to provide stats about Premium request usage, session time, code changes, and per-model token use. This information is also printed at the conclusion of a session (Fixes https://github.com/github/copilot-cli/issues/27, https://github.com/github/copilot-cli/issues/121)
- Improved `--screen-reader` mode by replacing icons in the timeline with informative labels
- Added a `--continue` flag to resume the most recently closed session
- Updated the `/clear` command to properly clear old timeline entries/session information (Fixes https://github.com/github/copilot-cli/issues/170)

## 0.0.332 - 2025-10-01

- Switched to using per-subscription Copilot API endpoints in accordance with [GitHub's docs](https://docs.github.com/copilot/how-tos/administer-copilot/manage-for-enterprise/manage-access/manage-network-access) (fixes https://github.com/github/copilot-cli/issues/76)
- Fixed a bug where `/user [list | show | switch]` did not include users signed in from all authentication modes (fixes https://github.com/github/copilot-cli/issues/58)
- Fixed a bug where switching to another user with `/user switch` did not take effect in the GitHub MCP server
- Improved the screenreader experience by disabling the scrollbar in the `@` file picker, the `--resume` session picker, and the `/` command picker
- Improved the polish of the scrollbar container (increased the width, reduced the opacity of the gutter)
- Minor visual improvements to the input area (moved the current model indicator to the right so it's not cramped with the CWD, improved the positioning of the file picker's "indexing" indicator, improved hint formatting in completion menus)
- Improved Markdown legibility by excluding `#` prefixes in headings
- Improved how we extract paths from shell commands for permission handling (might fix https://github.com/github/copilot-cli/issues/159, https://github.com/github/copilot-cli/issues/67)

## 0.0.331 - 2025-10-01

- Improved the information density of file read/edit timeline events
- Fixed an inaccuracy in the `--banner` help text; it previously implied that it would persistently change the configuration to always show the startup banner
- Improved the `/model`s list to ensure that a user only sees models they have access to use -- previously, if a user tries to use a model they do not have access to (because of their Copilot plan, their geographic region, etc), they received a `model_not_supported` error. This should prevent that by not even showing such models as options in the list (Fixes https://github.com/github/copilot-cli/issues/112, https://github.com/github/copilot-cli/issues/85, https://github.com/github/copilot-cli/issues/40)
- Fixed a bug where pressing down arrow in a multi-line prompt would wrap around to the first line (This is on the way to implementing https://github.com/github/copilot-cli/issues/14)
- Added a scrollbar to the `@` file mentioning picker and increased the size of the active buffer to 10 items
- Improved the experience of writing prompts while the agent is running -- up/down arrows will now correctly navigate between options in the `@` and `/` menus

## 0.0.330 - 2025-09-29

- Changed the default model back to Sonnet 4 since Sonnet 4.5 hasn't rolled out to all users yet. Sonnet 4.5 is still available from the `/model` slash command

## 0.0.329 - 2025-09-29

- Added support for [Claude Sonnet 4.5](https://github.blog/changelog/2025-09-29-anthropic-claude-sonnet-4-5-is-in-public-preview-for-github-copilot/) and made it the default model
- Added `/model` slash command to easily change the model (fixes https://github.com/github/copilot-cli/issues/10)
    - `/model` will open a picker to change the model
    - `/model <model>` will set the model to the parameter provided
- Added display of currently selected model above the input text box (Addresses feedback in https://github.com/github/copilot-cli/issues/120, https://github.com/github/copilot-cli/issues/108, )
- Improved error messages when users provide incorrect command-line arguments. (Addresses feedback of the discoverability of non-interactive mode from https://github.com/github/copilot-cli/issues/96)
- Changed the behavior of `Ctrl+r` to expand only recent timeline items. After running `Ctrl+r`, you can use `Ctrl+e` to expand all
- Improved word motion logic to better detect newlines: using word motion keys will now correctly move to the first word on a line
- Improved the handling of multi-line inputs in the input box: the input text box is scrollable, limited to 10 lines. Long prompts won't take up the whole screen anymore! (This is on the way to implementing https://github.com/github/copilot-cli/issues/14)
- Removed the left and right borders from the input box. This makes it easier to copy text out of it!
- Added glob matching to shell rules. When using `--allow-tool` and `--deny-tool`, you can now specify things like `shell(npm run test:*)` to match any shell commands beginning with `npm run test`
- Improved the `copilot --resume` interface with relative time display, session message count, (Fixes https://github.com/github/copilot-cli/issues/97)

## 0.0.328 - 2025-09-26

- Improved error message received when Copilot CLI is blocked by organization policy (fixes https://github.com/github/copilot-cli/issues/18 )
- Improved the error message received when using a PAT that is missing the "Copilot Requests" permission (fixes https://github.com/github/copilot-cli/issues/46 )
- Improved the output of `/user list` to make it clearer which is the current user
- Improved PowerShell parsing of `ForEach-Object` and detection of command name expressions (e.g.,`& $someCommand`)
