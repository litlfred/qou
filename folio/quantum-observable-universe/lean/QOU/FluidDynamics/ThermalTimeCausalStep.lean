import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import QOU.Core.CausalGlideAndSpiroidOpening
import QOU.FluidDynamics.CalibrationLengths

/-!
# Thermal time on the causal step: `τ² P = q` as a null ray of the causal cone

Ring-first over a commutative ring, no fractions, no order, no measured value.

`QOU.FluidDynamics.CalibrationLengths.thermalTime_sq_mul_reebPressure` proves `τ² P = q` for the
thermal time `τ` (`τ ħ_q = 1`) and the Reeb pressure `P = q + q⁻¹ − 2`.
`QOU.Core.CausalGlideAndSpiroidOpening` describes the causal step off the classical point: the
glide `F(s, ε) = s + ε − sε` on `s = ħ_q`, the causal cone `C_q(ω, u) = ω² − (q − 1)² u²`, and the
q-spiroid step `V` with `V³ − 1 = Q (( Q − 2) V − 1)`, `Q = 2 − (q + q⁻¹)`. This file ties the two.

* `causalConeForm_eq_pressure`: `C_q(ω, u) = ω² − q P u²`. The Reeb pressure is the opening of the
  causal cone: the null slope satisfies `(ω/u)² = q P`.
* `causalConeForm_q_thermalTime`: `C_q(q, τ) = q (q − τ² P)` for any `τ`, with no hypothesis on `τ`.
* `thermalTime_sq_mul_pressure_iff_null`: since `q` is a unit, `τ² P = q` holds exactly when
  `(ω, u) = (q, τ)` is a null vector of the causal cone.
* `thermalTime_forward_null_branch`: for the thermal time itself (`τ ħ_q = 1`) the null vector lies
  on the forward branch, `(q − 1) τ = q`.
* `thermalTime_first_step`: on the first causal step `s₁ = F(0, ε) = ε`, `(1 − ε) q₁ = 1`, the
  thermal time `τ₁ ε = 1` satisfies `τ₁² P(q₁) = q₁`, and `(q₁, τ₁)` is forward-null.
* `thermalTime_glide_compose`: thermal times compose along the glide,
  `τ_{s ⊕ ε} (τ_s + τ_ε − 1) = τ_s τ_ε`.
* `thermalTime_iterated_glide`: after `n` glide steps, `τ_n² P(q_n) = q_n` with
  `q_n ∏_{k<n} (1 − ε_k) = 1`.
* `thermalTime_spiroid_defect`: for any `V` in an `R`-algebra with `V² = (Q − 1) V − 1`, the
  period-3 defect measured in thermal time is free of `τ`:
  `τ² (V³ − 1) = q ((q + q⁻¹) V + 1)`.
* `thermal_time_causal_step_statement`: the bundle.
* `no_free_scale_causal_statement`: the statement of `prop:no-free-scale`, item (iv) with its
  causal-cone reading.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ThermalTimeCausalStep

open QOU.Core.CausalGlideAndSpiroidOpening QOU.FluidDynamics.CalibrationLengths

variable {R : Type*} [CommRing R]

/-- The causal cone in terms of the Reeb pressure: `C_q(ω, u) = ω² − q P u²`. -/
theorem causalConeForm_eq_pressure (q qi P ω u : R) (hq : q * qi = 1) (hP : P = q + qi - 2) :
    causalConeForm q ω u = ω ^ 2 - q * P * u ^ 2 := by
  unfold causalConeForm
  rw [hP]
  linear_combination u ^ 2 * hq

/-- `C_q(q, τ) = q (q − τ² P)`, for every `τ`. -/
theorem causalConeForm_q_thermalTime (q qi P t : R) (hq : q * qi = 1) (hP : P = q + qi - 2) :
    causalConeForm q q t = q * (q - t ^ 2 * P) := by
  rw [causalConeForm_eq_pressure q qi P q t hq hP]
  ring

/-- `τ² P = q` exactly when `(q, τ)` is a null vector of the causal cone. -/
theorem thermalTime_sq_mul_pressure_iff_null (q qi P t : R) (hq : q * qi = 1)
    (hP : P = q + qi - 2) : t ^ 2 * P = q ↔ causalConeForm q q t = 0 := by
  rw [causalConeForm_q_thermalTime q qi P t hq hP]
  constructor
  · intro h
    rw [h, sub_self, mul_zero]
  · intro h
    have h' : q - t ^ 2 * P = 0 := by
      linear_combination qi * h - (q - t ^ 2 * P) * hq
    exact (sub_eq_zero.mp h').symm

/-- The thermal time sits on the forward null branch: `q − (q − 1) τ = 0`. -/
theorem thermalTime_forward_null_branch (q b t : R) (hb : b * q = q - 1) (ht : t * b = 1) :
    q - (q - 1) * t = 0 := by
  linear_combination t * hb - q * ht

/-- **First causal step.** With `s₁ = F(0, ε) = ε`, `(1 − ε) q₁ = 1` and thermal time `τ₁ ε = 1`:
`τ₁² (q₁ + (1 − ε) − 2) = q₁`, and `(q₁, τ₁)` is null on the forward branch. -/
theorem thermalTime_first_step (ε q₁ t : R) (hq₁ : (1 - ε) * q₁ = 1) (ht : t * ε = 1) :
    formalGlide 0 ε = ε ∧
      t ^ 2 * (q₁ + (1 - ε) - 2) = q₁ ∧
      q₁ - (q₁ - 1) * t = 0 ∧
      causalConeForm q₁ q₁ t = 0 := by
  have hq : q₁ * (1 - ε) = 1 := by rw [mul_comm]; exact hq₁
  have hb : ε * q₁ = q₁ - 1 := by
    rw [first_step_q_sub_one hq₁]; ring
  have hτ : t ^ 2 * (q₁ + (1 - ε) - 2) = q₁ :=
    thermalTime_sq_mul_reebPressure q₁ (1 - ε) ε _ t hq hb rfl ht
  refine ⟨formalGlide_zero_left ε, hτ, thermalTime_forward_null_branch q₁ ε t hb ht, ?_⟩
  exact (thermalTime_sq_mul_pressure_iff_null q₁ (1 - ε) _ t hq rfl).mp hτ

/-- Thermal times compose along the glide: if `τ_s s = 1`, `τ_ε ε = 1` and `τ F(s, ε) = 1`, then
`τ (τ_s + τ_ε − 1) = τ_s τ_ε`. -/
theorem thermalTime_glide_compose (s ε ts te t : R) (hs : ts * s = 1) (he : te * ε = 1)
    (h : t * formalGlide s ε = 1) : t * (ts + te - 1) = ts * te := by
  unfold formalGlide at h
  linear_combination t * (te * ε - te) * hs + t * (1 - ts) * he + ts * te * h

/-- After `n` glide steps from the classical point, `τ_n² P(q_n) = q_n`, where
`q_n ∏_{k<n} (1 − ε_k) = 1` and `τ_n s_n = 1`. -/
theorem thermalTime_iterated_glide (ε : ℕ → R) (n : ℕ) (qn t : R)
    (hq : qn * ∏ k ∈ Finset.range n, (1 - ε k) = 1) (ht : t * iteratedFormalGlide ε n = 1) :
    t ^ 2 * (qn + ∏ k ∈ Finset.range n, (1 - ε k) - 2) = qn := by
  have h1 := one_sub_iteratedFormalGlide ε n
  have hb : iteratedFormalGlide ε n * qn = qn - 1 := by
    linear_combination -qn * h1 - hq
  exact thermalTime_sq_mul_reebPressure qn _ _ _ t hq hb rfl ht

/-- **The q-spiroid defect in thermal time.** For `V` in an `R`-algebra with the Cayley–Hamilton
relation `V² = (Q − 1) V − 1`, `Q = 2 − (q + q⁻¹)`, and `τ² P = q`:
`V³ − 1 = Q ((Q − 2) V − 1)` and `τ² (V³ − 1) = q ((q + q⁻¹) V + 1)`. -/
theorem thermalTime_spiroid_defect {A : Type*} [Ring A] [Algebra R A] (V : A)
    (q qi P t : R) (hP : P = q + qi - 2) (htP : t ^ 2 * P = q)
    (hV : V ^ 2 = (qBulk q qi - 1) • V - 1) :
    V ^ 3 - 1 = qBulk q qi • ((qBulk q qi - 2) • V - 1) ∧
      (t ^ 2) • (V ^ 3 - 1) = q • ((q + qi) • V + 1) := by
  have h3 : V ^ 3 - 1 = qBulk q qi • ((qBulk q qi - 2) • V - 1) := by
    have e : V ^ 3 = V ^ 2 * V := pow_succ V 2
    rw [e, hV, sub_mul, smul_mul_assoc, one_mul, ← sq, hV]
    module
  refine ⟨h3, ?_⟩
  have hQ : qBulk q qi = -P := by unfold qBulk; rw [hP]; ring
  have hQ2 : qBulk q qi - 2 = -(q + qi) := by unfold qBulk; ring
  rw [h3, hQ2, hQ, smul_smul]
  have : t ^ 2 * -P = -q := by rw [mul_neg, htP]
  rw [this]
  module

/-- **Statement.** Over a commutative ring, with `q q⁻¹ = 1`, `P = q + q⁻¹ − 2` and any `τ`:
(i) the causal cone is `C_q(ω, u) = ω² − q P u²`; (ii) `τ² P = q` iff `(q, τ)` is null;
(iii) on the first causal step `(1 − ε) q₁ = 1`, `τ₁ ε = 1`, the identity `τ₁² P(q₁) = q₁`
holds and `(q₁, τ₁)` is forward-null. -/
theorem thermal_time_causal_step_statement (q qi P t : R) (hq : q * qi = 1)
    (hP : P = q + qi - 2) (ε q₁ t₁ : R) (hq₁ : (1 - ε) * q₁ = 1) (ht₁ : t₁ * ε = 1) :
    (∀ ω u : R, causalConeForm q ω u = ω ^ 2 - q * P * u ^ 2) ∧
      (t ^ 2 * P = q ↔ causalConeForm q q t = 0) ∧
      (formalGlide 0 ε = ε ∧ t₁ ^ 2 * (q₁ + (1 - ε) - 2) = q₁ ∧
        q₁ - (q₁ - 1) * t₁ = 0 ∧ causalConeForm q₁ q₁ t₁ = 0) :=
  ⟨fun ω u => causalConeForm_eq_pressure q qi P ω u hq hP,
    thermalTime_sq_mul_pressure_iff_null q qi P t hq hP,
    thermalTime_first_step ε q₁ t₁ hq₁ ht₁⟩

/-- **Statement of `prop:no-free-scale`**, with item (iv) read on the causal cone:
the conclusion of `no_free_scale_statement`, together with `C_q(ω, u) = ω² − q P u²`,
`τ² P = q ↔ C_q(q, τ) = 0` and
the forward null branch `q − (q − 1) τ = 0`. -/
theorem no_free_scale_causal_statement {A B : Type*} [Ring A] [Algebra R A] [Ring B]
    [Algebra R B]
    (s₀ s₁ : B) (l₀ l₁ : R) (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁)
    (hl₀₁ : (l₀ • s₀) * (l₁ • s₁) * (l₀ • s₀) = (l₁ • s₁) * (l₀ • s₀) * (l₁ • s₁))
    (hfree : ∀ c : R, c • (s₀ * s₁ * s₀) = 0 → c = 0) (hu : IsUnit (l₀ * l₁))
    (s : A) (h h' l : R) (hs : s * s = h • s + 1) (hl : (l • s) * (l • s) = h' • (l • s) + 1)
    (q qi b P t : R) (hq : q * qi = 1) (hhq : h * q = q ^ 2 - 1) (hbq : b * q = q - 1)
    (hP : P = q + qi - 2) (ht : t * b = 1) :
    ((∀ m n k : ℤ, (m + 2 * n - k = 0 ∧ n - k = 0) ↔ (m = -n ∧ k = n)) ∧
      (∀ n : ℤ, -n + 2 * n - 2 * n = -n) ∧
      l₀ = l₁ ∧
      ((l ^ 2 - 1) • (1 : A) = (l * h' - l ^ 2 * h) • s) ∧
      ((∀ a c : R, a • (1 : A) + c • s = 0 → a = 0 ∧ c = 0) →
        (l ^ 2 = 1 ∧ l * h' = l ^ 2 * h) ∧
        ((∀ a c : R, a * c = 0 → a = 0 ∨ c = 0) →
          (l = 1 ∨ l = -1) ∧ (l = -1 → h' = -h ∧ h' * (-q) = (-q) ^ 2 - 1))) ∧
      t ^ 2 * P = q) ∧
      (∀ ω u : R, causalConeForm q ω u = ω ^ 2 - q * P * u ^ 2) ∧
      (t ^ 2 * P = q ↔ causalConeForm q q t = 0) ∧
      q - (q - 1) * t = 0 :=
  ⟨no_free_scale_statement s₀ s₁ l₀ l₁ hb hl₀₁ hfree hu s h h' l hs hl q qi b P t hq hhq hbq hP ht,
    fun ω u => causalConeForm_eq_pressure q qi P ω u hq hP,
    thermalTime_sq_mul_pressure_iff_null q qi P t hq hP,
    thermalTime_forward_null_branch q b t hbq ht⟩

end QOU.FluidDynamics.ThermalTimeCausalStep
