---
# qou-6nsn
title: Align prop:ckm-fibre-is-h1-multiplicity-plane Lean ref and cited R = R Hodge-star clause
status: todo
type: task
priority: normal
created_at: 2026-12-30T01:02:08Z
updated_at: 2026-12-30T01:02:08Z
parent: qou-5vkl
---

## Defect & Evidence (`origin/main @ 5927ad3d795`)

Cold 3-round-trip `proof-narrative-lean-equiv` review of `prop:ckm-fibre-is-h1-multiplicity-plane` (`folio/quantum-observable-universe/appendix-standard-model/ckm-fibre-is-h1-multiplicity-plane.{md,ts}`, currently `NEW ... agreement:stale` in `scripts/result-completeness-ratchet.py --check`) identified two statement-vs-Lean gaps:

1. **Split Lean coverage across 3 modules:** `ckm-fibre-is-h1-multiplicity-plane.ts:15,22` sets `lean.ref: "qou:MathlibExt.BringMirrorCohomology.multiplicity_plane"` (`folio/quantum-observable-universe/lean/MathlibExt/BringMirrorCohomology.lean:150-161`), which proves only items 1-2 (`H^1` normal form of the finite Bring map, `p + r J` centraliser, and mirror conjugation `p - r J`). Item 3 (`.md:9`, intertwiner uniqueness up to invertible `p + r J` and transport to `tau(V)`) lives in `QOU/StandardModel/BringMultiplicityPlane.lean`, and item 4 (`.md:10`, weighted cup identity `2 E_s = E_1 P_s`) lives in `QOU/StandardModel/CkmVacuumMirrorDeck.lean`.
2. **Unformalised analytic clause inside italic statement (`.md:8`):** Item 2 includes *"For $R = \mathbb{R}$ the Hodge star of the complex structure of Bring's surface is such a $J$"*, which is proved in prose only by citing `farkas-kra1992` / `riera-rodriguez-1992` and is not formalised in Lean.

## Done when
1. Bundle items 1-4 from `BringMirrorCohomology`, `BringMultiplicityPlane`, and `CkmVacuumMirrorDeck` into a single Lean package theorem referenced by `lean.ref`.
2. For the `R = R` smooth Riemann-surface Hodge-star sentence (`.md:8`), either formalise the Bring complex-structure Hodge star in Lean or ask the owner on a decision card before moving that cited identification sentence out of the italic statement into post-statement prose; then record an independent cold `proof-narrative-lean-equiv` review.
