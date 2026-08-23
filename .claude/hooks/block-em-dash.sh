#!/bin/sh
# PreToolUse hook, worked example: block a Write/Edit whose new content contains
# an em dash (Unicode code point U+2014).
#
# This is a REPLACEABLE EXAMPLE, not a mandate. It exists to show the pattern of
# "mechanism over memory" (governance/principles.md): wiring one house writing
# rule into a hook so it holds automatically, instead of leaving it as prose the
# agent has to remember every session. It is not a claim that every almanac must
# forbid em dashes. Delete this file and its entry in .claude/settings.json, or
# rewrite the check below, to enforce a house rule of your own instead.
#
# The character it checks for is built from its Unicode code point rather than
# typed literally, so this file can be edited (including by the hook itself)
# without tripping the very rule it enforces.

input=$(cat)

# Without jq there is nothing to parse the tool-call JSON with, so the check cannot run.
# Warn loudly and let the write through, rather than silently disabling the house rule.
if ! command -v jq >/dev/null 2>&1; then
  printf 'block-em-dash.sh: jq not found, em-dash check disabled\n' >&2
  exit 0
fi

# U+2014 as UTF-8 bytes, not a literal character in this file.
emdash=$(printf '\342\200\224')

# Pull every field a Write/Edit/MultiEdit call could carry new content in.
text=$(printf '%s' "$input" | jq -r '
  [ .tool_input.content,
    .tool_input.new_string,
    ( .tool_input.edits[]?.new_string )
  ] | map(select(. != null)) | .[]
' 2>/dev/null)

# No parseable content: nothing to check, let the write through.
if [ -z "$text" ]; then
  exit 0
fi

if printf '%s' "$text" | LC_ALL=C grep -qF -- "$emdash"; then
  printf 'Blocked: em dash (U+2014) found in content. Rewrite with a comma, colon, hyphen, or parentheses, then retry.\n' >&2
  exit 2
fi

exit 0
