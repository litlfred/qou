# Layer signature of the exact FCC Pauli ladder (preregistration; the "flat-length" test)

Date 2026-12-25. Bean qou-cojh (conj:layer-spacing-law). Recommended on Carl's earlier card ("Preregister the
flat-length test", 2026-12-18) and taken on the restart by the coordinator's pick. Committed before any number below is
computed. Nothing is wired; nothing is fitted or scanned.

## Why
RESULTS-ladder-kink.md showed the base residual is convex along isobars at about the ladder's size, but its post-hoc
control showed that any split of a convex curve passes. The exact layer ladder (Lean `LadderTransferLinear`,
`LayerSpacingExactLadder.within_layer_transfer_free`) predicts more: whether a step away from N = Z costs a level depends
on how full the open layer is, so it differs between neighbouring nuclei at the SAME |N − Z|. The smoothed ladder of
`conj:layer-spacing-law` (cost d·(N − Z)²/8) has no such dependence. This test looks only at that difference.

## Rule
- Base row QL-L2 (production + quartet loop term, law L2), residual r = B_pred − B_AME (MeV, + = overbinds), from
  `binding_error_budget/rows_cache.json` exactly as in `ladder_kink.py`.
- Steps: every pair (Z, N) → (Z − 1, N + 1) with both in the table and N ≥ Z (the step increases |N − Z| by 2).
  Δr = r(Z − 1, N + 1) − r(Z, N). ΔL = ladder level cost change (FCC taxicab layers, four cosets, same filling as
  `layer_quantum_ladder.py`), in level units.
- Strata: (⌊A/10⌋, N − Z, Z mod 2). Parity is in the stratum because production has no pairing term (bean qou-r6r0)
  and the label split ⌈·/2⌉, ⌊·/2⌋ ties ΔL to parity. Keep a stratum if it has at least one step with ΔL = 0 and one
  with ΔL ≥ 1.
- Per kept stratum: δ = mean Δr over ΔL ≥ 1 minus mean Δr over ΔL = 0; ρ = δ / (ħω(A)·(mean ΔL over ΔL ≥ 1 − 0))
  with ħω(A) the corpus shell-term value at the stratum's mean A.
- Permutation null: shuffle ΔL labels within each stratum, 2000 draws, numpy default_rng(20261225); p = share of
  draws with median δ ≥ the observed median δ.

## Predictions (before the run)
1. Median δ over kept strata > 0.
2. Permutation p < 0.05.
3. Median ρ in [0.5, 2].

## Interpretation (fixed now)
- 1–3 hold: the residual sees the layers themselves, at the ladder's size. The smoothed coefficient a(A) of
  conj:layer-spacing-law is then the wrong object; the conjecture should be restated on the exact layer ladder.
- 1, 2 hold, 3 fails: the layers are seen but the step is not ħω(A).
- 1 or 2 fails: no layer signature at matched |N − Z|; the kink result is convexity only, and the smoothed reading
  stands as far as this test can tell.
