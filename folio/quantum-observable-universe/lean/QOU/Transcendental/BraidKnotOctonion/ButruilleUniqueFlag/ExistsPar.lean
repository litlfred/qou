import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.EndoTorus

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 8 of 11: `exists_par`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.exists_par`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable {S : NKStructure charted.Space}
  (hS : ∀ h : SU 3, IsNKMap S S fun y : charted.Space => h • y)

include hS in
/-- An invariant strict nearly Kähler structure belongs to the family. -/
theorem exists_par : ∃ (T : Par) (hT : T.Good), (S.g = fun _ => (tensors T hT).g 0) ∧
    S.J = fun _ => (tensors T hT).J 0 := by
  have st {g : SU 3} (hg : g ∈ torusSU3) := charted.mfderiv_stabiliser ((stabiliser g).mpr hg)
  obtain ⟨x, y, z, hB⟩ := form_torus (S.g_symm charted.base) fun g hg v w => by
    have h1 := (hS (charted.sec charted.base * g * (charted.sec charted.base)⁻¹)).2.1
      charted.base v w
    rw [(st hg).2] at h1
    beta_reduce at h1
    rw [(st hg).1] at h1
    exact h1
  obtain ⟨p, q, r, hA⟩ := endo_torus (A := S.J charted.base) fun g hg v => by
    have h1 := (hS (charted.sec charted.base * g * (charted.sec charted.base)⁻¹)).2.2
      charted.base v
    rw [(st hg).2] at h1
    beta_reduce at h1
    rw [(st hg).1] at h1
    exact h1.symm
  have hB := hB p q r
  have hA := hA x y z
  have pos (i : Fin 3) : 0 < metE ⟨x, y, z, p, q, r⟩ 0 (inC i 1) (inC i 1) := by
    rw [← hB]
    refine S.g_pos _ _ fun h => ?_
    have h1 := congrFun (congrArg toC h) i
    rw [toC_inC, toC_zero] at h1
    simp at h1
  have sq (v : E6) : toC (cpxE ⟨x, y, z, p, q, r⟩ 0 (cpxE ⟨x, y, z, p, q, r⟩ 0 v)) = -toC v := by
    rw [← hA, ← hA, S.J_sq, toC_neg]
  have unit {p : ℂ} (h : p * p = -1) : p = Complex.I ∨ p = -Complex.I := by
    obtain ⟨a, rfl | rfl, h2⟩ := unit_sign h
    · exact Or.inl (h2.trans (by simp))
    · exact Or.inr (h2.trans (by simp))
  have hT : Par.Good ⟨x, y, z, p, q, r⟩ := by
    refine ⟨?_, ?_, ?_, unit ?_, unit ?_, unit ?_⟩
    · have h := pos 0
      rw [met_zero, toC_inC] at h; simpa using h
    · have h := pos 1
      rw [met_zero, toC_inC] at h; simpa using h
    · have h := pos 2
      rw [met_zero, toC_inC] at h; simpa using h
    · have h := congrFun (sq (inC 0 1)) 0
      rw [cpx_zero, cpx_zero, toC_inC] at h; simpa using h
    · have h := congrFun (sq (inC 1 1)) 1
      rw [cpx_zero, cpx_zero, toC_inC] at h; simpa using h
    · have h := congrFun (sq (inC 2 1)) 2
      rw [cpx_zero, cpx_zero, toC_inC] at h; simpa using h
  exact ⟨_, hT, funext fun x => ContinuousLinearMap.ext fun v => ContinuousLinearMap.ext fun w =>
    (invariant_g hS x v w).trans (hB v w),
    funext fun x => ContinuousLinearMap.ext fun v => (invariant_J hS x v).trans (hA v)⟩

end QOU.Eightfold.ButruilleNK.Flag
