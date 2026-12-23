import QOU.Core.YoungBoundary
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Field

/-!
# The excess of the boundary and Kerov's rational function

The algebraic part of Biane's equation (1.1). The excess `σ(u) = (ω(u) - |u|) / 2` of the boundary of a Young diagram is a sum of
tents, one for each cell (`boundaryExcess_eq`). The slope of a tent is `1` on its left half and `-1` on its right half (`tentSlope`). Kerov's
weights are the partial fractions of `∏ (z - y_j) / ∏ (z - x_k)` (`sum_transitionWeight_div`), and by the second difference over the cells
this function is `(1/z) ∏_c (c - z)² / ((c - 1 - z)(c + 1 - z))` (`one_div_mul_prod_cells`).

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset

variable (μ : YoungDiagram)

theorem ofReal_sub_ne_zero {z : ℂ} (hz : z.im ≠ 0) (x : ℝ) : (x : ℂ) - z ≠ 0 := fun h => by
  have := congrArg Complex.im h
  simp at this
  exact hz this

theorem sub_intCast_ne_zero {z : ℂ} (hz : z.im ≠ 0) (n : ℤ) : z - n ≠ 0 := fun h => hz (by
  have := congrArg Complex.im h
  simpa using this)

/-- `σ(u) = (ω(u) - |u|) / 2`. -/
noncomputable def boundaryExcess (u : ℝ) : ℝ := (boundary μ u - |u|) / 2

theorem boundaryExcess_eq (u : ℝ) : boundaryExcess μ u = ∑ c ∈ μ.cells, tent (u - content c) := by
  rw [boundaryExcess, boundary_eq]; ring

/-- The slope of the tent: `1` on `(-1, 0]`, `-1` on `(0, 1]`, `0` elsewhere. -/
noncomputable def tentSlope (t : ℝ) : ℝ :=
  (Set.Ioc (-1 : ℝ) 0).indicator 1 t - (Set.Ioc (0 : ℝ) 1).indicator 1 t

theorem tentSlope_mul {z : ℂ} (c : ℤ) (x : ℝ) : ((tentSlope (x - c) : ℝ) : ℂ) / ((x : ℂ) - z) =
    (Set.Ioc ((c : ℝ) - 1) c).indicator (fun x : ℝ => ((x : ℂ) - z)⁻¹) x -
      (Set.Ioc (c : ℝ) (c + 1)).indicator (fun x : ℝ => ((x : ℂ) - z)⁻¹) x := by
  have h1 : x - c ∈ Set.Ioc (-1 : ℝ) 0 ↔ x ∈ Set.Ioc ((c : ℝ) - 1) c := by
    constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith
  have h2 : x - c ∈ Set.Ioc (0 : ℝ) 1 ↔ x ∈ Set.Ioc (c : ℝ) (c + 1) := by
    constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith
  simp only [tentSlope, Set.indicator_apply, h1, h2, Pi.one_apply]
  split_ifs <;> simp [div_eq_mul_inv]

/-- The partial fractions of Kerov's rational function. -/
theorem sum_transitionWeight_div {z : ℂ} (hz : ∀ n : ℤ, z - n ≠ 0) :
    ∑ x ∈ minima μ, (transitionWeight μ x : ℂ) / (z - x) = (∏ y ∈ maxima μ, (z - y)) / ∏ x ∈ minima μ, (z - x) := by
  have h := congrArg (Polynomial.eval₂ Complex.ofRealHom z) (sum_transitionWeight_mul_prod μ)
  simp only [Polynomial.eval₂_finset_sum, Polynomial.eval₂_mul, Polynomial.eval₂_C, Polynomial.eval₂_finset_prod,
    Polynomial.eval₂_sub, Polynomial.eval₂_X, Complex.ofRealHom_eq_coe, Complex.ofReal_intCast] at h
  rw [← h, sum_div]
  refine sum_congr rfl fun x hx => ?_
  rw [← mul_prod_erase _ _ hx]
  exact (mul_div_mul_right _ _ (prod_ne_zero_iff.2 fun i _ => hz i)).symm

/-- Kerov's rational function as a product over the cells. -/
theorem one_div_mul_prod_cells {z : ℂ} (hne : ∀ n : ℤ, z - n ≠ 0) :
    1 / z * ∏ c ∈ μ.cells, (((content c : ℂ) - z) / ((content c : ℂ) - 1 - z) / (((content c : ℂ) + 1 - z) / ((content c : ℂ) - z))) =
      (∏ y ∈ maxima μ, (z - y)) / ∏ x ∈ minima μ, (z - x) := by
  have h2 := sum_minima_sub_sum_maxima μ (G := Additive ℂˣ) fun n => Additive.ofMul (Units.mk0 (z - n) (hne n))
  have h3 := congrArg (fun u : Additive ℂˣ => ((Additive.toMul u : ℂˣ) : ℂ)) h2
  simp only [toMul_sub, toMul_add, toMul_sum, toMul_ofMul, toMul_zsmul, Units.val_div_eq_div_val, Units.val_mul,
    Units.coe_prod, Units.val_mk0, Units.val_zpow_eq_zpow_val, Int.cast_zero, sub_zero] at h3
  rw [← inv_div (∏ x ∈ minima μ, (z - x)), h3, mul_inv, ← prod_inv_distrib, one_div]
  congr 1
  refine prod_congr rfl fun c _ => ?_
  have e0 := hne (content c)
  have e1 := hne (content c + 1)
  have e2 := hne (content c - 1)
  push_cast at e1 e2 ⊢
  have f0 : (content c : ℂ) - z ≠ 0 := by rw [← neg_sub]; exact neg_ne_zero.2 e0
  have f1 : (content c : ℂ) + 1 - z ≠ 0 := by rw [← neg_sub]; exact neg_ne_zero.2 e1
  have f2 : (content c : ℂ) - 1 - z ≠ 0 := by rw [← neg_sub]; exact neg_ne_zero.2 e2
  rw [zpow_ofNat]
  field_simp
  ring

end QOU.Observations.BianeConcentration
