import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Closure of the Bohr model (`rem:bohr-model-closure`)

Hypothesis carrier for the remark (bean qou-prop3b); the block was a conjecture until 2027-01-01.

The class states items (2)–(3) of the remark, and the Coulomb coefficient
`κ = α ħ c` (the former item (4), retired from the page), as hypotheses on GIVEN real
constants: the kinetic coefficient is `τ n²`, the kinetic scale is
`2 mₑ τ = ħ²`, and the Coulomb coefficient is `α ħ c` with
`α = 1/(q [9]_q [10]_q)`. Hypothesis (1), that the kinetic term is the
discrete quantum pressure and the Coulomb term its Green function, is
recorded only as the form of `bohrEnergy`; the identification with the
pressure is not encoded here and stays open.

Positivity of `ħ, mₑ, c` excludes the zero data. The hydrogen level is
then derived, not assumed.
-/

namespace QOU.PredictedSpectra

/-- The symmetric `q`-integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
noncomputable def qIntSym (q : ℝ) (n : ℕ) : ℝ :=
  (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

/-- The scale balance `ℰ(s) = K/s² − κ/s`. -/
noncomputable def bohrEnergy (K κ s : ℝ) : ℝ := K / s ^ 2 - κ / s

/-- **Carrier** for `rem:bohr-model-closure`. -/
-- Ref: [leitner2026] rem:bohr-model-closure
class BohrModelClosure (q ħ mₑ c α τ κ : ℝ) (K : ℕ → ℝ) : Prop where
  hbar_pos : 0 < ħ
  me_pos : 0 < mₑ
  c_pos : 0 < c
  alpha_eq : α = 1 / (q * qIntSym q 9 * qIntSym q 10)
  alpha_pos : 0 < α
  kinetic : ∀ n : ℕ, 1 ≤ n → K n = τ * (n : ℝ) ^ 2
  kinetic_scale : 2 * mₑ * τ = ħ ^ 2
  coulomb : κ = α * ħ * c

/-- Under these hypotheses, the energy at the radius `rₙ = 2Kₙ/κ` is the
    hydrogen level `−α² mₑ c² / (2n²)`. -/
theorem BohrModelClosure.level (q ħ mₑ c α τ κ : ℝ) (K : ℕ → ℝ)
    [h : BohrModelClosure q ħ mₑ c α τ κ K] (n : ℕ) (hn : 1 ≤ n) :
    bohrEnergy (K n) κ (2 * K n / κ) = -(α ^ 2 * mₑ * c ^ 2) / (2 * (n : ℝ) ^ 2) := by
  have hħ := h.hbar_pos; have hm := h.me_pos; have hc := h.c_pos; have hα := h.alpha_pos
  have hτ : τ = ħ ^ 2 / (2 * mₑ) := by
    field_simp; linarith [h.kinetic_scale]
  have hnr : (0 : ℝ) < n := by exact_mod_cast hn
  rw [h.kinetic n hn, h.coulomb, hτ]
  unfold bohrEnergy
  field_simp
  ring

end QOU.PredictedSpectra
