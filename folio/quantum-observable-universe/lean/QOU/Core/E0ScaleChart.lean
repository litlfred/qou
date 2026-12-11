/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Observations.ElectronWeightAdditivity
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The calibrated linear chart over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.Observations.E0ScaleChart`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the limits at `q = 1` and the
`Real.log` pipeline.

Throughout, `/` is read as `* Ring.inverse`, and a hypothesis `x ≠ 0` of the old real statement
is `IsUnit x`. Over a field `Ring.inverse = (·)⁻¹` and `IsUnit x ↔ x ≠ 0`, so each old statement
is the instance `R := ℝ` of the new one.

* `CalibratedLinearChart me eE Λ`: CAL-1 in one pipeline, `Λ q · eE q = m_e` on `q > 1`, with
  `m_e` and the electron weight units.
* `scale_eq`, `value_eq`, `rescale`, `scale_eq_iff`: the unit is `m_e · eE⁻¹`, and it is
  `m_e · w⁻¹` on `q > 1` exactly when the electron weight is `w` there. Over a nontrivial ring
  `scale_eq_iff` needs no hypothesis on `w` (the real statement asked `w q ≠ 0`).
* `hbar`, `e0Weight`, `e0TowerWeight`: `ℏ_q = 1 − q⁻¹`, `q(q−1)`, `q(q−1)(1−ℏ_q²)`; both E₀
  weights vanish at `q = 1`.
* `hbar_sq_ne_e0Weight`, `hbar_sq_ne_e0TowerWeight`, `massChart_ne_e0`, `massChart_ne_e0Tower`,
  `e0_eq_massUnit_mul`: in the mass chart (`eE = ℏ_q²`) the unit is neither E₀ form, over any
  strictly ordered commutative ring.

No `sorry`, no axiom, no measured value.

-- Ref: [leitner2026] nuclear-interactions/energy-scale-planck (rem:energy-scale-planck)
-/

namespace QOU.Transcendental.Observations.E0ScaleChart

open QOU.Observations.ElectronWeightAdditivity

variable {R : Type*} [CommRing R]

/-- `ℏ_q = 1 − q⁻¹`, the inverse read as `Ring.inverse q`. -/
noncomputable def hbar (q : R) : R := 1 - Ring.inverse q

/-- The electron weight that makes `m_e / w` the order-zero `E₀ = m_e/(q(q−1))`. -/
def e0Weight (q : R) : R := q * (q - 1)

/-- The electron weight that makes `m_e / w` the tower-summed `E₀ = m_e/(q(q−1)(1−ℏ_q²))`. -/
noncomputable def e0TowerWeight (q : R) : R := q * (q - 1) * (1 - hbar q ^ 2)

/-- **A linear energy chart calibrated by CAL-1 in one pipeline.** `Λ q`: MeV per categorical
unit; `eE q`: the electron's categorical weight in the same pipeline, a unit on `q > 1`;
CAL-1: `Λ·eE = m_e`, with `m_e` a unit. -/
class CalibratedLinearChart [LT R] (me : R) (eE Λ : R → R) : Prop where
  me_ne : IsUnit me
  electron_ne : ∀ q : R, 1 < q → IsUnit (eE q)
  cal1 : ∀ q : R, 1 < q → Λ q * eE q = me

namespace CalibratedLinearChart

variable [LT R] {me : R} {eE Λ : R → R}

/-- **CAL-1 fixes the unit from the electron's weight.** -/
theorem scale_eq [h : CalibratedLinearChart me eE Λ] {q : R} (hq : 1 < q) :
    Λ q = me * Ring.inverse (eE q) := by
  rw [← h.cal1 q hq, Ring.mul_inverse_cancel_right _ _ (h.electron_ne q hq)]

/-- **Every value is `m_e` times a ratio to the electron.** -/
theorem value_eq [h : CalibratedLinearChart me eE Λ] {q : R} (hq : 1 < q) (x : R) :
    Λ q * x = me * (x * Ring.inverse (eE q)) := by
  rw [scale_eq (h := h) hq]
  ring

/-- **Gauge.** Rescaling the unit by a unit `t` and the weight by `t⁻¹` gives another chart. -/
theorem rescale (h : CalibratedLinearChart me eE Λ) {t : R} (ht : IsUnit t) :
    CalibratedLinearChart me (fun q => eE q * Ring.inverse t) (fun q => t * Λ q) where
  me_ne := h.me_ne
  electron_ne q hq := (h.electron_ne q hq).mul ht.ringInverse
  cal1 q hq := by
    have e : t * Λ q * (eE q * Ring.inverse t) = Λ q * eE q * (t * Ring.inverse t) := by ring
    rw [e, Ring.mul_inverse_cancel _ ht, mul_one]
    exact h.cal1 q hq

/-- Pointwise: in a nontrivial ring, if the unit is `m_e · w⁻¹` at `q > 1` then the electron's
weight is `w` there (and `w` is a unit). -/
theorem eq_of_scale_eq [Nontrivial R] [h : CalibratedLinearChart me eE Λ] {q : R} (hq : 1 < q)
    {w : R} (hΛ : Λ q = me * Ring.inverse w) : eE q = w := by
  by_cases hw : IsUnit w
  · have h1 := h.cal1 q hq
    rw [hΛ] at h1
    have h2 : me * (Ring.inverse w * eE q - 1) = 0 := by linear_combination h1
    have h3 : Ring.inverse w * eE q = 1 := by
      have := congrArg (Ring.inverse me * ·) h2
      simp only [mul_zero, ← mul_assoc, Ring.inverse_mul_cancel _ h.me_ne, one_mul] at this
      linear_combination this
    have h4 : w * (Ring.inverse w * eE q) = w := by rw [h3, mul_one]
    rwa [← mul_assoc, Ring.mul_inverse_cancel _ hw, one_mul] at h4
  · exfalso
    have h1 := h.cal1 q hq
    rw [hΛ, Ring.inverse_non_unit _ hw, mul_zero, zero_mul] at h1
    exact h.me_ne.ne_zero h1.symm

/-- **The unit is `m_e/w` exactly when the electron's weight is `w`.** Over a nontrivial ring no
hypothesis on `w` is needed. -/
theorem scale_eq_iff [Nontrivial R] [h : CalibratedLinearChart me eE Λ] (w : R → R) :
    (∀ q : R, 1 < q → Λ q = me * Ring.inverse (w q)) ↔ (∀ q : R, 1 < q → eE q = w q) := by
  constructor
  · intro hΛ q hq
    exact eq_of_scale_eq (h := h) hq (hΛ q hq)
  · intro hE q hq
    rw [scale_eq (h := h) hq, hE q hq]

end CalibratedLinearChart

/-! ## The two E₀ weights vanish at `q = 1` -/

theorem e0Weight_one : e0Weight (1 : R) = 0 := by unfold e0Weight; ring

theorem e0TowerWeight_one : e0TowerWeight (1 : R) = 0 := by unfold e0TowerWeight; ring

/-- `ℏ_q = (q − 1)·q⁻¹` for a unit `q`. -/
theorem hbar_eq {q : R} (hq : IsUnit q) : hbar q = (q - 1) * Ring.inverse q := by
  unfold hbar
  have h := Ring.mul_inverse_cancel _ hq
  linear_combination -h

/-- `τ_e(1) ≠ 0` in a nontrivial ring where `2` is a unit (there `τ_e(1) = 2⁻¹`). -/
theorem tauE_one_ne [Nontrivial R] (h2 : IsUnit (2 : R)) : tauE (1 : R) ≠ 0 := by
  have h4 : IsUnit (((1 : R) ^ 2 + 1) ^ 2) := by
    rw [show ((1 : R) ^ 2 + 1) ^ 2 = 2 * 2 by ring]; exact h2.mul h2
  have hc := Ring.mul_inverse_cancel _ h4
  intro h0
  unfold tauE at h0
  have : (2 : R) * (2 * Ring.inverse (((1 : R) ^ 2 + 1) ^ 2)) = 1 := by
    rw [show ((1 : R) ^ 2 + 1) ^ 2 = 2 * 2 by ring] at hc ⊢; linear_combination hc
  rw [show (2 : R) * Ring.inverse (((1 : R) ^ 2 + 1) ^ 2) = 0 by
    linear_combination h0] at this
  simp at this

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- For a unit `q > 1`, `0 < ℏ_q < 1`. -/
theorem hbar_pos_lt_one {q : R} (hq : 1 < q) (hu : IsUnit q) : 0 < hbar q ∧ hbar q < 1 := by
  have hqu := Ring.mul_inverse_cancel _ hu
  set u := Ring.inverse q
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hu0 : 0 < u := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  have hu1 : u < 1 := by nlinarith
  unfold hbar
  constructor <;> linarith

theorem e0Weight_ne {q : R} (hq : 1 < q) : e0Weight q ≠ 0 := by
  unfold e0Weight
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have h1 : 0 < q - 1 := sub_pos.2 hq
  exact (mul_pos h0 h1).ne'

theorem e0TowerWeight_ne {q : R} (hq : 1 < q) (hu : IsUnit q) : e0TowerWeight q ≠ 0 := by
  obtain ⟨h0, h1⟩ := hbar_pos_lt_one hq hu
  have hs : 0 < 1 - hbar q ^ 2 := by nlinarith
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq1 : 0 < q - 1 := sub_pos.2 hq
  unfold e0TowerWeight
  exact (mul_pos (mul_pos hq0 hq1) hs).ne'

/-! ## The mass-formula chart: electron weight `ℏ_q²` -/

/-- At every `q > 1`, `ℏ_q² ≠ q(q−1)`. (If `q` is not a unit, `ℏ_q = 1`, and `q(q−1) = 1`
would make `q` a unit.) -/
theorem hbar_sq_ne_e0Weight {q : R} (hq : 1 < q) : hbar q ^ 2 ≠ e0Weight q := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq1 : 0 < q - 1 := sub_pos.2 hq
  unfold e0Weight
  by_cases hu : IsUnit q
  · rw [hbar_eq hu]
    have hqu := Ring.mul_inverse_cancel _ hu
    set u := Ring.inverse q
    intro h
    -- multiply by q²: (q-1)² = q³(q-1), i.e. (q-1)(q-1-q³) = 0
    have e : q ^ 2 * ((q - 1) * u) ^ 2 = (q - 1) ^ 2 := by
      rw [show q ^ 2 * ((q - 1) * u) ^ 2 = (q - 1) ^ 2 * (q * u) ^ 2 by ring, hqu]; ring
    have h' : (q - 1) * ((q - 1) - q ^ 3) = 0 := by
      linear_combination q ^ 2 * h - e
    rcases mul_eq_zero.mp h' with h1 | h1
    · linarith
    · have hc : q - 1 < q * q ^ 2 := by nlinarith
      nlinarith
  · rw [hbar, Ring.inverse_non_unit _ hu, sub_zero, one_pow]
    intro h
    exact hu (IsUnit.of_mul_eq_one (a := q) (q - 1) h.symm)

/-- At every `q > 1`, `ℏ_q² ≠ q(q−1)(1−ℏ_q²)`. -/
theorem hbar_sq_ne_e0TowerWeight {q : R} (hq : 1 < q) : hbar q ^ 2 ≠ e0TowerWeight q := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq1 : 0 < q - 1 := sub_pos.2 hq
  unfold e0TowerWeight
  by_cases hu : IsUnit q
  · rw [hbar_eq hu]
    have hqu := Ring.mul_inverse_cancel _ hu
    set u := Ring.inverse q
    intro h
    -- multiply by q²: (q-1)² = q(q-1)(2q-1), i.e. (q-1)·(2q² - 2q + 1) = 0
    have e : q ^ 2 * ((q - 1) * u) ^ 2 = (q - 1) ^ 2 := by
      rw [show q ^ 2 * ((q - 1) * u) ^ 2 = (q - 1) ^ 2 * (q * u) ^ 2 by ring, hqu]; ring
    have h' : (q - 1) * (2 * q ^ 2 - 2 * q + 1) = 0 := by
      linear_combination (-1 : R) * q ^ 2 * h + (1 + q * (q - 1)) * e
    rcases mul_eq_zero.mp h' with h1 | h1
    · linarith
    · nlinarith [sq_nonneg (q - 1)]
  · rw [hbar, Ring.inverse_non_unit _ hu, sub_zero, one_pow, sub_self, mul_zero]
    exact one_ne_zero

theorem massChart_ne_e0 {me : R} {Λ : R → R}
    [h : CalibratedLinearChart me (fun q => hbar q ^ 2) Λ] :
    ¬ ∀ q : R, 1 < q → Λ q = me * Ring.inverse (e0Weight q) := by
  rw [CalibratedLinearChart.scale_eq_iff (h := h) e0Weight]
  intro hE
  have h2 : (1 : R) < 2 := one_lt_two
  exact hbar_sq_ne_e0Weight h2 (hE 2 h2)

theorem massChart_ne_e0Tower {me : R} {Λ : R → R}
    [h : CalibratedLinearChart me (fun q => hbar q ^ 2) Λ] :
    ¬ ∀ q : R, 1 < q → Λ q = me * Ring.inverse (e0TowerWeight q) := by
  rw [CalibratedLinearChart.scale_eq_iff (h := h) e0TowerWeight]
  intro hE
  have h2 : (1 : R) < 2 := one_lt_two
  exact hbar_sq_ne_e0TowerWeight h2 (hE 2 h2)

end Ordered

/-- `Ring.inverse a = b` when `a * b = 1`. -/
private theorem inverse_eq_of_mul_eq_one' {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  simpa using Ring.inverse_unit (Units.mkOfMulEqOne a b h)

/-- **In the mass chart E₀ is the value of the weight `ℏ_q/q²`, not the unit.** -/
theorem e0_eq_massUnit_mul [LT R] {me : R} {Λ : R → R}
    [h : CalibratedLinearChart me (fun q => hbar q ^ 2) Λ] {q : R} (hq : 1 < q)
    (hu : IsUnit q) :
    me * Ring.inverse (e0Weight q) = Λ q * (hbar q * Ring.inverse (q ^ 2)) := by
  have hE : IsUnit (hbar q ^ 2) := h.electron_ne q hq
  have hb : IsUnit (hbar q) := (isUnit_pow_iff two_ne_zero).1 hE
  rw [hbar_eq hu] at hb
  have hq1 : IsUnit (q - 1) := (IsUnit.mul_iff.1 hb).1
  rw [CalibratedLinearChart.scale_eq (h := h) hq]
  rw [hbar_eq hu]
  unfold e0Weight
  have hqu := Ring.mul_inverse_cancel _ hu
  have hvu := Ring.mul_inverse_cancel _ hq1
  set u := Ring.inverse q
  set v := Ring.inverse (q - 1)
  rw [inverse_eq_of_mul_eq_one' (a := q * (q - 1)) (b := u * v)
      (by rw [show q * (q - 1) * (u * v) = (q * u) * ((q - 1) * v) by ring, hqu, hvu, one_mul]),
    inverse_eq_of_mul_eq_one' (a := ((q - 1) * u) ^ 2) (b := (v * q) ^ 2)
      (by rw [show ((q - 1) * u) ^ 2 * (v * q) ^ 2 = ((q - 1) * v) ^ 2 * (q * u) ^ 2 by ring,
        hqu, hvu]; ring),
    inverse_eq_of_mul_eq_one' (a := q ^ 2) (b := u ^ 2)
      (by rw [show q ^ 2 * u ^ 2 = (q * u) ^ 2 by ring, hqu]; ring)]
  linear_combination (-(me * v * u)) * hvu + (-(me * v * u * ((q - 1) * v) * (1 + q * u))) * hqu

end QOU.Transcendental.Observations.E0ScaleChart
