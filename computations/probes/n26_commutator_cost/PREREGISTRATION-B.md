# Pre-registration — N26 step B: the all-colour slot cost of the two words

Bean `qou-p9vd`. Follows step A (`RESULTS.md`: the colour-by-colour order flips at k = 3), under the
owner's card tap "A Proof first (Recommended)": compute the full sum only if the colour-by-colour
bound fails. Committed before the sum is run. The step A values of x_k for k ≤ 12 have been seen;
the weighted sum has not been computed, by machine or by hand beyond the rough remark that the
k ≥ 4 terms look large.

## Fixed in advance

- **Words.** The same two as step A, and no others: B = (σ₀σ₁⁻¹)³ and the 12-crossing word W₁₂.
- **Quantity.** The slot cost C(W) = Σ_{k≥1} w_k·(f(1) − f(x_k(W))) = −M(W) ≥ 0 of
  `def:mass-tower-colour-fidelity`, with w_k = [k+1]_q/[2]_q^k,
  f(x) = h·Σ_{m≥0} ln(1 + x·q^{−(2m+1)}), and x_k from the centre-averaged chart exactly as in
  step A. The k = 0 term is zero for every word and is omitted.
- **Truncation and tail.** Sum over k = 1..K with K = 20. Since 0 ≤ f(1) − f(x_k) ≤ f(1), each
  cost is known to within f(1)·T(K), T(K) = ((q²+1)/(q²−1))·q²·ρ^{K+1}, ρ = q²/(q²+1) (the bound of
  `QOU/MassTheory/MTower/ColourTailBound.lean`); the difference of the two costs to within the same
  f(1)·T(K), because both tails lie in [0, f(1)·T(K)].
- **Slot function.** f evaluated with mpmath at 90 digits; the m-sum is cut where the remaining
  geometric tail is below 10⁻⁸⁰. f is 1-Lipschitz on [0, 1] (f′ ≤ h·Σ q^{−(2m+1)} = 1), so the arb
  radius of x_k (below 10⁻²⁰) moves f by less than that.
- **Values of q.** 1.11 and the proton pin, as in step A.

## What counts as an answer

- If C(B) − C(W₁₂) > f(1)·T(K) at a value of q: **the 12-crossing word costs less than the
  Borromean word in the full sum** there, so least cost does not select the Borromean word among
  zero-linking depth-two words.
- If C(W₁₂) − C(B) > f(1)·T(K): the Borromean word costs less than this particular longer word;
  that does not show it is the cheapest of all such words.
- If |C(B) − C(W₁₂)| ≤ f(1)·T(K): undecided at K = 20; reported as such, with no increase of K
  unless a new registration says so.
- The per-colour terms are reported so the sum can be checked by hand.

## Scope

Two words, one chart, two values of q, an evaluation with a rigorous truncation bound: scope (a).
It does not derive the commutator rule or the dictionary, and it says nothing about other words.
