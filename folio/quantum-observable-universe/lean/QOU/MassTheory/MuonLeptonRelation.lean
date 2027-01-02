/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.MuonLeptonRelation — the choice behind the muon row

Formal statement of `def:muon-lepton-relation`, a choice of the model and not a derived statement. What is
proved about it is in `MuonLawFromThreeChoices.lean` (`prop:muon-law-and-its-unit`).

The muon row evaluates `m_μ / m_e = Vol(4₁) / ħ_q²`, `ħ_q = 1 − q⁻¹`, at the `q₀` fixed by the proton
calibration. The class states that relation over any commutative ring (`Ring.inverse` for
division; over a field this is the quotient form), with the volume `Vol(4₁)` as a
parameter `v` (a period, not an empirical value). It has no instance.
-/

namespace QOU.MassTheory.MuonRelation

/-- `ħ_q = 1 − q⁻¹` (`q⁻¹ = Ring.inverse q`). -/
noncomputable def hbarQ {K : Type*} [CommRing K] (q : K) : K := 1 - Ring.inverse q

/-- **Choice of the model (no instance).** The muon-to-electron mass ratio is `v / ħ_q²`, where `v` is the
hyperbolic volume of the figure-eight knot `4₁`. -/
class MuonLeptonRelation {K : Type*} [CommRing K] (q v mMu mE : K) : Prop where
  /-- `ħ_q` is a unit (over a field: `ħ_q ≠ 0`). -/
  hbar_unit : IsUnit (hbarQ q)
  relation : mMu = mE * v * Ring.inverse (hbarQ q ^ 2)

/-- Under the relation, `ħ_q² · m_μ = Vol(4₁) · m_e`. -/
theorem hbar_sq_mul_mMu {K : Type*} [CommRing K] {q v mMu mE : K}
    [h : MuonLeptonRelation q v mMu mE] : hbarQ q ^ 2 * mMu = v * mE := by
  have e := Ring.mul_inverse_cancel _ (h.hbar_unit.pow 2)
  rw [h.relation]
  linear_combination (mE * v) * e

end QOU.MassTheory.MuonRelation
