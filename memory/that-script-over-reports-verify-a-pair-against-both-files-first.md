---
$schema: folio-memory/v1
id: that-script-over-reports-verify-a-pair-against-both-files-first
label: trap
summary: "that script over-reports; verify a pair against BOTH files first"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Same run, 2 of the 6 were **false positives**: it paired
`QOU.LiftingDescent.descent_cocycle_deviation` with
`LiftingDescent/ccg_crossed_module_structure.lean`, which declares only
`CrossedModuleContext` and `ccg_crossed_module_structure`, and
`QOU.BraidKnot.ConfinementPhaseStratification` with a `ConfinementLevel.lean`
that declares no such name.

Its own header explains why: it builds a fully-qualified name by concatenating
**every** `namespace` line in the file, wrong for a file that opens and closes
several in sequence — 6.1 % of sibling and 8.5 % of library files.

One `grep -cE '^(theorem|lemma|def|structure|class) <name>' <libfile>` settles
it. Skipping that nearly cost a retraction of a correct repair here, on the
strength of a tool a sibling agent wrote and I had not checked. **Another
agent's audit script is not a primary source.**

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
