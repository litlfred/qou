import QOU.Transcendental.MathlibExt.FibreEuler
import QOU.Transcendental.MathlibExt.FibreRestrictTrivial
import MathlibExt.OpenInduction

/-!
# The Euler characteristic of a bundle over a base with open induction

Let `p : E → B` be a fibre bundle with fibre `F`, where `B` has open induction
(`MathlibExt.OpenInduction`) and `F` has finite singular homology over a commutative Artinian ring
`k`. Then `E` and `B` have finite singular homology and `ℓ(k) · χ(E) = χ(F) · χ(B)`
(`euler_mul_openInduction`), with `ℓ(k)` the length of `k` (`1` for a field).

**Why.** The property "`V` and `p⁻¹(V)` have finite homology and `ℓ(k) · χ(p⁻¹V) = χ(F) · χ(V)`" of
subsets `V` of the base is glued, by the Mayer–Vietoris sequences of `V ∪ V'` and of its preimage
(`MathlibExt.FibreEulerStep.Good.union`). It holds for a small contractible `V`, over which the
bundle is a product, so that `p⁻¹(V)` has the homotopy type of `F`. Open induction on the base gives
it for the whole base.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTower

open Set Metric MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEulerStep MathlibExt.FibreEulerBase

local notation "χ" => EulerCharExactSequence.eulerChar

section Bundle

universe u

variable (k : Type u) [CommRing k] {E B F : Type u} [TopologicalSpace E] [TopologicalSpace B]
  [TopologicalSpace F]

/-- **`ℓ(k) · χ(E) = χ(F) · χ(B)` for a fibre bundle over a base with open induction.** -/
theorem euler_mul_openInduction [IsArtinianRing k] (hB : OpenInduction B) (p : C(E, B)) {N : ℕ}
    (fF : FinLen (fullCpx k (singular F))) (bF : Bdd (fullCpx k (singular F)) N)
    (hloc : ∀ x : B, ∃ U : Set B, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × F, ∀ z, ((e z).1 : B) = p z) :
    FinLen (fullCpx k (singular E)) ∧ FinLen (fullCpx k (singular B)) ∧ ∃ M,
      Bdd (fullCpx k (singular E)) M ∧ Bdd (fullCpx k (singular B)) M ∧ ∀ M', M ≤ M' →
        EulerCharExactSequence.len (k := k) k * χ (fullCpx k (singular E)) M' =
          χ (fullCpx k (singular F)) N * χ (fullCpx k (singular B)) M' := by
  have key : Good k p F N univ := by
    refine hB (Good k p F N) (Good.of_trivial k fF bF (Or.inl rfl))
      (fun A A' hA hA' a a' b => Good.union k hA hA' a a' b) fun x => ?_
    obtain ⟨U, hU, hxU, e, he⟩ := hloc x
    refine ⟨U, hU, hxU, fun W hWU _ hWc => Good.of_trivial k fF bF (Or.inr ?_)⟩
    obtain ⟨c⟩ := ContractibleSpace.hequiv_unit W
    have hc : Nonempty (ContinuousMap.HomotopyEquiv W PUnit.{u + 1}) :=
      ⟨c.trans (Homeomorph.homeomorphOfUnique Unit PUnit.{u + 1}).toHomotopyEquiv⟩
    exact ⟨hc, MathlibExt.FibreRestrictTrivial.preimage_hequiv p hWU e he hc⟩
  obtain ⟨fB, fE, M, bB, bE, hχ⟩ := key
  rw [preimage_univ] at fE bE hχ
  let eB := chainHomotopyEquiv k (Homeomorph.Set.univ B).toHomotopyEquiv
  let eE := chainHomotopyEquiv k (Homeomorph.Set.univ E).toHomotopyEquiv
  refine ⟨fE.of_homotopyEquiv eE, fB.of_homotopyEquiv eB, M, bE.of_homotopyEquiv eE,
    bB.of_homotopyEquiv eB, fun M' hM' => ?_⟩
  rw [← eulerChar_eq eE, ← eulerChar_eq eB]
  exact hχ M' hM'

end Bundle

end MathlibExt.FibreEulerTower

end
