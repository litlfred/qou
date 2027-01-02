import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Lattice

/-!
# When a sum of representations is faithful

Long's observation for groups like the braid groups, where only central elements commute with a
normal subgroup that is not central (`LargeNormals`): two such normal subgroups meet in a third
(`inf_not_le_center`). So a finite sum of representations is faithful exactly when one summand is
faithful modulo the centre (`injective_iff_exists`), and a summand may be replaced by one that agrees
with it up to a sign (`ker_le_center_of_twist`).

For the map from the braid group on five strands to the Hecke algebra this leaves one block, of
partition `(3,2)` and dimension five. `LargeNormals` for braid groups is a hypothesis here.

-- Ref: [long1986-normal-subgroups]
-/

set_option autoImplicit false

namespace MathlibExt.NormalKernels

open Subgroup

variable {G : Type*} [Group G]

/-- Only central elements commute with a normal subgroup that is not central. This holds for braid
groups on at least three strands. -/
def LargeNormals (G : Type*) [Group G] : Prop :=
  ∀ N : Subgroup G, N.Normal → ¬ N ≤ center G → centralizer (N : Set G) ≤ center G

/-- **Long's lemma.** Two normal subgroups that are not central meet in a subgroup that is not
central. The homomorphism `e` to a commutative group is injective on the centre, like the exponent
sum of braids. -/
theorem inf_not_le_center {M : Type*} [CommGroup M] (e : G →* M)
    (he : ∀ z ∈ center G, e z = 1 → z = 1) (hG : LargeNormals G) {N₁ N₂ : Subgroup G} [N₁.Normal]
    [N₂.Normal] (h₁ : ¬ N₁ ≤ center G) (h₂ : ¬ N₂ ≤ center G) : ¬ N₁ ⊓ N₂ ≤ center G := by
  intro h
  refine h₂ (le_trans ?_ (hG N₁ inferInstance h₁))
  intro y hy
  rw [mem_centralizer_iff]
  intro x hx
  have h3 : x * y * x⁻¹ * y⁻¹ ∈ N₁ ⊓ N₂ := by
    refine ⟨?_, ?_⟩
    · rw [mul_assoc, mul_assoc, ← mul_assoc y]
      exact N₁.mul_mem hx (Normal.conj_mem inferInstance _ (N₁.inv_mem hx) y)
    · exact N₂.mul_mem (Normal.conj_mem inferInstance _ hy x) (N₂.inv_mem hy)
  have h4 := he _ (h h3) (by simp [mul_comm])
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at h4
  exact h4

/-- The same for finitely many. -/
theorem finset_inf_not_le_center {M : Type*} [CommGroup M] (e : G →* M)
    (he : ∀ z ∈ center G, e z = 1 → z = 1) (hG : LargeNormals G) (hne : center G ≠ ⊤) {ι : Type*}
    (s : Finset ι) (N : ι → Subgroup G) (hN : ∀ i, (N i).Normal) (h : ∀ i ∈ s, ¬ N i ≤ center G) :
    (s.inf N).Normal ∧ ¬ s.inf N ≤ center G := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨by rw [Finset.inf_empty]; infer_instance,
      by rw [Finset.inf_empty, top_le_iff]; exact hne⟩
  | cons i s hi ih =>
    obtain ⟨h1, h2⟩ := ih fun j hj => h j (Finset.mem_cons_of_mem hj)
    have := hN i
    rw [Finset.inf_cons]
    exact ⟨inferInstance, inf_not_le_center e he hG (h i (Finset.mem_cons_self i s)) h2⟩

/-- **A sum of representations is faithful exactly when one summand is faithful modulo the
centre.** `F` stands for the sum: its kernel is the intersection of the kernels of the `ρ i`. It is
assumed to be injective on the centre. -/
theorem injective_iff_exists {M : Type*} [CommGroup M] (e : G →* M)
    (he : ∀ z ∈ center G, e z = 1 → z = 1) (hG : LargeNormals G) (hne : center G ≠ ⊤) {ι : Type*}
    [Fintype ι] {P : ι → Type*} [∀ i, Group (P i)] (ρ : ∀ i, G →* P i) {Q : Type*} [Group Q]
    (F : G →* Q) (hF : ∀ g, F g = 1 ↔ ∀ i, ρ i g = 1) (hz : ∀ z ∈ center G, F z = 1 → z = 1) :
    Function.Injective F ↔ ∃ i, (ρ i).ker ≤ center G := by
  have hk : Finset.univ.inf (fun i => (ρ i).ker) = F.ker := by
    ext g; simp [Finset.inf_eq_iInf, mem_iInf, MonoidHom.mem_ker, hF]
  rw [← MonoidHom.ker_eq_bot_iff]
  constructor
  · intro h
    by_contra hn
    push Not at hn
    have := (finset_inf_not_le_center e he hG hne Finset.univ _ (fun i => inferInstance)
      fun i _ => hn i).2
    rw [hk, h] at this
    exact this bot_le
  · rintro ⟨i, hi⟩
    rw [eq_bot_iff]
    intro g hg
    have h1 : g ∈ (ρ i).ker := (hF g).1 hg i
    exact hz g (hi h1) hg

/-- If all summands but one are known to be unfaithful modulo the centre, the remaining one
decides. -/
theorem injective_iff_of_unique {M : Type*} [CommGroup M] (e : G →* M)
    (he : ∀ z ∈ center G, e z = 1 → z = 1) (hG : LargeNormals G) (hne : center G ≠ ⊤) {ι : Type*}
    [Fintype ι] {P : ι → Type*} [∀ i, Group (P i)] (ρ : ∀ i, G →* P i) {Q : Type*} [Group Q]
    (F : G →* Q) (hF : ∀ g, F g = 1 ↔ ∀ i, ρ i g = 1) (hz : ∀ z ∈ center G, F z = 1 → z = 1)
    (j : ι) (hj : ∀ i, i ≠ j → (ρ i).ker ≤ center G → (ρ j).ker ≤ center G) :
    Function.Injective F ↔ (ρ j).ker ≤ center G := by
  rw [injective_iff_exists e he hG hne ρ F hF hz]
  constructor
  · rintro ⟨i, hi⟩
    by_cases h : i = j
    · exact h ▸ hi
    · exact hj i h hi
  · exact fun h => ⟨j, h⟩

/-- **Twisting by a sign.** Two representations whose kernels agree on the kernel of a homomorphism
`χ` that is not central are faithful modulo the centre together. For a block of the Hecke algebra and
the block of the transposed partition, `χ` is the parity of the exponent sum. -/
theorem ker_le_center_of_twist {M : Type*} [CommGroup M] (e : G →* M)
    (he : ∀ z ∈ center G, e z = 1 → z = 1) (hG : LargeNormals G) {P P' S : Type*} [Group P]
    [Group P'] [Group S] (ρ : G →* P) (ρ' : G →* P') (χ : G →* S) (hχ : ¬ χ.ker ≤ center G)
    (h : ∀ g, χ g = 1 → ρ g = 1 → ρ' g = 1) (h' : ρ'.ker ≤ center G) : ρ.ker ≤ center G := by
  by_contra hn
  exact inf_not_le_center e he hG hn hχ fun g hg => h' (h g hg.2 hg.1)

end MathlibExt.NormalKernels
