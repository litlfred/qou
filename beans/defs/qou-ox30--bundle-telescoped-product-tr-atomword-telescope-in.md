---
# qou-ox30
$schema: bean/1.0.0
title: "Bundle telescoped product tr_atomWord_telescope into prop:operator-valued-combiner-convergence lean.ref"
status: todo
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - mass-habiro-plancherel
targets:
  - "prop:operator-valued-combiner-convergence"
created_at: 2026-12-30T02:05:00Z
updated_at: 2026-12-30T02:05:00Z
---

## Defect & Evidence (surfaced during S6 Wave-4 cold `proof-narrative-lean-equiv` screen, `origin/main @ 6e5cfaac6633`)

- **Content block:** `folio/quantum-observable-universe/mass-habiro-plancherel/operator-valued-combiner-convergence.{ts,md}` (`prop:operator-valued-combiner-convergence`).
- **Paper statement (`.md:7,13`):** States two equations in the Proposition — (1) the single-step colimit recursion $\mathrm{cv}(A+1) = w(A)\,\mathrm{cv}(A)$ for $A \ge 2$, and (2) the telescoped product formula $\mathrm{cv}(A) = \mathrm{cv}(2)\prod_{k=2}^{A-1} w(k)$.
- **Current `lean.ref` (`.ts`):** `qou:QOU.Mass.CombinerRecursion.tr_atomWord_succ_colimit` (`folio/quantum-observable-universe/lean/QOU/MassTheory/CombinerRecursion.lean:96-103`), which proves only the single-step recursion (1) on the colimit, omitting the telescoped product (2) (`tr_atomWord_telescope` is proved in the `Atom` section at lines 72-82 of `CombinerRecursion.lean`, not lifted/bundled on the colimit).

## Done when
- [ ] `CombinerRecursion.lean` lifts `tr_atomWord_telescope` to the colimit and bundles both the single-step recursion and telescoped product into a single sorry-free theorem referenced by `operator-valued-combiner-convergence.ts` (`0` prose edits unless owner-approved).
- [ ] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `prop:operator-valued-combiner-convergence`.
