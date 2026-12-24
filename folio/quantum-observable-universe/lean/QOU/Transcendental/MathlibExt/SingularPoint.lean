import MathlibExt.EulerCharFinite
import QOU.Transcendental.MathlibExt.SingularChainsBridge
import Mathlib.RingTheory.FiniteLength
import Mathlib.RingTheory.HopkinsLevitzki

/-!
# The singular homology of a point

With coefficients in a commutative Artinian ring `k`, the singular homology of a point is `k` in
degree `0` and `0` above, so it is finite, bounded by `0`, and its Euler characteristic is the
length `ℓ(k)` of `k` as a module over itself (`point`); for a field `ℓ(k) = 1`. Artinian is the
weakest hypothesis under which the point has finite length at all: over `ℤ` its `H₀ = ℤ` does
not. The computation is
Mathlib's, for totally disconnected spaces
(`AlgebraicTopology.singularChainComplexFunctorIsoOfTotallyDisconnectedSpace`), read through
`MathlibExt.SingularChainsBridge.chainsIso`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularPoint

open CategoryTheory CategoryTheory.Limits AlgebraicTopology MathlibExt.EulerCharExactSequence
  MathlibExt.EulerCharFinite MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge

universe u

variable (k : Type u) [CommRing k]

/-- The singular chains of a point, as Mathlib's alternating constant complex. -/
def pointIso :
    fullCpx k (singular PUnit.{u + 1}) ≅
      ChainComplex.alternatingConst.obj (∐ fun _ : TopCat.of PUnit.{u + 1} => ModuleCat.of k k) :=
  chainsIso k PUnit.{u + 1} ≪≫
    singularChainComplexFunctorIsoOfTotallyDisconnectedSpace (ModuleCat.{u} k) _ _

/-- `H₀` of a point is `k`. -/
def homologyZero :
    (fullCpx k (singular PUnit.{u + 1})).homology 0 ≅ ModuleCat.of k k :=
  (HomologicalComplex.homologyFunctor _ _ 0).mapIso (pointIso k) ≪≫
    ChainComplex.alternatingConstHomologyZero _ ≪≫
      haveI : Unique (TopCat.of PUnit.{u + 1}) := inferInstanceAs (Unique PUnit)
      coproductUniqueIso _

/-- **A point has finite homology, bounded by `0`, with Euler characteristic the length of
`k`.** -/
theorem point [IsArtinianRing k] :
    FinLen (fullCpx k (singular PUnit.{u + 1})) ∧ Bdd (fullCpx k (singular PUnit.{u + 1})) 0 ∧
      eulerChar (fullCpx k (singular PUnit.{u + 1})) 0 = len (k := k) k := by
  haveI hN : IsNoetherian k k := inferInstance
  haveI hA : IsArtinian k k := inferInstance
  have h0 := (homologyZero k).toLinearEquiv
  have hz : ∀ n, n ≠ 0 → Subsingleton ((fullCpx k (singular PUnit.{u + 1})).homology n) :=
    fun n hn => (ModuleCat.isZero_iff_subsingleton).1
      (((ChainComplex.alternatingConst_exactAt _ n hn).of_iso (pointIso k).symm).isZero_homology)
  refine ⟨fun n => ?_, fun n hn => ?_, ?_⟩
  · rcases eq_or_ne n 0 with rfl | hn
    · exact ⟨isNoetherian_of_linearEquiv h0.symm, isArtinian_of_linearEquiv h0.symm⟩
    · haveI := hz n hn
      exact ⟨inferInstance, inferInstance⟩
  · haveI := hz n (by omega)
    simp [len, Module.length_eq_zero]
  · simp only [eulerChar, zero_add, Finset.range_one, Finset.sum_singleton, pow_zero, one_mul,
      len, h0.length_eq]

end MathlibExt.SingularPoint

end
