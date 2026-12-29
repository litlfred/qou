import MathlibExt.ClassOfHomeomorph
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.HalfTile

/-!
# The degree of a tetrahedron of a triangulated oriented manifold

Let `f` be a homeomorphism from a space glued from ideal tetrahedra to a 3-manifold `M` with an orientation over a commutative
ring `R`. The tetrahedron `i` has *degree* `δ` if its half-size copy, a singular simplex of `M`, represents `δ` times the
orientation at the image of its centre (`HasDegree`). Over `ℤ` the degree is `1` or `-1`: the order of the four vertices
agrees with the orientation of `M` or not. Every tetrahedron has a degree, and it is a unit.

**Why.** The half-size tetrahedron generates the local homology at its centre, and so does the orientation.

Archimedean step: T3 exists_hasDegree
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.CycleClass
  MathlibExt.LocalHomology MathlibExt.FundamentalClass MathlibExt.ManifoldLocalHomology MathlibExt.ClassOfHomeomorph
  MathlibExt.LimitSection MathlibExt.SingularAffine

variable {R : Type} [CommRing R] {n : ℕ} {G : Gluing n} {M : Type} [TopologicalSpace M]

/-- **The tetrahedron `i` has degree `δ`**: its half-size copy represents `δ` times the orientation at its centre. -/
def HasDegree (o : Orientation R M 2) (f : GluedSimplices G ≃ₜ M) (i : Fin n) (δ : R) : Prop :=
  ∃ h : (sing R (f : C(GluedSimplices G, M))).g 3 (single (halfTile G i) 1) ∈
      relCyc (onSetCpx R (inS ({f (Quot.mk _ (i, centre))}ᶜ : Set M))) 2,
    relCls _ 2 ⟨_, h⟩ = δ • o.μ (f (Quot.mk _ (i, centre)))

/-- **Every tetrahedron has a degree, which is a unit.** -/
theorem exists_hasDegree [T2Space M] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3) (hloc : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    (o : Orientation R M 2) (f : GluedSimplices G ≃ₜ M) (i : Fin n) : ∃ δ : Rˣ, HasDegree o f i δ := by
  haveI : T2Space (GluedSimplices G) := f.symm.t2Space
  have hbd : single (halfTile G i) (1 : R) ∈
    relCyc (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))) 2 := (tileCycle_centre R G i).1
  obtain ⟨U, hU, hxU, ⟨g⟩⟩ := hloc (f (Quot.mk _ (i, centre)))
  obtain ⟨iso⟩ := manifold_local_top R hU hxU g (n := 2) hE
  obtain ⟨⟨u, hu⟩, hou⟩ := relCls_surjective _ 2 (o.μ (f (Quot.mk _ (i, centre))))
  obtain ⟨a, ha⟩ := exists_unit_smul_relCls f iso hu (by rw [hou]; exact o.gen _) hbd (span_halfTile R G i hbd)
  have hm : MapsTo (f : C(GluedSimplices G, M)) {Quot.mk _ (i, centre)}ᶜ {f (Quot.mk _ (i, centre))}ᶜ :=
    fun y hy h => hy (f.injective h)
  have hw := sing_mem_relCyc (k := R) (f : C(GluedSimplices G, M)) hm hbd
  refine ⟨a⁻¹, hw, ?_⟩
  rw [← hou, ha hw, smul_smul, Units.inv_mul, one_smul]

end QOU.HyperbolicVolume.TopologicalGluing

end
