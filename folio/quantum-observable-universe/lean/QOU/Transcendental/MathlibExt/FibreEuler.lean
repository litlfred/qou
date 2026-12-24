import QOU.Transcendental.MathlibExt.FibreEulerBase

/-!
# Multiplicativity of the Euler characteristic of a fibre bundle

Let `p : E → B` be continuous and `F` a space with finite singular homology over a commutative
Artinian ring `k` (for instance a field), vanishing above degree `N`. Suppose `B` is covered by
finitely many open sets `W i` from a family `𝒢` of open sets closed under intersection, each
member of which is empty or contractible with `p⁻¹(W)` homotopy equivalent to `F`; for a fibre
bundle with fibre `F` over a manifold, a good cover by trivialising balls is such a family. Then
`E` and `B` have finite homology and `ℓ(k) · χ(E) = χ(F) · χ(B)` (`euler_mul`), where `ℓ(k)`
is the length of `k`, the Euler characteristic of a point; over a field `ℓ(k) = 1`. Artinian is
the weakest hypothesis under which homology lengths are finite, since a point has `H₀ = k`.

**Why.** By induction on the number of sets, every finite union `V` of members of `𝒢` is good
(`MathlibExt.FibreEulerStep.Good`): a single member is good by
`MathlibExt.FibreEulerBase.Good.of_trivial`, and `V ∪ W` is good when `V`, `W` and `V ∩ W` are
(`MathlibExt.FibreEulerStep.Good.union`, Mayer–Vietoris in base and total space), where
`V ∩ W = ⋃ᵢ (Wᵢ ∩ W)` is again a union of as many members of `𝒢`. This is the argument of
Hatcher, *Algebraic Topology*, §3.3 (finite good covers) for the Euler characteristic; no
spectral sequence and no condition on the monodromy is needed.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEuler

open Set MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.FibreEulerStep
  MathlibExt.FibreEulerBase MathlibExt.SingularChainsBridge

universe u

variable (k : Type u) [CommRing k] {E B F : Type u} [TopologicalSpace E] [TopologicalSpace B]
  [TopologicalSpace F]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **`ℓ(k) · χ(E) = χ(F) · χ(B)` over a finite good trivialising cover.** -/
theorem euler_mul [IsArtinianRing k] {ι : Type*} [DecidableEq ι] (p : C(E, B)) {N : ℕ}
    (fF : FinLen (fullCpx k (singular F))) (bF : Bdd (fullCpx k (singular F)) N)
    (𝒢 : Set (Set B)) (hopen : ∀ W ∈ 𝒢, IsOpen W) (hinter : ∀ W ∈ 𝒢, ∀ W' ∈ 𝒢, W ∩ W' ∈ 𝒢)
    (htriv : ∀ W ∈ 𝒢, W = ∅ ∨ (Nonempty (ContinuousMap.HomotopyEquiv W PUnit.{u + 1}) ∧
      Nonempty (ContinuousMap.HomotopyEquiv (p ⁻¹' W) F)))
    (s : Finset ι) (W : ι → Set B) (hW : ∀ i ∈ s, W i ∈ 𝒢) (hcover : ⋃ i ∈ s, W i = univ) :
    FinLen (fullCpx k (singular E)) ∧ FinLen (fullCpx k (singular B)) ∧ ∃ M,
      Bdd (fullCpx k (singular E)) M ∧ Bdd (fullCpx k (singular B)) M ∧ ∀ M', M ≤ M' →
        EulerCharExactSequence.len (k := k) k * χ (fullCpx k (singular E)) M' =
          χ (fullCpx k (singular F)) N * χ (fullCpx k (singular B)) M' := by
  have key : ∀ (s : Finset ι) (W : ι → Set B), (∀ i ∈ s, W i ∈ 𝒢) →
      Good k p F N (⋃ i ∈ s, W i) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro W _
      rw [show (⋃ i ∈ (∅ : Finset ι), W i) = ∅ by simp]
      exact Good.of_trivial k fF bF (Or.inl rfl)
    | insert j s _ ih =>
      intro W hW
      have hj := hW j (Finset.mem_insert_self j s)
      have hs : ∀ i ∈ s, W i ∈ 𝒢 := fun i hi => hW i (Finset.mem_insert_of_mem hi)
      rw [Finset.set_biUnion_insert]
      refine Good.union k (hopen _ hj) (isOpen_biUnion fun i hi => hopen _ (hs i hi))
        (Good.of_trivial k fF bF (htriv _ hj)) (ih W hs) ?_
      rw [inter_iUnion₂]
      exact ih (fun i => W j ∩ W i) fun i hi => hinter _ hj _ (hs i hi)
  obtain ⟨fB, fE, M, bB, bE, hχ⟩ := key s W hW
  rw [hcover] at fB fE bB bE hχ
  rw [preimage_univ] at fE bE hχ
  let eB := chainHomotopyEquiv k (Homeomorph.Set.univ B).toHomotopyEquiv
  let eE := chainHomotopyEquiv k (Homeomorph.Set.univ E).toHomotopyEquiv
  refine ⟨fE.of_homotopyEquiv eE, fB.of_homotopyEquiv eB, M, bE.of_homotopyEquiv eE,
    bB.of_homotopyEquiv eB, fun M' hM' => ?_⟩
  rw [← eulerChar_eq eE, ← eulerChar_eq eB]
  exact hχ M' hM'

end MathlibExt.FibreEuler

end
