---
name: prepare-merge
roles: [collaborator, owner]
user_invocable: true
description: >-
  Full pre-merge workflow — rebase onto upstream, integrate new content, one-voice review, 100% Lean, then request a Copilot review
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# /prepare-merge

This skill is the declaration behind the hand-written command
[`.claude/commands/prepare-merge.md`](../../.claude/commands/prepare-merge.md). The procedure lives in that
command and nowhere else. Run `/prepare-merge` and follow the command file; this file does
not restate it.

Its executable shape is the BPMN model
[`processes/tools/prepare-merge.bpmn`](../../processes/tools/prepare-merge.bpmn): one activity per
numbered section of the command, each bound to the skill that runs it.
`python3 scripts/check-prepare-merge-bpmn.py` fails when the command's sections and the model's
activities stop matching; change both in the same PR.
