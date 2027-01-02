import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.NablaJKosz

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 10 of 11: `invariant_flag`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.invariant_flag`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable {S : NKStructure charted.Space}
  (hS : ∀ h : SU 3, IsNKMap S S fun y : charted.Space => h • y)

include hS in
/-- **The parameters of an invariant strict nearly Kähler structure.** -/
theorem invariant_flag : ∃ c : ℝ, 0 < c ∧ (∀ x v w, S.g x v w = c * metE par₀ 0 v w) ∧
    ((∀ x v, S.J x v = cpxE par₀ 0 v) ∨ ∀ x v, S.J x v = -cpxE par₀ 0 v) := by
  obtain ⟨T, hT, h1, h2⟩ := exists_par hS
  obtain ⟨a, ha, pa⟩ := unit_sign (sq_unit hT.hp).1
  obtain ⟨b, hb, pb⟩ := unit_sign (sq_unit hT.hq).1
  obtain ⟨c, hc, pc⟩ := unit_sign (sq_unit hT.hr).1
  have hk (X w : E6) : kosz T X X w = 0 := by
    rw [← nablaJ_kosz h1 h2 charted.base, S.nearlyKahler]; simp
  have k1 := hk (ofC ![1, 1, 0]) (ofC ![0, 0, -Complex.I])
  have k2 := hk (ofC ![1, 0, 1]) (ofC ![0, Complex.I, 0])
  rw [kosz_eq T pa pb pc, toC_ofC, toC_ofC] at k1 k2
  simp [cubE] at k1 k2
  have e1 : (b - c) * (T.x - T.y - T.z) / 2 = (a + c) * (T.x - T.y + T.z) / 2 := by
    linarith
  have e2 : (b - c) * (T.x - T.y - T.z) / 2 = (a - b) * (T.x + T.y - T.z) / 2 := by
    linarith
  have e0 : (b - c) * (T.x - T.y - T.z) / 2 ≠ 0 := fun h0 => by
    obtain ⟨x, hx⟩ := S.strict
    refine hx (ContinuousLinearMap.ext fun X => ContinuousLinearMap.ext fun v => ?_)
    by_contra hv
    refine ((tensors T hT).pos _ hv).ne' ((nablaJ_kosz h1 h2 x X v _).trans ?_)
    rw [kosz_eq T pa pb pc, ← e1, ← e2, h0]; ring
  obtain ⟨hy, hz, hb', hc'⟩ := par_eq ha hb hc e1 e2 e0
  refine ⟨T.x, hT.hx, fun x v w => ?_, ?_⟩
  · rw [h1]
    change metE T 0 v w = _
    rw [met_zero, met_zero, hy, hz]
    simp only [par₀]; ring
  · have hv (x : charted.Space) (v : E6) : S.J x v = cpxE T 0 v := by rw [h2]; rfl
    rw [hb'] at pb
    rw [hc'] at pc
    rcases ha with rfl | rfl
    · refine Or.inl fun x v => (hv x v).trans (toC_inj ?_)
      rw [cpx_zero, cpx_zero, pa, pb, pc]; simp [par₀]
    · refine Or.inr fun x v => (hv x v).trans (toC_inj ?_)
      rw [toC_neg, cpx_zero, cpx_zero, pa, pb, pc]; simp [par₀]

end QOU.Eightfold.ButruilleNK.Flag
