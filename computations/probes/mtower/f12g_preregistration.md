# F12g pre-registration: the slot choice (a-0), "the slot is the framed one-strand gas" (bean qou-uptl)

Written 2026-12-01, before computing. Lead task. Owner, verbatim: *"Keep research all angles"*.
Background: F9 (#10558) found that the def gives every framing of the unknot the same
normalised value, so no sum over framings comes from the def directly.

Object: E(x) = ∏_{m≥0}(1 + x K_m), with K_m = q^{−(2m+1)}, real q > 1 and p = q⁻². The
question is whether its product-over-levels structure is derived.

Angles, each with a fixed test:
- (ii) Ribbon / theta.
  - Is K_m exactly a ratio of ribbon eigenvalues, θ_m = q^{m(m+1)}?
  - Is ∏_{m<j} K_m = q^{−j²}, the abelian (Gaussian) twist?
  - Jacobi: E(x)E(1/x) = θ(x)/(p;p)_∞ (F12e).
- (i) Cable / Jones–Wenzl. Is E(x) = Σ_j x^j q^{−j²}/(p;p)_j (Euler), and
  (p;p)_j = q^{−j(j+1)/2} h^j [j]!, so that E(x) = Σ_j (x/h)^j / P_{S_j}(q²), where
  P_{S_j}(t) = ∏_{i≤j}(1 + t + … + t^{i−1}) normalises the Hecke symmetriser to an
  idempotent?
- (iii) Doob walk (F12c). The walk's one-row run of length j has probability
  τ(P_j) = [j+1]/[2]^j. Does it equal E's j-cable weight (x/h)^j / P_{S_j}(q²), for some
  fugacity x?

Decision rules:
- An angle DERIVES the slot only if an object the def already supplies (the trace, the walk,
  the ribbon on a colour the def uses) produces exactly E's weights.
- An exact identity that re-expresses E without a def-supplied weight is a REDUCTION: it
  shows what premise would derive it. The verdict is then CHOSEN, with that premise named.
- A def-supplied object with different weights REFUTES that route.
