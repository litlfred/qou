import QOU.Nuclear.WeightSpaceMarkov
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Is E₀'s weight `ℏ_q/q²` a convention-D Markov trace? (Algebraic Core)

Companion to `computations/probes/e0_weight/` (prereg commit 89dc8589e37). Proves the six
convention-D rational closed forms over any `[Field R]` from the Ocneanu weights and the
2-dimensional `(2,1)` representation in `QOU.QBeta.WeightSpaceMarkov`, and proves over any
strict linear ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` that none of
them equals `w(q) = (q - 1)/q³` as a function of `q > 1` (`qou-dk7p`).

The archimedean `Real.log` limits at `q = 1⁺` and `Real.sqrt` evaluation live in
`QOU/Transcendental/Nuclear/E0WeightCandidatesReal.lean`.
-/

namespace QOU.QBeta.E0WeightCandidates

open QOU.QBeta.WeightSpaceMarkov

section RingForm

/-! ### Ring forms

Over any commutative ring (`q⁻¹ ↦ Ring.inverse q`, `≠ 0 ↦ IsUnit`).  The field statements in
`GenericField` are corollaries through the bridges `inv21_eq_R`, `tauD3_eq_R`, `y11_eq_R`, `Tx_eq_R`. -/

variable {R : Type*} [CommRing R]

/-- `σ⁻¹ = σ - h` in the `(2,1)` representation over a ring. -/
noncomputable def inv21R (q : R) (M : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  M - (q - Ring.inverse q) • (1 : Matrix (Fin 2) (Fin 2) R)

theorem r21aR_mul_inv (q : R) (hq : IsUnit q) : r21aR q * inv21R q (r21aR q) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21aR, inv21R, Matrix.mul_apply, Fin.sum_univ_two, e, mul_comm (Ring.inverse q) q]
  all_goals first | ring1 | linear_combination e | linear_combination (-1 : R) * e

theorem r21bR_mul_inv (q : R) (hq : IsUnit q) : r21bR q * inv21R q (r21bR q) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21bR, inv21R, Matrix.mul_apply, Fin.sum_univ_two, e, mul_comm (Ring.inverse q) q]
  all_goals first | ring1 | linear_combination e | linear_combination (-1 : R) * e

theorem inv21R_r21aR (q : R) : inv21R q (r21aR q) = !![Ring.inverse q, 1; 0, -q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [inv21R, r21aR]; ring

theorem inv21R_r21bR (q : R) : inv21R q (r21bR q) = !![-q, 0; 1, Ring.inverse q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [inv21R, r21bR]; ring

/-- The convention-D trace on `H₃` over a ring. -/
noncomputable def tauD3R (q c3 : R) (M : Matrix (Fin 2) (Fin 2) R) : R :=
  y3R q * c3 + y21R q * M.trace

/-- `y₂₁ = q² / (q² + 1)²` for units `q`, `q² + 1`. -/
theorem y21R_closed (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y21R q = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  unfold y21R
  have h : (q + Ring.inverse q) ^ 2 * (q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2) = 1 := by
    linear_combination (1 + (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1)) * e2 +
      ((2 * q ^ 2 + 1 + q * Ring.inverse q) * Ring.inverse (q ^ 2 + 1) ^ 2) * e
  exact Ring.inverse_unit ⟨_, _, h, by rw [mul_comm]; exact h⟩

theorem y3R_closed (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y3R q = 1 - 2 * (q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2) := by
  rw [← y21R_closed q hq hq2]; rfl

/-- C3 over a ring: the electron word `σ₀σ₁σ₀`. -/
theorem tau_electronR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauD3R q (q ^ 3) (r21aR q * r21bR q * r21aR q) =
      q ^ 3 * (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  unfold tauD3R
  rw [y3R_closed q hq hq2, y21R_closed q hq hq2, ← Ring.inverse_pow]
  simp only [r21aR, r21bR, Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val',
    Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.head_fin_const]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  generalize Ring.inverse (q ^ 2 + 1) = T at *
  generalize Ring.inverse q = i_q at *
  · linear_combination (-q^5*i_q^2*(q^2*T + T + 1)) * e2 + (q^2*(q^6*T^2*i_q + q^5*T^2
      + 2*q^4*T^2*i_q + 2*q^3*T^2 + q^2*T^2*i_q - q^2*i_q - q + T^2*i_q)) * e

/-- C3 over a ring: the inverse electron word. -/
theorem tau_electron_invR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauD3R q (Ring.inverse q ^ 3)
        (inv21R q (r21aR q) * inv21R q (r21bR q) * inv21R q (r21aR q)) =
      (q ^ 4 + 1) * Ring.inverse (q ^ 3 * (q ^ 2 + 1) ^ 2) := by
  rw [inv21R_r21aR, inv21R_r21bR]
  unfold tauD3R
  rw [y3R_closed q hq hq2, y21R_closed q hq hq2, Ring.mul_inverse_rev, ← Ring.inverse_pow,
    ← Ring.inverse_pow]
  simp only [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val',
    Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.head_fin_const]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  generalize Ring.inverse (q ^ 2 + 1) = T at *
  generalize Ring.inverse q = i_q at *
  · linear_combination (-i_q^3*(q^2*T + T + 1)) * e2 + (q^2*T^2*(q - i_q)) * e

/-- C4 over a ring: the photon vertex `σ₀σ₁⁻¹`. -/
theorem tau_vertexR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    tauD3R q (q * Ring.inverse q) (r21aR q * inv21R q (r21bR q)) =
      q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  rw [inv21R_r21bR]
  unfold tauD3R
  rw [y3R_closed q hq hq2, y21R_closed q hq hq2, ← Ring.inverse_pow]
  simp only [r21aR, Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val',
    Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.head_fin_const]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  generalize Ring.inverse (q ^ 2 + 1) = T at *
  generalize Ring.inverse q = i_q at *
  · linear_combination (-q^2*i_q^2*(q^2*T + T + 1)) * e2 + (q*(q^4*T^2*i_q + q^3*T^2
      + 2*q^2*T^2*i_q - i_q)) * e

/-- Convention-D Ocneanu weights at `n = 2`, over a ring. -/
noncomputable def y11R (q : R) : R := q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)
noncomputable def y2R (q : R) : R := 1 - y11R q

/-- The `n = 2` Markov moment equations at `z_D = q³/(q²+1)`, over a ring. -/
theorem n2_momentsR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y2R q + y11R q = 1 ∧
      q * y2R q - Ring.inverse q * y11R q = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
  refine ⟨by unfold y2R; ring, ?_⟩
  unfold y2R y11R
  rw [← Ring.inverse_pow]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  generalize Ring.inverse (q ^ 2 + 1) = T at *
  generalize Ring.inverse q = i_q at *
  · linear_combination (-q^2*i_q*(T + 1)) * e2 + (q*(q^2*T^2 + q^2*T - 1)) * e

/-- C1 over a ring: `tr(σ⁻¹) = 1/(q(q²+1))` at `n = 2`. -/
theorem tau2_invR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y2R q * Ring.inverse q + y11R q * (-q) = Ring.inverse (q * (q ^ 2 + 1)) := by
  unfold y2R y11R
  rw [← Ring.inverse_pow, Ring.mul_inverse_rev]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  generalize Ring.inverse (q ^ 2 + 1) = T at *
  generalize Ring.inverse q = i_q at *
  · linear_combination (-i_q*(q^2*T + 1)) * e2 + (q^3*T^2) * e

/-- `T` as a function of `x = q²`, over a ring. -/
noncomputable def TxR (x : R) : R :=
  -(x ^ 6 - 3 * x ^ 5 + 3 * x ^ 4 - 5 * x ^ 3 + 3 * x ^ 2 - 3 * x + 1) * Ring.inverse (x ^ 3)

theorem tpoly_eq_txR (q : R) : TpolyR q = TxR (q ^ 2) := by
  unfold TpolyR TxR
  rw [← pow_mul]
  ring

end RingForm

section GenericField

variable {R : Type*} [Field R]

/-- `σ⁻¹ = σ - h` in the `(2,1)` representation, `h = q - q⁻¹`. -/
def inv21 (q : R) (M : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  M - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) R)

theorem inv21_eq_R (q : R) (M : Matrix (Fin 2) (Fin 2) R) : inv21 q M = inv21R q M := by
  simp [inv21, inv21R, Ring.inverse_eq_inv']

theorem r21a_mul_inv (q : R) (hq : q ≠ 0) : r21a q * inv21 q (r21a q) = 1 := by
  rw [r21a_eq_R, inv21_eq_R]; exact r21aR_mul_inv q (isUnit_iff_ne_zero.mpr hq)

theorem r21b_mul_inv (q : R) (hq : q ≠ 0) : r21b q * inv21 q (r21b q) = 1 := by
  rw [r21b_eq_R, inv21_eq_R]; exact r21bR_mul_inv q (isUnit_iff_ne_zero.mpr hq)

theorem inv21_r21a (q : R) : inv21 q (r21a q) = !![q⁻¹, 1; 0, -q] := by
  rw [inv21_eq_R, r21a_eq_R, inv21R_r21aR]; simp [Ring.inverse_eq_inv']

theorem inv21_r21b (q : R) : inv21 q (r21b q) = !![-q, 0; 1, q⁻¹] := by
  rw [inv21_eq_R, r21b_eq_R, inv21R_r21bR]; simp [Ring.inverse_eq_inv']

/-- The convention-D trace on `H₃`: `y₃ χ₃ + y₂₁ χ₂₁` (`y_(1³) = 0`). -/
def tauD3 (q c3 : R) (M : Matrix (Fin 2) (Fin 2) R) : R := y3 q * c3 + y21 q * M.trace

theorem tauD3_eq_R (q c3 : R) (M : Matrix (Fin 2) (Fin 2) R) : tauD3 q c3 M = tauD3R q c3 M := by
  simp only [tauD3, tauD3R, y3_eq_R, y21_eq_R]

/-- C3: the electron word `σ₀σ₁σ₀`. -/
theorem tau_electron (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tauD3 q (q ^ 3) (r21a q * r21b q * r21a q) = q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 := by
  rw [tauD3_eq_R, r21a_eq_R, r21b_eq_R, tau_electronR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)]
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv]

/-- C3: the inverse electron word. -/
theorem tau_electron_inv (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tauD3 q (q⁻¹ ^ 3) (inv21 q (r21a q) * inv21 q (r21b q) * inv21 q (r21a q)) =
      (q ^ 4 + 1) / (q ^ 3 * (q ^ 2 + 1) ^ 2) := by
  have h := tau_electron_invR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)
  simp only [Ring.inverse_eq_inv'] at h
  rw [inv21_eq_R, inv21_eq_R, r21a_eq_R, r21b_eq_R, tauD3_eq_R, h, div_eq_mul_inv]

/-- C4: the photon vertex `σ₀σ₁⁻¹`. -/
theorem tau_vertex (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tauD3 q (q * q⁻¹) (r21a q * inv21 q (r21b q)) = q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  have h := tau_vertexR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)
  simp only [Ring.inverse_eq_inv'] at h
  rw [inv21_eq_R, r21a_eq_R, r21b_eq_R, tauD3_eq_R, h, div_eq_mul_inv]

/-! ### n = 2 -/

/-- Convention-D Ocneanu weights at `n = 2`. -/
def y11 (q : R) : R := q ^ 2 / (q ^ 2 + 1) ^ 2
def y2 (q : R) : R := 1 - y11 q

theorem y11_eq_R (q : R) : y11 q = y11R q := by
  simp only [y11, y11R, Ring.inverse_eq_inv', div_eq_mul_inv]
theorem y2_eq_R (q : R) : y2 q = y2R q := by simp only [y2, y2R, y11_eq_R]

/-- The weights solve the `n = 2` Markov moment equations at `z_D = q³/(q²+1)`. -/
theorem n2_moments (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    y2 q + y11 q = 1 ∧ q * y2 q - q⁻¹ * y11 q = q ^ 3 / (q ^ 2 + 1) := by
  have h := n2_momentsR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)
  simp only [Ring.inverse_eq_inv'] at h
  rw [y2_eq_R, y11_eq_R]
  simpa only [div_eq_mul_inv] using h

/-- C1: `tr(σ⁻¹) = 1/(q(q²+1))` at `n = 2`. -/
theorem tau2_inv (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    y2 q * q⁻¹ + y11 q * (-q) = 1 / (q * (q ^ 2 + 1)) := by
  have h := tau2_invR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)
  simp only [Ring.inverse_eq_inv'] at h
  rw [y2_eq_R, y11_eq_R]
  simpa only [one_div] using h

/-- `T` as a rational function of `x = q²`. -/
def Tx (x : R) : R :=
  -(x ^ 6 - 3 * x ^ 5 + 3 * x ^ 4 - 5 * x ^ 3 + 3 * x ^ 2 - 3 * x + 1) / x ^ 3

theorem Tx_eq_R (x : R) : Tx x = TxR x := by
  simp only [Tx, TxR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem tpoly_eq_tx (q : R) (hq : q ≠ 0) : Tpoly q = Tx (q ^ 2) := by
  rw [Tpoly_eq_R, Tx_eq_R]; exact tpoly_eq_txR q

end GenericField

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The weight of `E₀` in the units `m_e/ℏ_q²`: `w(q) = (q - 1) / q ^ 3`. -/
def w (q : K) : K := (q - 1) / q ^ 3

/-- A function of `q` that agrees with `w` on `q > 1` must agree at `q = 2`. -/
theorem not_weight_of_two (f : K → K) (h2 : f 2 ≠ 1 / 8) : ¬ ∀ q : K, 1 < q → f q = w q := by
  intro h
  apply h2
  rw [h 2 (by norm_num)]
  unfold w
  norm_num

theorem c1_not_weight : ¬ ∀ q : K, 1 < q → 1 / (q * (q ^ 2 + 1)) = w q :=
  not_weight_of_two (fun q => 1 / (q * (q ^ 2 + 1))) (by norm_num)

theorem c2a_not_weight : ¬ ∀ q : K, 1 < q → 1 - q ^ 2 / (q ^ 2 + 1) ^ 2 = w q :=
  not_weight_of_two (fun q => 1 - q ^ 2 / (q ^ 2 + 1) ^ 2) (by norm_num)

theorem c2b_not_weight : ¬ ∀ q : K, 1 < q → q ^ 2 / (q ^ 2 + 1) ^ 2 = w q :=
  not_weight_of_two (fun q => q ^ 2 / (q ^ 2 + 1) ^ 2) (by norm_num)

theorem c3a_not_weight : ¬ ∀ q : K, 1 < q → q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 = w q :=
  not_weight_of_two (fun q => q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2) (by norm_num)

theorem c3b_not_weight : ¬ ∀ q : K, 1 < q → (q ^ 4 + 1) / (q ^ 3 * (q ^ 2 + 1) ^ 2) = w q :=
  not_weight_of_two (fun q => (q ^ 4 + 1) / (q ^ 3 * (q ^ 2 + 1) ^ 2)) (by norm_num)

theorem c4b_not_weight : ¬ ∀ q : K, 1 < q → 1 + (Tpoly q - 3) / (q + q⁻¹) ^ 2 = w q :=
  not_weight_of_two (fun q => 1 + (Tpoly q - 3) / (q + q⁻¹) ^ 2) (by unfold Tpoly; norm_num)

/-- Rational sign change of `Tx`: `Tx(247/100) > 0` and `Tx(248/100) < 0`. -/
theorem tx_sign_change_rat :
    0 < Tx (247 / 100 : K) ∧ Tx (248 / 100 : K) < 0 := by
  unfold Tx
  constructor <;> norm_num

/-- Root-parameterized `Tpoly` sign change (`owner-rulings.md:231`): for `a² = 247/100` and
`b² = 248/100`, `0 < Tpoly a` and `Tpoly b < 0`. -/
theorem t_sign_change_of_sq {a b : K} (ha : a ^ 2 = 247 / 100) (hb : b ^ 2 = 248 / 100) :
    0 < Tpoly a ∧ Tpoly b < 0 := by
  have ha0 : a ≠ 0 := by
    intro h0; rw [h0] at ha; norm_num at ha
  have hb0 : b ≠ 0 := by
    intro h0; rw [h0] at hb; norm_num at hb
  rw [tpoly_eq_tx a ha0, tpoly_eq_tx b hb0, ha, hb]
  exact tx_sign_change_rat

end OrderedField

end QOU.QBeta.E0WeightCandidates
