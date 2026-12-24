/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StrandEquiv
import BraidKnotOctonion.BraidClosure

set_option autoImplicit false

/-!
# Local moves on a slab of breakpoints

A braid word move changes a braid only on a few consecutive breakpoints `a, …, a + L`, a
**slab**. `slabBraid B a L S` is the braid `B` with the strand positions on the slab replaced by
`S p 0, …, S p L` (the ends `S p 0`, `S p L` agree with `B`). Its strands never meet as soon as
those of `B` never meet and the slab strands never meet (`SlabDistinct`), and two slab
replacements are joined by a straight-line isotopy whenever every intermediate slab keeps its
strands apart (`deltaEquiv_slab`).

In the moves the slab strands are of a simple kind: a few **pairs** of strands at adjacent
levels `ℓ`, `ℓ + 1` move inside the band `-ℓ - 1 ≤ y ≤ -ℓ`, and every other strand stays where
it is (`pairSt`). The strands of a pair, `A` (starting at level `ℓ`) and `B`, are given by their
depth `α ∈ [0, 1]` below `-ℓ` and their height `z`. Two strands of the same pair never meet on a
piece when some linear functional of the difference `A - B` is positive at both ends of the piece
(`PairOK`): the difference of two straight pieces is a straight segment, and it misses `0`. A
strand of a pair and a strand outside it are told apart by `y`, the band of the pair being
disjoint from the levels of the other strands (`pairSt_slabDistinct`).

## What is a DEFINITION here

* `GenBraid.SlabDistinct L S` — the slab strands `S` never meet.
* `GenBraid.slabPos`, `GenBraid.slabBraid` — the braid with a slab replaced.
* `GenBraid.constSt` — every strand at its level, `z = 0`.
* `GenBraid.pairSt g A B R` — the pair of generator `g` at depths and heights `A`, `B`, the
  other strands as in `R`.
* `GenBraid.PairOK L A B` — the depths are in `[0, 1]` and a functional separates `A - B` on
  every piece.

## What is a THEOREM here

* `GenBraid.slabBraid_distinct` — a slab replacement keeps the strands apart.
* `GenBraid.deltaEquiv_slab` — **two slab replacements joined by slabs whose strands never meet
  have Δ-equivalent closures.**
* `GenBraid.pairSt_slabDistinct` — **a pair that `PairOK` separates, in a band away from the
  other strands, keeps the slab strands apart.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl lvl_injective)
open QOU.Knot.BraidClosure

namespace GenBraid

variable {n K : ℕ}

/-! ## Slabs -/

/-- **The slab strands `S p 0, …, S p L` never meet.** -/
def SlabDistinct (L : ℕ) (S : Fin n → ℕ → ℝ × ℝ) : Prop :=
  ∀ k < L, ∀ u ∈ Icc (0 : ℝ) 1, ∀ p p' : Fin n,
    (1 - u) • S p k + u • S p (k + 1) = (1 - u) • S p' k + u • S p' (k + 1) → p = p'

lemma SlabDistinct.comp {L : ℕ} {S : Fin n → ℕ → ℝ × ℝ} (hS : SlabDistinct L S)
    (f : Equiv.Perm (Fin n)) : SlabDistinct L fun p => S (f p) := fun k hk u hu p p' h =>
  f.injective (hS k hk u hu _ _ h)

/-- The positions of `B` with breakpoints `a, …, a + L` replaced by `S p 0, …, S p L`. -/
def slabPos (B : GenBraid n K) (a L : ℕ) (S : Fin n → ℕ → ℝ × ℝ) (p : Fin n)
    (i : Fin (K + 1)) : ℝ × ℝ :=
  if a ≤ i.val ∧ i.val ≤ a + L then S p (i.val - a) else B.pos p i

section slab

variable (B : GenBraid n K) (a L : ℕ) (hL : a + L ≤ K) (S : Fin n → ℕ → ℝ × ℝ)
  (h0 : ∀ p, S p 0 = B.pos p ⟨a, by omega⟩) (hl : ∀ p, S p L = B.pos p ⟨a + L, by omega⟩)

include h0 hl in
lemma slabPos_out (p : Fin n) {i : Fin (K + 1)} (hi : i.val ≤ a ∨ a + L ≤ i.val) :
    slabPos B a L S p i = B.pos p i := by
  unfold slabPos
  split_ifs with h
  · rcases hi with hi | hi
    · have e : i.val - a = 0 := by omega
      rw [e, h0]; congr 1; ext; simp; omega
    · have e : i.val - a = L := by omega
      rw [e, hl]; congr 1; ext; simp; omega
  · rfl

lemma slabPos_in (p : Fin n) {i : Fin (K + 1)} (h1 : a ≤ i.val) (h2 : i.val ≤ a + L) :
    slabPos B a L S p i = S p (i.val - a) := by
  simp [slabPos, h1, h2]

include h0 hl in
/-- **A slab replacement keeps the strands apart.** -/
theorem slabPos_distinct (hB : B.Distinct) (hS : SlabDistinct L S) :
    DistinctPos (slabPos B a L S) := by
  rw [distinct_iff] at hB
  intro k u hu p p' h
  have c1 : (Fin.castSucc k).val = k.val := rfl
  have c2 : (Fin.succ k).val = k.val + 1 := rfl
  by_cases hk : a ≤ k.val ∧ k.val < a + L
  · rw [slabPos_in B a L S p (by omega) (by omega), slabPos_in B a L S p (by omega) (by omega),
      slabPos_in B a L S p' (by omega) (by omega), slabPos_in B a L S p' (by omega) (by omega),
      c1, c2, show k.val + 1 - a = k.val - a + 1 by omega] at h
    exact hS _ (by omega) u hu p p' h
  · have hout : ∀ (q : Fin n) (i : Fin (K + 1)), (i.val = k.val ∨ i.val = k.val + 1) →
        slabPos B a L S q i = B.pos q i := fun q i hi =>
      slabPos_out B a L hL S h0 hl q (by omega)
    rw [hout p _ (Or.inl rfl), hout p _ (Or.inr rfl), hout p' _ (Or.inl rfl),
      hout p' _ (Or.inr rfl)] at h
    exact hB k u hu p p' h

end slab

/-- **The braid `B` with a slab replaced.** -/
noncomputable def slabBraid (B : GenBraid n K) (a L : ℕ) (hL : a + L ≤ K)
    (S : Fin n → ℕ → ℝ × ℝ) (h0 : ∀ p, S p 0 = B.pos p ⟨a, by omega⟩)
    (hl : ∀ p, S p L = B.pos p ⟨a + L, by omega⟩) (hf : ∀ p k, k ≤ L → (S p k).1 ≤ -1) :
    GenBraid n K where
  x := B.x
  x_strictMono := B.x_strictMono
  x_zero := B.x_zero
  pos := slabPos B a L S
  perm := B.perm
  pos_zero p := by rw [slabPos_out B a L hL S h0 hl p (by simp)]; exact B.pos_zero p
  pos_last p := by rw [slabPos_out B a L hL S h0 hl p (by simp; omega)]; exact B.pos_last p
  pos_fst_le p i := by
    unfold slabPos
    split_ifs with h
    · exact hf p _ (by omega)
    · exact B.pos_fst_le p i

lemma slabBraid_distinct (B : GenBraid n K) (a L : ℕ) (hL : a + L ≤ K)
    (S : Fin n → ℕ → ℝ × ℝ) (h0 : ∀ p, S p 0 = B.pos p ⟨a, by omega⟩)
    (hl : ∀ p, S p L = B.pos p ⟨a + L, by omega⟩) (hf : ∀ p k, k ≤ L → (S p k).1 ≤ -1)
    (hB : B.Distinct) (hS : SlabDistinct L S) : (B.slabBraid a L hL S h0 hl hf).Distinct :=
  (distinct_iff _).2 (slabPos_distinct B a L hL S h0 hl hB hS)

/-- The strands never meet on the way between two slab replacements. -/
lemma slab_linear (B : GenBraid n K) (hB : B.Distinct) (a L : ℕ) (hL : a + L ≤ K)
    (S S' : Fin n → ℕ → ℝ × ℝ) (h0 : ∀ p, S p 0 = B.pos p ⟨a, by omega⟩)
    (hl : ∀ p, S p L = B.pos p ⟨a + L, by omega⟩) (hf : ∀ p k, k ≤ L → (S p k).1 ≤ -1)
    (h0' : ∀ p, S' p 0 = B.pos p ⟨a, by omega⟩)
    (hl' : ∀ p, S' p L = B.pos p ⟨a + L, by omega⟩) (hf' : ∀ p k, k ≤ L → (S' p k).1 ≤ -1)
    (hS : ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct L fun p k => (1 - s) • S p k + s • S' p k)
    {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    DistinctPos fun p i => (1 - s) • (B.slabBraid a L hL S h0 hl hf).pos p i +
      s • (B.slabBraid a L hL S' h0' hl' hf').pos p i := by
  have e : (fun p i => (1 - s) • (B.slabBraid a L hL S h0 hl hf).pos p i +
      s • (B.slabBraid a L hL S' h0' hl' hf').pos p i) =
      slabPos B a L (fun p k => (1 - s) • S p k + s • S' p k) := by
    funext p i
    simp only [slabBraid, slabPos]
    split_ifs
    · rfl
    · rw [← add_smul]; simp
  rw [e]
  refine slabPos_distinct B a L hL _ (fun p => ?_) (fun p => ?_) hB (hS s hs)
  · rw [h0, h0', ← add_smul]; simp
  · rw [hl, hl', ← add_smul]; simp

/-- **Two slab replacements joined by slabs whose strands never meet have Δ-equivalent
closures.** -/
theorem deltaEquiv_slab (B : GenBraid n K) (hB : B.Distinct) (a L : ℕ) (hL : a + L ≤ K)
    (S S' : Fin n → ℕ → ℝ × ℝ) (h0 : ∀ p, S p 0 = B.pos p ⟨a, by omega⟩)
    (hl : ∀ p, S p L = B.pos p ⟨a + L, by omega⟩) (hf : ∀ p k, k ≤ L → (S p k).1 ≤ -1)
    (h0' : ∀ p, S' p 0 = B.pos p ⟨a, by omega⟩)
    (hl' : ∀ p, S' p L = B.pos p ⟨a + L, by omega⟩) (hf' : ∀ p k, k ≤ L → (S' p k).1 ≤ -1)
    (hS : ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct L fun p k => (1 - s) • S p k + s • S' p k)
    (h₀ : (B.slabBraid a L hL S h0 hl hf).Distinct)
    (h₁ : (B.slabBraid a L hL S' h0' hl' hf').Distinct) :
    DeltaEquiv ((B.slabBraid a L hL S h0 hl hf).genClosure h₀)
      ((B.slabBraid a L hL S' h0' hl' hf').genClosure h₁) :=
  deltaEquiv_of_linear (B.slabBraid a L hL S h0 hl hf)
    (B.slabBraid a L hL S' h0' hl' hf') rfl
    (fun _ hs => slab_linear B hB a L hL S S' h0 hl hf h0' hl' hf' hS hs) h₀ h₁

/-- **Two slab replacements joined by slabs whose strands never meet: the closing arcs stay as
they are.** -/
theorem strandEquiv_slab (hK : 0 < K) (B : GenBraid n K) (hB : B.Distinct) (a L : ℕ)
    (hL : a + L ≤ K)
    (S S' : Fin n → ℕ → ℝ × ℝ) (h0 : ∀ p, S p 0 = B.pos p ⟨a, by omega⟩)
    (hl : ∀ p, S p L = B.pos p ⟨a + L, by omega⟩) (hf : ∀ p k, k ≤ L → (S p k).1 ≤ -1)
    (h0' : ∀ p, S' p 0 = B.pos p ⟨a, by omega⟩)
    (hl' : ∀ p, S' p L = B.pos p ⟨a + L, by omega⟩) (hf' : ∀ p k, k ≤ L → (S' p k).1 ≤ -1)
    (hS : ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct L fun p k => (1 - s) • S p k + s • S' p k)
    (h₀ : (B.slabBraid a L hL S h0 hl hf).Distinct)
    (h₁ : (B.slabBraid a L hL S' h0' hl' hf').Distinct) :
    StrandEquiv h₀ h₁ :=
  strandEquiv_of_linear hK (B.slabBraid a L hL S h0 hl hf)
    (B.slabBraid a L hL S' h0' hl' hf') rfl
    (fun _ hs => slab_linear B hB a L hL S S' h0 hl hf h0' hl' hf' hS hs) h₀ h₁

/-! ## Pairs of strands -/

/-- Every strand at its level, `z = 0`. -/
def constSt (q : Fin n) (_k : ℕ) : ℝ × ℝ := (-lvl q, 0)

/-- **The pair of generator `g`**: the strand at position `loIdx g` at depth `(A k).1` below
`-ℓ`, `ℓ = lvl (loIdx g)`, and height `(A k).2`; the strand at `hiIdx g` likewise by `B`; the
other strands as in `R`. -/
def pairSt (g : Fin (n - 1)) (A B : ℕ → ℝ × ℝ) (R : Fin n → ℕ → ℝ × ℝ) (q : Fin n) (k : ℕ) :
    ℝ × ℝ :=
  if q = loIdx g then (-lvl (loIdx g) - (A k).1, (A k).2)
  else if q = hiIdx g then (-lvl (loIdx g) - (B k).1, (B k).2)
  else R q k

/-- **The two strands of a pair are separated**: depths in `[0, 1]`, and on each piece a linear
functional `α · Δy + β · Δz` of the difference `A - B` positive at both ends. -/
def PairOK (L : ℕ) (A B : ℕ → ℝ × ℝ) : Prop :=
  (∀ k ≤ L, (A k).1 ∈ Icc (0 : ℝ) 1 ∧ (B k).1 ∈ Icc (0 : ℝ) 1) ∧
    ∀ k < L, ∃ α β : ℝ, 0 < α * ((B k).1 - (A k).1) + β * ((A k).2 - (B k).2) ∧
      0 < α * ((B (k + 1)).1 - (A (k + 1)).1) + β * ((A (k + 1)).2 - (B (k + 1)).2)

lemma lvl_lo_hi (g : Fin (n - 1)) : lvl (hiIdx g) = lvl (loIdx g) + 1 := by
  simp [lvl, loIdx, hiIdx]

/-- A position other than the two of `g` is at a level at least two away. -/
lemma lvl_off (g : Fin (n - 1)) {q : Fin n} (h1 : q ≠ loIdx g) (h2 : q ≠ hiIdx g) :
    lvl q ≤ lvl (loIdx g) - 1 ∨ lvl (loIdx g) + 2 ≤ lvl q := by
  have e1 : q.val ≠ g.val := fun e => h1 (Fin.ext (by simp [loIdx, e]))
  have e2 : q.val ≠ g.val + 1 := fun e => h2 (Fin.ext (by simp [hiIdx, e]))
  simp only [lvl, loIdx]
  rcases Nat.lt_or_gt_of_ne e1 with h | h
  · left; have : (q.val : ℝ) + 1 ≤ g.val := by exact_mod_cast h
    linarith
  · right; have : (g.val : ℝ) + 2 ≤ q.val := by exact_mod_cast (by omega : g.val + 2 ≤ q.val)
    linarith

lemma constSt_slabDistinct (L : ℕ) : SlabDistinct L (constSt (n := n)) := by
  intro k _ u _ p p' h
  simp only [constSt, ← add_smul, sub_add_cancel, one_smul, Prod.mk.injEq, neg_inj, and_true] at h
  exact lvl_injective h

/-- **A separated pair in a band away from the other strands keeps the slab strands apart.** -/
theorem pairSt_slabDistinct (L : ℕ) (g : Fin (n - 1)) (A B : ℕ → ℝ × ℝ)
    (R : Fin n → ℕ → ℝ × ℝ) (hAB : PairOK L A B) (hR : SlabDistinct L R)
    (hband : ∀ q, q ≠ loIdx g → q ≠ hiIdx g →
      (∀ k ≤ L, (R q k).1 < -lvl (loIdx g) - 1) ∨ (∀ k ≤ L, -lvl (loIdx g) < (R q k).1)) :
    SlabDistinct L (pairSt g A B R) := by
  obtain ⟨hα, hsep⟩ := hAB
  intro k hk u hu p p' h
  obtain ⟨hu0, hu1⟩ := hu
  have hne := loIdx_ne_hiIdx g
  set ℓ := lvl (loIdx g)
  -- the pair strands, against each other
  have pair : ∀ {q q' : Fin n}, q = loIdx g → q' = hiIdx g →
      (1 - u) • pairSt g A B R q k + u • pairSt g A B R q (k + 1) ≠
        (1 - u) • pairSt g A B R q' k + u • pairSt g A B R q' (k + 1) := by
    intro q q' hq hq' h
    subst hq hq'
    simp only [pairSt, if_true, if_neg (Ne.symm hne)] at h
    have hy := congrArg Prod.fst h
    have hz := congrArg Prod.snd h
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at hy hz
    obtain ⟨α, β, h1, h2⟩ := hsep k hk
    have : 0 < (1 - u) * (α * ((B k).1 - (A k).1) + β * ((A k).2 - (B k).2)) +
        u * (α * ((B (k + 1)).1 - (A (k + 1)).1) + β * ((A (k + 1)).2 - (B (k + 1)).2)) := by
      rcases eq_or_lt_of_le hu1 with rfl | hlt
      · simpa using h2
      · have := mul_pos (by linarith : (0 : ℝ) < 1 - u) h1
        nlinarith
    have hy' : (1 - u) * ((B k).1 - (A k).1) + u * ((B (k + 1)).1 - (A (k + 1)).1) = 0 := by
      linarith
    have hz' : (1 - u) * ((A k).2 - (B k).2) + u * ((A (k + 1)).2 - (B (k + 1)).2) = 0 := by
      linarith
    have : (1 - u) * (α * ((B k).1 - (A k).1) + β * ((A k).2 - (B k).2)) +
        u * (α * ((B (k + 1)).1 - (A (k + 1)).1) + β * ((A (k + 1)).2 - (B (k + 1)).2)) =
        α * ((1 - u) * ((B k).1 - (A k).1) + u * ((B (k + 1)).1 - (A (k + 1)).1)) +
          β * ((1 - u) * ((A k).2 - (B k).2) + u * ((A (k + 1)).2 - (B (k + 1)).2)) := by ring
    rw [hy', hz'] at this
    linarith
  -- a pair strand against a strand outside the pair
  have out : ∀ {q q' : Fin n}, (q = loIdx g ∨ q = hiIdx g) → q' ≠ loIdx g → q' ≠ hiIdx g →
      (1 - u) • pairSt g A B R q k + u • pairSt g A B R q (k + 1) ≠
        (1 - u) • pairSt g A B R q' k + u • pairSt g A B R q' (k + 1) := by
    intro q q' hq h1 h2 h
    have hy := congrArg Prod.fst h
    simp only [pairSt, if_neg h1, if_neg h2, Prod.fst_add, Prod.smul_fst, smul_eq_mul] at hy
    have hk1 : k + 1 ≤ L := hk
    have hband' := hband q' h1 h2
    have key : ∀ C : ℕ → ℝ × ℝ, (∀ k ≤ L, (C k).1 ∈ Icc (0 : ℝ) 1) →
        (1 - u) * (-ℓ - (C k).1) + u * (-ℓ - (C (k + 1)).1) =
          (1 - u) * (R q' k).1 + u * (R q' (k + 1)).1 → False := by
      intro C hC he
      have a0 := hC k hk.le
      have a1 := hC (k + 1) hk1
      rcases eq_or_lt_of_le hu1 with rfl | hlt
      · simp only [sub_self, zero_mul, one_mul, zero_add] at he
        rcases hband' with hb | hb
        · linarith [hb (k + 1) hk1, a1.2]
        · linarith [hb (k + 1) hk1, a1.1]
      · have h1u : (0 : ℝ) < 1 - u := by linarith
        rcases hband' with hb | hb
        · have hX0 : 0 < -ℓ - (C k).1 - (R q' k).1 := by linarith [hb k hk.le, a0.2]
          have hX1 : 0 < -ℓ - (C (k + 1)).1 - (R q' (k + 1)).1 := by
            linarith [hb (k + 1) hk1, a1.2]
          nlinarith [mul_pos h1u hX0, mul_nonneg hu0 hX1.le]
        · have hX0 : 0 < (R q' k).1 + ℓ + (C k).1 := by linarith [hb k hk.le, a0.1]
          have hX1 : 0 < (R q' (k + 1)).1 + ℓ + (C (k + 1)).1 := by
            linarith [hb (k + 1) hk1, a1.1]
          nlinarith [mul_pos h1u hX0, mul_nonneg hu0 hX1.le]
    rcases hq with rfl | rfl
    · simp only [if_true] at hy
      exact key A (fun k hk => (hα k hk).1) hy
    · simp only [if_neg (Ne.symm hne), if_true] at hy
      exact key B (fun k hk => (hα k hk).2) hy
  by_contra hpp
  have cls : ∀ q : Fin n, q = loIdx g ∨ q = hiIdx g ∨ (q ≠ loIdx g ∧ q ≠ hiIdx g) := by
    intro q; by_cases a : q = loIdx g <;> by_cases b : q = hiIdx g <;> tauto
  rcases cls p with hp | hp | ⟨hp1, hp2⟩ <;> rcases cls p' with hp' | hp' | ⟨hp1', hp2'⟩
  · exact hpp (hp.trans hp'.symm)
  · exact pair hp hp' h
  · exact out (Or.inl hp) hp1' hp2' h
  · exact pair hp' hp h.symm
  · exact hpp (hp.trans hp'.symm)
  · exact out (Or.inr hp) hp1' hp2' h
  · exact out (Or.inl hp') hp1 hp2 h.symm
  · exact out (Or.inr hp') hp1 hp2 h.symm
  · simp only [pairSt, if_neg hp1, if_neg hp2, if_neg hp1', if_neg hp2'] at h
    exact hpp (hR k hk u ⟨hu0, hu1⟩ p p' h)

/-- The band condition for the strands at rest. -/
lemma constSt_band (L : ℕ) (g : Fin (n - 1)) (q : Fin n) (h1 : q ≠ loIdx g) (h2 : q ≠ hiIdx g) :
    (∀ k ≤ L, (constSt q k).1 < -lvl (loIdx g) - 1) ∨ (∀ k ≤ L, -lvl (loIdx g) < (constSt q k).1) := by
  rcases lvl_off g h1 h2 with h | h
  · right; intro k _; simp only [constSt]; linarith
  · left; intro k _; simp only [constSt]; linarith

/-- The band condition for a second pair two levels away or more. -/
lemma pairSt_band (L : ℕ) (g g' : Fin (n - 1)) (hgg : g.val + 2 ≤ g'.val ∨ g'.val + 2 ≤ g.val)
    (A B : ℕ → ℝ × ℝ) (hα : ∀ k ≤ L, (A k).1 ∈ Icc (0 : ℝ) 1 ∧ (B k).1 ∈ Icc (0 : ℝ) 1)
    (q : Fin n) (h1 : q ≠ loIdx g) (h2 : q ≠ hiIdx g) :
    (∀ k ≤ L, (pairSt g' A B constSt q k).1 < -lvl (loIdx g) - 1) ∨
      (∀ k ≤ L, -lvl (loIdx g) < (pairSt g' A B constSt q k).1) := by
  have hl : lvl (loIdx g') = lvl (loIdx g) + ((g'.val : ℝ) - g.val) := by
    simp only [lvl, loIdx]; ring
  by_cases h1' : q = loIdx g'
  · rcases hgg with h | h
    · left; intro k hk
      have : (g.val : ℝ) + 2 ≤ g'.val := by exact_mod_cast h
      simp only [pairSt, h1', if_true]; linarith [(hα k hk).1.1]
    · right; intro k hk
      have : (g'.val : ℝ) + 2 ≤ g.val := by exact_mod_cast h
      simp only [pairSt, h1', if_true]; linarith [(hα k hk).1.2]
  · by_cases h2' : q = hiIdx g'
    · have hne := Ne.symm (loIdx_ne_hiIdx g')
      rcases hgg with h | h
      · left; intro k hk
        have : (g.val : ℝ) + 2 ≤ g'.val := by exact_mod_cast h
        simp only [pairSt, h2', if_neg hne, if_true]; linarith [(hα k hk).2.1]
      · right; intro k hk
        have : (g'.val : ℝ) + 2 ≤ g.val := by exact_mod_cast h
        simp only [pairSt, h2', if_neg hne, if_true]; linarith [(hα k hk).2.2]
    · simp only [pairSt, if_neg h1', if_neg h2']
      exact constSt_band L g q h1 h2

/-- Straight-line interpolation commutes with `pairSt`. -/
lemma pairSt_lerp (g : Fin (n - 1)) (A B A' B' : ℕ → ℝ × ℝ) (R R' : Fin n → ℕ → ℝ × ℝ)
    (s : ℝ) (q : Fin n) (k : ℕ) :
    (1 - s) • pairSt g A B R q k + s • pairSt g A' B' R' q k =
      pairSt g (fun k => (1 - s) • A k + s • A' k) (fun k => (1 - s) • B k + s • B' k)
        (fun q k => (1 - s) • R q k + s • R' q k) q k := by
  unfold pairSt
  split_ifs <;> ext <;> simp <;> ring

lemma constSt_lerp (s : ℝ) :
    (fun (q : Fin n) k => (1 - s) • constSt q k + s • constSt q k) = constSt := by
  funext q k; rw [← add_smul]; simp

lemma pairSt_fst_le (g : Fin (n - 1)) (A B : ℕ → ℝ × ℝ) (R : Fin n → ℕ → ℝ × ℝ) (L : ℕ)
    (hα : ∀ k ≤ L, (A k).1 ∈ Icc (0 : ℝ) 1 ∧ (B k).1 ∈ Icc (0 : ℝ) 1)
    (hR : ∀ q k, k ≤ L → (R q k).1 ≤ -1) (q : Fin n) (k : ℕ) (hk : k ≤ L) :
    (pairSt g A B R q k).1 ≤ -1 := by
  have := one_le_lvl (loIdx g)
  unfold pairSt
  split_ifs
  · simp only; linarith [(hα k hk).1.1]
  · simp only; linarith [(hα k hk).2.1]
  · exact hR q k hk

lemma constSt_fst_le (q : Fin n) (k : ℕ) (_hk : True) : (constSt q k).1 ≤ -1 := by
  simp only [constSt]; linarith [one_le_lvl q]

end GenBraid

end QOU.MathlibExt.PL
