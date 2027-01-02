import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.InvariantMetric

/-!
# The invariant structure of `S⁶` is unique, step 8 of 9: `invariant_complex`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.invariant_complex`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

variable {S : NKStructure charted.Space}
  (hS : ∀ h : G2, IsNKMap S S fun y : charted.Space => h • y)

include hS in
/-- An invariant almost complex structure is `v ↦ x × v` or its negative. -/
theorem invariant_complex :
    (∀ x v, S.J x v = J₀ v) ∨ ∀ x v, S.J x v = -J₀ v := by
  obtain ⟨c, hc, hg⟩ := invariant_metric hS
  have hdot (g : G2) (hg' : g • charted.o = charted.o) (v w : E6) :
      dotE (fderiv ℝ (charted.move g) 0 v) (fderiv ℝ (charted.move g) 0 w) = dotE v w := by
    have h1 := tensors.g_move g 0 trivial (by
      rw [charted.symm_zero, hg']; exact charted.mem) v w
    have h2 : charted.move g 0 = 0 := by
      rw [ChartedAction.move, charted.symm_zero, hg', charted.zero]
    rw [h2] at h1
    exact ((met_zero _ _).symm.trans h1).trans (met_zero _ _)
  obtain ⟨a, b, h⟩ := bilin_stabiliser (B := dotE.comp (S.J charted.base)) fun g hg' v w => by
    have h1 := (hS (charted.sec charted.base * g * (charted.sec charted.base)⁻¹)).2.2
      charted.base v
    rw [(charted.mfderiv_stabiliser hg').2] at h1
    beta_reduce at h1
    rw [(charted.mfderiv_stabiliser hg').1] at h1
    exact (congrArg (fun t => dotE t (fderiv ℝ (charted.move g) 0 w)) h1.symm).trans
      (hdot g hg' _ _)
  have h1 (v : E6) : S.J charted.base v = a • v + b • J₀ v := dotE_ext fun z => by
    refine (h v z).trans ?_
    simp
  let v₀ : E6 := tl (Pi.single 1 1)
  have h2 := S.J_sq charted.base v₀
  rw [h1, h1, map_add, map_smul, map_smul, J₀_sq] at h2
  have e1 : (a * a - b * b + 1) • v₀ + (2 * (a * b)) • J₀ v₀ = 0 := by
    linear_combination (norm := module) h2
  have e2 := congrFun (congrArg WithLp.ofLp e1) 0
  have e3 := congrFun (congrArg WithLp.ofLp e1) 1
  have e4 : v₀ 0 = 1 ∧ v₀ 1 = 0 ∧ J₀ v₀ 0 = 0 ∧ J₀ v₀ 1 = 1 := by
    have h3 : ins v₀ = Pi.single 1 1 := by rw [ins_tl]; simp
    rw [J₀_apply, h3, tl_apply, tl_apply, cross7_apply]
    simp [crossFun, v₀, tl, ButruilleNK.e1]
  change (a * a - b * b + 1) * v₀ 0 + 2 * (a * b) * J₀ v₀ 0 = 0 at e2
  change (a * a - b * b + 1) * v₀ 1 + 2 * (a * b) * J₀ v₀ 1 = 0 at e3
  rw [e4.1, e4.2.2.1] at e2
  rw [e4.2.1, e4.2.2.2] at e3
  have hb : b ≠ 0 := fun h0 => by
    rw [h0] at e2
    linarith [mul_self_nonneg a]
  have ha : a = 0 := by
    have h3 : a * b = 0 := by linear_combination e3 / 2
    exact (mul_eq_zero.mp h3).resolve_right hb
  rw [ha] at e2
  rcases mul_self_eq_one_iff.mp (by linear_combination -e2 : b * b = 1) with rfl | rfl
  · refine Or.inl fun x v => (invariant_J hS x v).trans ?_
    rw [h1, ha]; module
  · refine Or.inr fun x v => (invariant_J hS x v).trans ?_
    rw [h1, ha]; module

end QOU.Eightfold.ButruilleNK.S6
