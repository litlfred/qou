import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormELt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 107 of 111: `M21_shift`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 M21_shift
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- `M₂₁(qt) = M₂₁(t)`: the four thetas above and the four below that contain `t` pick up the
same factor, since both products of arguments are `(tλ)⁴`. -/
theorem M21_shift {τ : ℂ} (hτ : 0 < τ.im) (z u : ℂ) : M21 (z + τ) u τ = M21 z u τ := by
  have e_pow : ∀ (n : ℕ) (x : ℂ), x = n * (τ / 4) → e x = e (τ / 4) ^ n := by
    rintro n _ rfl
    exact (addChar_pow eChar (τ / 4) n).symm
  have e_neg' : ∀ x y : ℂ, x = -y → e x = (e y)⁻¹ := by
    rintro _ y rfl
    exact AddChar.map_neg_eq_inv eChar y
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  have hq := norm_pow_four_lt (norm_e_lt hτ)
  have ht := e_ne_zero z; have hl := e_ne_zero u
  unfold M21 M21Num M21Den
  rw [e_add, e_neg' (-τ / 4) (τ / 4) (by ring), e_neg' (-τ / 2) (τ / 2) (by ring),
    e_pow 2 (τ / 2) (by push_cast; ring), e_pow 4 τ (by push_cast; ring)]
  generalize e (τ / 4) = r at *
  generalize e z = t at *
  generalize e u = l at *
  have k : ∀ y x, y = r ^ 4 * x → x ≠ 0 →
      jacobiTheta y (r ^ 4) = -jacobiTheta x (r ^ 4) / (r ^ 4 * x) := by
    rintro _ x rfl hx
    exact jacobiTheta_mul_q hx (pow_ne_zero 4 hr0) hq
  rw [k (r ^ 4 * (t * r ^ 4)) (r ^ 4 * t) (by ring) (by simp [*]),
    k (t * r ^ 4 * l) (t * l) (by ring) (by simp [*]),
    k (t * r ^ 4 * l * (r ^ 2)⁻¹) (t * l * (r ^ 2)⁻¹) (by ring) (by simp [*]),
    k (t * r ^ 4 * l ^ 2 * (r ^ 2)⁻¹) (t * l ^ 2 * (r ^ 2)⁻¹) (by ring) (by simp [*]),
    k (t * r ^ 4 * l * r) (t * l * r) (by ring) (by simp [*]),
    k (-(t * r ^ 4 * l * r)) (-(t * l * r)) (by ring) (by simp [*]),
    k (t * r ^ 4 * l * r⁻¹) (t * l * r⁻¹) (by ring) (by simp [*]),
    k (-(t * r ^ 4 * l * r⁻¹)) (-(t * l * r⁻¹)) (by ring) (by simp [*])]
  refine Eq.trans ?_ (mul_div_mul_left _ _
    (inv_ne_zero (pow_ne_zero 4 (mul_ne_zero (pow_ne_zero 4 hr0) (mul_ne_zero ht hl)))))
  congr 1 <;> field_simp

end QOU.QCalculus.GaroufalidisWheelerConnection
