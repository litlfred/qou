import MathlibExt.LimitSection
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HalfTile
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientChart

/-!
# The class of a tetrahedron at its centre is a unit

Let a space glued from ideal tetrahedra be the quotient of a geometry, for instance of `H³`. At the centre of a tetrahedron
the tetrahedron of half size is homologous to a unit times a small positive straight simplex, over any commutative ring.

Archimedean step: T3 exists_unit_halfTile
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.CycleClass MathlibExt.StraightDegree MathlibExt.LocalHomology MathlibExt.FundamentalClass
  MathlibExt.ManifoldLocalHomology MathlibExt.LimitSection

variable {n : ℕ} {G : Gluing n} [T2Space (GluedSimplices G)] (i : Fin n) {V : Type*}
  [NormedAddCommGroup V] [NormedSpace ℝ V] {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : Geom 3 V Y}
  {p : C(Y, GluedSimplices G)} {τ : C(Δ 3, Y)} {x : Y}

/-- The two simplices are homologous up to a unit, over any commutative ring. -/
theorem exists_unit_halfTile (R : Type) [CommRing R] (hg : g.Full) (hp : IsLocalHomeomorph p)
    (hs : Function.Surjective p) (H : g.Marks p (Quot.mk _ (i, centre)) τ x) :
    ∃ δ : Rˣ, ∃ b, single (halfTile G i) (1 : R) - single (α := (singular (GluedSimplices G)).S 3) (p.comp τ) (δ : R) - sbd 3 b ∈
      (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))).N 3 := by
  have hbd : single (halfTile G i) (1 : R) ∈
    relCyc (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))) 2 := (tileCycle_centre R G i).1
  have h1 := span_halfTile R G i hbd
  have h2 := Geom.Marks.span_cls (k := R) hg hp H
  obtain ⟨δ, hδ⟩ := Submodule.mem_span_singleton.1
    (h2.ge (Submodule.mem_top (x := relCls _ 2 ⟨single (halfTile G i) (1 : R), hbd⟩)))
  obtain ⟨ε, hε⟩ := Submodule.mem_span_singleton.1 (h1.ge (Submodule.mem_top (x := H.cls)))
  have hunit : ε * δ = 1 := by
    obtain ⟨U, hU, hxU, ⟨c⟩⟩ := hg.exists_chart_quot hp hs (Quot.mk _ (i, centre))
    obtain ⟨e⟩ := manifold_local_top R hU hxU c (n := 2) (by simp)
    refine (bijective_smul_of_span e h1).1 ?_
    show (ε * δ) • _ = (1 : R) • _
    rw [mul_comm, mul_smul, hε, hδ, one_smul]
  refine ⟨⟨δ, ε, by rw [mul_comm]; exact hunit, hunit⟩, ?_⟩
  let a : relCyc (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))) 2 := ⟨single (halfTile G i) (1 : R), hbd⟩
  have h3 : relCls _ 2 (a - δ • ⟨_, H.mem_cyc (k := R)⟩) = 0 := by
    rw [map_sub, map_smul, sub_eq_zero]; exact hδ.symm
  obtain ⟨b, hb⟩ := (relCls_eq_zero_iff _ 2 _).1 h3
  refine ⟨b, ?_⟩
  convert hb using 1
  congr 1
  show _ = single (halfTile G i) (1 : R) - δ • single _ (1 : R)
  exact congrArg (single (halfTile G i) (1 : R) - ·) (smul_single_one (α := (singular (GluedSimplices G)).S 3) (p.comp τ) δ).symm

end QOU.HyperbolicVolume.TopologicalGluing

end
