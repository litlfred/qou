import QOU.Transcendental.HyperbolicVolume.BraidClosure.AmbientIsotopyImageCarrier

/-!
# Closures of braid words that are not hyperbolic: `isUnknot_of_deltaEquiv`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.BraidClosure`.

Archimedean step: T3 `isUnknot_of_deltaEquiv`
-/

set_option autoImplicit false

open Set Metric
open QOU.FluidDynamics QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
open _root_.MathlibExt _root_.MathlibExt.SphereChart

namespace QOU.HyperbolicVolume

/-- **A polygonal link that is equivalent to the unknot is an unknot in the three-sphere.** -/
theorem isUnknot_of_deltaEquiv {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L unknot) :
    IsUnknot (linkInSphere L) := by
  obtain ⟨I⟩ := h.ambientIsotopic
  obtain ⟨g, hg⟩ := exists_homeomorph_stdTriangle
  obtain ⟨Φ, hΦ⟩ := exists_extension ((I.H 1).trans g)
  have hc : ∀ x, I.H 1 x ∈ (stdTriangle 0).carrier ↔ x ∈ L.carrier := fun x => by
    have h1 : unknot.carrier = (stdTriangle 0).carrier :=
      Subset.antisymm (iUnion_subset fun _ => subset_rfl) (subset_iUnion_of_subset (0 : Fin 1) subset_rfl)
    rw [← h1, ← AmbientIsotopy.image_carrier I, (I.H 1).injective.mem_set_image]
  have hs : ∀ a b : ℝ, (⟨a, b⟩ : ℂ) ∈ Metric.sphere (0 : ℂ) 1 ↔ a ^ 2 + b ^ 2 = 1 := fun a b => by
    rw [mem_sphere_zero_iff_norm, ← pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero, Complex.sq_norm,
      Complex.normSq_apply, ← sq, ← sq]
  refine ⟨Φ, Subset.antisymm ?_ fun y hy => ?_⟩
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    obtain ⟨h2, h01⟩ := (hg _).1 ((hc x).2 hx)
    rw [hs] at h01
    rw [hΦ, Homeomorph.trans_apply]
    generalize g (I.H 1 x) = z at h2 h01
    show (⟨2 * z 2 / den z, (den z - 2) / den z⟩ : ℂ) = 0
    have : den z = 2 := by unfold den; rw [h2]; linarith
    rw [this, h2]
    exact Complex.ext (by simp) (by simp)
  · have hy0 : y.1.snd = 0 := hy
    have hp : y ∈ range chart := by
      rw [range_chart, mem_compl_iff, mem_singleton_iff]
      rintro rfl
      exact Complex.I_ne_zero hy0
    obtain ⟨z, rfl⟩ := hp
    have h1 : 2 * z 2 / den z = 0 := congrArg Complex.re hy0
    have h3 : (den z - 2) / den z = 0 := congrArg Complex.im hy0
    have hd := (den_pos z).ne'
    have h4 : z 2 = 0 := by simpa [hd] using h1
    have h5 : den z = 2 := by
      rcases div_eq_zero_iff.1 h3 with h | h
      · linarith
      · exact absurd h hd
    refine ⟨chart ((I.H 1).symm (g.symm z)), ⟨_, (hc _).1 ((hg _).2 ?_), rfl⟩, ?_⟩
    · rw [(I.H 1).apply_symm_apply, g.apply_symm_apply]
      refine ⟨h4, (hs _ _).2 ?_⟩
      unfold den at h5; rw [h4] at h5; linarith
    · rw [hΦ, Homeomorph.trans_apply, (I.H 1).apply_symm_apply, g.apply_symm_apply]

end QOU.HyperbolicVolume
