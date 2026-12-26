import MathlibExt.GromovChains
import MathlibExt.CycleClass
import QOU.Transcendental.MathlibExt.SingularChainsBridge

/-!
# The two models of singular chains, and the ℓ¹ norm

`MathlibExt.GromovChains` takes singular chains from Mathlib's simplicial set `TopCat.toSSet`, and
the homology library takes them from `singular X`, whose simplices are the continuous maps `Δⁿ → X`.
The identity on simplices is an isomorphism between them (`toGromov`): it commutes with the boundary
(`toGromov_sbd`), preserves the ℓ¹ norm (`l1_toGromov`), and every boundary comes from a boundary
(`exists_sbd_of_mem_boundaries`). Any commutative ring of coefficients is allowed, ordered for the
norm.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.GromovSingularChains

open CategoryTheory AlgebraicTopology MathlibExt.SingularSubdivision
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge
  MathlibExt.AffineSimplicialSSet GromovNorm

variable (k : Type) [CommRing k] (X : Type) [TopologicalSpace X]

/-- The chain complexes of the two models are isomorphic. -/
def cpxIso : fullCpx k (singular X) ≅ (chainsFunctor k).obj (TopCat.of X) :=
  fullCpxIso (singular X) k ≪≫ (alternatingFaceMapComplex (ModuleCat.{0} k)).mapIso
    (((SimplicialObject.whiskering _ _).obj (ModuleCat.free k)).mapIso (toSSetIso X))

/-- The identity on simplices, between the two models of singular chains. -/
def toGromov (n : ℕ) : SC (singular X) k n →ₗ[k] Chain k (TopCat.of X) n :=
  Finsupp.lmapDomain k k ((toSSetIso X).hom.app (Opposite.op (SimplexCategory.mk n)))

theorem cpxIso_hom_f (n : ℕ) : ((cpxIso k X).hom.f n).hom = toGromov k X n := rfl

variable {k X}

/-- The identification commutes with the boundary. -/
theorem toGromov_sbd (n : ℕ) (c : SC (singular X) k (n + 1)) :
    toGromov k X n (sbd n c) = bd k (TopCat.of X) n (toGromov k X (n + 1) c) := by
  have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((cpxIso k X).hom.comm (n + 1) n)) c
  rw [fullCpx_d] at h
  exact h.symm

theorem toGromov_surjective (n : ℕ) : Function.Surjective (toGromov k X n) :=
  Finsupp.mapDomain_surjective (((toSSetIso X).app
    (Opposite.op (SimplexCategory.mk n))).toEquiv).surjective

/-- Every boundary comes from a boundary. -/
theorem exists_sbd_of_mem_boundaries {n : ℕ} {b : Chain k (TopCat.of X) n}
    (hb : b ∈ boundaries k (TopCat.of X) n) :
    ∃ c : SC (singular X) k (n + 1), toGromov k X n (sbd n c) = b := by
  obtain ⟨a, rfl⟩ := hb
  obtain ⟨c, rfl⟩ := toGromov_surjective (n + 1) a
  exact ⟨c, toGromov_sbd n c⟩

/-- The identification preserves the ℓ¹ norm. -/
theorem l1_toGromov [LinearOrder k] [IsStrictOrderedRing k] (n : ℕ) (c : SC (singular X) k n) :
    l1 (toGromov k X n c) = c.sum fun _ a => |a| :=
  Finsupp.sum_mapDomain_index_inj (((toSSetIso X).app
    (Opposite.op (SimplexCategory.mk n))).toEquiv).injective

end MathlibExt.GromovSingularChains
