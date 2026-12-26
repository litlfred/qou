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

section GenericField

variable {R : Type*} [Field R]

/-- `σ⁻¹ = σ - h` in the `(2,1)` representation, `h = q - q⁻¹`. -/
def inv21 (q : R) (M : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  M - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) R)

theorem r21a_mul_inv (q : R) (hq : q ≠ 0) : r21a q * inv21 q (r21a q) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21a, inv21, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (1) * eq0
  · ring
  · linear_combination (1) * eq0

theorem r21b_mul_inv (q : R) (hq : q ≠ 0) : r21b q * inv21 q (r21b q) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21b, inv21, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (1) * eq0
  · ring
  · linear_combination (1) * eq0

theorem inv21_r21a (q : R) : inv21 q (r21a q) = !![q⁻¹, 1; 0, -q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [inv21, r21a]; ring

theorem inv21_r21b (q : R) : inv21 q (r21b q) = !![-q, 0; 1, q⁻¹] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [inv21, r21b]; ring

/-- The convention-D trace on `H₃`: `y₃ χ₃ + y₂₁ χ₂₁` (`y_(1³) = 0`). -/
def tauD3 (q c3 : R) (M : Matrix (Fin 2) (Fin 2) R) : R := y3 q * c3 + y21 q * M.trace

/-- C3: the electron word `σ₀σ₁σ₀`. -/
theorem tau_electron (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tauD3 q (q ^ 3) (r21a q * r21b q * r21a q) = q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 := by
  have hs : q + q⁻¹ ≠ 0 := by
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by
      rw [eq_div_iff hq]; linear_combination mul_inv_cancel₀ hq
    rw [this]; exact div_ne_zero hq2 hq
  unfold tauD3 y3 y21
  simp [r21a, r21b, Matrix.trace_fin_two]
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try have eq2 := mul_inv_cancel₀ hq2
  all_goals try have eqs := mul_inv_cancel₀ hs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
  all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
  all_goals try subst hST
  · linear_combination (q^2*(q^6*T^2*q⁻¹ + q^5*T^2 + 2*q^4*T^2*q⁻¹ + 2*q^3*T^2
      + q^2*T^2*q⁻¹ - q^2*q⁻¹ - q + T^2*q⁻¹)) * eq0 + (-q^5*q⁻¹^2*(q^2*T + T + 1)) * eq2

/-- C3: the inverse electron word. -/
theorem tau_electron_inv (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tauD3 q (q⁻¹ ^ 3) (inv21 q (r21a q) * inv21 q (r21b q) * inv21 q (r21a q)) =
      (q ^ 4 + 1) / (q ^ 3 * (q ^ 2 + 1) ^ 2) := by
  have hs : q + q⁻¹ ≠ 0 := by
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by
      rw [eq_div_iff hq]; linear_combination mul_inv_cancel₀ hq
    rw [this]; exact div_ne_zero hq2 hq
  rw [inv21_r21a, inv21_r21b]
  unfold tauD3 y3 y21
  simp [Matrix.trace_fin_two]
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try have eq2 := mul_inv_cancel₀ hq2
  all_goals try have eqs := mul_inv_cancel₀ hs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
  all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
  all_goals try subst hST
  · linear_combination (-q^2*T^2*q⁻¹) * eq0 + (-q⁻¹^3*(q^2*T + T + 1)) * eq2

/-- C4: the photon vertex `σ₀σ₁⁻¹`. -/
theorem tau_vertex (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    tauD3 q (q * q⁻¹) (r21a q * inv21 q (r21b q)) = q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  have hs : q + q⁻¹ ≠ 0 := by
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by
      rw [eq_div_iff hq]; linear_combination mul_inv_cancel₀ hq
    rw [this]; exact div_ne_zero hq2 hq
  rw [inv21_r21b]
  unfold tauD3 y3 y21
  simp [r21a, Matrix.trace_fin_two]
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try have eq2 := mul_inv_cancel₀ hq2
  all_goals try have eqs := mul_inv_cancel₀ hs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
  all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
  all_goals try subst hST
  · linear_combination (q*(q^4*T^2*q⁻¹ + q^3*T^2 + 2*q^2*T^2*q⁻¹ - q⁻¹)) * eq0
      + (-q^2*q⁻¹^2*(q^2*T + T + 1)) * eq2

/-! ### n = 2 -/

/-- Convention-D Ocneanu weights at `n = 2`. -/
def y11 (q : R) : R := q ^ 2 / (q ^ 2 + 1) ^ 2
def y2 (q : R) : R := 1 - y11 q

/-- The weights solve the `n = 2` Markov moment equations at `z_D = q³/(q²+1)`. -/
theorem n2_moments (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    y2 q + y11 q = 1 ∧ q * y2 q - q⁻¹ * y11 q = q ^ 3 / (q ^ 2 + 1) := by
  refine ⟨by unfold y2; ring, ?_⟩
  unfold y2 y11
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try have eq2 := mul_inv_cancel₀ hq2
  all_goals try have eqs := mul_inv_cancel₀ hs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
  all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
  all_goals try subst hST
  · linear_combination (q*(q^2*T^2 + q^2*T - 1)) * eq0 + (-q^2*q⁻¹*(T + 1)) * eq2

/-- C1: `tr(σ⁻¹) = 1/(q(q²+1))` at `n = 2`. -/
theorem tau2_inv (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    y2 q * q⁻¹ + y11 q * (-q) = 1 / (q * (q ^ 2 + 1)) := by
  unfold y2 y11
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try have eq2 := mul_inv_cancel₀ hq2
  all_goals try have eqs := mul_inv_cancel₀ hs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
  all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
  all_goals try subst hST
  · linear_combination (q^3*T^2) * eq0 + (-q⁻¹*(q^2*T + 1)) * eq2

/-- `T` as a rational function of `x = q²`. -/
def Tx (x : R) : R :=
  -(x ^ 6 - 3 * x ^ 5 + 3 * x ^ 4 - 5 * x ^ 3 + 3 * x ^ 2 - 3 * x + 1) / x ^ 3

theorem tpoly_eq_tx (q : R) (hq : q ≠ 0) : Tpoly q = Tx (q ^ 2) := by
  unfold Tpoly Tx
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · ring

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
