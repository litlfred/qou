import MathlibExt.SingularPairs
import QOU.Transcendental.MathlibExt.SingularPoint

/-!
# Homology relative to a point

`relH k X x₀ i` is `H_i(X, x₀; k)`. The homology of a point is `k` in degree `0` and zero above
(`point_homology_zero`, `point_homology_pos`, from lane 1's `MathlibExt.SingularPoint`). Two
distinct points share no singular simplex (`onSet_inf_bot`), and the chains on two sieves `U`, `V`
together are the chains on `U ∩ V` (`inf_eq`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularSphere

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains MathlibExt.SingularPairs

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

theorem inf_eq (U V : Set X) (n : ℕ) :
    (onSetCpx k ((inS U).inf (inS V))).N n = (onSetCpx k (inS (U ∩ V))).N n := by
  show Finsupp.supported k k _ = Finsupp.supported k k _
  congr 1
  ext σ
  exact ⟨fun ⟨⟨_, hU⟩, ⟨_, hV⟩⟩ => ⟨(), subset_inter hU hV⟩,
    fun ⟨_, h⟩ => ⟨⟨(), h.trans inter_subset_left⟩, ⟨(), h.trans inter_subset_right⟩⟩⟩

end twoPoint

end MathlibExt.SingularSphere
