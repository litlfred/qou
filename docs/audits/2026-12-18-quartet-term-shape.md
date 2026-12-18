# Wigner quartet term: shape tests of production's shortfall (2026-12-18)

Bean qou-h1e0. Carl tapped "Derive the quartet term" at 14:55Z and "Surface-quartet count" at 15:00Z. Probes are in
`computations/probes/quartet_count_shape/`. Both tests were preregistered (2edc97f3fe and 891779479a) before any
statistic was computed. They are shape tests only: no coefficient is fitted and nothing is wired.

## Literature first
- Wigner (1937): SU(4) supermultiplets.
- Hafstad–Teller (1938): α-cluster counting.
- Myers–Swiatecki (1966): the Wigner energy ∝ |N − Z|.
- Corpus:
  - `wigner_cusp_shape_test` (2026-12-11): T(T+1) is the closest cusp shape, and T(T+4) is not supported.
  - `strong_volume_inter_quartet` and `quartet_junction_weight` (2026-12-05): bulk volume under the old cap.
  - The diagnostic in `2026-12-18-two-ended-projector-share.md`: the residual peaks at N ≈ Z.

## Results
1. **Quartet count n_q = min(⌊Z/2⌋, ⌊N/2⌋).** Above A = 20, R/n_q varies less across asymmetry than R/A in 4 of 5
   bands. R/n_q falls with A: 4.3–4.9 MeV at A 21–60, 2.1–2.6 at A 101–150, and 1.2–1.5 above 150. Both predictions hit.
2. **Surface quartets** (2p2n cells with a vertex of degree < 12). Measured per surface quartet, the spread across
   bands drops from 2.51 to 1.45 (hit). The predicted bound of ≤ 0.5 misses, because the surface fraction only falls
   from 0.97 to 0.67.

## Reading
The asymmetry dependence of production's shortfall is carried by the quartet count. The weight per quartet still falls
with A, and the surface explains about a third of that fall (in log terms). The rest is open. The next preregistered
step checks whether it tracks the Coulomb or shell terms.

## Follow-ups (2026-12-18, Carl: "derive")
3. **Coulomb/shell check** (RESULTS-coulomb-shell.md): the shell term does not track the residual. Coulomb is flagged, but its
   sign alternates between bands.
4. **Coulomb endpoints** (RESULTS-coulomb-radius.md): the per-quartet fall with A sits inside the bracket q₀² to c_fcc.
5. **Corpus laws H and L2** (RESULTS-law-h.md): both flatten the per-quartet residual above A = 40 (spread 0.13 and 0.12,
   against 2.51 for production).
6. **Quartet weight W4** (RESULTS-quartet-weight.md, not blind, disclosed): complete quartets' 6 bonds take the K₄ port share 1
   instead of ½, which gives w₄ = 6.352 MeV with no fitted number. With law H the mean error is 2.58 %; with L2 it is 2.09 %;
   production is at 6.11 %. Above A = 40 every band is within ±2 % signed. Open items: a derivation of W4, the owner's
   choice of Coulomb law, and A ≤ 40.
