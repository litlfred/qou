# Does production's residual follow the Wigner quartet count? (preregistration)

Date 2026-12-18. Thread "Derive the missing strong binding" (bean qou-h1e0). Carl tapped "Derive the quartet term" at 14:55Z.
Committed before any statistic below is computed. It is a shape test only: no coefficient is fitted and nothing is wired.

## Literature and corpus
- Wigner (1937): SU(4) supermultiplets; a filled spin–isospin quartet (p↑ p↓ n↑ n↓) is the α-like unit.
- Myers–Swiatecki (1966): the Wigner energy ∝ |N − Z|.
- Hafstad–Teller (1938): α-cluster counting.
- Corpus `wigner_cusp_shape_test` (2026-12-11): the cusp ratio of the double difference is closest to T(T+1) and does not support T(T+4).
- Corpus `strong_volume_inter_quartet` (2026-12-05) and `quartet_junction_weight`: these concern the bulk volume under the old cap, not the N = Z shape.
- The residual diagnostic in `docs/audits/2026-12-18-two-ended-projector-share.md` motivates this test.

## Quantities (exact integers per nucleus; residual from `binding_error_budget/rows_cache.json`)
- R = B_AME − B_production, in MeV, with production using R-b at s = ½ and the cached components.
- n_q = min(⌊Z/2⌋, ⌊N/2⌋): the number of complete spin–isospin quartets. Then 4 n_q ≤ A − |N − Z|, with equality when Z and N are both even.

## Statistic
- Within each A band (2–20, 21–40, 41–60, 61–100, 101–150, 151–300), split the nuclei into the asymmetry bins I = (N − Z)/A < 0.05, 0.05–0.15 and ≥ 0.15.
- Take the median of R/A and the median of R/n_q in each bin.
- For each band with at least two bins of n ≥ 5, compute the spread across bins, S_x = max/min − 1 of the medians, for x ∈ {R/A, R/n_q}.

## Predictions (before the run)
1. S(R/n_q) < S(R/A) in at least 4 of the bands that have at least two bins. If so, the I-dependence is carried by the quartet count.
2. R/n_q still falls with A at fixed I: its median is lower in the band 151–300 than in 21–40. If so, the quartet weight is not constant in A, and a constant per-quartet weight alone cannot close the gap.

## Interpretation
- If 1 holds, a quartet-count term is the right shape for the I-dependence, and its weight has to be derived. This test does not derive it.
- If 1 fails, the quartet count is not the carrier, and the I-dependence is a symmetry-energy question (qou-o16c).
