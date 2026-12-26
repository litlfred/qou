import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.Coset.Defs
import Mathlib.GroupTheory.GroupAction.Quotient

/-!
# The first letter of an element of an amalgamated product

Let `Γ` be the amalgamated product of groups `G i` over a common subgroup `H`. An element of `Γ` has
a normal form, and the first letter of the normal form in `G i`, up to right multiplication by `H`,
is a map `ρ i : Γ → G i ⧸ H`, with `ρ i x = 1` if the normal form does not start in `G i`.

* `exists_firstLetter`: the maps `ρ i` satisfy `ρ i 1 = 1`, `ρ i (g x) = g ρ i x` for `g ∈ G i`, and
  for `i ≠ j` one of `ρ i x`, `ρ j x` is `1`.

In the tree of the amalgam, `ρ i x` is the edge at the vertex `G i` in the direction of `x`. These
three properties are all that is used of the normal form theorem later on.
-/

set_option autoImplicit false

namespace MathlibExt.AmalgamFirstLetter

open Monoid

theorem exists_decidableEq (α : Type*) : ∃ _ : DecidableEq α, True := by
  have h : ∀ a b : α, ∃ _ : Decidable (a = b), True := fun a b => by
    by_cases h : a = b
    exacts [⟨isTrue h, trivial⟩, ⟨isFalse h, trivial⟩]
  choose f _ using h
  exact ⟨f, trivial⟩

/-- **The first letter.** -/
theorem exists_firstLetter {ι : Type*} {G : ι → Type*} [∀ i, Group (G i)] {H : Type*} [Group H]
    (φ : ∀ i, H →* G i) (hφ : ∀ i, Function.Injective (φ i)) :
    ∃ ρ : ∀ i, PushoutI φ → G i ⧸ (φ i).range,
      (∀ i, ρ i 1 = QuotientGroup.mk 1) ∧
      (∀ i (g : G i) x, ρ i (PushoutI.of i g * x) = g • ρ i x) ∧
      ∀ i j, i ≠ j → ∀ x, ρ i x = QuotientGroup.mk 1 ∨ ρ j x = QuotientGroup.mk 1 := by
  obtain ⟨_, -⟩ := exists_decidableEq ι
  choose _ _ using fun i => exists_decidableEq (G i)
  obtain ⟨d⟩ := PushoutI.NormalWord.transversal_nonempty φ hφ
  let w : PushoutI φ → PushoutI.NormalWord d := fun x => x • PushoutI.NormalWord.empty
  have hne : ∀ i (v : PushoutI.NormalWord d), v.toWord.fstIdx ≠ some i →
      (QuotientGroup.mk (PushoutI.NormalWord.equivPair i v).head : G i ⧸ (φ i).range)
        = QuotientGroup.mk 1 := by
    intro i v hv
    have : (PushoutI.NormalWord.equivPair i v).head = φ i v.head := by
      show (CoprodI.Word.equivPair i (CoprodI.of (φ i v.head) • v.toWord)).head = _
      rw [CoprodI.Word.equivPair_smul_same, CoprodI.Word.equivPair_eq_of_fstIdx_ne hv, mul_one]
    rw [this, QuotientGroup.eq]
    simp
  refine ⟨fun i x => QuotientGroup.mk (PushoutI.NormalWord.equivPair i (w x)).head, ?_, ?_, ?_⟩
  · intro i
    refine hne i _ ?_
    simp [w, PushoutI.NormalWord.empty, CoprodI.Word.fstIdx, CoprodI.Word.empty]
  · intro i g x
    have : w (PushoutI.of i g * x) = PushoutI.of i g • w x := mul_smul _ _ _
    show QuotientGroup.mk (PushoutI.NormalWord.equivPair i (w _)).head = _
    rw [this, PushoutI.NormalWord.summand_smul_def, Equiv.apply_symm_apply]
    rfl
  · intro i j hij x
    by_cases h : (w x).toWord.fstIdx = some i
    · exact Or.inr (hne j _ (by rw [h]; simpa using hij))
    · exact Or.inl (hne i _ h)

end MathlibExt.AmalgamFirstLetter
