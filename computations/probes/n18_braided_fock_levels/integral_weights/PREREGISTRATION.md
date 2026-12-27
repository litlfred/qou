# Preregistration: the degree-3 deficit at integral weights (2026-12-27, written before the run)

Question. Is λ = −1 a member of a family of weights where Λ³_σ M(λ) = 0 at every depth for a structural
reason? If so, which family? If the family is "odd λ" or "negative λ", the reason would point to a proof.

Method. modp.py from computations/probes/n18_braided_fock_levels (another thread's code), q = 2,
t = 2^λ, prime p = 1000003. A mod-p deficit of 0 gives an exact 0 over ℚ. A positive deficit mod p is
rechecked with a second prime before it is reported. Depths n = 0..15. Weights λ ∈ {−1, −2, …, −8}
and λ ∈ {−1/2, −3/2} (t = 2^λ in F_p, using a square root of 2 mod p if one exists; otherwise these
are skipped). Positive integral λ < n is excluded, because M(λ) is reducible there and the
component construction does not apply.

Predictions:
- H1 (odd family): the deficit is 0 at every depth ≤ 15 for every odd λ ≤ −1.
- H2 (all negative integers): the deficit is 0 at every depth ≤ 15 for every integer λ ≤ −1.
- Exactly one of H1 and H2 is expected to hold, if either holds. I expect H1 holds and H2 fails,
  with confidence 0.4. That guess comes from Berenstein–Zwicknagl: Λ³_σ V_ℓ = 0 for every odd ℓ.
- Any failure is reported with its (λ, n), and nothing is tuned.

## Result of run 1 (recorded after the run)
The deficit is 0 at every depth ≤ 15 for every integer λ from −1 to −8. **H2 holds and H1 is not
singled out.** My guess was wrong: the even weights do not fail. The half-integer weights were skipped
because 2 has no square root mod p.

## Addendum before run 2 (written before the run)
H3: at q = 2 and depths n = 5 and n = 7, every positive real root t of the block determinant satisfies
t > 2^{-1}. Equivalently, every exceptional real weight satisfies λ > −1. If H3 holds, the conjecture
for every depth becomes "Λ³_σ M(λ) = 0 for every real λ ≤ −1", which contains the slot weight.
Method: det2.py ('t' mode) from the same probe folder, factorised by sympy, real roots of each
factor found by exact real-root isolation. Depth 7 may take too long; if it does not finish in 40
minutes it is reported as not run.

## Result of run 2 (recorded after the run)
The symbolic depth-7 determinant did not finish in 40 minutes, so it was not run. Depths 3 and 5
held: the positive real roots at q = 2 are 1.414, 1.587, 2.520 (n = 3) and 0.767, 1.414, 2.520, 2.828,
5.657, 6.350, 20.857 (n = 5), all above 1/2, so H3 holds there. A sign scan
(`sign_scan.py`) was added afterwards and is **not preregistered**. It evaluates the exact block
determinant at t = j/400, j = 1..200, which covers (0, 1/2]. It found no sign change and no zero at
n = 3, 5, 7. That rules out odd-multiplicity roots between grid points only up to the grid spacing.
