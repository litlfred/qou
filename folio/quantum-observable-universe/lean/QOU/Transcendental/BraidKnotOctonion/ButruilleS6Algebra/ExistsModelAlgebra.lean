import MathlibExt.ThreeSymmetricClassification
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.AlgebraPair
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.CoordAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.Isotropy
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.Lines
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.Smooth

/-!
# The Lie algebra of `G₂` acts on the sphere

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.exists_model_algebra`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames MathlibExt.CrossSeven MathlibExt.ThreeSymmetric

/-- **The Lie algebra of `G₂` maps to the infinitesimal automorphisms of the sphere**, injectively,
onto the tangent space, with isotropy of dimension eight. -/
theorem exists_model_algebra {Γ' : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G' : Geometry (chartAt E6 charted.base).target (metricAt modelS6.X.nk charted.base)
      (endoAt modelS6.X.nk charted.base) Γ') :
    ∃ j' : lieG2 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap modelS6.X.nk charted.base Γ' j' ∧
      Function.Injective j' ∧ (Function.Surjective fun a => (j' a).1) ∧
      finrank ℝ (LinearMap.ker (projTangent j')) = 8 := by
  obtain ⟨sF, sL⟩ := contDiffAt_coord
  have e : e1 0 = 1 := by simp [e1]
  obtain ⟨j', h1, h2, h3⟩ := charted.exists_coord_algebra tensors.isNKMap G' lieG2 rep7
    (fun a ha => exists_exp ha) (ContinuousLinearEquiv.refl ℝ E6) sF sL
    (by
      change proj e1 = 0
      rw [proj, tl_e1, smul_zero])
    (fun w => by
      change dproj e1 (ins w) = w
      rw [dproj_apply, tl_e1, smul_zero, sub_zero, e, inv_one, one_smul, tl_ins])
    eventually_coord (fun a => (line_coord a).1) fun a => (line_coord a).2
  -- the elements are skew
  have k0 (a : lieG2) : (a : End7) e1 0 = 0 := by
    have h4 : (a : End7) e1 ⬝ᵥ e1 + e1 ⬝ᵥ (a : End7) e1 = 0 := a.2.skew e1 e1
    rw [dotProduct_comm, e1_dot] at h4
    linarith
  have ext7 {y : V7 ℝ} (h : y 0 = 0) (h' : tl y = 0) : y = 0 := by
    have := ins_tl y
    rw [h, h', map_zero, zero_smul, sub_zero] at this
    exact this.symm
  have col (a : lieG2) : (j' a).1 = 0 ↔ (a : End7) e1 = 0 := by
    have h4 : (j' a).1 = tl ((a : End7) e1) := h2 a
    rw [h4]
    exact ⟨ext7 (k0 a), fun h => by rw [h, map_zero]⟩
  have inj' : Function.Injective j' := (injective_iff_map_eq_zero j').mpr fun a ha => by
    have k1 := (col a).mp (by rw [ha]; rfl)
    obtain ⟨-, k4⟩ := h3 a ha
    refine Subtype.ext (ContinuousLinearMap.ext fun x => ?_)
    have h5 : (a : End7) (ins (tl x)) = 0 := by
      refine ext7 ?_ ?_
      · have h4 : (a : End7) e1 ⬝ᵥ ins (tl x) + e1 ⬝ᵥ (a : End7) (ins (tl x)) = 0 := a.2.skew _ _
        rwa [k1, zero_dotProduct, zero_add, e1_dot] at h4
      · have := k4 (tl x)
        rwa [k0, zero_smul, sub_zero] at this
    rw [ins_tl, map_sub, map_smul, k1, smul_zero, sub_zero] at h5
    exact h5
  have sur' : Function.Surjective fun a => (j' a).1 := fun v => by
    refine ⟨lieElt (fun i => v i) 0, ?_⟩
    refine (h2 _).trans ?_
    rw [lieElt_apply]
    ext i
    rw [tl_apply]
    fin_cases i <;> simp [G2.infG2, e1]
  refine ⟨j', h1, inj', sur', ?_⟩
  obtain ⟨ι, Λ, h⟩ := h1.exists_pair (S := modelS6.X.nk) tensors.strict G' inj' sur'
  obtain ⟨s, hs⟩ := exists_sq_eq_three
  have h8 := le_finrank_isotropy (LinearMap.ker (projTangent j')) col
  rcases h.classification finrank_euclideanSpace_fin ((sq s).trans hs) with h | h <;> omega

end QOU.Eightfold.ButruilleNK.S6
