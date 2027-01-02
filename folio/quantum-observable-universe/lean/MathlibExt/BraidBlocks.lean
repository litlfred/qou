import MathlibExt.LinkVolumeClass
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.List.OfFn

/-!
# Chains of braid blocks

A `Block` is a braid word on the strands `0, …, N`. `Block.join` puts two blocks on neighbouring
strands and joins them by one crossing, and `chain` joins a list of blocks in order, each to the
next by one crossing of a given sign.

* `chain_iff`: a quantity `V` with values in an additive commutative monoid is additive over the
  blocks of every chain if and only if it is additive for two blocks joined by one crossing and
  vanishes on the closed strand. So additivity across one crossing is all that a sum over blocks
  needs.
* `two_species`: the value on a chain of `Z` blocks of one kind and `N` of another, each block with
  its own choice of branch.
-/

set_option autoImplicit false

namespace MathlibExt.BraidBlocks

open MathlibExt.CrossingChains

/-- A braid word on the strands `0, …, N`. -/
structure Block where
  /-- the last strand -/
  N : ℕ
  /-- the crossings -/
  w : Word
  valid : Valid N w

/-- One strand with no crossing; its closure is the unknot. -/
def strand : Block := ⟨0, [], fun _ h => by simp at h⟩

/-- Two blocks on neighbouring strands, joined by one crossing. -/
def Block.join (B : Block) (ε : Bool) (B' : Block) : Block :=
  ⟨B.N + 1 + B'.N, CrossingChains.join B.N ε B.w B'.w, B.valid.join B'.valid ε⟩

/-- A list of blocks joined to a first one, in order, with the given signs. -/
def chainFrom : Block → List (Bool × Block) → Block
  | B, [] => B
  | B, (ε, B') :: L => chainFrom (B.join ε B') L

/-- A list of blocks joined in order; the sign of the first entry is not used. -/
def chain : List (Bool × Block) → Block
  | [] => strand
  | (_, B) :: L => chainFrom B L

variable {A : Type*} [AddCommMonoid A] {V : Block → A}

theorem chainFrom_eq (hV : ∀ B ε B', V (B.join ε B') = V B + V B') (B : Block)
    (L : List (Bool × Block)) : V (chainFrom B L) = V B + (L.map fun x => V x.2).sum := by
  induction L generalizing B with
  | nil => simp [chainFrom]
  | cons x L ih => rw [chainFrom, ih, hV, List.map_cons, List.sum_cons, add_assoc]

/-- **Additivity over chains is additivity across one crossing.** -/
theorem chain_iff : (∀ L, V (chain L) = (L.map fun x => V x.2).sum) ↔
    V strand = 0 ∧ ∀ B ε B', V (B.join ε B') = V B + V B' := by
  constructor
  · intro h
    exact ⟨by simpa [chain] using h [],
      fun B ε B' => by simpa [chain, chainFrom] using h [(ε, B), (ε, B')]⟩
  · rintro ⟨h0, h⟩ (_ | ⟨⟨_, B⟩, L⟩)
    · simpa [chain] using h0
    · rw [chain, chainFrom_eq h, List.map_cons, List.sum_cons]

/-- The chain of `Z` blocks `p` and `N` blocks `n`, with a branch `b` for each block and a sign `s`
for each joining crossing. -/
def atom {β : Type*} (p n : β → Block) {Z N : ℕ} (s : Fin Z ⊕ Fin N → Bool)
    (b : Fin Z ⊕ Fin N → β) : Block :=
  chain (List.ofFn (fun i => (s (.inl i), p (b (.inl i))))
    ++ List.ofFn fun i => (s (.inr i), n (b (.inr i))))

/-- **Two kinds of blocks.** -/
theorem two_species (h0 : V strand = 0) (h : ∀ B ε B', V (B.join ε B') = V B + V B') {β : Type*}
    (p n : β → Block) {Z N : ℕ} (s : Fin Z ⊕ Fin N → Bool) (b : Fin Z ⊕ Fin N → β) :
    V (atom p n s b) = ∑ i, V (p (b (.inl i))) + ∑ i, V (n (b (.inr i))) := by
  rw [atom, chain_iff.2 ⟨h0, h⟩, List.map_append, List.sum_append, List.map_ofFn, List.map_ofFn,
    List.sum_ofFn, List.sum_ofFn]
  rfl

end MathlibExt.BraidBlocks
