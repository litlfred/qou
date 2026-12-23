import QOU.Transcendental.MathlibExt.SingularPairs
import QOU.Transcendental.MathlibExt.SingularPoint
import QOU.Transcendental.MathlibExt.SingularLebesgue

/-!
# Homology relative to a point; the two-point space

`relH k X x₀ i` is `H_i(X, x₀; k)`. A space `{x₀, x₁}` with both points open has
`H_i(X, x₀) ≅ H_i(pt)` (`relH_twoPoint`), by excision onto the chains of `{x₁}`; this is the base of
the computation of the homology of spheres.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularSphere

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains MathlibExt.SingularPairs MathlibExt.SingularLebesgue

universe u

variable (k : Type u) [CommRing k]

/-- Homology of `X` relative to the point `x₀`. -/
abbrev relH (X : Type u) [TopologicalSpace X] (x₀ : X) (i : ℕ) : ModuleCat.{u} k :=
  (relCpx (onSetCpx k (inS {x₀})) (topCpx k (singular X))).homology i

/-- Homology of a point. -/
theorem point_homology_zero :
    Nonempty ((fullCpx k (singular PUnit.{u + 1})).homology 0 ≅ ModuleCat.of k k) :=
  ⟨MathlibExt.SingularPoint.homologyZero k⟩

theorem point_homology_pos (i : ℕ) (hi : i ≠ 0) :
    IsZero ((fullCpx k (singular PUnit.{u + 1})).homology i) :=
  ((ChainComplex.alternatingConst_exactAt _ i hi).of_iso
    (MathlibExt.SingularPoint.pointIso k).symm).isZero_homology

section twoPoint

variable {X : Type u} [TopologicalSpace X] {x₀ x₁ : X}

theorem onSet_inf_bot (h01 : x₀ ≠ x₁) (n : ℕ) (y : (onSetCpx k ((inS {x₀}).inf (inS {x₁}))).N n) :
    y = 0 := by
  refine Subtype.ext ?_
  have hy := (Finsupp.mem_supported k _).1 y.2
  refine Finsupp.ext fun σ => ?_
  by_contra hσ
  obtain ⟨⟨_, h0⟩, ⟨_, h1⟩⟩ := hy (Finsupp.mem_support_iff.2 hσ)
  let t : MathlibExt.LinearSimplices.Δ n := MathlibExt.LinearSimplices.vert n 0
  exact h01 ((h0 ⟨t, rfl⟩).symm.trans (h1 ⟨t, rfl⟩))

/-- **A space with two open points.** If `X = {x₀, x₁}` with both points open, then
`H_i(X, x₀) ≅ H_i(pt)`. -/
def relH_twoPoint (h01 : x₀ ≠ x₁) (hX : ∀ x, x = x₀ ∨ x = x₁) (o0 : IsOpen ({x₀} : Set X))
    (o1 : IsOpen ({x₁} : Set X)) (i : ℕ) :
    relH k X x₀ i ≅ (fullCpx k (singular PUnit.{u + 1})).homology i := by
  have hL : ∀ {n : ℕ} (σ : (singular X).S n), ∃ r, Leb ((inS {x₀}).sup (inS {x₁})) σ r :=
    fun σ => by
      have hU : ∀ x, ∃ b : Bool, cond b {x₀} {x₁} ∈ nhds x := fun x => by
        rcases hX x with rfl | rfl
        · exact ⟨true, o0.mem_nhds rfl⟩
        · exact ⟨false, o1.mem_nhds rfl⟩
      obtain ⟨r, hr⟩ := exists_leb hU σ
      refine ⟨r, fun a v hv => ?_⟩
      obtain ⟨b, hb⟩ := hr a v hv
      cases b
      · exact Or.inr ⟨(), hb⟩
      · exact Or.inl ⟨(), hb⟩
  haveI := MathlibExt.RelativeChains.excision (k := k) (inS {x₀}) (inS {x₁}) hL
  have hz : ∀ j, IsZero ((onSetCpx k ((inS {x₀}).inf (inS {x₁}))).cpx.homology j) := fun j =>
    ShortComplex.isZero_homology_of_isZero_X₂ _ ((ModuleCat.isZero_iff_subsingleton).2
      ⟨fun a b => (onSet_inf_bot k h01 j a).trans (onSet_inf_bot k h01 j b).symm⟩)
  haveI := quasiIso_g_of_acyclic (relSC_shortExact (le_inf_right (k := k) (inS {x₀}) (inS {x₁})))
    hz
  let g : C(({x₁} : Set X), PUnit.{u + 1}) := ⟨fun _ => PUnit.unit, by fun_prop⟩
  let gi : C(PUnit.{u + 1}, ({x₁} : Set X)) := ⟨fun _ => ⟨x₁, rfl⟩, by fun_prop⟩
  let e : ContinuousMap.HomotopyEquiv ({x₁} : Set X) PUnit.{u + 1} :=
    (Homeomorph.mk ⟨g, gi, fun x => Subtype.ext x.2.symm, fun _ => rfl⟩
      g.continuous gi.continuous).toHomotopyEquiv
  haveI := quasiIso_sing k e
  exact (isoOfQuasiIsoAt (relMap (le_inf_left (k := k) (inS {x₀}) (inS {x₁}))
      (onSet_le_top (inS {x₁}))) i).symm ≪≫
    (isoOfQuasiIsoAt (relSC (le_inf_right (k := k) (inS {x₀}) (inS {x₁}))).g i).symm ≪≫
    (HomologicalComplex.homologyFunctor _ _ i).mapIso (subIso k {x₁}).symm ≪≫
    isoOfQuasiIsoAt (sing k e.toFun).toHom i

end twoPoint

end MathlibExt.SingularSphere
