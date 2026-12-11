import QOU.MassTheory.MTower.ContactSpectralFunctional
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal`
unchanged, in the same namespace, so every downstream name still resolves.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ContactSpectralFunctional

theorem slot_units {q s : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (m : ℕ) :
    IsUnit q ∧ IsUnit (1 + slotEps q m * s) := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  have he := slotEps_pos hq hu m
  exact ⟨hu, isUnit_iff_ne_zero.mpr (by positivity)⟩

theorem slotZ_pos_real {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ) :
    0 < slotZ q s c m :=
  slotZ_pos hq (slot_units hq hs m).1 hs hc m (slot_units hq hs m).2

theorem slotZ_le_real {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 ≤ c) (m : ℕ) :
    slotZ q s c m ≤ c * slotEps q m :=
  slotZ_le hq (slot_units hq hs m).1 hs hc m (slot_units hq hs m).2

end QOU.MassTheory.MTower.ContactSpectralFunctional

