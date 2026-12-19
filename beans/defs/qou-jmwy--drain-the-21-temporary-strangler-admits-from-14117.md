---
# qou-jmwy
$schema: bean/1.0.0
title: "Drain the 21 temporary strangler admits from #14117"
status: completed
type: task
priority: high
tags:
    - strangler
    - pre-transcription
    - matrix-use
created_at: 2026-12-18T23:59:00Z
updated_at: 2026-12-19T01:40:00Z
parent: qou-pt00
---

PR #14117 (branch `claude/project-thread-8121fm`, issue #14116) carries 21 strangler crossings by admission: 17 `pre-transcription` and 4 `matrix-use`. The owner tapped *"Yes, admit and merge 14117"* (card `cmsg_01CLiYvjTLE97k3bqmy2GDQMAeb6J9DJnxhyzwWVWo21g6`) and then wrote, verbatim (2026-12-18 23:44:09Z, edited 23:44:19Z, message `cmsg_01CLiYvjTLE97k3bqmy2GDQM3JuKi8hdK1JFzHx51TpRfH`): *"Only temporary admittance. Do fix them"*. Ruling row 2026-12-18 in `docs/coordination/owner-rulings.md`.

So the admission is temporary: each crossing below must be drained after #14117 lands, and the baselines lowered as each drops. The admit is not a precedent for absorbing growth.

Measured with `python3 scripts/strangler-ratchet-diff.py` on the merged head of #14117 (merge base b325769a63): exactly these 21 crossings. Paths are under `folio/quantum-observable-universe/lean/`.

## pre-transcription (17; all `post-transcription`, i.e. T3/T4 material outside a post-transcription module)

- [x] QOU/BringsSurface/BringQuadric.lean (0 -> 4) — drained
- [x] QOU/Core/TLBraidingQuadratic.lean (0 -> 3) — drained
- [x] QOU/Core/VacuumLoopExtension.lean (0 -> 3) — drained
- [x] QOU/MathlibExt/Antipode.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)
- [x] QOU/MathlibExt/Comodule.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)
- [x] QOU/MathlibExt/ConvolutionDual.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)
- [x] QOU/MathlibExt/EndComodule.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)
- [x] QOU/VariationalBicomplex/CentralCharge.lean (0 -> 3) — drained
- [x] QOU/VariationalBicomplex/CoactionBicommutant.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)
- [x] QOU/VariationalBicomplex/EndComoduleAction.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)
- [x] QOU/VariationalBicomplex/HelmholtzDegreeTwo.lean (0 -> 4) — drained
- [x] QOU/VariationalBicomplex/HelmholtzFromComplement.lean (0 -> 3) — drained
- [x] QOU/VariationalBicomplex/HelmholtzSkewDerivations.lean (0 -> 3) — drained
- [x] QOU/VariationalBicomplex/NormalisedInvariantTrace.lean (0 -> 4) — drained
- [x] QOU/VariationalBicomplex/ObservabilityDualityH1.lean (0 -> 3) — drained
- [x] QOU/VariationalBicomplex/PointDerivationLeibniz.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)
- [x] QOU/VariationalBicomplex/WeylAveraging.lean (0 -> 3) — permanent T3 (owner card 2026-12-19, PR #15717)

PR body line: `Strangler-admit: pre-transcription 17 — new T3/T4 linear-algebra modules (Module/TensorProduct/Matrix)`.

## matrix-use (4 crossings in 3 files)

- [x] QOU/BringsSurface/BringQuadric.lean, `type` (0 -> 2) — 4×4 Gram determinant — drained
- [x] QOU/VariationalBicomplex/HelmholtzDegreeTwo.lean, `literal` (0 -> 3) — sl₂ entries — drained
- [x] QOU/VariationalBicomplex/HelmholtzDegreeTwo.lean, `type` (0 -> 14) — drained
- [x] QOU/VariationalBicomplex/NormalisedInvariantTrace.lean, `type` (0 -> 7) — trace on n×n matrices — drained

PR body line: `Strangler-admit: matrix-use 4 — coordinate statements in BringQuadric (4×4 Gram det), HelmholtzDegreeTwo (sl₂ entries), NormalisedInvariantTrace (trace on n×n matrices), matrix-to-end cases 3/4`.

## How to drain (skill `strangler-guard`)

- pre-transcription: uplift each module to `[Preadditive D] [Linear R D]` / `[CommRing R]` (T2) where the statement allows, or keep `ModuleCat` (T3) and `Matrix` / `[Field]` (T4) in post-transcription modules; then `python3 scripts/pre-transcription-audit.py --shrink`.
- matrix-use: restate the structural statements over a `Monoid` / `Module.End` over a commutative ring and keep entry literals in a thin concrete file (skill `matrix-to-end`); then `python3 scripts/matrix-use-ratchet.py --shrink`.
- Rank shards with `scripts/strangler-rank.py <ratchet>`. Never weaken a statement, add `sorry`/`axiom`/`True`/`native_decide`, or hand-edit a baseline.
- Any change to a content block's statement (TLBraidingQuadratic, VacuumLoopExtension back `prop:tl-braiding-quadratic` and `prop:vacuum-loop-extension`) is a math PR: offer it on a card first.

## Done when

`python3 scripts/strangler-ratchet-diff.py` against a merge base before #14117 no longer lists any of the 21, and the pre-transcription and matrix-use baselines carry none of these entries.

## Closed 2026-12-19

All 21 crossings are resolved. 13 were drained (9 `pre-transcription`, 4 `matrix-use`) in PRs #15692, #15699 and #15708. The last 8 `pre-transcription` files (the MathlibExt `Antipode`, `Comodule`, `ConvolutionDual` and `EndComodule`, and the VariationalBicomplex `CoactionBicommutant`, `PointDerivationLeibniz`, `EndComoduleAction` and `WeylAveraging`) stay at T3 permanently. The owner chose *"Permanent T3 for these 8"* on card `cmsg_01CLiYvjTLE97k3bqmy2GDQMB2rX4Ztq4GR8fqxMezSPdu` (2026-12-19 01:10Z): coactions into `A ⊗ M` have no tensor-free form over arbitrary modules, and `WeylAveraging` would otherwise need choice. PR #15717 (branch `claude/permanent-t3-14117-2026-12-19`) adds these 8 to `docs/audits/pre-transcription-baseline.json` at `stage: 3` and records the ruling in `docs/coordination/owner-rulings.md` (row 2026-12-19). That overrides the "carry none of these entries" clause in *Done when* for these 8 files.
