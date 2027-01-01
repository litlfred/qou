import MathlibExt.LimitSection
import MathlibExt.OrientationOfSection
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HalfTile
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.MaxCoord

/-!
# An oriented gluing orients the triangulated manifold

Let `M` be a connected Hausdorff 3-manifold glued from ideal tetrahedra by an oriented gluing. Then `M` has an orientation
over every commutative ring, whose class on each compact set is that of the relative cycle of the tetrahedra.

**Why.** The classes at the points form a section of the local homology. At the centre of one tetrahedron the class is a
generator, so it is a generator at every point.

Archimedean step: T3 exists_orientation_tileCycle
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set Module QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.CycleClass MathlibExt.LocalHomology MathlibExt.LimitSection MathlibExt.FundamentalClass
  MathlibExt.LocalSections MathlibExt.ManifoldLocalHomology

/-- **The orientation of a triangulated manifold.** -/
theorem exists_orientation_tileCycle (R : Type) [CommRing R] {n : ℕ} {G : Gluing n} (hG : G.WellFormed) (i : Fin n)
    [T2Space (GluedSimplices G)] [PreconnectedSpace (GluedSimplices G)] {E : Type} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hloc : ∀ x : GluedSimplices G, ∃ U : Set (GluedSimplices G), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E)) :
    ∃ o : Orientation R (GluedSimplices G) 2,
      (∀ h, relCls (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))) 2
        ⟨single (halfTile G i) (1 : R), h⟩ = o.μ (Quot.mk _ (i, centre))) ∧
      ∀ K : Set (GluedSimplices G), IsCompact K → ∃ r₀, ∀ r ≥ r₀, tileCycle R G r ∈ relCyc (onSetCpx R (inS Kᶜ)) 2 ∧
        ∀ x ∈ K, ∀ hu : tileCycle R G r ∈ relCyc (onSetCpx R (inS ({x}ᶜ : Set (GluedSimplices G)))) 2,
          relCls _ 2 ⟨tileCycle R G r, hu⟩ = o.μ x := by
  obtain ⟨f, hf, hf1, -⟩ := exists_maxCoord hG
  have hst : ∀ e : ℝ, 0 < e → ∃ r₀, Stable (tileCycle R G) {y | f y < 1 - e} r₀ := fun e he =>
    tileCycle_spec R hG he fun j v x hx => by
      show ¬ f _ < 1 - e
      exact not_lt.2 (hx.le.trans (hf (j, x) v))
  obtain ⟨s, hs, hsu⟩ := exists_section (u := tileCycle R G) fun x => by
    have h1 := hf1 x
    obtain ⟨r₀, h⟩ := hst ((1 - f x) / 2) (by linarith)
    exact ⟨_, r₀, isOpen_lt f.continuous continuous_const, by show f x < _; linarith, h⟩
  -- the class at the centre of the tetrahedron `i`
  set x₀ : GluedSimplices G := Quot.mk _ (i, centre)
  obtain ⟨hbd', r₁, h1⟩ := tileCycle_centre R G i
  have hbd : single (halfTile G i) (1 : R) ∈ relCyc (onSetCpx R (inS ({x₀}ᶜ : Set (GluedSimplices G)))) 2 := hbd'
  have hspan := span_halfTile R G i hbd
  have hx₀ : s x₀ = relCls _ 2 ⟨single (halfTile G i) (1 : R), hbd⟩ := by
    have h2 := hf1 x₀
    obtain ⟨r₀, h⟩ := hst ((1 - f x₀) / 2) (by linarith)
    have hx : x₀ ∈ {y | f y < 1 - (1 - f x₀) / 2} := by show f x₀ < _; linarith
    have hu := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hx)) (h _ (le_max_left r₀ r₁)).1
    rw [← hsu _ r₀ h x₀ hx _ (le_max_left r₀ r₁) hu]
    obtain ⟨b, hb⟩ := h1 _ (le_max_right r₀ r₁)
    exact relCls_eq hb
  obtain ⟨o, ho⟩ := exists_orientation_of_section hloc hs (x₀ := x₀) (by rw [hx₀]; exact hspan)
  refine ⟨o, fun _ => by rw [ho]; exact hx₀.symm, fun K hK => ?_⟩
  obtain ⟨e, he, hKe⟩ : ∃ e : ℝ, 0 < e ∧ K ⊆ {y | f y < 1 - e} := by
    rcases K.eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, h ▸ empty_subset _⟩
    · obtain ⟨y, -, hy⟩ := hK.exists_isMaxOn h f.continuous.continuousOn
      have h1 := hf1 y
      refine ⟨(1 - f y) / 2, by linarith, fun z hz => ?_⟩
      have h2 : f z ≤ f y := hy hz
      show f z < _
      linarith
  obtain ⟨r₀, h⟩ := hst e he
  refine ⟨r₀, fun r hr => ⟨relCyc_mono (compl_subset_compl.2 hKe) (h r hr).1, fun x hx hu => ?_⟩⟩
  rw [hsu _ r₀ h x (hKe hx) r hr hu, ho]

end QOU.HyperbolicVolume.TopologicalGluing

end
