import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.AlgebraPair
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.CoordAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.ExistsModelCP3
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.Isotropy
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.Lines
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.Smooth

/-!
# The Lie algebra of `Sp(2)` acts on the twistor space

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.exists_model_algebra`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames MathlibExt.TwistorFrame
open MathlibExt.FlagFrame (funext3)

/-- **The Lie algebra of `Sp(2)` maps to the infinitesimal automorphisms of the twistor space**,
injectively, onto the tangent space, with isotropy of dimension four. -/
theorem exists_model_algebra {Γ' : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G' : Geometry (chartAt E6 charted.base).target (metricAt modelCP3.X.nk charted.base)
      (endoAt modelCP3.X.nk charted.base) Γ') :
    ∃ j' : lieSp2 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap modelCP3.X.nk charted.base Γ' j' ∧
      Function.Injective j' ∧ (Function.Surjective fun a => (j' a).1) ∧
      finrank ℝ (LinearMap.ker (projTangent j')) = 4 := by
  obtain ⟨sF, sL⟩ := contDiffAt_coord
  obtain ⟨j', h1, h2, h3⟩ := charted.exists_coord_algebra tensorsNK.isNKMap G' lieSp2 rep4
    (fun a ha => exists_exp ha) coordT sF sL
    (funext3 (by simp [mvPt, actZ, ptZ_zero, e0]) (by simp [mvPt, actZ, ptZ_zero, e0])
      (by simp [mvPt, actZ, ptZ_zero, e0]))
    (fun w => funext3 (by simp [mvDiff, dactZ, dZ, e0]) (by simp [mvDiff, dactZ, dZ, e0])
      (by simp [mvDiff, dactZ, dZ, e0]))
    eventually_coord (fun a => (line_coord a).1) fun a => (line_coord a).2
  have col (a : lieSp2) : (j' a).1 = 0 ↔
      (a : End4) e0 1 = 0 ∧ (a : End4) e0 2 = 0 ∧ (a : End4) e0 3 = 0 := by
    rw [← coordT.map_eq_zero_iff, h2]
    exact ⟨fun h => ⟨congrFun h 0, congrFun h 1, congrFun h 2⟩, fun h => funext3 h.1 h.2.1 h.2.2⟩
  have inj' : Function.Injective j' := (injective_iff_map_eq_zero j').mpr fun a ha => by
    obtain ⟨k1, k2, k3⟩ := (col a).mp (by rw [ha]; rfl)
    obtain ⟨-, k4⟩ := h3 a ha
    refine Subtype.ext (ContinuousLinearMap.ext fun x => DFunLike.congr_fun
      (IsInfSym.eq_zero a.2 k1 k2 k3 fun w => ?_) x)
    exact ⟨sub_eq_zero.mp (congrFun (k4 w) 0), sub_eq_zero.mp (congrFun (k4 w) 1),
      sub_eq_zero.mp (congrFun (k4 w) 2)⟩
  have sur' : Function.Surjective fun a => (j' a).1 := fun v => by
    refine ⟨lieElt 0 0 (coordT v 0) (coordT v 1) (coordT v 2) 0, coordT.injective ?_⟩
    change coordT (j' _).1 = _
    rw [h2]
    change ![infSym _ _ _ _ _ _ e0 1, infSym _ _ _ _ _ _ e0 2, infSym _ _ _ _ _ _ e0 3] = _
    rw [infSym_e0]
    exact funext3 rfl rfl rfl
  exact ⟨j', h1, inj', sur', finrank_isotropy _ col⟩

end QOU.Eightfold.ButruilleNK.Twistor
