import QOU.Core.HermitianFrame
import QOU.Transcendental.MassTheory.IdealTetSimplex.LiftToPt
import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPtSmulLift
import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPtMem
import QOU.Transcendental.MassTheory.IdealTetSimplex.ContinuousLift
import QOU.Transcendental.MassTheory.IdealTetSimplex.ContinuousOnToPt
import QOU.Transcendental.SimplexGluing.Space
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Homeomorph.Defs

/-!
# Ideal tetrahedra as simplices: the homeomorphism of one tetrahedron

A definition; the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone.Frame

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion
open QOU.Core.SimplexGluing

variable (T : Frame)

/-- **A closed ideal tetrahedron is a standard simplex without its vertices.** The point with barycentric
coordinates `t` goes to the ray of `∑ t m • w m • v m (v m)*`. -/
noncomputable def homeo : Point (Fin 4) ℝ 2 ≃ₜ T.Closed where
  toFun t := ⟨⟨toPt (T.mat t.coord), toPt_mem ((T.Q_mat_pos_iff t.nonneg).2 t.card)
      (T.mat_c_pos t.nonneg ((T.Q_mat_pos_iff t.nonneg).2 t.card))⟩, fun k => by
    have hQ := (T.Q_mat_pos_iff t.nonneg).2 t.card
    have hc := T.mat_c_pos t.nonneg hQ
    show 0 ≤ T.l k (lift (toPt _))
    rw [lift_toPt hQ.le hc.ne', map_smul, l_mat]
    exact mul_nonneg (inv_nonneg.2 hc.le) (t.nonneg k)⟩
  invFun p := 
    { coord := fun k => T.l k (lift p.1.1) / ∑ j, T.l j (lift p.1.1)
      nonneg := fun k => div_nonneg (p.2 k) (T.sum_l_pos p).le
      sum_eq := by rw [← Finset.sum_div, div_self (T.sum_l_pos p).ne']
      card := by
        have h : (Finset.univ.filter fun k => T.l k (lift p.1.1) / ∑ j, T.l j (lift p.1.1) ≠ 0) =
            Finset.univ.filter fun k => T.l k (lift p.1.1) ≠ 0 := by
          ext k; simp [(T.sum_l_pos p).ne']
        rw [h, ← T.Q_mat_pos_iff p.2, T.mat_l, Q_lift]
        exact pow_pos p.1.2 2 }
  left_inv t := by
    have hQ := (T.Q_mat_pos_iff t.nonneg).2 t.card
    have hc := T.mat_c_pos t.nonneg hQ
    refine Point.ext (funext fun k => ?_)
    show T.l k (lift (toPt _)) / ∑ j, T.l j (lift (toPt _)) = t.coord k
    simp only [lift_toPt hQ.le hc.ne', map_smul, l_mat, smul_eq_mul, ← Finset.mul_sum, t.sum_eq, mul_one]
    exact mul_div_cancel_left₀ _ (inv_ne_zero hc.ne')
  right_inv p := by
    refine Subtype.ext (Subtype.ext ?_)
    show toPt (T.mat fun k => T.l k (lift p.1.1) / ∑ j, T.l j (lift p.1.1)) = p.1.1
    have h : ∀ (r : ℝ) (X : ℝ × ℂ × ℝ), T.mat (fun k => T.l k X / r) = r⁻¹ • X := by
      intro r X
      conv_rhs => rw [← T.mat_l X]
      simp only [mat, Finset.smul_sum, smul_smul, div_eq_inv_mul, mul_assoc]
    rw [h, toPt_smul_lift (inv_pos.2 (T.sum_l_pos p)) p.1.2]
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    refine continuousOn_toPt.comp_continuous ?_ fun t =>
      (T.mat_c_pos t.nonneg ((T.Q_mat_pos_iff t.nonneg).2 t.card)).ne'
    refine continuous_finset_sum _ fun m _ => Continuous.smul ?_ continuous_const
    exact (continuous_apply m).comp continuous_induced_dom
  continuous_invFun := by
    refine continuous_induced_rng.2 (continuous_pi fun k => ?_)
    have h : ∀ j, Continuous fun p : T.Closed => T.l j (lift p.1.1) := fun j =>
      (T.l j).continuous_of_finiteDimensional.comp (continuous_lift.comp (continuous_subtype_val.comp continuous_subtype_val))
    exact (h k).div (continuous_finset_sum _ fun j _ => h j) fun p => (T.sum_l_pos p).ne'

end QOU.Core.HermitianCone.Frame
