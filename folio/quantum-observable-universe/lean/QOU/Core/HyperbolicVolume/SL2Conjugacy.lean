import QOU.Core.HyperbolicVolume.SL2Commute
import Mathlib.Algebra.QuadraticDiscriminant
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Conjugacy classes in `SL₂(ℂ)`

An element of `SL₂(ℂ)` whose trace is not `±2` is conjugate to a diagonal element (`exists_conj_Dm`). An element of
trace `2` other than `1` is conjugate to a translation (`exists_conj_Tm`).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

/-- Every element is conjugate to an upper triangular one. -/
theorem exists_conj_upper (g : SL2) : ∃ h : SL2, e10 (ent (h⁻¹ * g * h)) = 0 := by
  by_cases hc : e10 (ent g) = 0
  · exact ⟨1, by simpa using hc⟩
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq
    (discrim (e10 (ent g)) (e11 (ent g) - e00 (ent g)) (-e01 (ent g))) two_pos
  obtain ⟨z, hz⟩ := exists_quadratic_eq_zero hc ⟨s, by rw [← hs, sq]⟩
  refine ⟨mkSL z (-1) 1 0 (by ring), ?_⟩
  simp only [ent_mul, ent_inv, ent_mkSL, adj, ofE, e10_mul, e11_mul]
  linear_combination hz

/-- An element whose trace is not `±2` is conjugate to a diagonal one. -/
theorem exists_conj_Dm {g : SL2} (hg : trE (ent g) ^ 2 ≠ 4) :
    ∃ (h : SL2) (l : ℂ) (hl : l ≠ 0), h⁻¹ * g * h = Dm l hl ∧ (l - l⁻¹) ^ 2 = trE (ent g) ^ 2 - 4 := by
  obtain ⟨h, h0⟩ := exists_conj_upper g
  have ht : trE (ent (h⁻¹ * g * h)) = trE (ent g) := by
    have := trE_conj h⁻¹ g
    rwa [inv_inv] at this
  set u := h⁻¹ * g * h with hu
  have hd := det_SL u
  rw [h0, mul_zero, sub_zero] at hd
  have ha : e00 (ent u) ≠ 0 := left_ne_zero_of_mul_eq_one hd
  have hi : e11 (ent u) = (e00 (ent u))⁻¹ := eq_inv_of_mul_eq_one_right hd
  rw [trE] at ht
  have hne : e11 (ent u) - e00 (ent u) ≠ 0 := fun hz => hg (by
    rw [← ht]; linear_combination (e11 (ent u) - e00 (ent u)) * hz + 4 * hd)
  let x := e01 (ent u) / (e11 (ent u) - e00 (ent u))
  have hx : x * (e11 (ent u) - e00 (ent u)) = e01 (ent u) := div_mul_cancel₀ _ hne
  refine ⟨h * Tm x, e00 (ent u), ha, ?_, ?_⟩
  · have : (h * Tm x)⁻¹ * g * (h * Tm x) = (Tm x)⁻¹ * u * Tm x := by rw [hu]; group
    rw [this]
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp only [ent_mul, ent_inv, Tm, Dm, DmU, ent_mkSL, adj, ofE, e00_mul, e01_mul, e10_mul, e11_mul, h0,
        Units.val_mk0, Units.val_inv_eq_inv_val]
    · ring
    · linear_combination -hx
    · ring
    · rw [← hi]; ring
  · rw [← hi, ← ht]; linear_combination -4 * hd

/-- An element of trace `2` other than `1` is conjugate to a translation. -/
theorem exists_conj_Tm {g : SL2} (hg : trE (ent g) = 2) (h1 : g ≠ 1) :
    ∃ (h : SL2) (b : ℂ), b ≠ 0 ∧ h⁻¹ * g * h = Tm b := by
  obtain ⟨h, h0⟩ := exists_conj_upper g
  have ht : trE (ent (h⁻¹ * g * h)) = 2 := by
    have := trE_conj h⁻¹ g
    rw [inv_inv] at this; rw [this, hg]
  set u := h⁻¹ * g * h with hu
  have hd := det_SL u
  rw [h0, mul_zero, sub_zero] at hd
  rw [trE] at ht
  have ha : e00 (ent u) = 1 := by
    have : (e00 (ent u) - 1) ^ 2 = 0 := by linear_combination e00 (ent u) * ht - hd
    exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this)
  have hu' : u = Tm (e01 (ent u)) :=
    SL_ext ha rfl h0 (show e11 (ent u) = 1 by linear_combination ht - ha)
  refine ⟨h, e01 (ent u), fun hb => h1 ?_, hu'⟩
  have h2 : u = 1 := by rw [hu', hb]; rfl
  rw [hu] at h2
  have : g = h * (h⁻¹ * g * h) * h⁻¹ := by group
  rw [this, h2]; group

end QOU.HyperbolicVolume
