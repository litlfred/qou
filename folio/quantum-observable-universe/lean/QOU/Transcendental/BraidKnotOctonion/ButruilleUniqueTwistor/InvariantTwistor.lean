import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor.NablaJKosz

/-!
# Step 6 of 7: `invariant_twistor`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.invariant_twistor`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  sq_unit unit_sign form_line form_off planar_map)

variable {S : NKStructure charted.Space}
  (hS : ∀ h : Sp2, IsNKMap S S fun y : charted.Space => h • y)

include hS in
/-- **The parameters of an invariant strict nearly Kähler structure.** -/
theorem invariant_twistor : ∃ c : ℝ, 0 < c ∧ (∀ x v w, S.g x v w = c * metE par₀ 0 v w) ∧
    ((∀ x v, S.J x v = cpxE par₀ 0 v) ∨ ∀ x v, S.J x v = -cpxE par₀ 0 v) := by
  obtain ⟨T, hT, h1, h2⟩ := exists_par hS
  obtain ⟨a, ha, pa⟩ := unit_sign (sq_unit hT.hp).1
  obtain ⟨b, hb, pb⟩ := unit_sign (sq_unit hT.hq).1
  have hk (X w : E6) : kosz T X X w = 0 := by
    rw [← nablaJ_kosz h1 h2 charted.base, S.nearlyKahler]; simp
  have k1 := hk (ofC ![1, 1, 0]) (ofC ![0, 0, Complex.I])
  rw [kosz_eq T pa pb, toC_ofC, toC_ofC] at k1
  simp [cubT] at k1
  have e1 : 2 * b * (T.x - T.y) = T.x * (a - b) := by linarith
  have e0 : T.x * (a - b) ≠ 0 := fun h0 => by
    obtain ⟨x, hx⟩ := S.strict
    refine hx (ContinuousLinearMap.ext fun X => ContinuousLinearMap.ext fun v => ?_)
    by_contra hv
    refine ((tensors T hT).pos _ hv).ne' ((nablaJ_kosz h1 h2 x X v _).trans ?_)
    rw [kosz_eq T pa pb, e1, h0]; ring
  obtain ⟨hy, hb'⟩ := par_eq ha hb e1 e0
  refine ⟨T.x, hT.hx, fun x v w => ?_, ?_⟩
  · rw [h1]
    change metE T 0 v w = _
    rw [met_zero, met_zero, hy]
    simp only [par₀]; ring
  · have hv (x : charted.Space) (v : E6) : S.J x v = cpxE T 0 v := by rw [h2]; rfl
    rw [hb'] at pb
    rcases ha with rfl | rfl
    · refine Or.inl fun x v => (hv x v).trans (toC_inj ?_)
      rw [cpx_zero, cpx_zero, pa, pb]; simp [par₀]
    · refine Or.inr fun x v => (hv x v).trans (toC_inj ?_)
      rw [toC_neg, cpx_zero, cpx_zero, pa, pb]; simp [par₀]

end QOU.Eightfold.ButruilleNK.Twistor
