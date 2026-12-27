import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileDegree
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileOrientation

/-!
# Two triangulated spaces with the same covering

Let a connected 3-manifold be glued from ideal tetrahedra, and let `Y` cover it with the orbits of `Γ` as fibres. If `Y` also
covers a second space glued from ideal tetrahedra with the same fibres, then the two spaces are homeomorphic. The first
triangulation orients the manifold, so that its tetrahedra have degree one, and each tetrahedron of the second one has a degree
that is a unit.

Archimedean step: T3 exists_homeomorph_hasDegree
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics

/-- **The second triangulation as a triangulation of the first space, with the degrees.** -/
theorem exists_homeomorph_hasDegree (R : Type) [CommRing R] {Γ Y : Type} [Group Γ] [TopologicalSpace Y] [MulAction Γ Y]
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)]
    [ConnectedSpace (GluedSimplices G)] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3)
    (hloc : ∀ x : GluedSimplices G, ∃ U : Set (GluedSimplices G), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    {p : C(Y, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {n' : ℕ} {G' : Gluing n'} {p' : C(Y, GluedSimplices G')} (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ, γ • y = y') :
    ∃ (e : GluedSimplices G' ≃ₜ GluedSimplices G) (o : MathlibExt.FundamentalClass.Orientation R (GluedSimplices G) 2)
      (i : Fin n) (i' : Fin n') (δ' : Rˣ), (∀ y, e (p' y) = p y) ∧ HasDegree o (Homeomorph.refl _) i 1 ∧
      HasDegree o e i' (δ' : R) := by
  -- the two glued spaces are homeomorphic
  have fac : Function.FactorsThrough p p' := fun a b e => (hp a b).2 ((hp' a b).1 e)
  have fac' : Function.FactorsThrough p' p := fun a b e => (hp' a b).2 ((hp a b).1 e)
  obtain ⟨f, hf⟩ : ∃ f : C(GluedSimplices G', GluedSimplices G), ∀ y, f (p' y) = p y :=
    ⟨(hc'.isQuotientMap hs').lift p fac, fun y => DFunLike.congr_fun ((hc'.isQuotientMap hs').lift_comp p fac) y⟩
  obtain ⟨f', hf'⟩ : ∃ f' : C(GluedSimplices G, GluedSimplices G'), ∀ y, f' (p y) = p' y :=
    ⟨(hc.isQuotientMap hs).lift p' fac', fun y => DFunLike.congr_fun ((hc.isQuotientMap hs).lift_comp p' fac') y⟩
  let e : GluedSimplices G' ≃ₜ GluedSimplices G :=
    { toFun := f, invFun := f'
      left_inv := fun x => by obtain ⟨y, rfl⟩ := hs' x; rw [hf, hf']
      right_inv := fun x => by obtain ⟨y, rfl⟩ := hs x; rw [hf', hf]
      continuous_toFun := f.continuous, continuous_invFun := f'.continuous }
  have he : ∀ y, e (p' y) = p y := hf
  obtain ⟨m₀⟩ : Nonempty (GluedSimplices G) := inferInstance
  obtain ⟨y₀, rfl⟩ := hs m₀
  obtain ⟨⟨i, -⟩, -⟩ := Quot.exists_rep (p y₀)
  obtain ⟨⟨i', -⟩, -⟩ := Quot.exists_rep (p' y₀)
  obtain ⟨o, ho, -⟩ := exists_orientation_tileCycle R hG i hloc
  have hδ : HasDegree o (Homeomorph.refl (GluedSimplices G)) i 1 := by
    have hbd := (tileCycle_centre R G i).1
    have e1 : (MathlibExt.SingularNaturality.sing R ((Homeomorph.refl (GluedSimplices G) :
        GluedSimplices G ≃ₜ GluedSimplices G) : C(GluedSimplices G, GluedSimplices G))).g 3
        (single (halfTile G i) 1) = single (halfTile G i) 1 := Finsupp.mapDomain_single
    unfold HasDegree
    simp only [e1]
    exact ⟨hbd, (ho hbd).trans (one_smul R _).symm⟩
  obtain ⟨δ', hδ'⟩ := exists_hasDegree hE hloc o e i'
  exact ⟨e, o, i, i', δ', he, hδ, hδ'⟩

end QOU.HyperbolicVolume.TopologicalGluing

end
