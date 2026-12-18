import Mathlib.Analysis.SpecialFunctions.Log.Deriv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Quantum pressure of a single knot (bean `qou-2k68`, owner card P1, 2026-11-30)

`def:quantum-pressure` defines `P_q = -∂F_q/∂V_q` at fixed `T_q = ℏ_q`, with `F_q = -T_q ln Z_q`.
`def:quantum-ideal-gas-law` states `P_q V_q = N T_q` for `N` non-interacting knots whose
single-fibre partition function does not depend on `V_q`, but its Lean sibling takes that equation of
state as a hypothesis. For `N = 1` it follows from the definition: a single knot whose action does not
depend on position has `Z(V) = V · w`, `w > 0` the single-fibre weight, so

    F(V) = -T ln(V w),   dF/dV = -T/V,   P = T/V.

This holds for any knot, a photon included. A photon makes the world non-vacuum through its excess
action `tr_M(γ) - 1`, which enters `w` and so `F`, but not the pressure: `w` does not depend on `V`.
The photon's effect on `P` requires a `V`-dependent boundary term, which this file does not supply.
-/

namespace QOU.Transcendental.Information

/-- The single-knot free energy `F(V) = -T ln(V w)` has derivative `-T/V` in the volume. -/
theorem singleKnot_freeEnergy_hasDerivAt {T w V : ℝ} (hw : 0 < w) (hV : 0 < V) :
    HasDerivAt (fun V => -T * Real.log (V * w)) (-(T / V)) V := by
  have hlin : HasDerivAt (fun V : ℝ => V * w) w V := by
    simpa using (hasDerivAt_id V).mul_const w
  have hlog := (Real.hasDerivAt_log (ne_of_gt (mul_pos hV hw))).comp V hlin
  have := hlog.const_mul (-T)
  exact this.congr_deriv (by field_simp)

/-- **Single-knot pressure.** `P = -dF/dV = T/V`, so `P V = T`; with `T = ℏ_q`, `P_q V_q = ℏ_q`. -/
theorem singleKnot_pressure {T w V : ℝ} (hw : 0 < w) (hV : 0 < V) :
    -(deriv (fun V => -T * Real.log (V * w)) V) = T / V ∧
      -(deriv (fun V => -T * Real.log (V * w)) V) * V = T := by
  rw [(singleKnot_freeEnergy_hasDerivAt hw hV).deriv]
  refine ⟨by ring, ?_⟩
  field_simp

/-- The pressure does not depend on the single-fibre weight `w`, so a photon's excess action
(which only changes `w`) does not change it. -/
theorem singleKnot_pressure_indep_weight {T w₁ w₂ V : ℝ} (hw₁ : 0 < w₁) (hw₂ : 0 < w₂)
    (hV : 0 < V) :
    deriv (fun V => -T * Real.log (V * w₁)) V = deriv (fun V => -T * Real.log (V * w₂)) V := by
  rw [(singleKnot_freeEnergy_hasDerivAt hw₁ hV).deriv, (singleKnot_freeEnergy_hasDerivAt hw₂ hV).deriv]

end QOU.Transcendental.Information
