import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul

/-!
# Small balls around finitely many points are disjoint from their translates

Archimedean step: T3 exists_separated
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Representatives with disjoint balls.** For a finite set `Z` there are representatives `R` modulo `Γ`, such that small balls around
them are disjoint from each other and from all translates. -/
theorem exists_separated {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {Z : Set (Fin 3 → ℝ)} (hZ : Z.Finite) (hZU : Z ⊆ upperHalfSpace) :
    ∃ R ⊆ Z, (∀ z ∈ Z, ∃ γ : Γ, γ • z ∈ R) ∧ ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ x ∈ R, ∀ y ∈ R, ∀ γ : Γ, ∀ p ∈ ball x r, γ • p ∈ ball y r →
      x = y ∧ γ = 1 := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  obtain ⟨R, hRZ, hR⟩ := exists_subset_bijOn Z fun p : Fin 3 → ℝ => (Quotient.mk (MulAction.orbitRel Γ (Fin 3 → ℝ)) p)
  refine ⟨R, hRZ, fun z hz => ?_, ?_⟩
  · obtain ⟨y, hy, e⟩ := hR.surjOn (mem_image_of_mem _ hz)
    obtain ⟨γ, hγ⟩ := MulAction.orbitRel_apply.1 (Quotient.exact e)
    exact ⟨γ, by rw [show γ • z = y from hγ]; exact hy⟩
  have hRf : R.Finite := hZ.subset hRZ
  -- a compact neighbourhood of `R`
  obtain ⟨K, hK, hRK, hKU⟩ := exists_compact_between hRf.isCompact hopen (hRZ.trans hZU)
  have hfin := finite_smul_mem h hK hKU
  have h1 : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ x ∈ R, ball x r ⊆ K := (eventually_all_finite hRf).2 fun x hx => by
    obtain ⟨ε, h0, hε⟩ := Metric.isOpen_iff.1 isOpen_interior x (hRK hx)
    filter_upwards [Ioo_mem_nhdsGT h0] with r hr using (ball_subset_ball hr.2.le).trans (hε.trans interior_subset)
  have h2 : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ γ ∈ {γ : Γ | ∃ p ∈ K, γ • p ∈ K}, ∀ x ∈ R, ∀ y ∈ R, ∀ p ∈ ball x r, γ • p ∈ ball y r →
      x = y ∧ γ = 1 := (eventually_all_finite hfin).2 fun γ _ => (eventually_all_finite hRf).2 fun x hx =>
        (eventually_all_finite hRf).2 fun y hy => by
    by_cases hxy : γ • x = y
    · have e : x = y := hR.injOn hx hy (Quotient.sound (MulAction.orbitRel_apply.2 ⟨γ⁻¹, by rw [← hxy]; exact inv_smul_smul γ x⟩))
      exact Eventually.of_forall fun r p _ _ => ⟨e, hfree γ x (hZU (hRZ hx)) (hxy.trans e.symm)⟩
    · have hc : ContinuousAt (fun q => γ • q) x := by
        obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt (γ : SL2C) x (hZU (hRZ hx))
        refine hM.continuousAt.congr ?_
        filter_upwards [hopen.mem_nhds (hZU (hRZ hx))] with r hr using (mobiusSMul_of_mem hr).symm
      have hd : 0 < dist (γ • x) y := dist_pos.2 hxy
      obtain ⟨ε, h0, hε⟩ := Metric.mem_nhds_iff.1 (hc.preimage_mem_nhds (ball_mem_nhds _ (half_pos hd)))
      filter_upwards [Ioo_mem_nhdsGT (lt_min h0 (half_pos hd))] with r hr p hp hp'
      have h3 : dist (γ • p) (γ • x) < dist (γ • x) y / 2 := hε (ball_subset_ball (hr.2.le.trans (min_le_left _ _)) hp)
      have h4 : dist (γ • p) y < dist (γ • x) y / 2 := lt_of_lt_of_le hp' (hr.2.le.trans (min_le_right _ _))
      have h5 := dist_triangle_left (γ • x) y (γ • p)
      linarith
  filter_upwards [h1, h2] with r h1 h2 x hx y hy γ p hp hp'
  exact h2 γ ⟨p, h1 x hx hp, h1 y hy hp'⟩ x hx y hy p hp hp'

end QOU.HyperbolicVolume.Neumann
