import UGB.GrobnerShirshov.DiamondLemma
import QOU.GrobnerShirshov.QSerreGS
import Mathlib.Algebra.Field.IsField

/-!
# The tensor product of two Gröbner–Shirshov presentations

Let `Σ₁ ⊆ k⟨G₁⟩` and `Σ₂ ⊆ k⟨G₂⟩` be Gröbner–Shirshov bases. The tensor product
`k⟨G₁⟩/(Σ₁) ⊗ k⟨G₂⟩/(Σ₂)` is presented on the disjoint union `G₁ ⊕ G₂` by `Σ₁`, `Σ₂` and
the commutators `y·x − x·y` (`x ∈ G₁`, `y ∈ G₂`). This file proves that this union is
itself a Gröbner–Shirshov basis, for an explicit admissible order, over any commutative
ring `k` once the leading coefficients of `Σ₁` and `Σ₂` are units.

The statement is the tensor-product case of the composition–diamond lemma (Shirshov 1962,
Bokut 1976, Bergman 1978), as surveyed in L. A. Bokut and Y. Chen, *Gröbner–Shirshov
bases and their calculation*, Bull. Math. Sci. 4 (2014) 325–395 [bokutchen2014]. It
replaces three axioms deleted on 2026-12-03 (`tensorOrder`, `tensorRewritingSystem`,
`tensor_gs_basis`, see `StrongMultiplicativity.lean`), which postulated an order and a
system with no specifying property. Here both are definitions and the basis property is
a theorem.

## The order

A word `w` over `G₁ ⊕ G₂` is compared through three keys, lexicographically:

1. `proj₁ w`, its letters from `G₁` in order, under the given order `o₁`;
2. `proj₂ w`, its letters from `G₂` in order, under `o₂`;
3. its *shape* — which positions carry a `G₂` letter — read as a binary number.

The third key is a natural number, so the order is well founded; the three keys determine
the word, so the order is total; and each key is compatible with concatenation. Under it
`y·x > x·y` for `x ∈ G₁`, `y ∈ G₂`, so a commutator rewrites `y x ↦ x y`, and the image
of each rule of `Σᵢ` keeps its leading monomial.

## The compositions

Write `A`, `B` for the copies of `Σ₁`, `Σ₂` and `C` for the commutators. A composition
between two `A` rules lives inside `k⟨G₁⟩`, so it is trivial because `Σ₁` is a basis;
likewise for `B`. `A`–`B` compositions have no common letter, and `C`–`C` compositions are
degenerate. What is left are the compositions of a commutator with a rule of `Σ₁` whose
leading monomial starts with `x`, and with a rule of `Σ₂` whose leading monomial ends with
`y`: these are resolved by moving the `G₂` letter through the `G₁` word letter by letter
(`keyA`, `keyB`). A rule whose leading monomial is empty includes into every word; it is
handled once (`JM_incl_of_lm_nil`).

Everything here is division-free: the only hypothesis on `k` beyond commutativity is that
the leading coefficients of `Σ₁` and `Σ₂` are units, which the composition lemma itself
requires.
-/

set_option linter.unusedSectionVars false

namespace QOU.GrobnerShirshov.Tensor

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond

universe u₁ u₂ v

/-! ## §1  Words over `G₁ ⊕ G₂`: projections and shape -/

section Words

variable {G₁ : Type u₁} {G₂ : Type u₂}

/-- The letters of `w` from the first factor, in order. -/
def proj₁ (w : Monomial (G₁ ⊕ G₂)) : Monomial G₁ := w.filterMap Sum.getLeft?

/-- The letters of `w` from the second factor, in order. -/
def proj₂ (w : Monomial (G₁ ⊕ G₂)) : Monomial G₂ := w.filterMap Sum.getRight?

/-- The positions of `w` that carry a letter of the second factor. -/
def shape (w : Monomial (G₁ ⊕ G₂)) : List Bool := w.map Sum.isRight

/-- A list of bits read as a binary number, most significant bit first. -/
def bval (s : List Bool) : ℕ := s.foldl (fun n b => 2 * n + b.toNat) 0

@[simp] theorem proj₁_nil : proj₁ ([] : Monomial (G₁ ⊕ G₂)) = [] := rfl
@[simp] theorem proj₂_nil : proj₂ ([] : Monomial (G₁ ⊕ G₂)) = [] := rfl
@[simp] theorem shape_nil : shape ([] : Monomial (G₁ ⊕ G₂)) = [] := rfl

@[simp] theorem proj₁_cons_inl (a : G₁) (w : Monomial (G₁ ⊕ G₂)) :
    proj₁ (Sum.inl a :: w) = a :: proj₁ w := rfl
@[simp] theorem proj₁_cons_inr (b : G₂) (w : Monomial (G₁ ⊕ G₂)) :
    proj₁ (Sum.inr b :: w) = proj₁ w := rfl
@[simp] theorem proj₂_cons_inl (a : G₁) (w : Monomial (G₁ ⊕ G₂)) :
    proj₂ (Sum.inl a :: w) = proj₂ w := rfl
@[simp] theorem proj₂_cons_inr (b : G₂) (w : Monomial (G₁ ⊕ G₂)) :
    proj₂ (Sum.inr b :: w) = b :: proj₂ w := rfl
@[simp] theorem shape_cons (a : G₁ ⊕ G₂) (w : Monomial (G₁ ⊕ G₂)) :
    shape (a :: w) = a.isRight :: shape w := rfl

@[simp] theorem proj₁_append (u w : Monomial (G₁ ⊕ G₂)) :
    proj₁ (u ++ w) = proj₁ u ++ proj₁ w := by simp [proj₁]
@[simp] theorem proj₂_append (u w : Monomial (G₁ ⊕ G₂)) :
    proj₂ (u ++ w) = proj₂ u ++ proj₂ w := by simp [proj₂]
@[simp] theorem shape_append (u w : Monomial (G₁ ⊕ G₂)) :
    shape (u ++ w) = shape u ++ shape w := by simp [shape]

@[simp] theorem proj₁_map_inl (w : Monomial G₁) :
    proj₁ (w.map Sum.inl : Monomial (G₁ ⊕ G₂)) = w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih]
@[simp] theorem proj₂_map_inl (w : Monomial G₁) :
    proj₂ (w.map Sum.inl : Monomial (G₁ ⊕ G₂)) = [] := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih]
@[simp] theorem proj₁_map_inr (w : Monomial G₂) :
    proj₁ (w.map Sum.inr : Monomial (G₁ ⊕ G₂)) = [] := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih]
@[simp] theorem proj₂_map_inr (w : Monomial G₂) :
    proj₂ (w.map Sum.inr : Monomial (G₁ ⊕ G₂)) = w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih]

@[simp] theorem length_shape (w : Monomial (G₁ ⊕ G₂)) : (shape w).length = w.length := by
  simp [shape]

theorem length_eq_proj (w : Monomial (G₁ ⊕ G₂)) :
    w.length = (proj₁ w).length + (proj₂ w).length := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [ih] <;> omega

theorem bval_foldl (n : ℕ) (s : List Bool) :
    s.foldl (fun n b => 2 * n + b.toNat) n = n * 2 ^ s.length + bval s := by
  induction s generalizing n with
  | nil => simp [bval]
  | cons b s ih =>
    simp only [List.foldl_cons, List.length_cons, bval]
    rw [ih, ih (2 * 0 + b.toNat), bval]
    ring

theorem bval_append (s t : List Bool) : bval (s ++ t) = bval s * 2 ^ t.length + bval t := by
  rw [bval, List.foldl_append, bval_foldl]
  rfl

theorem bval_cons (b : Bool) (s : List Bool) :
    bval (b :: s) = b.toNat * 2 ^ s.length + bval s := by
  have h := bval_append [b] s
  simpa [bval] using h

theorem bval_lt (s : List Bool) : bval s < 2 ^ s.length := by
  induction s with
  | nil => simp [bval]
  | cons b s ih =>
    rw [bval_cons, List.length_cons, pow_succ]
    generalize 2 ^ s.length = N at ih ⊢
    cases b <;> simp <;> omega

theorem bval_inj {s t : List Bool} (hl : s.length = t.length) (h : bval s = bval t) : s = t := by
  induction s generalizing t with
  | nil =>
    cases t with
    | nil => rfl
    | cons c t => simp at hl
  | cons b s ih =>
    cases t with
    | nil => simp at hl
    | cons c t =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
      rw [bval_cons, bval_cons, hl] at h
      have h1 := bval_lt s
      have h2 := bval_lt t
      rw [hl] at h1
      generalize 2 ^ t.length = N at h h1 h2
      cases b <;> cases c <;> simp at h ⊢
      · exact ih hl h
      · omega
      · omega
      · exact ih hl (by omega)

@[simp] theorem shape_map_inl (w : Monomial G₁) :
    shape (w.map Sum.inl : Monomial (G₁ ⊕ G₂)) = List.replicate w.length false := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih, List.replicate_succ]

@[simp] theorem shape_map_inr (w : Monomial G₂) :
    shape (w.map Sum.inr : Monomial (G₁ ⊕ G₂)) = List.replicate w.length true := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih, List.replicate_succ]

@[simp] theorem bval_replicate_false (n : ℕ) : bval (List.replicate n false) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [List.replicate_succ, bval_cons, ih]; simp

/-- Rebuild a word from its shape and its two projections. -/
def merge : List Bool → Monomial G₁ → Monomial G₂ → Monomial (G₁ ⊕ G₂)
  | [], _, _ => []
  | false :: s, a :: l₁, l₂ => Sum.inl a :: merge s l₁ l₂
  | true :: s, l₁, b :: l₂ => Sum.inr b :: merge s l₁ l₂
  | _, _, _ => []

theorem merge_self (w : Monomial (G₁ ⊕ G₂)) : merge (shape w) (proj₁ w) (proj₂ w) = w := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [merge, ih]

/-- **The three keys determine the word.** -/
theorem eq_of_keys {u w : Monomial (G₁ ⊕ G₂)} (h₁ : proj₁ u = proj₁ w) (h₂ : proj₂ u = proj₂ w)
    (h₃ : bval (shape u) = bval (shape w)) : u = w := by
  have hl : (shape u).length = (shape w).length := by
    rw [length_shape, length_shape, length_eq_proj u, length_eq_proj w, h₁, h₂]
  rw [← merge_self u, ← merge_self w, h₁, h₂, bval_inj hl h₃]

end Words

/-! ## §2  The tensor order -/

section Order

variable {G₁ : Type u₁} {G₂ : Type u₂} (o₁ : AdmissibleOrder G₁) (o₂ : AdmissibleOrder G₂)

/-- The three comparison keys of a word. -/
def keys (w : Monomial (G₁ ⊕ G₂)) : Monomial G₁ × Monomial G₂ × ℕ :=
  (proj₁ w, proj₂ w, bval (shape w))

/-- The tensor order: lexicographic on (`G₁`-letters, `G₂`-letters, shape). -/
def tlt (u w : Monomial (G₁ ⊕ G₂)) : Prop :=
  Prod.Lex o₁.lt (Prod.Lex o₂.lt (· < ·)) (keys u) (keys w)

theorem tlt_iff {u w : Monomial (G₁ ⊕ G₂)} :
    tlt o₁ o₂ u w ↔ o₁.lt (proj₁ u) (proj₁ w) ∨
      (proj₁ u = proj₁ w ∧ (o₂.lt (proj₂ u) (proj₂ w) ∨
        (proj₂ u = proj₂ w ∧ bval (shape u) < bval (shape w)))) := by
  simp only [tlt, keys, Prod.lex_def]

theorem tlt_trichotomy (u w : Monomial (G₁ ⊕ G₂)) :
    tlt o₁ o₂ u w ∨ u = w ∨ tlt o₁ o₂ w u := by
  simp only [tlt_iff]
  rcases o₁.trichotomy (proj₁ u) (proj₁ w) with h₁ | h₁ | h₁
  · exact Or.inl (Or.inl h₁)
  · rcases o₂.trichotomy (proj₂ u) (proj₂ w) with h₂ | h₂ | h₂
    · exact Or.inl (Or.inr ⟨h₁, Or.inl h₂⟩)
    · rcases Nat.lt_trichotomy (bval (shape u)) (bval (shape w)) with h₃ | h₃ | h₃
      · exact Or.inl (Or.inr ⟨h₁, Or.inr ⟨h₂, h₃⟩⟩)
      · exact Or.inr (Or.inl (eq_of_keys h₁ h₂ h₃))
      · exact Or.inr (Or.inr (Or.inr ⟨h₁.symm, Or.inr ⟨h₂.symm, h₃⟩⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨h₁.symm, Or.inl h₂⟩))
  · exact Or.inr (Or.inr (Or.inl h₁))

theorem length_eq_of_proj {u w : Monomial (G₁ ⊕ G₂)} (h₁ : proj₁ u = proj₁ w)
    (h₂ : proj₂ u = proj₂ w) : u.length = w.length := by
  rw [length_eq_proj u, length_eq_proj w, h₁, h₂]

/-- **The tensor order is admissible.** -/
def tensorOrder : AdmissibleOrder (G₁ ⊕ G₂) where
  lt := tlt o₁ o₂
  trichotomy := tlt_trichotomy o₁ o₂
  wf := InvImage.wf keys (WellFounded.prod_lex o₁.wf (WellFounded.prod_lex o₂.wf wellFounded_lt))
  left_compat := by
    intro a b c h
    rw [tlt_iff] at h ⊢
    simp only [proj₁_append, proj₂_append, shape_append, bval_append, length_shape]
    rcases h with h | ⟨e₁, h | ⟨e₂, h⟩⟩
    · exact Or.inl (o₁.left_compat _ _ _ h)
    · exact Or.inr ⟨by rw [e₁], Or.inl (o₂.left_compat _ _ _ h)⟩
    · refine Or.inr ⟨by rw [e₁], Or.inr ⟨by rw [e₂], ?_⟩⟩
      rw [length_eq_of_proj e₁ e₂]
      exact Nat.add_lt_add_left h _
  right_compat := by
    intro a b d h
    rw [tlt_iff] at h ⊢
    simp only [proj₁_append, proj₂_append, shape_append, bval_append, length_shape]
    rcases h with h | ⟨e₁, h | ⟨e₂, h⟩⟩
    · exact Or.inl (o₁.right_compat _ _ _ h)
    · exact Or.inr ⟨by rw [e₁], Or.inl (o₂.right_compat _ _ _ h)⟩
    · refine Or.inr ⟨by rw [e₁], Or.inr ⟨by rw [e₂], ?_⟩⟩
      exact Nat.add_lt_add_right (Nat.mul_lt_mul_of_pos_right h (Nat.two_pow_pos _)) _

theorem tensorOrder_lt_iff {u w : Monomial (G₁ ⊕ G₂)} :
    (tensorOrder o₁ o₂).lt u w ↔ tlt o₁ o₂ u w := Iff.rfl

theorem lt_map_inl {u w : Monomial G₁} (h : o₁.lt u w) :
    (tensorOrder o₁ o₂).lt (u.map Sum.inl) (w.map Sum.inl) := by
  rw [tensorOrder_lt_iff, tlt_iff]
  exact Or.inl (by simpa using h)

theorem lt_map_inr {u w : Monomial G₂} (h : o₂.lt u w) :
    (tensorOrder o₁ o₂).lt (u.map Sum.inr) (w.map Sum.inr) := by
  rw [tensorOrder_lt_iff, tlt_iff]
  exact Or.inr ⟨by simp, Or.inl (by simpa using h)⟩

/-- `x·y < y·x`: a commutator rewrites `y x ↦ x y`. -/
theorem lt_swap (x : G₁) (y : G₂) :
    (tensorOrder o₁ o₂).lt [Sum.inl x, Sum.inr y] [Sum.inr y, Sum.inl x] := by
  rw [tensorOrder_lt_iff, tlt_iff]
  refine Or.inr ⟨rfl, Or.inr ⟨rfl, ?_⟩⟩
  simp [bval]

/-- Moving a block of `G₁` letters to the left past a block of `G₂` letters does not
    increase a word. -/
theorem le_block (P : Monomial G₁) (Q : Monomial G₂) :
    P.map Sum.inl ++ Q.map Sum.inr = Q.map Sum.inr ++ P.map Sum.inl ∨
      (tensorOrder o₁ o₂).lt (P.map Sum.inl ++ Q.map Sum.inr) (Q.map Sum.inr ++ P.map Sum.inl) := by
  rcases (tensorOrder o₁ o₂).trichotomy (P.map Sum.inl ++ Q.map Sum.inr)
      (Q.map Sum.inr ++ P.map Sum.inl) with h | h | h
  · exact Or.inr h
  · exact Or.inl h
  · exfalso
    rw [tensorOrder_lt_iff, tlt_iff] at h
    simp only [proj₁_append, proj₂_append, shape_append, proj₁_map_inl, proj₁_map_inr,
      proj₂_map_inl, proj₂_map_inr, List.nil_append, List.append_nil, shape_map_inl,
      shape_map_inr, bval_append, bval_replicate_false, List.length_replicate] at h
    rcases h with h | ⟨_, h | ⟨_, h⟩⟩
    · exact o₁.irrefl _ h
    · exact o₂.irrefl _ h
    · simp only [zero_mul, zero_add, add_zero] at h
      exact absurd h (not_lt.mpr (Nat.le_mul_of_pos_right _ (Nat.two_pow_pos _)))

/-- `≤` in context, and `≤` followed by `<`. -/
theorem le_ctx [DecidableEq G₁] [DecidableEq G₂] (a b : Monomial (G₁ ⊕ G₂)) {u w : Monomial (G₁ ⊕ G₂)}
    (h : u = w ∨ (tensorOrder o₁ o₂).lt u w) :
    a ++ u ++ b = a ++ w ++ b ∨ (tensorOrder o₁ o₂).lt (a ++ u ++ b) (a ++ w ++ b) :=
  h.imp (by rintro rfl; rfl) (compat (ord := tensorOrder o₁ o₂) a b)

theorem lt_of_le_of_lt {u w z : Monomial (G₁ ⊕ G₂)}
    (h : u = w ∨ (tensorOrder o₁ o₂).lt u w) (h' : (tensorOrder o₁ o₂).lt w z) :
    (tensorOrder o₁ o₂).lt u z := by
  rcases h with rfl | h
  · exact h'
  · exact (tensorOrder o₁ o₂).lt_trans h h'

/-- A commutator swap, in context. -/
theorem lt_swap_ctx [DecidableEq G₁] [DecidableEq G₂] (a b : Monomial (G₁ ⊕ G₂)) (x : G₁)
    (y : G₂) : (tensorOrder o₁ o₂).lt (a ++ [Sum.inl x, Sum.inr y] ++ b)
      (a ++ [Sum.inr y, Sum.inl x] ++ b) :=
  compat (ord := tensorOrder o₁ o₂) a b (lt_swap o₁ o₂ x y)

/-- Moving a `G₁` block left past a `G₂` block, in context, stays below `v`. -/
theorem lt_of_block [DecidableEq G₁] [DecidableEq G₂] (a b : Monomial (G₁ ⊕ G₂))
    (P : Monomial G₁) (Q : Monomial G₂) {v : Monomial (G₁ ⊕ G₂)}
    (h : (tensorOrder o₁ o₂).lt (a ++ (Q.map Sum.inr ++ P.map Sum.inl) ++ b) v) :
    (tensorOrder o₁ o₂).lt (a ++ (P.map Sum.inl ++ Q.map Sum.inr) ++ b) v :=
  lt_of_le_of_lt o₁ o₂ (le_ctx o₁ o₂ a b (le_block o₁ o₂ P Q)) h

end Order

/-! ## §3  Transport along an embedding of alphabets -/

section Map

variable {H : Type u₁} {G : Type u₂} [DecidableEq H] [DecidableEq G] {k : Type v} [CommRing k]
variable (e : H → G) (back : Monomial G → Monomial H)

/-- The image of an element under the letter map `e`; `back` recovers preimages. -/
def mapElem (f : AlgElement H k) : AlgElement G k where
  coeff w := if (back w).map e = w then f.coeff (back w) else 0
  support := f.support.image (List.map e)
  support_spec := by
    intro w hw
    split_ifs with h
    · apply f.support_spec
      intro hm
      exact hw (Finset.mem_image.mpr ⟨_, hm, h⟩)
    · rfl

variable {e back}

theorem mapElem_coeff_map (hb : ∀ w, back (w.map e) = w) (f : AlgElement H k)
    (w : Monomial H) : (mapElem e back f).coeff (w.map e) = f.coeff w := by
  simp [mapElem, hb]

theorem map_injective (hb : ∀ w, back (w.map e) = w) : Function.Injective (List.map e) :=
  fun x y h => by rw [← hb x, ← hb y, h]

variable (e) in
/-- The induced map of free algebras. -/
noncomputable def Φ : MA H k →ₐ[k] MA G k := MonoidAlgebra.mapDomainAlgHom k k (FreeMonoid.map e)

theorem Φ_ofW (w : Monomial H) : Φ (k := k) e (ofW w) = ofW (w.map e) := by
  simp [Φ, ofW, MonoidAlgebra.mapDomainAlgHom_apply]
  rfl

theorem toMA_mapElem (hb : ∀ w, back (w.map e) = w) (f : AlgElement H k) :
    toMA (mapElem e back f) = Φ e (toMA f) := by
  rw [toMA_eq_sum f, map_sum]
  simp_rw [map_smul]
  rw [Finset.sum_congr rfl (fun x _ => by rw [Φ_ofW])]
  apply toMA_ext
  intro m
  rw [toMA_apply, MonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  have key : ∀ i, (f.coeff i • ofW (i.map e) : MA G k).coeff (FreeMonoid.ofList m) =
      if i.map e = m then f.coeff i else 0 := fun i => by
    rw [MonoidAlgebra.coeff_smul, Finsupp.smul_apply, ofW_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_congr rfl (fun i _ => key i)]
  by_cases h : (back m).map e = m
  · have hiff : ∀ p, p.map e = m ↔ p = back m := fun p =>
      ⟨fun hp => by rw [← hp, hb], fun hp => by rw [hp, h]⟩
    simp_rw [hiff, Finset.sum_ite_eq']
    simp only [mapElem, h, if_true]
    split_ifs with hm
    · rfl
    · exact f.support_spec _ hm
  · have hz : (mapElem e back f).coeff m = 0 := by simp [mapElem, h]
    rw [hz]
    refine (Finset.sum_eq_zero fun p _ => ?_).symm
    rw [if_neg]
    rintro rfl
    exact h (by rw [hb])

/-- The image of a rule. -/
def mapRule (r : ReductionRule H k) : ReductionRule G k :=
  ⟨mapElem e back r.relation, by
    obtain ⟨m, hm⟩ := r.nonzero
    exact ⟨_, Finset.mem_image_of_mem _ hm⟩⟩

variable (oH : AdmissibleOrder H) (oG : AdmissibleOrder G)

theorem lm_mapRule (hemb : ∀ u w, oH.lt u w → oG.lt (u.map e) (w.map e))
    (r : ReductionRule H k) : (mapRule (e := e) (back := back) r).lm oG = (r.lm oH).map e := by
  apply leadingMonomial_eq_of_max
  · exact Finset.mem_image_of_mem _ (leadingMonomial_mem_support _ _ _)
  · intro m hm hne
    obtain ⟨m₀, hm₀, rfl⟩ := Finset.mem_image.mp hm
    have hne₀ : m₀ ≠ r.lm oH := fun h => hne (by rw [h])
    apply hemb
    rcases oH.trichotomy m₀ (r.lm oH) with h | h | h
    · exact h
    · exact absurd h hne₀
    · exact absurd h (le_leadingMonomial oH r.relation r.nonzero m₀ hm₀)

theorem lc_mapRule (hb : ∀ w, back (w.map e) = w)
    (hemb : ∀ u w, oH.lt u w → oG.lt (u.map e) (w.map e)) (r : ReductionRule H k) :
    (mapRule (e := e) (back := back) r).lc oG = r.lc oH := by
  have h := lm_mapRule (back := back) oH oG hemb r
  show (mapElem e back r.relation).coeff ((mapRule (e := e) (back := back) r).lm oG) =
    r.relation.coeff (r.lm oH)
  rw [h, mapElem_coeff_map hb]

/-- **A trivial-modulo-`v` expression maps to one modulo the image of `v`.** -/
theorem JM_map (hb : ∀ w, back (w.map e) = w)
    (hemb : ∀ u w, oH.lt u w → oG.lt (u.map e) (w.map e))
    {sH : RewritingSystem H k} {sG : RewritingSystem G k}
    (hsys : ∀ r ∈ sH.rules, mapRule (e := e) (back := back) r ∈ sG.rules)
    {v : Monomial H} {F : MA H k} (h : JM oH sH v F) : JM oG sG (v.map e) (Φ e F) := by
  induction h with
  | gen s hs hlt =>
    rw [map_mul, map_mul, Φ_ofW, Φ_ofW, ← toMA_mapElem hb]
    refine JM.gen ⟨mapRule (e := e) (back := back) s.r, s.a.map e, s.b.map e⟩ (hsys _ hs) ?_
    show oG.lt (s.a.map e ++ (mapRule (e := e) (back := back) s.r).lm oG ++ s.b.map e) (v.map e)
    rw [lm_mapRule oH oG hemb, ← List.map_append, ← List.map_append]
    exact hemb _ _ hlt
  | zero => rw [map_zero]; exact JM.zero
  | add _ _ ih₁ ih₂ => rw [map_add]; exact JM.add ih₁ ih₂
  | smul c _ ih => rw [map_smul]; exact JM.smul c ih

/-- An overlap of two image rules is the image of an overlap. -/
theorem JM_overlap_map (hb : ∀ w, back (w.map e) = w)
    (hemb : ∀ u w, oH.lt u w → oG.lt (u.map e) (w.map e))
    {sH : RewritingSystem H k} {sG : RewritingSystem G k}
    (hsys : ∀ r ∈ sH.rules, mapRule (e := e) (back := back) r ∈ sG.rules)
    (ht : CompositionsTrivial oH sH)
    (oc : OverlapComposition G k oG) {r₁ r₂ : ReductionRule H k}
    (h₁ : r₁ ∈ sH.rules) (h₂ : r₂ ∈ sH.rules)
    (e₁ : oc.rule₁ = mapRule (e := e) (back := back) r₁)
    (e₂ : oc.rule₂ = mapRule (e := e) (back := back) r₂) :
    JM oG sG oc.word (toMA oc.spoly) := by
  obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
  dsimp only at e₁ e₂
  subst e₁ e₂
  rw [lm_mapRule oH oG hemb] at d₁ d₂
  obtain ⟨l, o, hlo, rfl, rfl⟩ := List.map_eq_append_iff.mp d₁
  obtain ⟨o', rr, hor, ho, rfl⟩ := List.map_eq_append_iff.mp d₂
  have hoo : o' = o := map_injective hb ho
  subst hoo
  have hne' : o' ≠ [] := fun h => hne (by rw [h]; rfl)
  have J := JM_map oH oG hb hemb hsys
    (ht.overlap ⟨r₁, r₂, l, o', rr, hlo, hor, hne'⟩ h₁ h₂)
  convert J using 1
  · simp [OverlapComposition.word]
  · rw [toMA_spoly_ov, toMA_spoly_ov]
    rw [lc_mapRule oH oG hb hemb, lc_mapRule oH oG hb hemb]
    simp only [mapRule, toMA_mapElem hb, map_sub, map_smul, map_mul, Φ_ofW]

/-- An inclusion of two image rules is the image of an inclusion. -/
theorem JM_inclusion_map (hb : ∀ w, back (w.map e) = w)
    (hemb : ∀ u w, oH.lt u w → oG.lt (u.map e) (w.map e))
    {sH : RewritingSystem H k} {sG : RewritingSystem G k}
    (hsys : ∀ r ∈ sH.rules, mapRule (e := e) (back := back) r ∈ sG.rules)
    (ht : CompositionsTrivial oH sH)
    (ic : InclusionComposition G k oG) {r₁ r₂ : ReductionRule H k}
    (h₁ : r₁ ∈ sH.rules) (h₂ : r₂ ∈ sH.rules)
    (e₁ : ic.inner = mapRule (e := e) (back := back) r₁)
    (e₂ : ic.outer = mapRule (e := e) (back := back) r₂) :
    JM oG sG (ic.outer.lm oG) (toMA ic.spoly) := by
  obtain ⟨R₁, R₂, left, right, d⟩ := ic
  dsimp only at e₁ e₂
  subst e₁ e₂
  rw [lm_mapRule oH oG hemb, lm_mapRule oH oG hemb] at d
  obtain ⟨x, rr, hxr, hx, rfl⟩ := List.map_eq_append_iff.mp d
  obtain ⟨l, y, hly, rfl, hy⟩ := List.map_eq_append_iff.mp hx
  have hyy : y = r₁.lm oH := map_injective hb hy
  subst hyy
  have J := JM_map oH oG hb hemb hsys
    (ht.inclusion ⟨r₁, r₂, l, rr, by rw [hxr, hly]⟩ h₁ h₂)
  convert J using 1
  · simp only [lm_mapRule oH oG hemb]
  · rw [toMA_spoly_inc, toMA_spoly_inc]
    rw [lc_mapRule oH oG hb hemb, lc_mapRule oH oG hb hemb]
    simp only [mapRule, toMA_mapElem hb, map_sub, map_smul, map_mul, Φ_ofW]

end Map

/-! ## §4  A rule with empty leading monomial -/

section EmptyLM

variable {G : Type u₂} [DecidableEq G] {k : Type v} [CommRing k]
  {ord : AdmissibleOrder G} {sys : RewritingSystem G k}

/-- **A rule whose leading monomial is the empty word makes every inclusion into it
    trivial**: its relation is a unit multiple of `1`, so every word below the outer
    leading monomial is a multiple of it in context. -/
theorem JM_incl_of_lm_nil (ic : InclusionComposition G k ord) (hin : ic.inner ∈ sys.rules)
    (hnil : ic.inner.lm ord = []) (hu : IsUnit (ic.inner.lc ord)) :
    JM ord sys (ic.outer.lm ord) (toMA ic.spoly) := by
  have hrel : toMA ic.inner.relation = ic.inner.lc ord • (ofW [] : MA G k) := by
    apply toMA_ext
    intro m
    rw [toMA_apply, MonoidAlgebra.coeff_smul, Finsupp.smul_apply, ofW_apply, smul_eq_mul]
    by_cases hm : m = []
    · subst hm
      simp only [if_true, mul_one]
      show ic.inner.relation.coeff [] = ic.inner.relation.coeff (ic.inner.lm ord)
      rw [hnil]
    · rw [if_neg (Ne.symm hm), mul_zero]
      by_contra hc
      rcases le_lm ic.inner hc with h | h
      · exact hm (h.trans hnil)
      · rw [hnil] at h
        exact AdmissibleOrder.not_lt_nil ord m h
  have hrho : rho ord ic.inner = 1 := by
    rw [rho, hrel, smul_smul, Ring.inverse_mul_cancel _ hu, one_smul, ofW_nil]
  have J := JM_left (ord := ord) (sys := sys) hin (v := ic.outer.lm ord) (x := []) (m := [])
    (y := []) (toMA ic.spoly) (fun p hp => by
      rw [hnil]
      simp only [List.nil_append, List.append_nil]
      apply below_spoly_inc ic
      rw [Finsupp.mem_support_iff, ← FreeMonoid.ofList_toList p, toMA_apply] at hp
      exact hp)
  simpa [hrho, ofW_nil] using J

end EmptyLM

/-! ## §5  The tensor rewriting system -/

section Tensor

variable {G₁ : Type u₁} {G₂ : Type u₂} [DecidableEq G₁] [DecidableEq G₂] {k : Type v} [CommRing k]

/-- The copy of a rule of the first factor. -/
def rule₁ (r : ReductionRule G₁ k) : ReductionRule (G₁ ⊕ G₂) k :=
  mapRule (e := Sum.inl) (back := proj₁) r

/-- The copy of a rule of the second factor. -/
def rule₂ (r : ReductionRule G₂ k) : ReductionRule (G₁ ⊕ G₂) k :=
  mapRule (e := Sum.inr) (back := proj₂) r

/-- The commutator `y·x − x·y`. -/
def commElem (x : G₁) (y : G₂) : AlgElement (G₁ ⊕ G₂) k where
  coeff w := if w = [Sum.inr y, Sum.inl x] then 1 else if w = [Sum.inl x, Sum.inr y] then -1 else 0
  support := {[Sum.inr y, Sum.inl x], [Sum.inl x, Sum.inr y]}
  support_spec := by
    intro w hw
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hw
    simp [hw.1, hw.2]

/-- The commutation rule `y x ↦ x y`. -/
def commRule (x : G₁) (y : G₂) : ReductionRule (G₁ ⊕ G₂) k :=
  ⟨commElem x y, ⟨_, Finset.mem_insert_self _ _⟩⟩

-- Lean 4.35 port: `simp` no longer unfolds the anonymous-constructor projection by itself.
@[simp] theorem commRule_relation (x : G₁) (y : G₂) :
    (commRule (k := k) x y).relation = commElem x y := rfl

/-- **The tensor rewriting system**: the two copies of `Σ₁` and `Σ₂`, and every
    commutator. It does not depend on the orders. -/
def tensorSystem (sys₁ : RewritingSystem G₁ k) (sys₂ : RewritingSystem G₂ k) :
    RewritingSystem (G₁ ⊕ G₂) k where
  rules := {r | (∃ r₁ ∈ sys₁.rules, r = rule₁ r₁) ∨ (∃ r₂ ∈ sys₂.rules, r = rule₂ r₂) ∨
    ∃ x y, r = commRule x y}
  nonempty := by
    obtain ⟨r, hr⟩ := sys₁.nonempty
    exact ⟨rule₁ r, Or.inl ⟨r, hr, rfl⟩⟩

variable (o₁ : AdmissibleOrder G₁) (o₂ : AdmissibleOrder G₂)

theorem hb₁ (w : Monomial G₁) : proj₁ (w.map Sum.inl : Monomial (G₁ ⊕ G₂)) = w := proj₁_map_inl w
theorem hb₂ (w : Monomial G₂) : proj₂ (w.map Sum.inr : Monomial (G₁ ⊕ G₂)) = w := proj₂_map_inr w

theorem lm_rule₁ (r : ReductionRule G₁ k) :
    (rule₁ (G₂ := G₂) r).lm (tensorOrder o₁ o₂) = (r.lm o₁).map Sum.inl :=
  lm_mapRule o₁ (tensorOrder o₁ o₂) (fun _ _ h => lt_map_inl o₁ o₂ h) r

theorem lm_rule₂ (r : ReductionRule G₂ k) :
    (rule₂ (G₁ := G₁) r).lm (tensorOrder o₁ o₂) = (r.lm o₂).map Sum.inr :=
  lm_mapRule o₂ (tensorOrder o₁ o₂) (fun _ _ h => lt_map_inr o₁ o₂ h) r

theorem lc_rule₁ (r : ReductionRule G₁ k) :
    (rule₁ (G₂ := G₂) r).lc (tensorOrder o₁ o₂) = r.lc o₁ :=
  lc_mapRule o₁ (tensorOrder o₁ o₂) hb₁ (fun _ _ h => lt_map_inl o₁ o₂ h) r

theorem lc_rule₂ (r : ReductionRule G₂ k) :
    (rule₂ (G₁ := G₁) r).lc (tensorOrder o₁ o₂) = r.lc o₂ :=
  lc_mapRule o₂ (tensorOrder o₁ o₂) hb₂ (fun _ _ h => lt_map_inr o₁ o₂ h) r

theorem lm_commRule (x : G₁) (y : G₂) :
    (commRule (k := k) x y).lm (tensorOrder o₁ o₂) = [Sum.inr y, Sum.inl x] := by
  apply leadingMonomial_eq_of_max
  · exact Finset.mem_insert_self _ _
  · intro m hm hne
    have hm' : m = [Sum.inr y, Sum.inl x] ∨ m = [Sum.inl x, Sum.inr y] := by
      simpa [commRule, commElem] using hm
    rcases hm' with h | h
    · exact absurd h hne
    · rw [h]; exact lt_swap o₁ o₂ x y

theorem lc_commRule (x : G₁) (y : G₂) :
    (commRule (k := k) x y).lc (tensorOrder o₁ o₂) = 1 := by
  show (commElem x y).coeff ((commRule (k := k) x y).lm (tensorOrder o₁ o₂)) = 1
  rw [lm_commRule]
  simp [commElem]

theorem toMA_commElem (x : G₁) (y : G₂) :
    toMA (commElem (k := k) x y) =
      ofW [Sum.inr y] * ofW [Sum.inl x] - ofW [Sum.inl x] * ofW [Sum.inr y] := by
  rw [← ofW_append, ← ofW_append]
  apply toMA_ext
  intro m
  rw [toMA_apply, MonoidAlgebra.coeff_sub, Finsupp.sub_apply, ofW_apply, ofW_apply]
  simp only [commElem, List.singleton_append]
  by_cases h₁ : m = [Sum.inr y, Sum.inl x]
  · subst h₁; simp
  · by_cases h₂ : m = [Sum.inl x, Sum.inr y]
    · subst h₂; simp
    · simp [h₁, h₂, Ne.symm h₁, Ne.symm h₂]

variable {sys₁ : RewritingSystem G₁ k} {sys₂ : RewritingSystem G₂ k}

theorem rule₁_mem {r : ReductionRule G₁ k} (hr : r ∈ sys₁.rules) :
    rule₁ r ∈ (tensorSystem sys₁ sys₂).rules := Or.inl ⟨r, hr, rfl⟩

theorem rule₂_mem {r : ReductionRule G₂ k} (hr : r ∈ sys₂.rules) :
    rule₂ r ∈ (tensorSystem sys₁ sys₂).rules := Or.inr (Or.inl ⟨r, hr, rfl⟩)

theorem commRule_mem (x : G₁) (y : G₂) :
    commRule x y ∈ (tensorSystem sys₁ sys₂).rules := Or.inr (Or.inr ⟨x, y, rfl⟩)

/-! ### Moving letters of one factor past letters of the other -/

local notation "O" => tensorOrder o₁ o₂
local notation "S" => tensorSystem sys₁ sys₂

/-- `y·P − P·y`, for one `G₂` letter `y` and a `G₁` word `P`, is trivial below any word
    above `a y P b`. -/
theorem comm_single (q : G₂) (P : Monomial G₁) : ∀ (a b : Monomial (G₁ ⊕ G₂))
    {v : Monomial (G₁ ⊕ G₂)}, (tensorOrder o₁ o₂).lt (a ++ [Sum.inr q] ++ P.map Sum.inl ++ b) v →
    JM O S v (ofW a * (ofW [Sum.inr q] * ofW (P.map Sum.inl) -
      ofW (P.map Sum.inl) * ofW [Sum.inr q]) * ofW b) := by
  induction P with
  | nil =>
    intro a b v _
    simp only [List.map_nil, ofW_nil, mul_one, one_mul, sub_self, mul_zero, zero_mul]
    exact JM.zero
  | cons p P ih =>
    intro a b v hv
    have e : ofW a * (ofW [Sum.inr q] * ofW ((p :: P).map Sum.inl) -
        ofW ((p :: P).map Sum.inl) * ofW [Sum.inr q]) * ofW b =
        ofW a * toMA (commRule (k := k) p q).relation * ofW (P.map Sum.inl ++ b) +
        ofW (a ++ [Sum.inl p]) * (ofW [Sum.inr q] * ofW (P.map Sum.inl) -
          ofW (P.map Sum.inl) * ofW [Sum.inr q]) * ofW b := by
      have h₁ : (ofW ((p :: P).map Sum.inl) : MA (G₁ ⊕ G₂) k) =
          ofW [Sum.inl p] * ofW (P.map Sum.inl) := by rw [← ofW_append]; rfl
      rw [h₁, ofW_append, ofW_append]
      show _ = ofW a * toMA (commElem (k := k) p q) * _ + _
      rw [toMA_commElem]
      noncomm_ring
    rw [e]
    refine JM.add (JM.gen ⟨commRule p q, a, P.map Sum.inl ++ b⟩ (commRule_mem p q) ?_) (ih _ _ ?_)
    · show (tensorOrder o₁ o₂).lt (a ++ (commRule (k := k) p q).lm O ++ (P.map Sum.inl ++ b)) v
      rw [lm_commRule]
      simpa using hv
    · refine (tensorOrder o₁ o₂).lt_trans ?_ hv
      have h := lt_swap_ctx o₁ o₂ a (P.map Sum.inl ++ b) p q
      simpa using h

/-- `Q·P − P·Q`, for a `G₂` word `Q` and a `G₁` word `P`, is trivial below any word above
    `a Q P b`. -/
theorem comm_block (Q : Monomial G₂) (P : Monomial G₁) : ∀ (a b : Monomial (G₁ ⊕ G₂))
    {v : Monomial (G₁ ⊕ G₂)}, (tensorOrder o₁ o₂).lt (a ++ Q.map Sum.inr ++ P.map Sum.inl ++ b) v →
    JM O S v (ofW a * (ofW (Q.map Sum.inr) * ofW (P.map Sum.inl) -
      ofW (P.map Sum.inl) * ofW (Q.map Sum.inr)) * ofW b) := by
  induction Q with
  | nil =>
    intro a b v _
    simp only [List.map_nil, ofW_nil, mul_one, one_mul, sub_self, mul_zero, zero_mul]
    exact JM.zero
  | cons q Q ih =>
    intro a b v hv
    have e : (ofW a : MA (G₁ ⊕ G₂) k) * (ofW ((q :: Q).map Sum.inr) * ofW (P.map Sum.inl) -
        ofW (P.map Sum.inl) * ofW ((q :: Q).map Sum.inr)) * ofW b =
        ofW (a ++ [Sum.inr q]) * (ofW (Q.map Sum.inr) * ofW (P.map Sum.inl) -
          ofW (P.map Sum.inl) * ofW (Q.map Sum.inr)) * ofW b +
        ofW a * (ofW [Sum.inr q] * ofW (P.map Sum.inl) -
          ofW (P.map Sum.inl) * ofW [Sum.inr q]) * ofW (Q.map Sum.inr ++ b) := by
      have h₁ : (ofW ((q :: Q).map Sum.inr) : MA (G₁ ⊕ G₂) k) =
          ofW [Sum.inr q] * ofW (Q.map Sum.inr) := by rw [← ofW_append]; rfl
      rw [h₁, ofW_append, ofW_append]
      noncomm_ring
    rw [e]
    refine JM.add (ih _ _ (by simpa using hv))
      (comm_single o₁ o₂ (sys₁ := sys₁) (sys₂ := sys₂) q P a _ ?_)
    have h := lt_of_block o₁ o₂ (a ++ [Sum.inr q]) b P Q (v := v) (by simpa using hv)
    simpa using h

/-- `y·Φ₁(F) − Φ₁(F)·y` is trivial below `v` when every word of `F`, with `y` in front,
    lies below `v`. -/
theorem comm_sum₁ (y : G₂) (F : MA G₁ k) {v : Monomial (G₁ ⊕ G₂)}
    (hF : ∀ p ∈ F.coeff.support, (tensorOrder o₁ o₂).lt ([Sum.inr y] ++ (FreeMonoid.toList p).map Sum.inl) v) :
    JM O S v (ofW [Sum.inr y] * Φ Sum.inl F - Φ Sum.inl F * ofW [Sum.inr y]) := by
  rw [ma_eq_sum F, map_sum, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
  refine JM.sum _ _ (fun p hp => ?_)
  rw [map_smul, Φ_ofW, mul_smul_comm, smul_mul_assoc, ← smul_sub]
  refine JM.smul _ ?_
  have J := comm_single o₁ o₂ (sys₁ := sys₁) (sys₂ := sys₂) y (FreeMonoid.toList p) [] []
    (by simpa using hF p hp)
  simpa [ofW_nil] using J

/-- `Φ₂(F)·x − x·Φ₂(F)` is trivial below `v` when every word of `F`, with `x` behind,
    lies below `v`. -/
theorem comm_sum₂ (x : G₁) (F : MA G₂ k) {v : Monomial (G₁ ⊕ G₂)}
    (hF : ∀ p ∈ F.coeff.support, (tensorOrder o₁ o₂).lt ((FreeMonoid.toList p).map Sum.inr ++ [Sum.inl x]) v) :
    JM O S v (Φ Sum.inr F * ofW [Sum.inl x] - ofW [Sum.inl x] * Φ Sum.inr F) := by
  rw [ma_eq_sum F, map_sum, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
  refine JM.sum _ _ (fun p hp => ?_)
  rw [map_smul, Φ_ofW, mul_smul_comm, smul_mul_assoc, ← smul_sub]
  refine JM.smul _ ?_
  have J := comm_block o₁ o₂ (sys₁ := sys₁) (sys₂ := sys₂) (FreeMonoid.toList p) [x] [] []
    (by simpa using hF p hp)
  simpa [ofW_nil] using J

/-- The tail of a relation, `toMA rel − lc • lm`, has every word strictly below `lm`. -/
theorem tail_lt {G : Type*} [DecidableEq G] {ord : AdmissibleOrder G} (r : ReductionRule G k) :
    ∀ p ∈ (toMA r.relation - r.lc ord • (ofW (r.lm ord) : MA G k)).coeff.support,
      ord.lt (FreeMonoid.toList p) (r.lm ord) := by
  intro p hp
  rw [Finsupp.mem_support_iff, ← FreeMonoid.ofList_toList p, MonoidAlgebra.coeff_sub, Finsupp.sub_apply,
    MonoidAlgebra.coeff_smul, Finsupp.smul_apply, toMA_apply, ofW_apply, smul_eq_mul] at hp
  set q := FreeMonoid.toList p
  by_cases hq : r.lm ord = q
  · exfalso
    apply hp
    rw [if_pos hq, mul_one, ← hq]
    exact sub_self _
  · rw [if_neg hq, mul_zero, sub_zero] at hp
    rcases le_lm r hp with h | h
    · exact absurd h.symm hq
    · exact h

/-- **The commutator–`Σ₁` composition.** For a rule `r` of `Σ₁` with leading monomial
    `x R` and a letter `y` of `G₂`, the composition of `y x ↦ x y` with `r` on the word
    `y x R` is trivial. The same expression, with `R = []`, is the inclusion of a rule
    with leading monomial `x` into the commutator. -/
theorem keyA {r : ReductionRule G₁ k} (hr : r ∈ sys₁.rules) {x : G₁} {R : Monomial G₁}
    (hlm : r.lm o₁ = x :: R) (y : G₂) :
    JM O S ([Sum.inr y] ++ (x :: R).map Sum.inl)
      (r.lc o₁ • (toMA (commElem (k := k) x y) * ofW (R.map Sum.inl)) -
        (1 : k) • (ofW [Sum.inr y] * toMA (rule₁ (G₂ := G₂) r).relation)) := by
  set c := r.lc o₁
  set T₀ : MA G₁ k := toMA r.relation - c • ofW (r.lm o₁)
  have hM : toMA (rule₁ (G₂ := G₂) r).relation =
      c • (ofW [Sum.inl x] * ofW (R.map Sum.inl)) + Φ Sum.inl T₀ := by
    show toMA (mapElem Sum.inl proj₁ r.relation) = _
    have h₁ : (ofW ((x :: R).map Sum.inl) : MA (G₁ ⊕ G₂) k) =
        ofW [Sum.inl x] * ofW (R.map Sum.inl) := by rw [← ofW_append]; rfl
    rw [toMA_mapElem hb₁, map_sub, map_smul, Φ_ofW, hlm, h₁]
    abel
  have e : r.lc o₁ • (toMA (commElem (k := k) x y) * ofW (R.map Sum.inl)) -
        (1 : k) • (ofW [Sum.inr y] * toMA (rule₁ (G₂ := G₂) r).relation) =
      -(c • (ofW [Sum.inl x] * (ofW [Sum.inr y] * ofW (R.map Sum.inl) -
          ofW (R.map Sum.inl) * ofW [Sum.inr y]) * ofW [])) -
        ofW [] * toMA (rule₁ (G₂ := G₂) r).relation * ofW [Sum.inr y] -
        (ofW [Sum.inr y] * Φ Sum.inl T₀ - Φ Sum.inl T₀ * ofW [Sum.inr y]) := by
    rw [hM, toMA_commElem, ofW_nil]
    simp only [one_smul, mul_one, one_mul, smul_sub, smul_add, mul_add, add_mul, mul_sub,
      sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
    abel
  rw [e]
  have hw : [Sum.inr y] ++ (x :: R).map Sum.inl =
      ([] : Monomial (G₁ ⊕ G₂)) ++ [Sum.inr y, Sum.inl x] ++ R.map Sum.inl := by simp
  refine JM.sub (JM.sub (JM.neg (JM.smul c (comm_single o₁ o₂ y R [Sum.inl x] [] ?_)))
    (JM.gen ⟨rule₁ r, [], [Sum.inr y]⟩ (rule₁_mem hr) ?_)) (comm_sum₁ o₁ o₂ y T₀ ?_)
  · rw [hw]
    have h := lt_swap_ctx o₁ o₂ [] (R.map Sum.inl) x y
    simpa using h
  · show (tensorOrder o₁ o₂).lt ([] ++ (rule₁ (G₂ := G₂) r).lm O ++ [Sum.inr y]) _
    rw [lm_rule₁, hlm, hw]
    have h₂ := lt_swap_ctx o₁ o₂ [] (R.map Sum.inl) x y
    have h₁ := lt_of_block o₁ o₂ [Sum.inl x] [] R [y]
      (v := [] ++ [Sum.inr y, Sum.inl x] ++ R.map Sum.inl) (by simpa using h₂)
    simpa using h₁
  · intro p hp
    rw [tensorOrder_lt_iff, tlt_iff]
    refine Or.inl ?_
    simpa [← hlm] using tail_lt (ord := o₁) r p hp

/-- **The `Σ₂`–commutator composition.** For a rule `s` of `Σ₂` with leading monomial
    `L y` and a letter `x` of `G₁`, the composition of `s` with `y x ↦ x y` on the word
    `L y x` is trivial. With `L = []` it is, up to sign, the inclusion of a rule with
    leading monomial `y` into the commutator. -/
theorem keyB {s : ReductionRule G₂ k} (hs : s ∈ sys₂.rules) {L : Monomial G₂} {y : G₂}
    (hlm : s.lm o₂ = L ++ [y]) (x : G₁) :
    JM O S (L.map Sum.inr ++ [Sum.inr y] ++ [Sum.inl x])
      ((1 : k) • (toMA (rule₂ (G₁ := G₁) s).relation * ofW [Sum.inl x]) -
        s.lc o₂ • (ofW (L.map Sum.inr) * toMA (commElem (k := k) x y))) := by
  set d := s.lc o₂
  set U₀ : MA G₂ k := toMA s.relation - d • ofW (s.lm o₂)
  have hN : toMA (rule₂ (G₁ := G₁) s).relation =
      d • (ofW (L.map Sum.inr) * ofW [Sum.inr y]) + Φ Sum.inr U₀ := by
    show toMA (mapElem Sum.inr proj₂ s.relation) = _
    rw [toMA_mapElem hb₂, map_sub, map_smul, Φ_ofW, hlm, List.map_append, ofW_append]
    simp
  have e : (1 : k) • (toMA (rule₂ (G₁ := G₁) s).relation * ofW [Sum.inl x]) -
        s.lc o₂ • (ofW (L.map Sum.inr) * toMA (commElem (k := k) x y)) =
      (Φ Sum.inr U₀ * ofW [Sum.inl x] - ofW [Sum.inl x] * Φ Sum.inr U₀) +
        d • (ofW [] * (ofW (L.map Sum.inr) * ofW ([x].map Sum.inl) -
          ofW ([x].map Sum.inl) * ofW (L.map Sum.inr)) * ofW [Sum.inr y]) +
        ofW [Sum.inl x] * toMA (rule₂ (G₁ := G₁) s).relation * ofW [] := by
    rw [hN, toMA_commElem, ofW_nil]
    simp only [List.map_cons, List.map_nil, one_smul, mul_one, one_mul, smul_sub, smul_add,
      mul_add, add_mul, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]
    abel
  rw [e]
  refine JM.add (JM.add (comm_sum₂ o₁ o₂ x U₀ ?_) (JM.smul d (comm_block o₁ o₂ L [x] [] _ ?_)))
    (JM.gen ⟨rule₂ s, [Sum.inl x], []⟩ (rule₂_mem hs) ?_)
  · intro p hp
    rw [tensorOrder_lt_iff, tlt_iff]
    refine Or.inr ⟨by simp, Or.inl ?_⟩
    have h := tail_lt (ord := o₂) s p hp
    rw [hlm] at h
    simpa using h
  · have h := lt_swap_ctx o₁ o₂ (L.map Sum.inr) [] x y
    simpa using h
  · show (tensorOrder o₁ o₂).lt ([Sum.inl x] ++ (rule₂ (G₁ := G₁) s).lm O ++ []) _
    rw [lm_rule₂, hlm]
    have h₂ := lt_swap_ctx o₁ o₂ (L.map Sum.inr) [] x y
    have h₁ := lt_of_block o₁ o₂ [] [Sum.inr y] [x] L
      (v := L.map Sum.inr ++ [Sum.inr y] ++ [Sum.inl x]) (by simpa using h₂)
    simpa using h₁

/-! ### The compositions, case by case -/

theorem map_inl_eq_map_inr {a : List G₁} {b : List G₂}
    (h : (a.map Sum.inl : Monomial (G₁ ⊕ G₂)) = b.map Sum.inr) : a = [] := by
  cases a with
  | nil => rfl
  | cons x a =>
    cases b with
    | nil => simp at h
    | cons y b => simp at h

theorem tensor_lc_unit (hlc₁ : ∀ r ∈ sys₁.rules, IsUnit (r.lc o₁))
    (hlc₂ : ∀ r ∈ sys₂.rules, IsUnit (r.lc o₂)) :
    ∀ r ∈ (tensorSystem sys₁ sys₂).rules, IsUnit (r.lc O) := by
  rintro r (⟨r₁, hr, rfl⟩ | ⟨r₂, hr, rfl⟩ | ⟨x, y, rfl⟩)
  · rw [lc_rule₁]; exact hlc₁ _ hr
  · rw [lc_rule₂]; exact hlc₂ _ hr
  · rw [lc_commRule]; exact isUnit_one

theorem tensor_overlap (ht₁ : CompositionsTrivial o₁ sys₁) (ht₂ : CompositionsTrivial o₂ sys₂)
    (oc : OverlapComposition (G₁ ⊕ G₂) k O) (h₁ : oc.rule₁ ∈ (tensorSystem sys₁ sys₂).rules) (h₂ : oc.rule₂ ∈ (tensorSystem sys₁ sys₂).rules) :
    JM O S oc.word (toMA oc.spoly) := by
  have hsys₁ : ∀ r ∈ sys₁.rules, mapRule (e := Sum.inl) (back := proj₁) r ∈ (tensorSystem sys₁ sys₂).rules :=
    fun r hr => rule₁_mem hr
  have hsys₂ : ∀ r ∈ sys₂.rules, mapRule (e := Sum.inr) (back := proj₂) r ∈ (tensorSystem sys₁ sys₂).rules :=
    fun r hr => rule₂_mem hr
  rcases h₁ with ⟨r₁, hr₁, e₁⟩ | ⟨r₁, hr₁, e₁⟩ | ⟨x, y, e₁⟩ <;>
    rcases h₂ with ⟨r₂, hr₂, e₂⟩ | ⟨r₂, hr₂, e₂⟩ | ⟨x', y', e₂⟩
  -- A, A
  · exact JM_overlap_map o₁ O hb₁ (fun _ _ h => lt_map_inl o₁ o₂ h) hsys₁ ht₁ oc hr₁ hr₂ e₁ e₂
  -- A, B
  · exfalso
    obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_rule₁] at d₁; rw [lm_rule₂] at d₂
    obtain ⟨_, o, _, _, ho⟩ := List.map_eq_append_iff.mp d₁
    obtain ⟨o', _, _, ho', _⟩ := List.map_eq_append_iff.mp d₂
    have := map_inl_eq_map_inr (ho.trans ho'.symm)
    subst this; exact hne ho.symm
  -- A, C
  · exfalso
    obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_rule₁] at d₁; rw [lm_commRule] at d₂
    obtain ⟨_, o, _, _, rfl⟩ := List.map_eq_append_iff.mp d₁
    cases o with
    | nil => exact hne rfl
    | cons a o => simp at d₂
  -- B, A
  · exfalso
    obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_rule₂] at d₁; rw [lm_rule₁] at d₂
    obtain ⟨_, o, _, _, ho⟩ := List.map_eq_append_iff.mp d₁
    obtain ⟨o', _, _, ho', _⟩ := List.map_eq_append_iff.mp d₂
    have := map_inl_eq_map_inr (ho'.trans ho.symm)
    subst this; exact hne ho'.symm
  -- B, B
  · exact JM_overlap_map o₂ O hb₂ (fun _ _ h => lt_map_inr o₁ o₂ h) hsys₂ ht₂ oc hr₁ hr₂ e₁ e₂
  -- B, C : the composition `L y · x`
  · obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_rule₂] at d₁; rw [lm_commRule] at d₂
    obtain ⟨L, o, hlm, rfl, rfl⟩ := List.map_eq_append_iff.mp d₁
    rcases o with _ | ⟨a, _ | ⟨b, t⟩⟩
    · exact absurd rfl hne
    · simp only [List.map_cons, List.map_nil, List.cons_append, List.nil_append,
        List.cons.injEq, Sum.inr.injEq] at d₂
      obtain ⟨rfl, rfl⟩ := d₂
      have K := keyB o₁ o₂ (sys₁ := sys₁) hr₁ hlm x'
      rw [toMA_spoly_ov, lc_commRule, lc_rule₂]
      simpa [OverlapComposition.word] using K
    · simp at d₂
  -- C, A : the composition `y · x R`
  · obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_commRule] at d₁; rw [lm_rule₁] at d₂
    obtain ⟨o, R, hlm, rfl, rfl⟩ := List.map_eq_append_iff.mp d₂
    rcases left with _ | ⟨l₁, _ | ⟨l₂, _ | ⟨l₃, t⟩⟩⟩
    · cases o with
      | nil => exact absurd rfl hne
      | cons a o => simp at d₁
    · cases o with
      | nil => exact absurd rfl hne
      | cons a o =>
        simp only [List.cons_append, List.nil_append, List.map_cons, List.cons.injEq,
          Sum.inl.injEq] at d₁
        obtain ⟨rfl, rfl, ho⟩ := d₁
        have ho' : o = [] := List.map_eq_nil_iff.mp ho.symm
        subst ho'
        have K := keyA o₁ o₂ (sys₂ := sys₂) hr₂ (by rw [hlm]; rfl) y
        rw [toMA_spoly_ov, lc_commRule, lc_rule₁]
        simpa [OverlapComposition.word] using K
    · exfalso
      simp only [List.cons_append, List.nil_append, List.cons.injEq] at d₁
      exact hne d₁.2.2.symm
    · simp at d₁
  -- C, B
  · exfalso
    obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_commRule] at d₁; rw [lm_rule₂] at d₂
    obtain ⟨o, _, _, rfl, _⟩ := List.map_eq_append_iff.mp d₂
    rcases left with _ | ⟨l₁, _ | ⟨l₂, _ | ⟨l₃, t⟩⟩⟩
    · rcases o with _ | ⟨a, _ | ⟨b, t⟩⟩ <;> simp at d₁
    · rcases o with _ | ⟨a, t⟩
      · exact hne rfl
      · simp at d₁
    · simp only [List.cons_append, List.nil_append, List.cons.injEq] at d₁
      exact hne d₁.2.2.symm
    · simp at d₁
  -- C, C
  · obtain ⟨R₁, R₂, left, ov, right, d₁, d₂, hne⟩ := oc
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_commRule] at d₁ d₂
    rcases left with _ | ⟨l₁, _ | ⟨l₂, _ | ⟨l₃, t⟩⟩⟩
    · subst d₁
      simp only [List.cons_append, List.nil_append, List.cons.injEq, Sum.inr.injEq,
        Sum.inl.injEq] at d₂
      obtain ⟨rfl, rfl, hr⟩ := d₂
      rw [toMA_of_isZero (OverlapComposition.spoly_isZero_of_self _ rfl rfl hr.symm)]
      exact JM.zero
    · simp only [List.cons_append, List.nil_append, List.cons.injEq] at d₁
      obtain ⟨_, rfl⟩ := d₁
      simp at d₂
    · simp only [List.cons_append, List.nil_append, List.cons.injEq] at d₁
      exact absurd d₁.2.2.symm hne
    · simp at d₁

theorem tensor_inclusion (ht₁ : CompositionsTrivial o₁ sys₁) (ht₂ : CompositionsTrivial o₂ sys₂)
    (hlc₁ : ∀ r ∈ sys₁.rules, IsUnit (r.lc o₁)) (hlc₂ : ∀ r ∈ sys₂.rules, IsUnit (r.lc o₂))
    (ic : InclusionComposition (G₁ ⊕ G₂) k O) (h₁ : ic.inner ∈ (tensorSystem sys₁ sys₂).rules)
    (h₂ : ic.outer ∈ (tensorSystem sys₁ sys₂).rules) :
    JM O S (ic.outer.lm O) (toMA ic.spoly) := by
  have hsys₁ : ∀ r ∈ sys₁.rules, mapRule (e := Sum.inl) (back := proj₁) r ∈ (tensorSystem sys₁ sys₂).rules :=
    fun r hr => rule₁_mem hr
  have hsys₂ : ∀ r ∈ sys₂.rules, mapRule (e := Sum.inr) (back := proj₂) r ∈ (tensorSystem sys₁ sys₂).rules :=
    fun r hr => rule₂_mem hr
  have hu := tensor_lc_unit o₁ o₂ hlc₁ hlc₂ _ h₁
  have hin := h₁
  rcases h₁ with ⟨r₁, hr₁, e₁⟩ | ⟨r₁, hr₁, e₁⟩ | ⟨x, y, e₁⟩ <;>
    rcases h₂ with ⟨r₂, hr₂, e₂⟩ | ⟨r₂, hr₂, e₂⟩ | ⟨x', y', e₂⟩
  -- A in A
  · exact JM_inclusion_map o₁ O hb₁ (fun _ _ h => lt_map_inl o₁ o₂ h) hsys₁ ht₁ ic hr₁ hr₂ e₁ e₂
  -- A in B
  · apply JM_incl_of_lm_nil ic hin _ hu
    have d := ic.decomposition
    rw [e₁, e₂, lm_rule₁, lm_rule₂] at d
    rw [e₁, lm_rule₁]
    obtain ⟨x, _, _, hx, _⟩ := List.map_eq_append_iff.mp d
    obtain ⟨_, y, _, _, hy⟩ := List.map_eq_append_iff.mp hx
    rw [map_inl_eq_map_inr hy.symm, List.map_nil]
  -- A in C
  · obtain ⟨R₁, R₂, left, right, d⟩ := ic
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_commRule, lm_rule₁] at d
    rcases hl : r₁.lm o₁ with _ | ⟨a, _ | ⟨b, t⟩⟩
    · exact JM_incl_of_lm_nil _ hin (by rw [lm_rule₁, hl]; rfl) hu
    · rw [hl] at d
      rcases left with _ | ⟨l₁, _ | ⟨l₂, t⟩⟩
      · simp at d
      · simp only [List.map_cons, List.map_nil, List.cons_append, List.nil_append,
          List.cons.injEq, Sum.inl.injEq] at d
        obtain ⟨hy, hx, hr⟩ := d
        subst hy hx hr
        have K := keyA o₁ o₂ (sys₂ := sys₂) hr₁ (R := []) hl y'
        rw [lm_commRule, toMA_spoly_inc, lc_commRule, lc_rule₁]
        simpa [ofW_nil] using K
      · simp at d
    · rw [hl] at d
      exfalso
      have hlen := congrArg List.length d
      simp only [List.length_append, List.length_cons, List.length_nil, List.length_map] at hlen
      have hl₀ : left = [] := List.eq_nil_of_length_eq_zero (by omega)
      have hr₀ : right = [] := List.eq_nil_of_length_eq_zero (by omega)
      subst hl₀ hr₀
      simp at d
  -- B in A
  · apply JM_incl_of_lm_nil ic hin _ hu
    have d := ic.decomposition
    rw [e₁, e₂, lm_rule₂, lm_rule₁] at d
    rw [e₁, lm_rule₂]
    obtain ⟨x, _, _, hx, _⟩ := List.map_eq_append_iff.mp d
    obtain ⟨_, y, _, _, hy⟩ := List.map_eq_append_iff.mp hx
    rw [← hy, map_inl_eq_map_inr hy]
    rfl
  -- B in B
  · exact JM_inclusion_map o₂ O hb₂ (fun _ _ h => lt_map_inr o₁ o₂ h) hsys₂ ht₂ ic hr₁ hr₂ e₁ e₂
  -- B in C
  · obtain ⟨R₁, R₂, left, right, d⟩ := ic
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_commRule, lm_rule₂] at d
    rcases hl : r₁.lm o₂ with _ | ⟨a, _ | ⟨b, t⟩⟩
    · exact JM_incl_of_lm_nil _ hin (by rw [lm_rule₂, hl]; rfl) hu
    · rw [hl] at d
      rcases left with _ | ⟨l₁, _ | ⟨l₂, t⟩⟩
      · simp only [List.map_cons, List.map_nil, List.cons_append, List.nil_append,
          List.cons.injEq, Sum.inr.injEq] at d
        obtain ⟨hy, hr⟩ := d
        subst hy hr
        have K := keyB o₁ o₂ (sys₁ := sys₁) hr₁ (L := []) (by rw [hl]; rfl) x'
        rw [lm_commRule, toMA_spoly_inc, lc_commRule, lc_rule₂]
        have K' := K.neg
        have e : (r₁.lc o₂ • toMA (commRule (k := k) x' y').relation -
            (1 : k) • (ofW [] * toMA (rule₂ (G₁ := G₁) r₁).relation * ofW [Sum.inl x'])) =
            -((1 : k) • (toMA (rule₂ (G₁ := G₁) r₁).relation * ofW [Sum.inl x']) -
              r₁.lc o₂ • (ofW (([] : List G₂).map Sum.inr) * toMA (commElem (k := k) x' y'))) := by
          simp only [List.map_nil, ofW_nil, one_mul, neg_sub]
          rfl
        rw [e]
        simpa using K'
      · simp at d
      · simp at d
    · rw [hl] at d
      exfalso
      have hlen := congrArg List.length d
      simp only [List.length_append, List.length_cons, List.length_nil, List.length_map] at hlen
      have hl₀ : left = [] := List.eq_nil_of_length_eq_zero (by omega)
      have hr₀ : right = [] := List.eq_nil_of_length_eq_zero (by omega)
      subst hl₀ hr₀
      simp at d
  -- C in A
  · exfalso
    have d := ic.decomposition
    rw [e₁, e₂, lm_rule₁, lm_commRule] at d
    have : (Sum.inr y : G₁ ⊕ G₂) ∈ (r₂.lm o₁).map Sum.inl := by rw [d]; simp
    simp at this
  -- C in B
  · exfalso
    have d := ic.decomposition
    rw [e₁, e₂, lm_rule₂, lm_commRule] at d
    have : (Sum.inl x : G₁ ⊕ G₂) ∈ (r₂.lm o₂).map Sum.inr := by rw [d]; simp
    simp at this
  -- C in C
  · obtain ⟨R₁, R₂, left, right, d⟩ := ic
    dsimp only at e₁ e₂; subst e₁ e₂
    rw [lm_commRule, lm_commRule] at d
    have hlen := congrArg List.length d
    simp only [List.length_append, List.length_cons, List.length_nil] at hlen
    have hl : left = [] := List.eq_nil_of_length_eq_zero (by omega)
    have hr : right = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst hl hr
    simp only [List.nil_append, List.append_nil, List.cons.injEq, Sum.inr.injEq,
      Sum.inl.injEq] at d
    obtain ⟨rfl, rfl, -⟩ := d
    rw [toMA_of_isZero (InclusionComposition.spoly_isZero_of_self _ rfl)]
    exact JM.zero

/-- **The compositions of the tensor system are trivial.** -/
theorem tensor_compositionsTrivial (ht₁ : CompositionsTrivial o₁ sys₁)
    (ht₂ : CompositionsTrivial o₂ sys₂)
    (hlc₁ : ∀ r ∈ sys₁.rules, IsUnit (r.lc o₁)) (hlc₂ : ∀ r ∈ sys₂.rules, IsUnit (r.lc o₂)) :
    CompositionsTrivial O S where
  overlap oc h₁ h₂ := tensor_overlap o₁ o₂ ht₁ ht₂ oc h₁ h₂
  inclusion ic h₁ h₂ := tensor_inclusion o₁ o₂ ht₁ ht₂ hlc₁ hlc₂ ic h₁ h₂

/-- **Theorem (tensor product of Gröbner–Shirshov bases).** If `Σ₁` and `Σ₂` are
    Gröbner–Shirshov bases of `k⟨G₁⟩` and `k⟨G₂⟩` with unit leading coefficients, then
    `Σ₁ ∪ Σ₂ ∪ {y x − x y}` is a Gröbner–Shirshov basis of `k⟨G₁ ⊕ G₂⟩` for the tensor
    order. Over any commutative ring `k`. -/
theorem tensor_isGrobnerShirshovBasis
    (hgs₁ : IsGrobnerShirshovBasis G₁ k o₁ sys₁) (hgs₂ : IsGrobnerShirshovBasis G₂ k o₂ sys₂)
    (hlc₁ : ∀ r ∈ sys₁.rules, IsUnit (r.lc o₁)) (hlc₂ : ∀ r ∈ sys₂.rules, IsUnit (r.lc o₂)) :
    IsGrobnerShirshovBasis (G₁ ⊕ G₂) k (tensorOrder o₁ o₂) (tensorSystem sys₁ sys₂) :=
  isGrobnerShirshovBasis_of_compositionsTrivial
    (tensor_compositionsTrivial o₁ o₂ (CompositionsTrivial.of_isGrobnerShirshovBasis hgs₁)
      (CompositionsTrivial.of_isGrobnerShirshovBasis hgs₂) hlc₁ hlc₂)
    (tensor_lc_unit o₁ o₂ hlc₁ hlc₂)

end Tensor

/-! ## §6  An instance: `U_q(su(2)) ⊗ U_{q'}(su(2))`

The hypotheses of `tensor_isGrobnerShirshovBasis` are met by the q-Serre system, which is a
Gröbner–Shirshov basis with monic rules (`qSerre_is_gs_basis`, `qSerre_rules_monic`). So the
theorem is not vacuous: it presents the tensor product of two quantum `su(2)`s.

Ring first (`qou-lean-rules` §7c): the base is a commutative ring, and the one field step is
the named hypothesis `hk : IsField k`. It is needed only because `QSerreRelations` and the
q-Serre system (`UGB/GrobnerShirshov/NormalForms.lean`) are still stated over a field, to
divide by `q − q⁻¹`; the tensor theorem itself needs only unit leading coefficients. -/

/-- The field structure that the named hypothesis `IsField k` gives a commutative ring `k`,
    built on top of the ring's own `CommRing` instance. Unlike Mathlib's `IsField.toField`, which
    rebuilds the ring from `Ring`, its ring is that instance on the nose, so statements that mix
    the ring and the field (the tensor theorem over `[CommRing k]`, the q-Serre system over
    `[Field k]`) elaborate without an instance diamond. -/
noncomputable abbrev fieldOfIsField (k : Type*) [CommRing k] (hk : IsField k) : Field k where
  __ := ‹CommRing k›
  inv := Ring.inverse
  inv_zero := Ring.inverse_zero k
  mul_inv_cancel a ha := by
    obtain ⟨b, hb⟩ := hk.mul_inv_cancel ha
    exact Ring.mul_inverse_cancel a (IsUnit.of_mul_eq_one (a := a) b hb)
  exists_pair_ne := hk.exists_pair_ne
  nnqsmul := _
  nnqsmul_def _ _ := rfl
  qsmul := _
  qsmul_def _ _ := rfl

/-- The q-Serre systems of `U_q(su(2))` and `U_{q'}(su(2))`, with the commutators, form a
    Gröbner–Shirshov basis of their tensor product. Stated over a commutative ring `k`; the
    field step of the q-Serre presentation is the named hypothesis `hk : IsField k`. -/
theorem qSerre_tensor_isGrobnerShirshovBasis (k : Type*) [CommRing k] (hk : IsField k) :
    letI : Field k := fieldOfIsField k hk
    ∀ qs qs' : QSerreRelations k,
      IsGrobnerShirshovBasis (SU2Gen ⊕ SU2Gen) k (tensorOrder degLexOrder degLexOrder)
        (tensorSystem (qSerreRewritingSystem k qs) (qSerreRewritingSystem k qs')) := by
  letI : Field k := fieldOfIsField k hk
  intro qs qs'
  exact tensor_isGrobnerShirshovBasis degLexOrder degLexOrder (qSerre_is_gs_basis k qs)
    (qSerre_is_gs_basis k qs') (qSerre_rules_monic k qs) (qSerre_rules_monic k qs')

end QOU.GrobnerShirshov.Tensor
