import QOU.Transcendental.Zeta.GammaMultiplication.PPos

/-!
# Gauss's multiplication formula for `Γ`, proved

Archimedean step: T1 P_add_one (the marker formerly named `gauss_multiplication`, now in the chain)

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
namespace GaussReal
open Real Set

/-- `P_n(x+1) = (x/n) P_n(x)`: the factor `Γ((x+n)/n)` is `(x/n) Γ(x/n)`. -/
theorem P_add_one (n : ℕ) (hn : 0 < n) {x : ℝ} (hx : 0 < x) :
    gammaProd n (x + 1) = x / n * gammaProd n x := by
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hG : Real.Gamma (x / n) ≠ 0 := (Gamma_pos_of_pos (by positivity)).ne'
  have key := QOU.Core.GammaMultiplicationAlgebra.translate_prod Real.Gamma (1 / n) x n
    (by field_simp) (by
      rw [show 1 / (n : ℝ) * x = x / n by ring]
      exact Real.Gamma_add_one (by positivity))
  simp only [one_div, inv_mul_eq_div] at key
  have hP1 : gammaProd n (x + 1) = ∏ k ∈ range n, Real.Gamma ((x + 1 + k) / n) := rfl
  have hP : gammaProd n x = ∏ k ∈ range n, Real.Gamma ((x + k) / n) := rfl
  rw [hP1, hP]
  refine mul_left_cancel₀ hG ?_
  rw [key]; ring

/-- The Bohr–Mollerup normalisation `G_n(x) = n^{x-1} P_n(x) / P_n(1)`. -/
noncomputable def G (n : ℕ) (x : ℝ) : ℝ := (n : ℝ) ^ (x - 1) * P n x / P n 1

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
