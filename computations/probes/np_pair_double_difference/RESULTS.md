# Results: the T = 0 pn pair term in odd-odd N = Z nuclei

Preregistration `PREREGISTRATION.md` (commit 3463b0224e), written before any number here. Run `probe.py`
(`probe.out.json`); post-hoc decomposition `decompose.py` (`decompose.out.json`, not preregistered).
Corpus singlet reading P0 = −U₁ ln μ₋ = 6.2878 MeV (μ₋ = 0.247298, U₁ = 4.50041 MeV), matching PR 16029.

## Predictions

| prediction | outcome |
|---|---|
| T1 D_AME positive, falls by more than half from A = 10 to 58 | holds: 6.77 → 2.18 MeV |
| T2 production carries less than half of D_AME | **fails**: production's D swings from −15.8 to +24.1 MeV |
| T3 the odd-odd label makes the ladder arm worse at every Z | **fails**: production's swings decide which arm is nearer |
| T4 a constant P0 matches the gap at no more than 3 of 13 | holds: 0 of 13 |
| T5 the gap times A is flatter than the gap | **fails**: both are dominated by production's swings (CV 3.35 vs 3.11) |

## D(Z), MeV

| Z | A | AME | production | + ladder | + ladder, no label | gap AME − production |
|---|---|---|---|---|---|---|
| 3 | 6 | 6.40 | — (no ⁴He row) | — | — | — |
| 5 | 10 | 6.77 | 11.30 | 9.74 | 14.41 | −4.52 |
| 7 | 14 | 5.61 | −3.55 | −4.83 | −1.49 | 9.15 |
| 9 | 18 | 5.01 | 4.00 | 2.93 | 5.52 | 1.01 |
| 11 | 22 | 4.31 | 22.17 | 21.26 | 23.38 | −17.87 |
| 13 | 26 | 4.04 | 0.22 | −0.57 | 1.22 | 3.82 |
| 15 | 30 | 2.85 | 4.56 | 3.87 | 5.42 | −1.72 |
| 17 | 34 | 2.87 | 3.66 | 3.04 | 4.41 | −0.80 |
| 19 | 38 | 3.28 | 24.05 | 23.49 | 24.71 | −20.77 |
| 21 | 42 | 3.19 | 3.35 | 2.84 | 3.95 | −0.16 |
| 23 | 46 | 3.73 | 23.33 | 22.86 | 23.88 | −19.61 |
| 25 | 50 | 2.50 | −15.80 | −16.24 | −15.31 | 18.30 |
| 27 | 54 | 2.74 | −0.28 | −0.69 | 0.17 | 3.02 |
| 29 | 58 | 2.18 | 20.84 | 20.46 | 21.27 | −18.66 |

## Where production's swings come from (post hoc)
Production's D splits as: contacts about ±1.1 to 2.3 MeV (the pn-versus-like edge weight), Coulomb under 0.06 (except
−1.0 at Z = 9), shell under 0.9, and **face, tetrahedron and hinge cells** from −15.9 to +21.3 MeV. The cells give the
whole swing. This is the cell cusp at N = Z of `2026-12-06-mixed-cell-counting-heavy-asymmetry.md`: which sites are protons
changes with A on the fixed shell ordering, and the count of mixed cells jumps between neighbouring nuclei.

## Reading
1. **Measured D falls with A** (6.4 to 2.2 MeV over A = 6 to 58), as the literature's Wigner energy and T = 0 pairing do.
   Post hoc: P0 = 6.29 MeV lies within 1 MeV of D_AME only at A = 6, 10 and 14. A constant pair bonus describes the light
   end and not the A-dependence.
2. **Production has no stable pn pair term.** Its double difference is set by the cell cusp, whose sign changes between
   neighbouring odd-odd nuclei. So the gap to AME is mostly production's own noise. The preregistered gap test (T4, 0 of 13)
   is therefore weak evidence about P0 itself, though P0 still fails it.
3. **The odd-odd label** changes D by −d/2·ε_F (−1.6 MeV at A = 10, −0.4 at A = 58). That is small next to the cell
   swings. T3 cannot be scored meaningfully on this base.
4. What a T = 0 term would need is a size falling with A and a base whose cells do not jump. Neither is derived here.

Scope (a). Lean: `QOU/Nuclear/NpPairDoubleDifference.lean` proves that the like-pair count and any affine function of A
cancel from D, so D isolates a per-odd-odd-nucleus term.
