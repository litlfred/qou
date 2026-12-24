import QOU.Transcendental.MathlibExt.LobachevskyMultiplication.LobIntCastMul
import QOU.Transcendental.MathlibExt.LobachevskyMultiplication.LobEqNegIntegral

/-!
# The multiplication formula of the Lobachevsky function

Milnor's Lemma 1 on `Λ(θ) = -∫₀^θ log |2 sin u| du`: the function is odd, has period `π`, and

  `Λ(nθ) = n ∑_{k mod n} Λ(θ + kπ/n)`

for every integer `n` and every real `θ`. For `n = 0` both sides are `0`; for `n < 0` the sum runs
over `|n|` residues.

Milnor integrates the logarithm of `2 sin nθ = ∏ₖ 2 sin (θ + kπ/n)`. Here the formula is read off
the Fourier series `Λ(θ) = ½ ∑ sin(2mθ)/m²` instead: summing `sin m(φ + 2πk/n)` over the residues
`k` leaves `n sin mφ` when `n` divides `m` and `0` otherwise, and the surviving terms form the series
at `nφ`. Every series converges absolutely, so no improper integral has to be rearranged.
`Lob_eq_neg_integral` identifies the series with Milnor's integral for all real `θ`.

* `Cl_2_mul`: the formula for the Clausen function.
* `Lob_natCast_mul`, `Lob_intCast_mul`: the formula for `Λ`.
* `Lob_eq_neg_integral`: the series is Milnor's integral.
* `milnor_lemma_one`: the lemma, stated for the integral.

Each statement is a module of its own under `LobachevskyMultiplication/`.

Archimedean step: T3 milnor_lemma_one

-- Ref: [milnor1982] J. Milnor, Hyperbolic geometry: the first 150 years, Lemma 1.
-/

namespace LobachevskyMultiplication

open Finset ClausenFunctionMathlibFiller BlochWignerLobachevsky IdealTetrahedronConcavity

/-- **Milnor's Lemma 1.** `Λ(θ) = -∫₀^θ log |2 sin u| du` is odd, has period `π`, and satisfies
`Λ(nθ) = n ∑_{k mod n} Λ(θ + kπ/n)` for every integer `n`.
Cited result: milnor-1982-hyperbolic-geometry-the-first-150-years#lemma:1 -/
theorem milnor_lemma_one (L : ℝ → ℝ)
    (hL : ∀ θ, L θ = -∫ u in (0 : ℝ)..θ, Real.log |2 * Real.sin u|) :
    (∀ θ, L (-θ) = -L θ) ∧ Function.Periodic L Real.pi ∧
      ∀ (n : ℤ) (θ : ℝ), L (n * θ) = n * ∑ k ∈ range n.natAbs, L (θ + k * Real.pi / n) := by
  obtain rfl : L = Lob := funext fun θ => by rw [hL, Lob_eq_neg_integral]
  exact ⟨Lob_neg, Lob_add_pi, Lob_intCast_mul⟩

end LobachevskyMultiplication
