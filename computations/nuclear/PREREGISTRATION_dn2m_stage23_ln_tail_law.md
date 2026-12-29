# Preregistration: dn2m stage 23, the tail law of the window drift

Written 2026-12-26, before any stage-23 number was computed and before any test below was applied to the stage-22
tables. Follows stage 22 (outcome P). The coordinator asked for this (2026-12-26 11:04Z): derive where the remaining
drift comes from, and don't tune the smoothing. The ±10 window stays in production. Bean qou-11j1.

## Derivation (the claim)

Write ξ = e − λ. With G renormalised on the reference spectrum and BCS/LN solved on both sides of δP, consider the
levels far from the Fermi surface, where |ξ| ≫ Δ.

1. **The energy terms converge fast.** For each spectrum separately, E_corr gets Σ(|ξ| − E) + Δ²/G from the levels
   at large |ξ|. Using the gap equation, each level adds Δ⁴/(4|ξ|³) + O(Δ⁶/|ξ|⁵). Summed beyond a window of half-width
   mw (spacing d), that tail is O(1/mw²).
2. **The gap equations differ at order 1/mw.** G is fixed on the reference by 2/G = Σ_ref 1/E. The discrete Δ solves
   2/G = Σ_disc 1/E. So Δ_disc depends on the window through Σ_disc 1/E − Σ_ref 1/E. Over the far levels that
   difference is Σ_j (e_j^ref − e_j)/ξ_j² + O(·/ξ³). The quantile reference makes the offset δ_j = e_j^ref − e_j
   bounded: it is the shell oscillation of the levels about the smoothed counting function. In general it does not
   average to zero over a finite window, because shells are not symmetric about λ. Then the tail beyond mw is
   Σ_{|j|>mw} δ_j/(j d)², which is O(1/mw). So δP(mw) = δP∞ + c/mw + o(1/mw).
3. **Why the uniform ladder had no limit.** On the uniform ladder, δ_j grows linearly with j, because the density
   varies across the window. Then Σ δ_j/(j d)² grows like log mw, with no limit. That is stage 21: a constant
   increment per doubling.

So the remaining stage-22 drift is the 1/mw shell-oscillation tail of the gap equation. It is not a defect in the
smoothing. If that holds, the window-free δP∞ follows by two-point Richardson extrapolation in 1/mw. The exponent
comes from step 2; nothing is fitted.

## Arms

c1bP (Thomas set, stage-19 tables, LN at its fixed point, DN2M_LN_REF=quantile, stage-21 clipping), at mw = 56, 64,
80 and 128. The stage-22 tables give mw 40, 48 and 98. Production's spherical table has only 98 doublets, so its
largest window is stage 22's mw = 98. Production gets no new arm.

## Tests, on per-entry δP/Δ̄ over the table for M ≥ 48

- **T1, tail law.** Let s(a, b) = median |δP(b) − δP(a)| / (1/a − 1/b), over the successive pairs (40, 48),
  (48, 56), (56, 64), (64, 80), (80, 98), (98, 128). It passes if every s is within ±30 % of their median. The
  log-divergence alternative predicts s ∝ mw, which grows by a factor of 3 over this range.
- **T2, limit.** δP∞(a, b) = δP(b) + (δP(b) − δP(a))·a/(b − a). It passes if the median |δP∞(64, 98) − δP∞(98, 128)|
  is ≤ 0.01 Δ̄.

## Outcomes, fixed now

- (D) T1 and T2 pass. The drift is the derived 1/mw tail, and δP∞ is a window-free pairing correction. Adopting it
  changes numbers of record, so it goes to Carl on a card, with its score reported and not used in the choice.
- (T) T1 passes and T2 fails. The tail law holds, but the extrapolation is not yet stable at these windows. Record
  the limit; nothing is adopted.
- (X) T1 fails. The 1/mw derivation does not describe the drift. Record it, and move to the next open item.
