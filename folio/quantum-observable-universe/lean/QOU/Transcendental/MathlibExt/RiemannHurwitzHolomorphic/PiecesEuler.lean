import Mathlib.Topology.Homotopy.Contractible
import QOU.Transcendental.MathlibExt.FibreEulerBase

/-!
# The Euler characteristic of a disjoint union of contractible open sets

If an open set is a disjoint union of `n` contractible open sets, then its singular homology over a
commutative Artinian ring `k` is finite and its Euler characteristic is `n ℓ(k)`, where `ℓ(k)` is the
length of `k` (`euler_pieces`); over a field this is `n`.

Archimedean step: T3 euler_pieces
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge
  MathlibExt.LinearSimplices

universe u

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **The Euler characteristic counts contractible pieces.** -/
theorem euler_pieces (k : Type u) [CommRing k] [IsArtinianRing k] {E : Type u} [TopologicalSpace E]
    {n : ℕ} (O : Fin n → Set E) (ho : ∀ i, IsOpen (O i)) (hd : Pairwise (Function.onFun Disjoint O))
    (hc : ∀ i, ContractibleSpace (O i)) :
    FinLen (cpx k (⋃ i, O i)) ∧ ∃ M, Bdd (cpx k (⋃ i, O i)) M ∧ ∀ M', M ≤ M' →
      χ (cpx k (⋃ i, O i)) M' = n * EulerCharExactSequence.len (k := k) k := by
  have key : ∀ s : Finset (Fin n), FinLen (cpx k (⋃ i ∈ s, O i)) ∧ ∃ M, Bdd (cpx k (⋃ i ∈ s, O i)) M ∧
      ∀ M', M ≤ M' → χ (cpx k (⋃ i ∈ s, O i)) M' =
        s.card * EulerCharExactSequence.len (k := k) k := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      rw [show (⋃ i ∈ (∅ : Finset (Fin n)), O i) = ∅ by simp]
      obtain ⟨f, b, h⟩ := MathlibExt.MayerVietorisFinite.empty (k := k)
        (Y := singular (∅ : Set E)) fun n => ⟨fun (σ : C(Δ n, (∅ : Set E))) => (σ (vert n 0)).2⟩
      exact ⟨f, 0, b, fun M' _ => by rw [h]; simp⟩
    | insert j s hj ih =>
      obtain ⟨f, M, b, h⟩ := ih
      rw [Finset.set_biUnion_insert]
      have hI : O j ∩ ⋃ i ∈ s, O i = ∅ := by
        refine disjoint_iff_inter_eq_empty.1 (disjoint_iUnion₂_right.2 fun i hi => hd ?_)
        rintro rfl; exact hj hi
      obtain ⟨f0, b0, h0⟩ := MathlibExt.MayerVietorisFinite.empty (k := k)
        (Y := singular (∅ : Set E)) fun n => ⟨fun (σ : C(Δ n, (∅ : Set E))) => (σ (vert n 0)).2⟩
      obtain ⟨fP, bP, hP⟩ := MathlibExt.SingularPoint.point k
      haveI := hc j
      let cW := chainHomotopyEquiv k (ContractibleSpace.hequiv (O j) PUnit.{u + 1}).some
      have fj : FinLen (cpx k (O j)) := fP.of_homotopyEquiv cW.symm
      have bj : Bdd (cpx k (O j)) M := (bP.mono (Nat.zero_le M)).of_homotopyEquiv cW.symm
      have fI : FinLen (cpx k (O j ∩ ⋃ i ∈ s, O i)) := by rw [hI]; exact f0
      have bI : Bdd (cpx k (O j ∩ ⋃ i ∈ s, O i)) M := by rw [hI]; exact b0.mono (Nat.zero_le M)
      have hO : IsOpen (⋃ i ∈ s, O i) := isOpen_biUnion fun i _ => ho i
      obtain ⟨f', b', h'⟩ := open_mayerVietoris k (ho j) hO fj f
        fI bj b bI
      refine ⟨f', M + 1, b', fun M' hM' => ?_⟩
      rw [h' M' hM', h M' (by omega), hI, h0, Finset.card_insert_of_notMem hj]
      have : χ (cpx k (O j)) M' = EulerCharExactSequence.len (k := k) k := by
        rw [cpx, eulerChar_eq cW, eulerChar_stable bP (Nat.zero_le M'), hP]
      rw [this]; push_cast; ring
  have h := key Finset.univ
  simpa using h

end MathlibExt.RiemannHurwitzHolomorphic

end
