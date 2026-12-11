---
name: dashboard-low
roles: [reader, collaborator, owner]
user_invocable: true
description: >-
  Mass-binding dashboard for the LOW isotopes (²H–⁷Li). Prints binding B, error (B_AME/B), and mass M for the forms the producer actually reports (B_can⁰ / B_sym / B_tetra / B_qCLT_fac / E_C) against AME2020, from the one canonical Jones–Markov trace at α = E₀. No args.
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# /dashboard-low

This skill is the declaration behind the hand-written command
[`.claude/commands/dashboard-low.md`](../../.claude/commands/dashboard-low.md). The procedure lives in that
command and nowhere else. Run `/dashboard-low` and follow the command file; this file does
not restate it.
