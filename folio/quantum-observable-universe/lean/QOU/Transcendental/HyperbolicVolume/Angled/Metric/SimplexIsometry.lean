import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IsometryEq
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IsometrySurjective
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IdealTet
import QOU.Transcendental.SimplexGluing.Segments
import QOU.Core.EdgeWedge

/-!
# A map that is locally an isometry on an ideal tetrahedron

Let a map `ψ` of a simplex to `ℍ³` differ from an ideal tetrahedron `φ` near each point by an isometry. Then it
differs by one isometry from `φ`, so it is an ideal tetrahedron with the same angles. For the image of an
open set contains an open set of `ℍ³`, where an isometry is determined, and the simplex is connected.

Archimedean step: T3 isIdealTet_of_eventually
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.SimplexGluing
open QOU.FluidDynamics Filter Topology unitInterval

/-- **A map that is an ideal tetrahedron near each point is one.** -/
theorem isIdealTet_of_eventually {a : Fin 3 → ℝ} {φ ψ : Point (Fin 4) ℝ 2 → H3} (hφ : IsIdealTet a φ)
    (h : ∀ x, ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, ψ y = g (φ y)) : IsIdealTet a ψ := by
  obtain ⟨f, e, hf⟩ := hφ
  let b : Point (Fin 4) ℝ 2 :=
    { coord := fun _ => 1 / 4
      nonneg := fun _ => by norm_num
      sum_eq := by norm_num
      card := by norm_num }
  -- the image of an open set contains an open set
  have hopen : ∀ (N : Set (Point (Fin 4) ℝ 2)) (x : Point (Fin 4) ℝ 2), IsOpen N → x ∈ N →
      ∃ W : Set H3, IsOpen W ∧ W.Nonempty ∧ W ⊆ φ '' N := by
    intro N x hN hx
    obtain ⟨O, hO, hOe⟩ := isOpen_induced_iff.1 (e.isOpenMap N hN)
    have hc : ∀ k, Continuous (tetFace a k) := fun k => by
      have h1 : ∀ i : Fin 3, Continuous fun y : H3 => (vecHomeo y).1 i := fun i =>
        (continuous_apply i).comp (continuous_subtype_val.comp vecHomeo.continuous)
      unfold tetFace
      simp only [QOU.Core.EdgeWedge.eval_emb_expand]
      have := h1 0; have := h1 1; have := h1 2
      fun_prop
    refine ⟨f '' (O ∩ ⋂ k, {y | 0 < tetFace a k y}), ?_, ?_, ?_⟩
    · exact f.toHomeomorph.isOpenMap _ (hO.inter (isOpen_iInter_of_finite fun k =>
        isOpen_lt continuous_const (hc k)))
    · -- a point of the segment to the barycentre
      obtain ⟨γ, hγ⟩ := Point.exists_segment.1 b x
      have h1 : ∀ᶠ t in 𝓝 (1 : I), γ t ∈ N :=
        γ.continuous.continuousAt.eventually (hN.mem_nhds (by rw [γ.target]; exact hx))
      obtain ⟨t, ht, ht1⟩ : ∃ t : I, γ t ∈ N ∧ t < 1 := by
        have : (𝓝[<] (1 : I)).NeBot := nhdsWithin_Iio_self_neBot' ⟨0, Set.mem_Iio.2 zero_lt_one⟩
        have h2 : ∀ᶠ t in 𝓝[<] (1 : I), γ t ∈ N ∧ t < 1 :=
          (h1.filter_mono nhdsWithin_le_nhds).and self_mem_nhdsWithin
        exact h2.exists
      have hpos : ∀ k, (γ t).coord k ≠ 0 := fun k => by
        rw [hγ]
        change (t : ℝ) * x.coord k + ((σ t : I) : ℝ) * (1 / 4) ≠ 0
        have h2 : (0 : ℝ) < 1 - t := sub_pos.2 ht1
        have h3 := mul_nonneg t.2.1 (x.nonneg k)
        rw [unitInterval.coe_symm_eq]
        positivity
      refine ⟨_, (e (γ t)).1, ⟨?_, ?_⟩, rfl⟩
      · have : e (γ t) ∈ Subtype.val ⁻¹' O := by rw [hOe]; exact ⟨_, ht, rfl⟩
        exact this
      · exact Set.mem_iInter.2 fun k => lt_of_le_of_ne ((e (γ t)).2 k)
          fun h0 => hpos k (((hf _).2 k).2 h0.symm)
    · rintro _ ⟨y, ⟨hy, hyk⟩, rfl⟩
      let y' : {y : H3 // ∀ k, 0 ≤ tetFace a k y} := ⟨y, fun k => (Set.mem_iInter.1 hyk k).le⟩
      have : y' ∈ Subtype.val ⁻¹' O := hy
      rw [hOe] at this
      obtain ⟨z, hz, hz'⟩ := this
      exact ⟨z, hz, by rw [(hf z).1, hz']⟩
  -- one isometry
  obtain ⟨g, hg, hgx⟩ := h b
  let S : Set (Point (Fin 4) ℝ 2) := {x | ∀ᶠ y in 𝓝 x, ψ y = g (φ y)}
  have hS : IsOpen S := isOpen_setOf_eventually_nhds
  have hSc : IsClosed S := by
    refine ⟨isOpen_iff_mem_nhds.2 fun x hx => ?_⟩
    obtain ⟨g', hg', hx'⟩ := h x
    obtain ⟨N, hN, hNo, hxN⟩ := eventually_nhds_iff.1 hx'
    refine mem_of_superset (hNo.mem_nhds hxN) fun y hy hyS => hx ?_
    obtain ⟨N', hN', hNo', hyN'⟩ := eventually_nhds_iff.1 hyS
    obtain ⟨W, hW, ⟨w, hw⟩, hWN⟩ := hopen (N ∩ N') y (hNo.inter hNo') ⟨hy, hyN'⟩
    have hgg : g = g' := isometry_eq_of_isOpen hg hg' hW hw fun w hw => by
      obtain ⟨z, hz, rfl⟩ := hWN hw
      rw [← hN' z hz.2, hN z hz.1]
    change ∀ᶠ y in 𝓝 x, ψ y = g (φ y)
    rw [hgg]
    exact hx'
  haveI : ContractibleSpace (Point (Fin 4) ℝ 2) := Point.exists_segment.2.2.2 ⟨b⟩
  have hall : S = Set.univ := IsClopen.eq_univ ⟨hSc, hS⟩ ⟨b, hgx⟩
  have hψ : ∀ x, ψ x = g (φ x) := fun x => by
    have : x ∈ S := by rw [hall]; trivial
    exact this.self_of_nhds
  let G : H3 ≃ᵢ H3 := ⟨Equiv.ofBijective g ⟨hg.injective, isometry_surjective hg⟩, hg⟩
  exact ⟨f.trans G, e, fun x => ⟨by rw [hψ, (hf x).1]; rfl, (hf x).2⟩⟩

end QOU.HyperbolicVolume.Angled
