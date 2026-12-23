import QOU.Transcendental.MathlibExt.SingularOpenMayerVietoris
import MathlibExt.MayerVietorisFinite

/-!
# Inclusion–exclusion for the Euler characteristic of an open cover

Let `𝒢` be a family of open sets of a space, closed under intersection, whose members have
finite singular homology vanishing above degree `N` (coefficients in any ring, lengths of
modules). Then a union of `n` members has finite homology, vanishing above `N + n`, and
`χ(⋃ᵢ Wᵢ) = Σ_{∅ ≠ T} (-1)^{|T|+1} χ(⋂_{i ∈ T} Wᵢ)` (`euler_inclusionExclusion`).

**Why.** Induction on the number of sets with Mayer–Vietoris
(`MathlibExt.SingularOpenMayerVietoris.open_mayerVietoris`):
`χ(W ∪ V) = χ(W) + χ(V) − χ(W ∩ V)`, where `W ∩ ⋃ᵢ Wᵢ = ⋃ᵢ (W ∩ Wᵢ)` is again a union of as
many members, and the subsets of `insert j s` are those of `s` and those of `s` with `j` added.
For the open stars of a finite simplicial complex the intersections are empty or contractible,
and the formula becomes the alternating count of faces.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.EulerInclusionExclusion

open Set MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.LinearSimplices

universe u

variable (k : Type u) [CommRing k] {X : Type u} [TopologicalSpace X]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- The inclusion–exclusion sum `Σ_{∅ ≠ T ⊆ s} (-1)^{|T|+1} χ(⋂_{i ∈ T} Wᵢ)`, in degree `N`. -/
def ieSum {ι : Type*} (W : ι → Set X) (s : Finset ι) (N : ℕ) : ℤ :=
  ∑ T ∈ s.powerset, if T.Nonempty then (-1) ^ (T.card + 1) * χ (cpx k (⋂ i ∈ T, W i)) N else 0

/-- **Inclusion–exclusion for `χ` of a finite union of members of `𝒢`.** -/
theorem euler_inclusionExclusion {ι : Type*} [DecidableEq ι] (𝒢 : Set (Set X))
    (hopen : ∀ W ∈ 𝒢, IsOpen W) (hinter : ∀ W ∈ 𝒢, ∀ W' ∈ 𝒢, W ∩ W' ∈ 𝒢) {N : ℕ}
    (hfin : ∀ W ∈ 𝒢, FinLen (cpx k W) ∧ Bdd (cpx k W) N) (s : Finset ι) (W : ι → Set X)
    (hW : ∀ i ∈ s, W i ∈ 𝒢) :
    FinLen (cpx k (⋃ i ∈ s, W i)) ∧ Bdd (cpx k (⋃ i ∈ s, W i)) (N + s.card) ∧
      ∀ M, N + s.card ≤ M → χ (cpx k (⋃ i ∈ s, W i)) M = ieSum k W s N := by
  induction s using Finset.induction_on generalizing W with
  | empty =>
    rw [show (⋃ i ∈ (∅ : Finset ι), W i) = ∅ by simp]
    obtain ⟨f, b, h⟩ := MathlibExt.MayerVietorisFinite.empty (k := k)
      (Y := singular (∅ : Set X)) fun n => ⟨fun (σ : C(Δ n, (∅ : Set X))) => (σ (vert n 0)).2⟩
    refine ⟨f, b.mono (Nat.zero_le _), fun M _ => ?_⟩
    rw [h, ieSum, Finset.powerset_empty, Finset.sum_singleton, if_neg Finset.not_nonempty_empty]
  | insert j s hj ih =>
    have hWj := hW j (Finset.mem_insert_self j s)
    have hs : ∀ i ∈ s, W i ∈ 𝒢 := fun i hi => hW i (Finset.mem_insert_of_mem hi)
    have hs' : ∀ i ∈ s, W j ∩ W i ∈ 𝒢 := fun i hi => hinter _ hWj _ (hs i hi)
    obtain ⟨fV, bV, hV⟩ := ih W hs
    obtain ⟨fI, bI, hI⟩ := ih (fun i => W j ∩ W i) hs'
    have hinter_eq : W j ∩ ⋃ i ∈ s, W i = ⋃ i ∈ s, W j ∩ W i := inter_iUnion₂ _ _
    rw [← hinter_eq] at fI bI hI
    obtain ⟨fj, bj⟩ := hfin _ hWj
    have hVo : IsOpen (⋃ i ∈ s, W i) := isOpen_biUnion fun i hi => hopen _ (hs i hi)
    obtain ⟨f, b, hχ⟩ := open_mayerVietoris k (hopen _ hWj) hVo fj fV fI
      (bj.mono (Nat.le_add_right _ _))
      bV bI
    rw [Finset.set_biUnion_insert, Finset.card_insert_of_notMem hj, ← add_assoc]
    refine ⟨f, b, fun M hM => ?_⟩
    rw [hχ M hM, hV M (by omega), hI M (by omega), eulerChar_stable bj (by omega), ieSum, ieSum,
      ieSum, Finset.sum_powerset_insert hj]
    have hterm : ∀ T ∈ s.powerset, (if (insert j T).Nonempty then
        (-1) ^ ((insert j T).card + 1) * χ (cpx k (⋂ i ∈ insert j T, W i)) N else 0) =
        (if T.Nonempty then 0 else χ (cpx k (W j)) N) -
          (if T.Nonempty then (-1) ^ (T.card + 1) *
            χ (cpx k (⋂ i ∈ T, W j ∩ W i)) N else 0) := by
      intro T hT
      have hjT : j ∉ T := fun h => hj (Finset.mem_powerset.1 hT h)
      rw [if_pos (Finset.insert_nonempty j T), Finset.card_insert_of_notMem hjT,
        Finset.set_biInter_insert]
      rcases T.eq_empty_or_nonempty with rfl | hne
      · simp
      · rw [if_pos hne, if_pos hne, show (⋂ i ∈ T, W j ∩ W i) = W j ∩ ⋂ i ∈ T, W i by
          simpa using inter_biInter (s := (T : Set ι)) (Finset.coe_nonempty.2 hne) W (W j)]
        ring
    rw [Finset.sum_congr rfl hterm, Finset.sum_sub_distrib]
    have h0 : ∑ T ∈ s.powerset, (if T.Nonempty then (0 : ℤ) else χ (cpx k (W j)) N) =
        χ (cpx k (W j)) N := by
      rw [Finset.sum_eq_single_of_mem ∅ (Finset.empty_mem_powerset s)
        (fun T _ hT => if_pos (Finset.nonempty_iff_ne_empty.2 hT)),
        if_neg Finset.not_nonempty_empty]
    rw [h0]
    ring

end MathlibExt.EulerInclusionExclusion

end
