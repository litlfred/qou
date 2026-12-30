---
# qou-ox30
$schema: bean/1.0.0
title: "Bundle telescoped product tr_atomWord_telescope into prop:operator-valued-combiner-convergence lean.ref"
status: completed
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
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-4 cold `proof-narrative-lean-equiv` screen, `origin/main @ 6e5cfaac6633`)

- **Content block:** `folio/quantum-observable-universe/mass-habiro-plancherel/operator-valued-combiner-convergence.{ts,md}` (`prop:operator-valued-combiner-convergence`).
- **Paper statement (`.md:7,13`):** States two equations in the Proposition — (1) the single-step colimit recursion $\mathrm{cv}(A+1) = w(A)\,\mathrm{cv}(A)$ for $A \ge 2$, and (2) the telescoped product formula $\mathrm{cv}(A) = \mathrm{cv}(2)\prod_{k=2}^{A-1} w(k)$.
- **Current `lean.ref` (`.ts`):** `qou:QOU.Mass.CombinerRecursion.tr_atomWord_succ_colimit` (`folio/quantum-observable-universe/lean/QOU/MassTheory/CombinerRecursion.lean:96-103`), which proves only the single-step recursion (1) on the colimit, omitting the telescoped product (2) (`tr_atomWord_telescope` is proved in the `Atom` section at lines 72-82 of `CombinerRecursion.lean`, not lifted/bundled on the colimit).

## Done when
- [x] `CombinerRecursion.lean` lifts `tr_atomWord_telescope` to the colimit and bundles both the single-step recursion and telescoped product into a single sorry-free theorem referenced by `operator-valued-combiner-convergence.ts` (`0` prose edits unless owner-approved).
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `prop:operator-valued-combiner-convergence`.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21715` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21715`](https://github.com/litlfred/qou/pull/21715)** (`Closes #21714`, branch `claude/bundle-wave4-omitted-conjuncts-2026-12-30` @ `a3c1d6d4db36b313a2eb09fffe60e759b0594d78` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21715` (`e9d18e77b58`, `d2d0bb8d87e`, owner card `A1` `2026-12-30 ~11:28Z`): lifted and bundled `tr_atomWord_telescope` with the single-step colimit recursion in `QOU/MassTheory/CombinerRecursion.lean`, wired `prop:operator-valued-combiner-convergence`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
