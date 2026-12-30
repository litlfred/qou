---
# qou-fw9n
title: Bundle all 5 claims of lem:figure-eight-kashaev-riemann-squeeze into one Lean package theorem
status: todo
type: task
priority: normal
created_at: 2026-12-30T01:02:06Z
updated_at: 2026-12-30T01:02:06Z
parent: qou-5vkl
---

## Defect & Evidence (`origin/main @ 5927ad3d795`)

Cold 3-round-trip `proof-narrative-lean-equiv` review of `lem:figure-eight-kashaev-riemann-squeeze` (`folio/quantum-observable-universe/mass-archimedean-realisation/figure-eight-kashaev-riemann-squeeze.{md,ts}`, currently `NEW ... agreement:stale` in `scripts/result-completeness-ratchet.py --check`) found a Class B partial-`lean.ref` mismatch:

- `figure-eight-kashaev-riemann-squeeze.md:8-19` states **five** claims:
  1. `E(N) >= 0` for the explicit master error bound `E(N)`;
  2. `E(N) -> 0` as `N -> infty`;
  3. Uniform Riemann-sum deviation bound `|h sum_{j=1}^k log(2 sin(j h)) + (1/2) Cl_2(2 k h)| <= E(N)` for `N >= 4` and `1 <= k <= N - 1`;
  4. Clausen grid bound `-(1/2) Cl_2(2 k h) <= (1/2) Cl_2(pi / 3)` for `1 <= k <= N - 1`;
  5. Kashaev volume-conjecture squeeze limit `(2 pi / N) log <4_1>_N -> 2 Cl_2(pi / 3)` as `N -> infty`.
- `figure-eight-kashaev-riemann-squeeze.ts:15` points `lean.ref` at `qou:QOU.Knot.FigureEightVolume.abs_deviation_le_masterErr` (`folio/quantum-observable-universe/lean/QOU/Transcendental/BraidKnotOctonion/FigureEightVolumeSqueeze/AbsDeviationLeMasterErr.lean:18-24`), which proves **only claim (3)** ("step 3 of 7"), while `TendstoMasterErr` and the remaining squeeze steps live in sibling modules of `FigureEightVolumeSqueeze/`.

## Done when
1. Without narrowing `figure-eight-kashaev-riemann-squeeze.md`, add a bundled 5-conjunct package theorem in `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidKnotOctonion/FigureEightVolumeSqueeze/` assembling all five claims (`0 sorry`, `0` new `transcendental-per-theorem` debt).
2. Point `figure-eight-kashaev-riemann-squeeze.ts` `lean.ref` at the bundled package theorem, refresh `figure-eight-kashaev-riemann-squeeze.jsonld`, and record an independent cold `proof-narrative-lean-equiv` review.
