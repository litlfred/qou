import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileOrientation

/-!
# A triangulated space has the class of its tetrahedra

Let `M` be a connected oriented manifold glued from ideal tetrahedra by an oriented gluing. There is one unit `δ` of the
coefficient ring such that on each compact set the relative cycle of the tetrahedra has the class `δ` times the orientation,
and `δ` is read off at the centre of any one tetrahedron.
Over `ℤ` the unit is `1` or `-1`.

**Why.** The tetrahedra define an orientation (`exists_orientation_tileCycle`), and on a connected manifold two orientations
differ by a unit.

Archimedean step: T3 exists_unit_class
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set Module QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.CycleClass MathlibExt.LocalHomology MathlibExt.LimitSection MathlibExt.FundamentalClass
  MathlibExt.LocalSections MathlibExt.ManifoldLocalHomology

theorem exists_unit_class (R : Type) [CommRing R] {n : ℕ} {G : Gluing n} (hG : G.WellFormed) (i : Fin n)
    [T2Space (GluedSimplices G)] [PreconnectedSpace (GluedSimplices G)] {E : Type} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (hE : finrank ℝ E = 3)
    (hloc : ∀ x : GluedSimplices G, ∃ U : Set (GluedSimplices G), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    (o : Orientation R (GluedSimplices G) 2) :
    ∃ δ : Rˣ, (∀ h, relCls (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))) 2
        ⟨single (halfTile G i) (1 : R), h⟩ = (δ : R) • o.μ (Quot.mk _ (i, centre))) ∧ ∀ K : Set (GluedSimplices G), IsCompact K → ∃ r₀, ∀ r ≥ r₀,
      tileCycle R G r ∈ relCyc (onSetCpx R (inS Kᶜ)) 2 ∧
      ∀ x ∈ K, ∀ hu : tileCycle R G r ∈ relCyc (onSetCpx R (inS ({x}ᶜ : Set (GluedSimplices G)))) 2,
        relCls _ 2 ⟨tileCycle R G r, hu⟩ = (δ : R) • o.μ x := by
  obtain ⟨o', h₀, hK'⟩ := exists_orientation_tileCycle R hG i hloc
  set x₀ : GluedSimplices G := Quot.mk _ (i, centre)
  obtain ⟨δ, hδ⟩ := Submodule.mem_span_singleton.1 ((o.gen x₀).ge (Submodule.mem_top (x := o'.μ x₀)))
  obtain ⟨ε, hε⟩ := Submodule.mem_span_singleton.1 ((o'.gen x₀).ge (Submodule.mem_top (x := o.μ x₀)))
  have hunit : ε * δ = 1 := by
    obtain ⟨U, hU, hxU, ⟨h⟩⟩ := hloc x₀
    obtain ⟨e⟩ := manifold_local_top R hU hxU h (n := 2) hE
    refine (bijective_smul_of_span e (o'.gen x₀)).1 ?_
    show (ε * δ) • _ = (1 : R) • _
    rw [mul_comm, mul_smul, hε, hδ, one_smul]
  have hsec : o'.μ = δ • o.μ :=
    eq_of_eq_at hloc o'.locallyConsistent ((sections R _ 2).smul_mem δ o.locallyConsistent) (x := x₀) hδ.symm
  refine ⟨⟨δ, ε, by rw [mul_comm]; exact hunit, hunit⟩, fun h => (h₀ h).trans hδ.symm, fun K hK => ?_⟩
  obtain ⟨r₀, h⟩ := hK' K hK
  refine ⟨r₀, fun r hr => ⟨(h r hr).1, fun x hx hu => ?_⟩⟩
  rw [(h r hr).2 x hx hu, hsec]
  rfl

end QOU.HyperbolicVolume.TopologicalGluing

end
