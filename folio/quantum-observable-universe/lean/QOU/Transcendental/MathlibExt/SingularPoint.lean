import MathlibExt.EulerCharFinite
import QOU.Transcendental.MathlibExt.SingularChainsBridge
import Mathlib.RingTheory.FiniteLength

/-!
# The singular homology of a point

With coefficients in a ring `k` that is simple as a module over itself (a field, when `k` is
commutative), the singular homology of a point is `k` in degree `0` and `0` above, so it is
finite, bounded by `0`, and its Euler characteristic is `1` (`point`). The computation is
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

/-- **A point has finite homology, bounded by `0`, with Euler characteristic `1`.** -/
theorem point [IsSimpleModule k k] :
    FinLen (fullCpx k (singular PUnit.{u + 1})) ∧ Bdd (fullCpx k (singular PUnit.{u + 1})) 0 ∧
      eulerChar (fullCpx k (singular PUnit.{u + 1})) 0 = 1 := by
  have hk : Module.length k k = 1 := Module.length_eq_one k k
  have hfin : IsFiniteLength k k := Module.length_ne_top_iff.1 (by rw [hk]; exact ENat.one_ne_top)
  obtain ⟨hN, hA⟩ := isFiniteLength_iff_isNoetherian_isArtinian.1 hfin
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
      len, h0.length_eq, hk]
    rfl

end MathlibExt.SingularPoint

end
