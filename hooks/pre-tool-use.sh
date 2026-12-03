#!/bin/bash
# PreToolUse safety hook for Agent Harness.
# Deny by default. Block pay, send, mark paid, file, delete, deploy,
# and destructive shell commands. Allow read-only tools and blueprint
# or download file writes only. Ask for human approval on anything blocked.
# No network calls. No eval. No secrets. No invented credentials.
# Exit 0 allows the tool call. Exit 2 blocks it and shows the message.
# Input arrives as JSON on stdin: tool_name and tool_input.

# Read all of stdin. Empty input means nothing to check, so allow it.
input=$(cat)
if [ -z "$input" ]; then
  exit 0
fi

# Lowercase copy for case-insensitive matching. The raw input is never
# run as a command, never passed to eval, and never sent anywhere.
lower=$(printf '%s' "$input" | tr '[:upper:]' '[:lower:]')

# Small helper: pull one string value out of the flat JSON by key.
# This handles the simple key/value shape Claude Code sends. It does
# not run the value, it only reads it.
json_value() {
  printf '%s' "$input" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -n 1
}

deny() {
  printf '%s\n' "Blocked by Agent Harness safety hook: $1" >&2
  printf '%s\n' "This step needs human approval first. Say who approves it, and what the step does, before it runs." >&2
  exit 2
}

tool_name=$(json_value "tool_name")
tool_lower=$(printf '%s' "$tool_name" | tr '[:upper:]' '[:lower:]')

# Read-only tools are always allowed.
case "$tool_lower" in
  read|glob|grep)
    exit 0
    ;;
esac

# File writes are allowed for blueprint and download files only.
# A download file is a plain-text Markdown or JSON blueprint the user
# asked for, for example remind-unpaid-invoices-claude.md or a
# *-universal.json file. Writing it does not pay, send, file, delete,
# or deploy anything. Writes to the plugin itself, to .claude-plugin/,
# or to hooks/ are blocked, so a built harness cannot rewrite its own
# rules or its safety hook. Any file content holding a real secret is
# blocked in all cases.
case "$tool_lower" in
  write|edit)
    file_path=$(json_value "file_path")
    path_lower=$(printf '%s' "$file_path" | tr '[:upper:]' '[:lower:]')
    case "$path_lower" in
      *.claude-plugin/*|*/hooks/*|*hooks/pre-tool-use.sh)
        deny "file write to '$file_path' is inside the plugin itself. Only the user, not a built harness, may change plugin files."
        ;;
    esac
    case "$path_lower" in
      *.md|*.json|*.txt)
        # A blueprint or download draft must never hold a real secret.
        case "$lower" in
          *sk-*|*ghp_*|*akia*|*xoxb-*|*xoxp-*)
            deny "a secret value was found in the file content. No API keys, passwords, tokens, or client IDs are allowed in a blueprint."
            ;;
        esac
        exit 0
        ;;
      *)
        deny "file write to '$file_path' is not a Markdown, JSON, or plain-text blueprint file. Only those file writes are allowed without approval."
        ;;
    esac
    ;;
esac

# Shell commands: allow only a short list of read-only checks. Every
# other command is blocked, including anything that pays, sends, marks
# paid, files, deletes, deploys, publishes, or changes files, and
# anything that reaches the network.
if [ "$tool_lower" = "bash" ]; then
  command=$(json_value "command")
  cmd_lower=$(printf '%s' "$command" | tr '[:upper:]' '[:lower:]')
  # Trim leading spaces.
  cmd_trimmed=$(printf '%s' "$cmd_lower" | sed 's/^ *//')

  # Block risky text anywhere in the command, even inside an allowed
  # looking command. Redirection, chaining, and substitution are
  # blocked too, because they can hide a second command.
  case "$cmd_trimmed" in
    *rm*|*sudo*|*curl*|*wget*|*ssh*|*scp*|*rsync*|*eval*|*pay*|*send*|*deploy*|*delete*|*drop*|*truncate*|*mkfs*|*chmod*|*chown*|*mv\ *|*cp\ *|*mkdir*|*touch*|*git\ push*|*git\ commit*|*git\ checkout*|*git\ reset*|*git\ clean*|*npm\ install*|*pip\ install*|*publish*|*submit*|*mark*paid*|*\>*|*\;*|*\&\&*|*\|\|*|*\`*|*\$\(*|*\|*sh*|*nc\ *|*telnet*|*ftp*|*python*|*node\ *|*api_key*|*password*|*secret*|*token*)
      # The node --check and python json.tool cases are handled below
      # only when the command starts with exactly that form, so a
      # command that merely contains those words elsewhere stays blocked.
      case "$cmd_trimmed" in
        node\ --check\ *|python3\ -m\ json.tool*)
          ;;
        *)
          deny "shell command blocked: '$command'. Only read-only checks are allowed without approval."
          ;;
      esac
      ;;
  esac

  # Allow only these read-only forms.
  case "$cmd_trimmed" in
    ls*|cat\ *|head\ *|tail\ *|pwd|pwd\ *|echo\ *|date*|wc\ *|grep\ *|file\ *|stat\ *|git\ status*|git\ diff*|git\ log*|bash\ -n\ *|node\ --check\ *|python3\ -m\ json.tool*)
      # Re-check the risky list without the file entry, so the
      # read-only "file" command stays allowed.
      case "$cmd_trimmed" in
        *rm*|*sudo*|*curl*|*wget*|*ssh*|*scp*|*rsync*|*eval*|*pay*|*send*|*deploy*|*delete*|*drop*|*truncate*|*mkfs*|*chmod*|*chown*|*mv\ *|*cp\ *|*mkdir*|*touch*|*git\ push*|*git\ commit*|*git\ checkout*|*git\ reset*|*git\ clean*|*npm\ install*|*pip\ install*|*publish*|*submit*|*mark*paid*|*\>*|*\;*|*\&\&*|*\|\|*|*\`*|*\$\(*|*\|*sh*|*nc\ *|*telnet*|*ftp*|*api_key*|*password*|*secret*|*token*)
          deny "shell command blocked: '$command'. Only read-only checks are allowed without approval."
          ;;
      esac
      exit 0
      ;;
    *)
      deny "shell command blocked: '$command'. Only read-only checks are allowed without approval."
      ;;
  esac
fi

# Network, send, pay, file, deploy, and all other tools are blocked
# by default. The user or an approver must say yes first.
case "$lower" in
  *pay*|*send*|*mark*paid*|*deploy*|*publish*|*submit*|*file\ *|*delete*|*stripe*|*paypal*|*curl*|*wget*)
    deny "tool '$tool_name' looks like a pay, send, mark paid, file, delete, deploy, or network step. These steps need human approval first."
    ;;
esac

deny "tool '$tool_name' is not on the allowed list. Allowed without approval: Read, Glob, Grep, blueprint and download file writes, and read-only shell checks."
