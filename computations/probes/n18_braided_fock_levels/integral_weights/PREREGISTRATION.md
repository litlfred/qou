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

## Addendum before run 3 (2026-12-28, written before the run)
Observation from existing results (not new data): at q = 2 the non-reducibility factors of det_n are
t⁴ + t² + 1 (n = 1), t² + 4t + 16 and t⁴ − 17t³ − 68t² − 272t + 256 (n = 5). Each is invariant, up to a
unit, under t ↦ q^{n−1}/t, i.e. λ ↦ n − 1 − λ. That reflection sends λ = n to λ = −1, and λ = ℓ ≥ n
(covered by Berenstein–Zwicknagl) to every integer ≤ −1.

H4 (reflection): for each depth n, the set of t ∈ F_p^× where the deficit is positive, excluding the
points where the component construction degenerates, is closed under t ↦ q^{n−1}/t.
Test: p ∈ {10007, 10009}, q = 2, depths n ∈ {5, 7, 9}. Scan every t ∈ F_p^×, record positive-deficit
points and degenerate points, then check closure. One counterexample (t with positive deficit, image
not degenerate and with deficit 0) refutes H4 at that depth. Expected: H4 holds, confidence 0.6.

## Result of run 3 (recorded after the run)
H4 as written **fails**. At every depth tested (5, 7, 9, 11, both primes), points with t² = q (λ = 1/2)
have a positive deficit but their images do not. That point is a reducibility point of M(λ) ⊗ M(λ)
(2λ ∈ ℤ≥0). The construction does not flag it, so the "excluding degenerate points" clause did not
catch it. Over F_p, reducibility points cannot be separated reliably from intrinsic roots, so the
mod-p test cannot judge the intrinsic factors.

Follow-up, not preregistered: an exact real-root scan (`real_root_pairs.py`, Fraction arithmetic,
sign changes on a log grid in t, bisection). All sign-change roots pair exactly under
t ↦ q^{n−1}/t:
- n = 5: λ = −0.3825, 1.3333, 2.6667, 4.3825.
- n = 7: λ = −0.5118, −0.2284, 2.6667, 3.3333, 6.2284, 6.5118.
The known factorisations at n = 1, 3, 5 are reflection-symmetric except for the even-multiplicity
factor (t² − q)(t² + q) at λ = 1/2, which has no partner.

Full mod-p classification (post hoc, `classify.py` → `classify.out.txt`): at p = 10007 and 10009,
n = 5, 7, 9, 11, every positive-deficit point outside the reducibility filter (16 points in all,
all at n = 9) has its reflected image in the set. No intrinsic point failed closure.
