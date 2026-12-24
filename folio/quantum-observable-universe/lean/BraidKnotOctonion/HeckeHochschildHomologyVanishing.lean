import BraidKnotOctonion.HeckeWedderburnGeneral
import MathlibExt.HochschildSeparableHomology

/-!
# `HH_{k+1}(H_{n+1}(q)) = 0` at generic `q`

Bean `qou-1ngt`, part (1). Over a commutative ring `R`, at a parameter `q` with inverse `qi`
whose quantum integers are units (`GenericParameter.GenericUnits`) and whose blocks are separated
by a content power sum, the Hecke algebra `H_{n+1}(q)` is isomorphic to `∏_λ M_{f^λ}(R)`
(`heckeWedderburnOf`). Each block is identified with `End_R(R^{f^λ})` by Mathlib's
`LinearMap.toMatrixAlgEquiv'`. A split full endomorphism algebra is separable, and so is a finite
product of separable algebras (`end_exists_separabilityFamily`, `pi_isSeparabilityFamily`);
separability transports along the isomorphism (`isSeparabilityFamily_mapAlgEquiv`). So
`H_{n+1}(q)` is separable and its Hochschild homology vanishes in every positive degree
(`hh_succ_subsingleton`), and so does its Hochschild cohomology (`hhCohom_succ_subsingleton`). At `k = 0`: `HH₁(H_{n+1}(q)) = 0`, so the Hochschild-one route sees
nothing at generic `q`. Ring-first: no field, no division.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open MathlibExt.HochschildChainComplexAndHKR MathlibExt.HochschildSeparableVanishing
  MathlibExt.HochschildSeparableHomology

variable {R : Type*} [CommRing R]

/-- **`H_{n+1}(q)` is separable** under the hypotheses of the ring Wedderburn isomorphism
`heckeWedderburnOf`: it carries a separability family. -/
theorem hecke_exists_separabilityFamily (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    ∃ (κ : Type) (_ : Fintype κ) (a b : κ → Hecke R q qi n),
      IsSeparabilityFamily (R := R) a b := by
  have hblock : ∀ lam : Partition (n + 1),
      ∃ a b : StandardYoungTableau (QOU.Mathlib.partitionShape lam) →
          Module.End R (StandardYoungTableau (QOU.Mathlib.partitionShape lam) → R),
        IsSeparabilityFamily (R := R) a b :=
    fun lam => end_exists_separabilityFamily _
  choose a b hab using hblock
  exact ⟨_, inferInstance, _, _, isSeparabilityFamily_mapAlgEquiv (pi_isSeparabilityFamily hab)
    ((heckeWedderburnOf q qi hqi hq2 n hsep).trans
      (AlgEquiv.piCongrRight fun _ => LinearMap.toMatrixAlgEquiv'.symm)).symm⟩

/-- **Hochschild homology of the Hecke algebra vanishes at generic `q`:**
`HH_{k+1}(H_{n+1}(q)) = 0` for every `k`, over any commutative ring, under the hypotheses of
`heckeWedderburnOf`. At `k = 0` this is `HH₁(H_{n+1}(q)) = 0` (bean `qou-1ngt`, part (1)). -/
theorem hecke_hh_succ_subsingleton (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) (k : ℕ) :
    Subsingleton (HH R (Hecke R q qi n) (k + 1)) := by
  obtain ⟨κ, _, a, b, h⟩ := hecke_exists_separabilityFamily q qi hqi hq2 n hsep
  exact hh_succ_subsingleton h k

/-- **Hochschild cohomology of the Hecke algebra vanishes at generic `q`:**
`HH^{k+1}(H_{n+1}(q), H_{n+1}(q)) = 0`, the last sentence of part (3) of
`prop:gb-spectral-sequence` (Weibel §9.2), from `hhCohom_succ_subsingleton`. -/
theorem hecke_hhCohom_succ_subsingleton (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) (k : ℕ) :
    Subsingleton (MathlibExt.HochschildCochainCupAndGerstenhaber.HHCohom R (Hecke R q qi n)
      (k + 1)) := by
  obtain ⟨κ, _, a, b, h⟩ := hecke_exists_separabilityFamily q qi hqi hq2 n hsep
  exact hhCohom_succ_subsingleton h k

end QOU.SchurWeyl
