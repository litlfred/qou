# Preregistration — review-salvage probes (2026-12-03, written before any run)

Convention D (z = q³/(q²+1)), proton pin for display only. No measured value enters any proof.

## P1. Lean: continuous log-uniqueness for the energy bridge (Row 9b)
Claim to prove, over ℝ (archimedean: continuity and log are archimedean, §7c):
g : ℝ → ℝ, continuous on (0,∞), g(xy) = g(x) + g(y) for x,y > 0  ⇒  ∀ x > 0, g x = g(e)·log x.
Corollary: if E(w) = g(τ(w†w)) with τ(w†w) > 0 and τ multiplicative on cut-products, then
E = c·ln τ(w†w), c = g(e).
Expectation: sorry-free in < 40 lines via h(t) = g(exp t) additive + continuous ⇒ linear.
Not expected: any statement about the value or sign of c (stays open, items 6–7).

## P2. Lean: TL-monomial exactness in H₃ at convention D
With p_i = (q − σ_i)/(q + q⁻¹) and the existing `markovTrace3` with Ocneanu weights at z_D:
(a) τ(p₀) = τ(p₁) = 1/[2]²;  (b) τ(p₀p₁) = [2]⁻⁴;  (c) τ(p₀p₁p₀) = [2]⁻⁶.
Hence −ln τ is additive on these monomials: connected 2- and 3-slot cumulants are 0.
Expectation: all three exact; (c) holds only because w_(1³) = 0 at z_D (fails at generic z).
Scope: n = 3 only. This is an instance of the cap, not the general-n scope-(b) exclusion.

## P3. Exact: quantum pressure on the Young lattice with convention-D Markov weights
Graph: Young lattice (λ ⊢ n joined to λ + □), restricted to shapes with nonzero conv-D weight.
Two amplitudes, fixed now:
 (A) a_λ = trace of a minimal idempotent of shape λ at z_D (level-normalised Markov weight);
 (B) a_λ = unnormalised quantum dimension of the TL truncation, [n − 2r + 1] for λ = (n−r, r).
Expectations:
 E3.1 conv D kills every shape with ≥ 3 rows, so the surviving graph is the two-row (TL) Bratteli graph.
 E3.2 For (B) the bulk pressure is 2 − [2] = −(q^{1/2} − q^{−1/2})² at every interior vertex (sl₂ result).
 E3.3 For (A) the up-edges alone give Q_up = deg_up − 1 exactly (Markov branching), and the full Q is NOT
      constant in the bulk (level normalisation [2]^n breaks the sl₂ form). Q_A should be q-dependent but
      not equal to −(q^{1/2} − q^{−1/2})².
Either outcome is reported. No comparison to any measured number.
