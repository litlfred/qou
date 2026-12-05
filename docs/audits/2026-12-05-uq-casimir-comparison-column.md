# q-deformed Casimir comparison column (issue #12176); scale-free, unwired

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
