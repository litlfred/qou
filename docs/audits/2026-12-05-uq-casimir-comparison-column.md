# q-deformed Casimir comparison column (issue #12176); scale-free, unwired

Two parts. Part 1 (full-exponent deformation) is a size check with a wrong shape-to-(S,T) assignment and its exponential-in-A result applies ONLY to that deformation. Part 2 (content-only) is the usable column and is below.

Preregistration: computations/probes/uq_casimir_comparison/PREREGISTRATION.md (pushed before the run). Probe: uq_comparison.py (mpmath, 40 digits). Cites PR 12080 (Casimir = content), 12085 (two-coupling class, mu/kappa = -0.786), 12087 (scale g premise), 12207 (ribbon exponent, conditional, class-only). Nothing wired, no Conditional row, no absolute MeV.

## Result
Delta(A) = [E(T=1) - E(T=0)]/kappa, classical against deformed 4C_q = 4[e]_q - n^2, q = q0:

| A | Delta classical | Delta deformed | ratio |
|---|---|---|---|
| 8 | 38.29 | 140.8 | 3.68 |
| 12 | 38.29 | 1074 | 28.1 |
| 16 | 38.29 | 1.98e4 | 518 |
| 20 | 38.29 | 8.48e5 | 2.2e4 |
| 24 | 38.29 | 8.36e7 | 2.2e6 |

By the preregistered rule the column is INFORMATIVE (monotone, far from 1), but the reading is a failure of the deformation, not a physical effect: the exponent e(lambda) = 2 content + 4n is of order 50 to 100, so [e]_q at q0 = 1.11 grows like q^e, exponentially in A. A q-number of the full Casimir exponent cannot serve as an energy. Scope (a): this particular deformation (the q-number of the whole exponent) does not give a usable energy; it does not exclude a deformation of the content terms only, or a logarithm of the twist scalar (which returns the classical form exactly, since ln q^e = e ln q).

## Deviations and caveats, stated plainly
- The preregistration named rows (a + T/2, a + T/2, a - T/2, a - T/2); these are not integers for T = 1 at A divisible by 4, and the script that ran used rows (a + T, a, a, a - T) with a = A/4. That is a change from the frozen shape rule, made while writing the script, not after looking at a result, but it is a deviation. I did not verify that these rows carry the isospin T the energy formula assumes (the Wigner shape-to-(S, T) assignment); the classical Delta is independent of A (38.29), which suggests the assignment is not capturing shell dependence either. Treat the whole table as a structure check of the deformation's size, not as a splitting.
- mu/kappa = -0.786 was taken from the coordinator's relay of PR 12085, not re-read from that audit.
- Coulomb column: not applicable.

## Next
If wanted: preregister a content-only deformation (4C_q = 8 [c]-type sum with q-numbers of individual box contents, as in the earlier Jucys-Murphy class) and fix the shape-to-(S, T) assignment first from PR 12080.


## Part 2: content-only deformation (preregistered in PREREGISTRATION_content_only.md, before the run)
Shape-to-(S,T) fixed from PR 12080 (symmetric rows (a+u, a+v, a-v, a-u), S = u - v, T = u + v); mu/kappa = -0.786 re-read from the PR 12085 audit (line 21: -(w1 - w0)/wbar, scale free). The part-1 run had set ss = 0 for rows that carry S = 1; that error is corrected here. Deformation: each box content replaced by its odd q-number at q0, 4C_q = 8 sum [c]_q + 16 n - n^2 (exact classical limit).

| A | D(0,2) classical | deformed | ratio | D(1,1) classical | deformed | ratio |
|---|---|---|---|---|---|---|
| 8 | 66.864 | 67.038 | 1.0026 | 32.0 | 32.174 | 1.0054 |
| 12 | 66.864 | 67.301 | 1.0065 | 32.0 | 32.350 | 1.0109 |
| 16 | 66.864 | 68.091 | 1.0184 | 32.0 | 32.877 | 1.0274 |
| 20 | 66.864 | 69.418 | 1.0382 | 32.0 | 33.764 | 1.0551 |
| 24 | 66.864 | 71.295 | 1.0663 | 32.0 | 35.018 | 1.0943 |

Preregistered rule: INFORMATIVE (|r - 1| exceeds 0.05 at A = 20 for (1,1) and at A = 24 for both; r varies by under a factor 3; no sign flip). Reading: with content-only deformation the splitting between supermultiplets grows slowly with A relative to the classical one, by up to 6.6 to 9.4 percent at A = 24, in the same direction and range as the earlier T1 ratio (1.0036 to 1.38 is a different quantity, so no identity is claimed). The classical splittings are independent of A (66.864, 32.0), so the q-deformation is the only A-dependence in this column; it does not model shell structure. Units are kappa, which is not derived (PR 12087), so only the ratios mean anything. This column rests on the class UqSU4CasimirOfYoungShape (Jucys-Murphy eigenvalue form), which is not an instance; it is a comparison, not a Conditional row, and no binding number changes. Coulomb column: not applicable.
