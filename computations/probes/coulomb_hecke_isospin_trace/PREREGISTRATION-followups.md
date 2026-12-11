# Preregistration, follow-ups: heavy-A reach of the Hecke correction, and the A-scaling of S(A)

**Date:** 2026-12-07 · Owner, 18:38Z: *"And do the follow-ups"* (after the card *"Open draft PR, no wiring"*, PR #13057).
Committed before any follow-up code. Scope (a); nothing is wired.

## F1. Is the Hecke polarisation an end effect of the strand order?

The exact idempotent is out of reach past A = 13 (`dim V_Z = C(A, Z)`). Its reach to heavy A is
therefore tested indirectly, through the one-point profile `p_i = tr(P_λ n_i)/tr P_λ` against the
flat value `Z/A`, for the members of the mirror pairs A = 5, 7, 9, 11 (both members) and A = 13 (the
`Z+1` member), H+ arm at `q₀`, same code as `probe.py`.

* **F1a (check).** `Σ_i p_i = Z` (to working precision).
* **F1b (hypothesis).** The polarisation is concentrated at the two ends of the strand order: the share of
  `Σ_i |p_i − Z/A|` carried by the first three and last three strands is ≥ 50 % at every A, and the
  middle strand's deviation `|p_mid/(Z/A) − 1|` falls from A = 7 to A = 13.

Reading rule. If F1b holds, the correction is a strand-end effect that touches a bounded number of
strands, so its relative effect on `E_C` cannot grow like a bulk term; the audit then says the heavy-A
correction is expected to be at most of the A = 13 size, labelled as an expectation, not a result.
If F1b fails, the heavy-A question stays open, stated so.

## F2. The A-scaling of the site sum S(A)

`S(A) = Σ_{i<j} 1/r_ij` over the first `A` sites of `fcc_ball` (point charges, NN distance `d = 1`),
`A = 13 … 300` (all `A` ≡ 1 mod 2 in that range is not required; every `A` in 13, 19, 43, 55, 79, 87,
135, 141, 177, 201, 225, 249, 279, 300, fixed now). Compare with the uniform ball of the same density
(FCC, `ρ = √2/d³`): `S_ball(A) = (3/5) A² / R_A`, `R_A = (3A/(4πρ))^{1/3}`.

* **F2a (hypothesis).** `S(A)/S_ball(A) − 1` is negative at every listed `A` (the site sum has no
  self term, the ball does).
* **F2b (hypothesis).** `|S(A)/S_ball(A) − 1| · A^{1/3}` stays within a factor 2 across the listed `A`
  (the deviation is `O(A^{−1/3})`, a surface or self-term correction), i.e. max/min ≤ 2.

Lean (F2, structural only, no measured value): the pure-Coulomb site sum is homogeneous of degree −1
in the spacing, and the Coulomb energy is `Z(Z−1)·σ(A)` with `σ(A) = S(A)/(A(A−1))`, so all
A-dependence sits in `σ(A)`.
