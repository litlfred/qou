import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.Isotropy
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.Lines
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.Smooth
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.AlgebraPair
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.CoordAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.ExistsModelFlag

/-!
# The Lie algebra of `SU(3)` acts on the flag manifold

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.exists_model_algebra`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames MathlibExt.FlagFrame

/-- **The Lie algebra of `SU(3)` maps to the infinitesimal automorphisms of the flag manifold**,
injectively, onto the tangent space, with isotropy of dimension two. -/
theorem exists_model_algebra {Γ' : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G' : Geometry (chartAt E6 charted.base).target (metricAt modelFlag.X.nk charted.base)
      (endoAt modelFlag.X.nk charted.base) Γ') :
    ∃ j' : lieSU3 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap modelFlag.X.nk charted.base Γ' j' ∧
      Function.Injective j' ∧ (Function.Surjective fun a => (j' a).1) ∧
      finrank ℝ (LinearMap.ker (projTangent j')) = 2 := by
  obtain ⟨sF, sL⟩ := contDiffAt_coord
  have c1 (x : C3) (i : Fin 3) : conj3 1 x i = x i := star_star (x i)
  obtain ⟨j', h1, h2, h3⟩ := charted.exists_coord_algebra tensorsNK.isNKMap G' lieSU3 rep3
    (fun a ha => exists_exp ha) coordT sF sL
    (by
      rw [mvPt, act, ptQ_zero, ptP_zero, c1, c1]
      exact funext3 (by simp [b0]) (by simp [b0]) (by simp [b2]))
    (fun w => by
      change dact _ _ _ _ 0 w = w
      rw [dact, act, ptQ_zero, ptP_zero, c1, c1, c1, c1]
      exact funext3 (by simp [b0, dP]) (by simp [b0, dP]) (by simp [b2, dQ]))
    eventually_coord (fun a => (line_coord a).1) fun a => (line_coord a).2
  have s2 : star (b2 : C3) = b2 := funext3 (star_zero _) (star_zero _) (star_one _)
  -- the last coordinate, by the skew symmetry
  have k (a : lieSU3) : -conj3 (a : End3) b2 1 = (a : End3) b1 2 := by
    have h4 := a.2.skew b1 b2
    rw [conj3_apply, s2]
    simp [her_eq, b1, b2] at h4 ⊢
    linear_combination -h4
  have col (a : lieSU3) : (j' a).1 = 0 ↔
      (a : End3) b0 1 = 0 ∧ (a : End3) b0 2 = 0 ∧ (a : End3) b1 2 = 0 := by
    rw [← coordT.map_eq_zero_iff, h2, ← k]
    exact ⟨fun h => ⟨congrFun h 0, congrFun h 1, congrFun h 2⟩, fun h => funext3 h.1 h.2.1 h.2.2⟩
  have inj' : Function.Injective j' := (injective_iff_map_eq_zero j').mpr fun a ha => by
    obtain ⟨k1, k2, k3⟩ := (col a).mp (by rw [ha]; rfl)
    obtain ⟨-, k4⟩ := h3 a ha
    have k5 : (a : End3) b2 1 = 0 := by
      rw [← k, conj3_apply] at k3
      rw [s2] at k3
      exact star_eq_zero.mp (neg_eq_zero.mp k3)
    refine Subtype.ext (ContinuousLinearMap.ext fun x => DFunLike.congr_fun
      (IsInfSym.eq_zero a.2 k1 k2 k5 fun w => ?_) x)
    exact ⟨sub_eq_zero.mp (congrFun (k4 w) 0), sub_eq_zero.mp (congrFun (k4 w) 1)⟩
  have sur' : Function.Surjective fun a => (j' a).1 := fun v => by
    refine ⟨lieElt 0 0 (coordT v 0) (coordT v 1) (coordT v 2), coordT.injective ?_⟩
    change coordT (j' _).1 = _
    rw [h2, k]
    change ![infSym _ _ _ _ _ b0 1, infSym _ _ _ _ _ b0 2, infSym _ _ _ _ _ b1 2] = _
    rw [infSym_b0, infSym_b1]
    exact funext3 rfl rfl rfl
  exact ⟨j', h1, inj', sur', finrank_isotropy _ col⟩

end QOU.Eightfold.ButruilleNK.Flag
