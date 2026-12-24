---
name: dashboard-sweep
roles: [reader, collaborator, owner]
user_invocable: true
description: >-
  Mass-binding dashboard SWEEP across the mass range — a few low (²H,⁴He), low-mid (⁷Li,⁹Be,¹²C), mid (¹⁶O,²⁴Mg,⁴⁰Ca) and high (⁵⁶Fe) isotopes. Trace forms where the tr_M compute is feasible; the colour-weighted q-CLT + magic volume everywhere as the A→∞ extrapolation, so the method's breakdown past the light nuclei is visible. No args.
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# /dashboard-sweep

This skill is the declaration behind the hand-written command
[`.claude/commands/dashboard-sweep.md`](../../.claude/commands/dashboard-sweep.md). The procedure lives in that
command and nowhere else. Run `/dashboard-sweep` and follow the command file; this file does
not restate it.
