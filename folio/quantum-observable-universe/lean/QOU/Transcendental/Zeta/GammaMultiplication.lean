import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# Gauss's multiplication formula for `Γ`, proved

Archimedean step: T1 one_sub_exp_two_mul (the marker formerly named `gauss_multiplication`, now in the chain)

For every `n ≥ 1` and every `z ∈ ℂ`,
`∏_{k<n} Γ(z + k/n) = (2π)^{(n−1)/2} n^{1/2 − nz} Γ(nz)`
(Gauss 1812; Artin, *The Gamma Function*, §3). Mathlib has only `n = 2`
(`Complex.Gamma_mul_Gamma_add_half`); this file proves every `n`, with no axioms beyond Lean's core three, by
the route Mathlib uses for `n = 2`:

* `GaussReal.G_eq_Gamma` : `G_n(x) = n^{x−1} ∏_{k<n} Γ((x+k)/n) / P_n(1)` is log-convex, has
  `G(x+1) = x G(x)` and `G(1) = 1`, so `G = Γ` on `x > 0` (Bohr–Mollerup,
  `Real.eq_Gamma_of_log_convex`). This is the archimedean input.
* `prod_sin_pi_div` : `2^{n−1} ∏_{k=1}^{n−1} sin(πk/n) = n`, from the algebraic identity
  `∏ (1 − ζ^k) = n` (`MathlibExt.RootsOfUnityProduct`) by taking absolute values.
* `GaussReal.P_one_eq` : `∏_{k=1}^{n−1} Γ(k/n) = (2π)^{(n−1)/2} / √n`, by pairing `k` with
  `n − k` in Euler's reflection formula and using the sine product.
* `GaussReal.prod_Gamma_add_div` : the formula for real `x > 0`.
* `gauss_multiplication` : the formula for all `z ∈ ℂ`, by the identity theorem applied to the
  entire functions `∏ 1/Γ(z + k/n)` and `(2π)^{−(n−1)/2} n^{nz − 1/2} / Γ(nz)`.

The only analysis is Bohr–Mollerup (log-convexity) and the identity theorem; the constant is
algebra (roots of unity) plus Euler reflection.

The other archimedean statements of this file are one per module in the `GammaMultiplication/` chain; import `QOU.Transcendental.Zeta.GammaMultiplication.GaussMultiplication` for all of them.
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section

/-- `1 - e^{2iθ} = -2i sin θ e^{iθ}`. -/
theorem one_sub_exp_two_mul (θ : ℂ) : 1 - exp (2 * θ * I) = -2 * I * sin θ * exp (θ * I) := by
  rw [sin, show 2 * θ * I = θ * I + θ * I by ring, exp_add]
  have h1 : exp (-θ * I) * exp (θ * I) = 1 := by rw [← exp_add]; simp
  have h2 : I * I = -1 := I_mul_I
  linear_combination (-1 : ℂ) * h1 + (exp (-θ * I) * exp (θ * I) - exp (θ * I) * exp (θ * I)) * h2

end
end QOU.Transcendental.Zeta.GammaMultiplication

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- The product `P_n(x) = ∏_{k<n} Γ((x+k)/n)`. -/
noncomputable def P (n : ℕ) (x : ℝ) : ℝ := ∏ k ∈ range n, Real.Gamma ((x + k) / n)

/-- `P_n(x) > 0` for `x > 0`. -/
theorem P_pos (n : ℕ) {x : ℝ} (hx : 0 < x) : 0 < P n x := by
  rcases n.eq_zero_or_pos with rfl | hn
  · simp [P]
  refine prod_pos fun k _ => Gamma_pos_of_pos ?_
  have : (0 : ℝ) < n := by exact_mod_cast hn
  positivity

/-- `P_n(x+1) = (x/n) P_n(x)`: the factor `Γ((x+n)/n)` is `(x/n) Γ(x/n)`. -/
theorem P_add_one (n : ℕ) (hn : 0 < n) {x : ℝ} (hx : 0 < x) :
    P n (x + 1) = x / n * P n x := by
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hG : Real.Gamma (x / n) ≠ 0 := (Gamma_pos_of_pos (by positivity)).ne'
  have key := QOU.Core.GammaMultiplicationAlgebra.translate_prod Real.Gamma (1 / n) x n
    (by field_simp) (by
      rw [show 1 / (n : ℝ) * x = x / n by ring]
      exact Real.Gamma_add_one (by positivity))
  simp only [one_div, inv_mul_eq_div] at key
  have hP1 : P n (x + 1) = ∏ k ∈ range n, Real.Gamma ((x + 1 + k) / n) := rfl
  have hP : P n x = ∏ k ∈ range n, Real.Gamma ((x + k) / n) := rfl
  rw [hP1, hP]
  refine mul_left_cancel₀ hG ?_
  rw [key]; ring

/-- The Bohr–Mollerup normalisation `G_n(x) = n^{x-1} P_n(x) / P_n(1)`. -/
noncomputable def G (n : ℕ) (x : ℝ) : ℝ := (n : ℝ) ^ (x - 1) * P n x / P n 1

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
