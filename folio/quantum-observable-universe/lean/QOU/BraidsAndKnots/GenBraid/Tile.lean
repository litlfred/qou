/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Moves

set_option autoImplicit false

/-!
# Tiles of generic braids

A `Tile` is a piece of a generic braid: `K` pieces, the position of every strand at every breakpoint, and the end permutation.
Placing one tile after another makes the tiles on `n` strands a monoid (`Tile.instMonoid`), and the word picture is a homomorphism from
words to tiles (`wordTile_append`). A tile whose strands never meet has a closure. Two moves act inside any product:

* `Tile.closure_linear`: a straight-line motion of one factor whose strands never meet;
* `Tile.closure_stutter`: a repeated breakpoint of one factor may be dropped.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set GeomBraid QOU.BraidKnot QOU.Knot.BraidClosure

/-- A piece of a generic braid. -/
@[ext] structure Tile (n : ℕ) where
  /-- The number of pieces. -/
  K : ℕ
  /-- The `(y, z)` of the strand starting at `p`, at breakpoint `j`. -/
  pos : Fin n → ℕ → ℝ × ℝ
  /-- The end permutation. -/
  perm : Equiv.Perm (Fin n)
  pos_zero : ∀ p, pos p 0 = (-lvl p, 0)
  pos_last : ∀ p j, K ≤ j → pos p j = (-lvl (perm p), 0)
  pos_le : ∀ p j, (pos p j).1 ≤ -1

namespace Tile

variable {n : ℕ}

lemma lvl_le (p : Fin n) : ((-lvl p, 0) : ℝ × ℝ).1 ≤ -1 := by have := one_le_lvl p; simp only; linarith

/-- One tile after another. -/
noncomputable def seq (s t : Tile n) : Tile n where
  K := s.K + t.K
  pos p j := if j ≤ s.K then s.pos p j else t.pos (s.perm p) (j - s.K)
  perm := t.perm * s.perm
  pos_zero p := by rw [if_pos (Nat.zero_le _), s.pos_zero]
  pos_last p j h := by
    split_ifs with h1
    · have h2 : t.K = 0 := by omega
      have h3 := t.pos_last (s.perm p) 0 h2.le
      rw [s.pos_last p j (by omega), ← t.pos_zero, h3]; rfl
    · rw [t.pos_last _ _ (by omega)]; rfl
  pos_le p j := by split_ifs; exacts [s.pos_le _ _, t.pos_le _ _]

noncomputable instance instMonoid : Monoid (Tile n) where
  mul := seq
  one := ⟨0, fun p _ => (-lvl p, 0), 1, fun _ => rfl, fun _ _ _ => rfl, fun p _ => lvl_le p⟩
  mul_assoc a b c := by
    refine Tile.ext (Nat.add_assoc _ _ _) ?_ (mul_assoc _ _ _).symm
    funext p j
    show (if j ≤ a.K + b.K then (if j ≤ a.K then a.pos p j else b.pos (a.perm p) (j - a.K)) else c.pos (b.perm (a.perm p)) (j - (a.K + b.K))) =
      if j ≤ a.K then a.pos p j else if j - a.K ≤ b.K then b.pos (a.perm p) (j - a.K) else c.pos (b.perm (a.perm p)) (j - a.K - b.K)
    by_cases h1 : j ≤ a.K
    · rw [if_pos h1, if_pos h1, if_pos (by omega)]
    · by_cases h2 : j ≤ a.K + b.K
      · rw [if_neg h1, if_neg h1, if_pos h2, if_pos (by omega)]
      · simp only [if_neg h1, if_neg h2, if_neg (show ¬ j - a.K ≤ b.K by omega), Nat.sub_sub]
  one_mul a := by
    refine Tile.ext (Nat.zero_add _) ?_ (mul_one _)
    funext p j
    show (if j ≤ 0 then (-lvl p, 0) else a.pos p (j - 0)) = a.pos p j
    split_ifs with h
    · rw [Nat.le_zero.1 h, a.pos_zero]
    · rfl
  mul_one a := by
    refine Tile.ext (Nat.add_zero _) ?_ (one_mul _)
    funext p j
    show (if j ≤ a.K then a.pos p j else (-lvl (a.perm p), 0)) = a.pos p j
    split_ifs with h
    · rfl
    · rw [a.pos_last p j (by omega)]

lemma mul_K (s t : Tile n) : (s * t).K = s.K + t.K := rfl
lemma mul_perm (s t : Tile n) : (s * t).perm = t.perm * s.perm := rfl
lemma mul_pos_le {s : Tile n} (t : Tile n) (p : Fin n) {j : ℕ} (h : j ≤ s.K) : (s * t).pos p j = s.pos p j := if_pos h
lemma mul_pos_add (s t : Tile n) (p : Fin n) (j : ℕ) : (s * t).pos p (s.K + j) = t.pos (s.perm p) j := by
  rcases Nat.eq_zero_or_pos j with rfl | h
  · rw [t.pos_zero]; exact (if_pos (by omega)).trans (s.pos_last _ _ (by omega))
  · exact (if_neg (by omega)).trans (by rw [Nat.add_sub_cancel_left])

/-- The strands of a tile never meet. -/
def Apart (t : Tile n) : Prop := ∀ j < t.K, ∀ u ∈ Icc (0 : ℝ) 1, ∀ p p' : Fin n,
  (1 - u) • t.pos p j + u • t.pos p (j + 1) = (1 - u) • t.pos p' j + u • t.pos p' (j + 1) → p = p'

lemma Apart.mul {s t : Tile n} (hs : s.Apart) (ht : t.Apart) : (s * t).Apart := by
  intro j hj u hu p p' h
  by_cases h1 : j < s.K
  · rw [mul_pos_le _ _ h1.le, mul_pos_le _ _ h1, mul_pos_le _ _ h1.le, mul_pos_le _ _ h1] at h
    exact hs j h1 u hu p p' h
  · obtain ⟨i, rfl⟩ : ∃ i, j = s.K + i := ⟨j - s.K, by omega⟩
    rw [Nat.add_assoc, mul_pos_add, mul_pos_add, mul_pos_add, mul_pos_add] at h
    exact s.perm.injective (ht i (by rw [mul_K] at hj; omega) u hu _ _ h)

lemma apart_one : (1 : Tile n).Apart := fun _ h => absurd h (Nat.not_lt_zero _)

/-- The generic braid of a tile. -/
noncomputable def braid (t : Tile n) : GenBraid n t.K where
  x j := (j.val : ℝ) / 2
  x_strictMono := fun a b h => by
    have : (a.val : ℝ) < b.val := by exact_mod_cast h
    simp only; linarith
  x_zero := by simp
  pos p j := t.pos p j.val
  perm := t.perm
  pos_zero p := t.pos_zero p
  pos_last p := t.pos_last p _ le_rfl
  pos_fst_le p j := t.pos_le p _

lemma Apart.distinct {t : Tile n} (h : t.Apart) : t.braid.Distinct :=
  (GenBraid.distinct_iff _).2 fun j u hu p p' e => h j.val j.isLt u hu p p' e

/-- The closure of a tile. -/
noncomputable def closure (t : Tile n) (h : t.Apart) : PolygonalLink ℝ (Fin 3 → ℝ) := t.braid.genClosure h.distinct

/-- The straight line between two tiles. -/
noncomputable def line (s t : Tile n) (hK : t.K = s.K) (hp : t.perm = s.perm) (r : ℝ) (hr : r ∈ Icc (0 : ℝ) 1) : Tile n where
  K := s.K
  pos p j := (1 - r) • s.pos p j + r • t.pos p j
  perm := s.perm
  pos_zero p := by rw [s.pos_zero, t.pos_zero, ← add_smul]; simp
  pos_last p j h := by rw [s.pos_last _ _ h, t.pos_last _ _ (hK ▸ h), hp, ← add_smul]; simp
  pos_le p j := by
    have h1 := s.pos_le p j; have h2 := t.pos_le p j
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    nlinarith [hr.1, hr.2]

private lemma linear0 {s t : Tile n} (hK : t.K = s.K) (hp : t.perm = s.perm) (h : ∀ r hr, (line s t hK hp r hr).Apart)
    (hs : s.Apart) (ht : t.Apart) : DeltaEquiv (s.closure hs) (t.closure ht) := by
  obtain ⟨K, P, σ, a, b, c⟩ := s
  obtain ⟨K', P', σ', a', b', c'⟩ := t
  obtain rfl : K' = K := hK
  obtain rfl : σ' = σ := hp
  exact GenBraid.deltaEquiv_of_linear (braid ⟨K', P, σ', a, b, c⟩) (braid ⟨K', P', σ', a', b', c'⟩) rfl (fun r hr j u hu p p' e => h r hr j.val j.isLt u hu p p' e) _ _

/-- **A straight-line motion of one factor.** -/
theorem closure_linear (u v : Tile n) {s t : Tile n} (hK : t.K = s.K) (hp : t.perm = s.perm)
    (h : ∀ r hr, (line s t hK hp r hr).Apart) (hu : u.Apart) (hv : v.Apart) (h1 : (u * s * v).Apart) (h2 : (u * t * v).Apart) :
    DeltaEquiv ((u * s * v).closure h1) ((u * t * v).closure h2) := by
  refine linear0 (by simp only [mul_K, hK]) (by simp only [mul_perm, hp]) (fun r hr => ?_) h1 h2
  have e : line (u * s * v) (u * t * v) (by simp only [mul_K, hK]) (by simp only [mul_perm, hp]) r hr = u * line s t hK hp r hr * v := by
    refine Tile.ext rfl ?_ rfl
    funext p j
    show (1 - r) • (u * s * v).pos p j + r • (u * t * v).pos p j = _
    have one : ∀ x : ℝ × ℝ, (1 - r) • x + r • x = x := fun x => by rw [← add_smul]; simp
    rcases le_total j u.K with a | a
    · have b : ∀ w : Tile n, (u * w * v).pos p j = u.pos p j := fun w => by
        rw [mul_pos_le _ _ (by rw [mul_K]; omega), mul_pos_le _ _ a]
      rw [b, b, b, one]
    · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le a
      rw [mul_assoc, mul_assoc, mul_assoc, mul_pos_add, mul_pos_add, mul_pos_add]
      rcases le_total i s.K with a | a
      · rw [mul_pos_le _ _ a, mul_pos_le _ _ (hK.symm ▸ a), mul_pos_le (s := line s t hK hp r hr) _ _ a]; rfl
      · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le a
        rw [mul_pos_add]
        conv_lhs => rw [← hK, mul_pos_add, hp, one]
        exact (mul_pos_add (line s t hK hp r hr) v _ _).symm
  rw [e]
  exact (hu.mul (h r hr)).mul hv

/-- **A repeated breakpoint of one factor may be dropped.** The breakpoint `b` of `t` occurs `r + 1` times in `s`. -/
theorem closure_stutter (u v : Tile n) {s t : Tile n} (b r : ℕ) (hb : b ≤ t.K) (hK : s.K = t.K + r) (hp : s.perm = t.perm)
    (h : ∀ p j, s.pos p j = t.pos p (if j ≤ b then j else if j ≤ b + r then b else j - r))
    (h1 : (u * s * v).Apart) (h2 : (u * t * v).Apart) :
    DeltaEquiv ((u * s * v).closure h1) ((u * t * v).closure h2) := by
  refine Relation.EqvGen.symm _ _ (GenBraid.deltaEquiv_stutter_all' _ h2.distinct (u.K + b) (by simp only [mul_K]; omega) r
    (by simp only [mul_K]; omega) _ h1.distinct (fun p i => ?_) (by show (u * s * v).perm = (u * t * v).perm; simp only [mul_perm, hp]))
  show (u * s * v).pos p i.val = (u * t * v).pos p _
  rw [GenBraid.stutIdx_val]
  show _ = (u * t * v).pos p (if i.val ≤ u.K + b then i.val else if i.val ≤ u.K + b + r then u.K + b else i.val - r)
  generalize i.val = j
  rcases le_total j u.K with a | a
  · rw [if_pos (by omega), mul_assoc, mul_assoc, mul_pos_le _ _ a, mul_pos_le _ _ a]
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le a
    have e : (if u.K + i ≤ u.K + b then u.K + i else if u.K + i ≤ u.K + b + r then u.K + b else u.K + i - r) =
        u.K + (if i ≤ b then i else if i ≤ b + r then b else i - r) := by split_ifs <;> omega
    rw [e, mul_assoc, mul_assoc, mul_pos_add, mul_pos_add]
    rcases le_total i s.K with a | a
    · rw [mul_pos_le _ _ a, mul_pos_le _ _ (by split_ifs <;> omega), h]
    · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le a
      have e : (if s.K + i ≤ b then s.K + i else if s.K + i ≤ b + r then b else s.K + i - r) = t.K + i := by split_ifs <;> omega
      rw [e, mul_pos_add, mul_pos_add, hp]

end Tile

namespace GeomBraid

variable {n : ℕ}

lemma prefixPerm_of_length_le (w : BraidWord n) {k : ℕ} (hk : w.length ≤ k) : prefixPerm w k = endPerm w := by
  induction k with
  | zero => have : w.length = 0 := by omega
            rw [endPerm, this]
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le hk with e | h
    · rw [endPerm, e]
    · rw [prefixPerm_succ', dif_neg (by omega), ih (by omega)]

/-- The word picture as a tile. -/
noncomputable def wordTile (w : BraidWord n) : Tile n where
  K := 2 * w.length
  pos := wordPos w
  perm := endPerm w
  pos_zero p := by simpa [prefixPerm] using wordPos_two_mul w p 0
  pos_last p j h := by
    have e : ¬ j / 2 < w.length := by omega
    unfold wordPos
    rw [prefixPerm_of_length_le w (by omega)]
    simp only [stripYZ, zeta, dif_neg e]
    split_ifs <;> ext <;> simp
  pos_le p j := stripYZ_fst_le w _ _ _ ⟨le_rfl, zero_lt_one⟩

lemma wordTile_apart (w : BraidWord n) : (wordTile w).Apart := fun j hj u hu p p' e =>
  (GenBraid.distinct_iff _).1 (geomBraid_distinct w) ⟨j, hj⟩ u hu p p' e

/-- **The word picture is a homomorphism.** -/
lemma wordTile_append (u v : BraidWord n) : wordTile (u ++ v) = wordTile u * wordTile v := by
  refine Tile.ext (by show 2 * (u ++ v).length = 2 * u.length + 2 * v.length; rw [List.length_append]; ring) ?_ (endPerm_append u v)
  funext p j
  rcases le_total j (wordTile u).K with a | a
  · rw [Tile.mul_pos_le _ _ a]
    have := wordPos_append_le u v [] p a
    rwa [List.append_nil] at this
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le a
    rw [Tile.mul_pos_add]; exact wordPos_suffix0 u v p i

/-- The closure of a word is the closure of its tile. -/
theorem closureLink_tile (w : BraidWord n) : DeltaEquiv (closureLink w) ((wordTile w).closure (wordTile_apart w)) := by
  rw [closureLink_eq_genClosure]
  exact GenBraid.deltaEquiv_of_pos_eq _ _ rfl rfl _ _

end GeomBraid

end QOU.MathlibExt.PL
