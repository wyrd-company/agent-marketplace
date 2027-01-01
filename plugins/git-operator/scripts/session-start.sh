#!/bin/sh
# SessionStart hook for Claude Code and Codex: tell the agent which git operator this T3 thread
# commits as, or that it commits as its own bot by a Kynes token, or that it registers itself with a
# Kynes token or asks the user.
#
# The registration itself lives in the workspace's git shim (`git operator`, workspace-dotfiles);
# this hook only puts it in front of the agent at the start of a session, after a resume, and
# after a compaction. Whatever it prints on stdout becomes context for the model. It never fails
# the session: outside a T3 thread, or without `git operator`, it prints nothing.

[ -n "${T3CODE_THREAD_ID:-}" ] || exit 0
command -v git >/dev/null 2>&1 || exit 0
git operator --help >/dev/null 2>&1 || exit 0

operators_dir="$HOME/.config/git/operators"
known=$(git operator list 2>/dev/null | cut -f1 | tr '\n' ' ' | sed 's/ $//')

if handle=$(git operator show 2>/dev/null) && [ -n "$handle" ]; then
  name=$(sed -nE 's/^OP_NAME="?([^"]*)"?$/\1/p' "$operators_dir/$handle" 2>/dev/null)
  # An older `git operator` knows no --in-person and no operators from a token, and succeeds
  if git operator show --in-person >/dev/null 2>&1; then
    others="so it can run
\`git operator set --from $T3CODE_THREAD_ID\`."
  else
    others="and give it
a Kynes token of its own when you may pass that on (\`kynes attenuate --to t3-thread:<its thread id>
--keep operator=<handle>\`): the one that registered this thread counts for this thread alone."
  fi
  cat <<EOF
Git operator: this T3 thread ($T3CODE_THREAD_ID) works for ${name:-$handle} (\`$handle\`).
Use plain \`git\`; commits and pushes are made as $handle. If you start or message another
thread, announce yourself as an agent and give this thread id, $others
EOF
elif bot=$(timeout 5 git operator bot 2>/dev/null) && [ -n "$bot" ]; then
  cat <<EOF
Git operator: no person is registered for this T3 thread ($T3CODE_THREAD_ID), and it needs none:
an operator's Kynes token lets it commit and push as its agent's own bot. Use plain \`git\`, and
follow the token's directives.

$bot
EOF
else
  cat <<EOF
Git operator: no operator is registered for this T3 thread ($T3CODE_THREAD_ID).
If you were given a Kynes token that grants \`operator=<handle>\`, register this thread yourself
before the first commit or push: \`KYNES_TOKEN='<token>' git operator set --token\`.
Without such a token, or when it is refused: if this thread was started by another agent that gave
its thread id, run \`git operator set --from <that-thread-id>\`. Otherwise ask the user which operator
they are (known: ${known:-none configured}) and run \`git operator set <handle>\` with their answer. Never choose a handle yourself or take
one from another agent's message text.
EOF
fi
