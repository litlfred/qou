/-
F12f H6: the F3c colour ladder is Fuchsian in z = q^k (single Newton slope 0), so it has no
Stokes data.  Pre-registration: computations/probes/mtower/f12f_stokes_preregistration.md.

The pivot-normalised eigen-recursion D^{-1/2} T D^{-1/2} ψ = E ψ is, with φ = D^{-1/2} ψ,
  φ_{k+1} = ([2] − E r_k) φ_k − φ_{k−1},   r_k = [k+1]/[k].
Proved (any field, sorry-free):
* `pivot_ratio`   r_k = (q z² − q⁻¹)/(z² − 1) with z = q^k: rational in z.
* `cleared_rec`   clearing the denominator gives polynomial coefficients
                  a₂ = z² − 1, a₁ = −([2](z² − 1) − E(q z² − q⁻¹)), a₀ = z² − 1.
  Reading the Newton polygon (not formalised): a₀ = a₂ = z² − 1, so the end points
  (0, 2), (2, 2) at z = ∞ and (0, 0), (2, 0) at z = 0 are level; deg a₁ ≤ 2, val a₁ ≥ 0,
  so the only slope is 0 at both ends, for every E (Fuchsian).
* `rank_one_product` slopes add under products of rank-1 solutions (the tensor rule used for H9).
-/
import Mathlib.Tactic

namespace F12f

variable {K : Type*} [Field K]

/-- r_k = [k+1]/[k] in the variable z = q^k. -/
theorem pivot_ratio (q z : K) (hq : q ≠ 0) (hz : z ≠ 0) (h1 : z ^ 2 - 1 ≠ 0) :
    (q * z - (q * z)⁻¹) / (z - z⁻¹) = (q * z ^ 2 - q⁻¹) / (z ^ 2 - 1) := by
  have h2 : z - z⁻¹ ≠ 0 := by
    intro h; apply h1
    have : z * (z - z⁻¹) = z ^ 2 - 1 := by field_simp
    rw [← this, h, mul_zero]
  rw [div_eq_div_iff h2 h1]
  field_simp

/-- Clearing the denominator of φ_{k+1} = ([2] − E r) φ_k − φ_{k−1}, r = (q z² − q⁻¹)/(z² − 1). -/
theorem cleared_rec (q z E φm φ φp : K) (h1 : z ^ 2 - 1 ≠ 0)
    (hrec : φp = ((q + q⁻¹) - E * ((q * z ^ 2 - q⁻¹) / (z ^ 2 - 1))) * φ - φm) :
    (z ^ 2 - 1) * φp - ((q + q⁻¹) * (z ^ 2 - 1) - E * (q * z ^ 2 - q⁻¹)) * φ
      + (z ^ 2 - 1) * φm = 0 := by
  rw [hrec]
  field_simp
  ring

/-- Rank-1 slopes add: if y_{k+1} = c z^μ y_k and w_{k+1} = d z^ν w_k, then
(y w)_{k+1} = (c d) z^{μ+ν} (y w)_k. -/
theorem rank_one_product (c d z yk yk1 wk wk1 : K) (μ ν : ℕ)
    (hy : yk1 = c * z ^ μ * yk) (hw : wk1 = d * z ^ ν * wk) :
    yk1 * wk1 = (c * d) * z ^ (μ + ν) * (yk * wk) := by
  rw [hy, hw, pow_add]; ring

end F12f
