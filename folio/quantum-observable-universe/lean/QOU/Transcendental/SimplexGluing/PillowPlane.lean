import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Geometry.Manifold.Instances.Sphere
import QOU.Transcendental.SimplexGluing.BallMap
import QOU.Transcendental.SimplexGluing.PillowCompact

/-!
# SimplexGluing: the pillowcase without a corner is a plane

* `exists_pillow_plane`: the pillowcase without the corner `(0, 0)` is homeomorphic to `ℂ`. The pillowcase is the sphere of directions of `ℝ³`
  (`exists_ball_map`), and the stereographic projection takes the sphere without a point to the plane.

Archimedean step: T3 `exists_pillow_plane`
-/

set_option autoImplicit false

open Module

namespace QOU.Core.SimplexGluing

/-- **The pillowcase without a corner is a plane.** -/
theorem exists_pillow_plane : Nonempty ({z : Pillowcase ℝ // z ≠ Pillowcase.mk (0, 0)} ≃ₜ ℂ) := by
  obtain ⟨Ψ, cΨ, -, -, -, cone, ray⟩ := exists_ball_map
  let E := WithLp 2 (ℝ × ℂ)
  let f : Pillowcase ℝ → E := fun z => WithLp.toLp 2 (Ψ z 1)
  have cf : Continuous f := (WithLp.prod_continuous_toLp 2 ℝ ℂ).comp (cΨ.comp (continuous_id.prodMk continuous_const))
  have nz : ∀ z, f z ≠ 0 := fun z h => by
    have h : Ψ z 1 = 0 := congrArg WithLp.ofLp h
    exact zero_ne_one (cone z z 0 1 le_rfl zero_le_one (by rw [h, smul_zero, smul_zero])).1
  have n0 : ∀ z, 0 < ‖f z‖ := fun z => norm_pos_iff.2 (nz z)
  let g : Pillowcase ℝ → Metric.sphere (0 : E) 1 := fun z => ⟨‖f z‖⁻¹ • f z, by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (n0 z).ne']⟩
  have cg : Continuous g := ((cf.norm.inv₀ fun z => (n0 z).ne').smul cf).subtype_mk _
  have ig : Function.Injective g := fun z z' h => by
    have h : ‖f z‖⁻¹ • Ψ z 1 = ‖f z'‖⁻¹ • Ψ z' 1 := congrArg WithLp.ofLp (congrArg Subtype.val h)
    exact (cone _ _ _ _ (inv_nonneg.2 (norm_nonneg _)) (inv_nonneg.2 (norm_nonneg _)) h).2.resolve_left (inv_ne_zero (n0 z).ne')
  have sg : Function.Surjective g := fun q => by
    have q1 : ‖q.1‖ = 1 := mem_sphere_zero_iff_norm.1 q.2
    obtain ⟨z, t, t0, h⟩ := ray q.1.ofLp fun h => by
      have : q.1 = 0 := WithLp.ofLp_injective 2 h
      rw [this, norm_zero] at q1
      exact zero_ne_one q1
    have h : q.1 = t • f z := WithLp.ofLp_injective 2 h
    refine ⟨z, Subtype.ext ?_⟩
    rw [h, norm_smul, Real.norm_of_nonneg t0.le] at q1
    change ‖f z‖⁻¹ • f z = q.1
    rw [h, eq_inv_of_mul_eq_one_left q1]
  let G : Pillowcase ℝ ≃ₜ Metric.sphere (0 : E) 1 := cg.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨ig, sg⟩)
  haveI : Fact (finrank ℝ E = 2 + 1) := ⟨by
    rw [(WithLp.linearEquiv 2 ℝ (ℝ × ℂ)).finrank_eq, finrank_prod, finrank_self, Complex.finrank_real_complex]⟩
  let v := G (Pillowcase.mk (0, 0))
  let e := stereographic' 2 v
  have hs : ∀ z, z ≠ Pillowcase.mk (0, 0) ↔ G z ∈ e.source := fun z => by
    rw [stereographic'_source, Set.mem_compl_singleton_iff]; exact G.injective.ne_iff.symm
  let e' : e.source ≃ₜ (Set.univ : Set (EuclideanSpace ℝ (Fin 2))) :=
    e.toHomeomorphSourceTarget.trans (Homeomorph.setCongr (stereographic'_target v))
  exact ⟨((G.subtype hs).trans e').trans ((Homeomorph.Set.univ _).trans Complex.orthonormalBasisOneI.repr.toHomeomorph.symm)⟩

end QOU.Core.SimplexGluing
