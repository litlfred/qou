/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordRank
import QOU.BraidsAndKnots.GenBraid.WordPic

set_option autoImplicit false

/-!
# Reading one piece of a braid as a word

A list of configurations is read as a braid word piece by piece. The part already read is a
skewed word picture `Wl ε w`, which ends at the standard configuration `S(C)` of the next
configuration `C` to read (the ranks of `C` are the end permutation of `w`). Two moves read on:

* **no crossing** (`leq_del`): if the next configuration `C'` has the strands in the order of
  `C`, then `C` can be dropped: move `C` to `S(C)` along a straight line and drop the repeat.
  The standard configuration of `C'` is that of `C`.
* **one crossing** (`leq_cross`): if from `C` through `M` to `N` exactly the strands `a`, `b`
  exchange their order, tied in projection at `M` with distinct heights, then `C, M, N` can be
  replaced by the skewed middle of the crossing `c` of the ranks of `a`, `b` (positive when the
  strand coming from above is the higher at `M`) and `S(N)`; the ranks of `N` are those of `C`
  permuted by `c`.

## Why the strands never meet

Each move is a straight-line isotopy of a window of configurations (`leq_window`). Along it a
piece runs between `(1 - s) X + s X'` and `(1 - s) Y + s Y'`, and two strands on it never meet
when one linear functional is positive at their four differences in `X, Y, X', Y'`
(`pieceOK_lerp`). For two strands in the same order throughout the functional is the
projection `φ` itself, since `S(C)` keeps the order of `C` and the skewed middle keeps it too
(`mid_fst_lt`). For the crossing strands it is `φ ± λ τ z`, `τ` the sign of the crossing and
`λ > 0` small: at the tie `φ` vanishes and `λ τ z > 0`, and at the skewed middle the
difference `2 τ (-ε, 1)` gives `2 λ`.

## What is a DEFINITION here

* `GenBraid.Sep4C X Y X' Y' p q` — one functional positive at the four differences.

## What is a THEOREM here

* `GenBraid.pieceOK_lerp` — four positive differences keep the strands apart along the line.
* `GenBraid.leq_window` — a straight-line isotopy of a window.
* `GenBraid.leq_del` — **reading a piece without a crossing.**
* `GenBraid.leq_cross` — **reading a piece with one crossing.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl mid)
open QOU.BraidKnot QOU.Knot.BraidClosure

namespace GenBraid

variable {n : ℕ}

/-! ## 1. Four positive differences -/

/-- **One functional is positive at the four differences** of `p` and `q`. -/
def Sep4C (X Y X' Y' : Cfg n) (p q : Fin n) : Prop :=
  ∃ α β : ℝ, 0 < lin α β (X p - X q) ∧ 0 < lin α β (Y p - Y q) ∧
    0 < lin α β (X' p - X' q) ∧ 0 < lin α β (Y' p - Y' q)

lemma Sep4C.symm {X Y X' Y' : Cfg n} {p q : Fin n} (h : Sep4C X Y X' Y' p q) :
    Sep4C X Y X' Y' q p := by
  obtain ⟨α, β, h1, h2, h3, h4⟩ := h
  exact ⟨-α, -β, by rwa [lin_neg_sub], by rwa [lin_neg_sub], by rwa [lin_neg_sub],
    by rwa [lin_neg_sub]⟩

/-- **Four positive differences keep the strands apart along the straight line.** -/
theorem pieceOK_lerp {X Y X' Y' : Cfg n} (h : ∀ p q, p ≠ q → Sep4C X Y X' Y' p q) {s : ℝ}
    (hs : s ∈ Icc (0 : ℝ) 1) : PieceOK ((1 - s) • X + s • X') ((1 - s) • Y + s • Y') := by
  intro u hu p q he
  by_contra hpq
  obtain ⟨α, β, h1, h2, h3, h4⟩ := h p q hpq
  have e : (1 - u) • ((1 - s) • (X p - X q) + s • (X' p - X' q)) +
      u • ((1 - s) • (Y p - Y q) + s • (Y' p - Y' q)) = 0 := by
    have h0 := sub_eq_zero.2 he
    rw [← h0]
    simp only [Pi.add_apply, Pi.smul_apply]
    module
  have := congrArg (lin α β) e
  rw [lin_comb, lin_comb, lin_comb] at this
  have h0 : lin α β 0 = 0 := by simp [lin]
  rw [h0] at this
  linarith [convex_pos (convex_pos h1 h3 hs) (convex_pos h2 h4 hs) hu]

lemma phi_sCfg_eq (ε : ℝ) (X : Cfg n) (p : Fin n) : phi ε (sCfg ε X p) = (sCfg ε X p).1 := by
  simp [phi, sCfg]

lemma sCfg_phi_lt {ε : ℝ} {X : Cfg n} (hX : Level ε X) {p q : Fin n}
    (h : phi ε (X q) < phi ε (X p)) : phi ε (sCfg ε X q) < phi ε (sCfg ε X p) := by
  rw [phi_sCfg_eq, phi_sCfg_eq]; exact (sCfg_lt_iff hX p q).2 h

/-- The projection as a functional. -/
lemma sep4C_phi {ε : ℝ} {X Y X' Y' : Cfg n} {p q : Fin n} (h1 : phi ε (X q) < phi ε (X p))
    (h2 : phi ε (Y q) < phi ε (Y p)) (h3 : phi ε (X' q) < phi ε (X' p))
    (h4 : phi ε (Y' q) < phi ε (Y' p)) : Sep4C X Y X' Y' p q :=
  ⟨1, ε, by rw [← phi_eq_lin, phi_sub]; linarith, by rw [← phi_eq_lin, phi_sub]; linarith,
    by rw [← phi_eq_lin, phi_sub]; linarith, by rw [← phi_eq_lin, phi_sub]; linarith⟩

/-- Orient a pair by a level configuration. -/
lemma sep4C_of_level {ε : ℝ} {C X Y X' Y' : Cfg n} (hC : Level ε C)
    (H : ∀ p q, phi ε (C q) < phi ε (C p) → Sep4C X Y X' Y' p q) :
    ∀ p q, p ≠ q → Sep4C X Y X' Y' p q := by
  intro p q hpq
  rcases lt_trichotomy (phi ε (C q)) (phi ε (C p)) with h | h | h
  · exact H p q h
  · exact absurd (hC _ _ h).symm hpq
  · exact (H q p h).symm

/-! ## 2. Straight-line isotopies of a window -/

lemma lerpL_self (s : ℝ) (l : List (Cfg n)) : lerpL s l l = l := by
  simp only [lerpL, List.zipWith_self]
  conv_rhs => rw [← List.map_id l]
  refine List.map_congr_left fun X _ => ?_
  rw [← add_smul, sub_add_cancel, one_smul]; rfl

lemma lerpL_append (s : ℝ) {l₁ l₁' : List (Cfg n)} (l₂ l₂' : List (Cfg n))
    (h : l₁.length = l₁'.length) :
    lerpL s (l₁ ++ l₂) (l₁' ++ l₂') = lerpL s l₁ l₁' ++ lerpL s l₂ l₂' := by
  simp only [lerpL]; exact List.zipWith_append h

lemma lerpL_cons (s : ℝ) (A A' : Cfg n) (l l' : List (Cfg n)) :
    lerpL s (A :: l) (A' :: l') = ((1 - s) • A + s • A') :: lerpL s l l' := rfl

lemma lerpL_one (l l' : List (Cfg n)) (h : l.length = l'.length) : lerpL 1 l l' = l' := by
  simp only [lerpL, sub_self, zero_smul, one_smul, zero_add]
  induction l generalizing l' with
  | nil => cases l' with
    | nil => rfl
    | cons _ _ => simp at h
  | cons A l ih =>
    cases l' with
    | nil => simp at h
    | cons A' l' =>
      simp only [List.zipWith_cons_cons]
      rw [ih l' (by simpa using h)]

lemma getLast?_app_cons (l : List (Cfg n)) (Z : Cfg n) (suf : List (Cfg n)) :
    (l ++ Z :: suf).getLast? = (Z :: suf).getLast? := by
  rw [List.getLast?_append]
  cases h : (Z :: suf).getLast? with
  | none => simp at h
  | some _ => rfl

lemma Adm.unstut {σ : Equiv.Perm (Fin n)} {pre suf : List (Cfg n)} {A : Cfg n}
    (h : Adm σ (pre ++ A :: A :: suf)) : Adm σ (pre ++ A :: suf) := by
  refine ⟨by have := h.head; simpa using this, ?_, ?_, ?_⟩
  · have := h.last
    rw [getLast?_app_cons, getLast?_cons_ne _ (by simp)] at this
    rw [getLast?_app_cons]; exact this
  · intro X hX
    refine h.low X ?_
    simp only [List.mem_append, List.mem_cons] at hX ⊢
    tauto
  · have hc := h.chain
    rw [List.isChain_split, List.isChain_cons_cons] at hc
    rw [List.isChain_split]
    exact ⟨hc.1, hc.2.2⟩

/-- Dropping a repeat. -/
lemma leq_unstut {σ : Equiv.Perm (Fin n)} {pre suf : List (Cfg n)} {A : Cfg n}
    (h : Adm σ (pre ++ A :: A :: suf)) : LEq σ (pre ++ A :: A :: suf) (pre ++ A :: suf) :=
  (leq_stut h.unstut).symm

/-- **A straight-line isotopy of a window** `A, m, Z` with fixed ends. -/
theorem leq_window {σ : Equiv.Perm (Fin n)} {pre suf m m' : List (Cfg n)} {A Z : Cfg n}
    (hl : m.length = m'.length) (h : Adm σ (pre ++ A :: (m ++ Z :: suf)))
    (hlow : ∀ X ∈ m', ∀ p, (X p).1 ≤ -1)
    (hD : ∀ s ∈ Icc (0 : ℝ) 1, (A :: (lerpL s m m' ++ [Z])).IsChain PieceOK) :
    LEq σ (pre ++ A :: (m ++ Z :: suf)) (pre ++ A :: (m' ++ Z :: suf)) := by
  have hc := h.chain
  rw [List.isChain_split] at hc
  obtain ⟨hpre, hc⟩ := hc
  rw [← List.cons_append, List.isChain_split] at hc
  obtain ⟨-, hsuf⟩ := hc
  have hchain : ∀ s ∈ Icc (0 : ℝ) 1,
      (pre ++ A :: (lerpL s m m' ++ Z :: suf)).IsChain PieceOK := by
    intro s hs
    rw [List.isChain_split]
    refine ⟨hpre, ?_⟩
    rw [← List.cons_append, List.isChain_split]
    exact ⟨hD s hs, hsuf⟩
  have hlerp : ∀ s, lerpL s (pre ++ A :: (m ++ Z :: suf)) (pre ++ A :: (m' ++ Z :: suf)) =
      pre ++ A :: (lerpL s m m' ++ Z :: suf) := by
    intro s
    rw [lerpL_append s _ _ rfl, lerpL_self, lerpL_cons, ← add_smul, sub_add_cancel, one_smul,
      lerpL_append s _ _ hl, lerpL_self]
  have h' : Adm σ (pre ++ A :: (m' ++ Z :: suf)) := by
    refine ⟨by have := h.head; simpa using this, ?_, ?_, ?_⟩
    · have := h.last
      rw [← List.cons_append, ← List.append_assoc, getLast?_app_cons] at this ⊢
      exact this
    · intro X hX
      simp only [List.mem_append, List.mem_cons] at hX
      rcases hX with hX | rfl | hX | rfl | hX
      · exact h.low X (by simp [hX])
      · exact h.low _ (by simp)
      · exact hlow X hX
      · exact h.low _ (by simp)
      · exact h.low X (by simp [hX])
    · have := hchain 1 ⟨zero_le_one, le_rfl⟩
      rwa [lerpL_one _ _ hl] at this
  refine leq_iso h h' (by simp [hl]) fun s hs => ?_
  rw [hlerp]; exact hchain s hs

/-! ## 3. Reading a piece without a crossing -/

lemma lerp_fix (s : ℝ) (A : Cfg n) : (1 - s) • A + s • A = A := by
  rw [← add_smul, sub_add_cancel, one_smul]

/-- **Reading a piece without a crossing.** -/
theorem leq_del (ε : ℝ) {σ : Equiv.Perm (Fin n)} {pre tail : List (Cfg n)} {C C' : Cfg n}
    (hC : Level ε C) (hord : ∀ p q, phi ε (C p) < phi ε (C q) → phi ε (C' p) < phi ε (C' q))
    (h : Adm σ (pre ++ sCfg ε C :: C :: C' :: tail)) :
    LEq σ (pre ++ sCfg ε C :: C :: C' :: tail) (pre ++ sCfg ε C :: C' :: tail) := by
  have e1 := leq_window (m := [C]) (m' := [sCfg ε C]) (Z := C') (suf := tail) rfl h
    (fun X hX p => by simp only [List.mem_singleton] at hX; rw [hX]; exact sCfg_low ε C p)
    (fun s hs => by
      simp only [lerpL, List.zipWith_cons_cons, List.zipWith_nil_right, List.nil_append,
        List.cons_append]
      rw [List.isChain_cons_cons, List.isChain_pair]
      refine ⟨?_, ?_⟩
      · have := pieceOK_lerp (X := sCfg ε C) (Y := C) (X' := sCfg ε C) (Y' := sCfg ε C)
          (sep4C_of_level hC fun p q hpq => sep4C_phi (sCfg_phi_lt hC hpq) hpq
            (sCfg_phi_lt hC hpq) (sCfg_phi_lt hC hpq)) hs
        rwa [lerp_fix] at this
      · have := pieceOK_lerp (X := C) (Y := C') (X' := sCfg ε C) (Y' := C')
          (sep4C_of_level hC fun p q hpq => sep4C_phi hpq (hord q p hpq)
            (sCfg_phi_lt hC hpq) (hord q p hpq)) hs
        rwa [lerp_fix] at this)
  exact e1.trans (leq_unstut e1.right)

/-! ## 4. Reading a piece with one crossing -/

lemma phi_skw (ε : ℝ) (v : ℝ × ℝ) : phi ε (skw ε v) = v.1 := by simp [phi, skw]

lemma sg_cases (c : BraidCrossing n) : GeomBraid.sg c = 1 ∨ GeomBraid.sg c = -1 := by
  unfold GeomBraid.sg; split_ifs <;> simp

/-- The middle keeps the order of the levels, except for the two crossing strands. -/
lemma mid_fst_lt (c : BraidCrossing n) {x y : Fin n} (hxy : x < y)
    (hne : ¬ (x = loIdx c.gen ∧ y = hiIdx c.gen)) : (mid c y).1 < (mid c x).1 := by
  have hlo : (loIdx c.gen).val = c.gen.val := rfl
  have hhi : (hiIdx c.gen).val = c.gen.val + 1 := rfl
  have hx := Fin.lt_def.1 hxy
  have key : ∀ q : Fin n, (q = loIdx c.gen ∨ q = hiIdx c.gen) →
      (mid c q).1 = -(c.gen.val : ℝ) - 1 - 1 / 2 := by
    rintro q (rfl | rfl)
    · rw [GeomBraid.mid_lo]; simp [lvl, loIdx]; ring
    · rw [GeomBraid.mid_hi]; simp [lvl, loIdx]; ring
  have oth : ∀ q : Fin n, q ≠ loIdx c.gen → q ≠ hiIdx c.gen → (mid c q).1 = -(q.val : ℝ) - 1 := by
    intro q h1 h2; rw [GeomBraid.mid_other c h1 h2]; simp [lvl]; ring
  have fne : ∀ q : Fin n, q ≠ loIdx c.gen → q ≠ hiIdx c.gen →
      q.val < c.gen.val ∨ c.gen.val + 2 ≤ q.val := by
    intro q h1 h2
    have a1 : q.val ≠ c.gen.val := fun e => h1 (Fin.ext (by rw [hlo]; exact e))
    have a2 : q.val ≠ c.gen.val + 1 := fun e => h2 (Fin.ext (by rw [hhi]; exact e))
    omega
  by_cases hx1 : x = loIdx c.gen ∨ x = hiIdx c.gen
  · rw [key x hx1]
    by_cases hy1 : y = loIdx c.gen ∨ y = hiIdx c.gen
    · exfalso
      rcases hx1 with rfl | rfl <;> rcases hy1 with rfl | rfl
      · exact lt_irrefl _ hxy
      · exact hne ⟨rfl, rfl⟩
      · simp only [hlo, hhi] at hx; omega
      · exact lt_irrefl _ hxy
    · push_neg at hy1
      rw [oth y hy1.1 hy1.2]
      have := fne y hy1.1 hy1.2
      have hxv : x.val = c.gen.val ∨ x.val = c.gen.val + 1 := by
        rcases hx1 with rfl | rfl
        · left; rfl
        · right; rfl
      have : c.gen.val + 2 ≤ y.val := by omega
      have : ((c.gen.val : ℝ) + 2) ≤ y.val := by exact_mod_cast this
      linarith
  · push_neg at hx1
    rw [oth x hx1.1 hx1.2]
    by_cases hy1 : y = loIdx c.gen ∨ y = hiIdx c.gen
    · rw [key y hy1]
      have hyv : y.val = c.gen.val ∨ y.val = c.gen.val + 1 := by
        rcases hy1 with rfl | rfl
        · left; rfl
        · right; rfl
      have := fne x hx1.1 hx1.2
      have : x.val + 1 ≤ c.gen.val := by omega
      have : (x.val : ℝ) + 1 ≤ c.gen.val := by exact_mod_cast this
      linarith
    · push_neg at hy1
      rw [oth y hy1.1 hy1.2]
      have : (x.val : ℝ) < y.val := by exact_mod_cast hx
      linarith

lemma skw_mid_low {ε : ℝ} (hε : |ε| ≤ 1 / 2) (c : BraidCrossing n) (q : Fin n) :
    (skw ε (mid c q)).1 ≤ -1 := by
  have h1 := GeomBraid.one_le_lvl (loIdx c.gen)
  have hsg := sg_cases c
  have hε' := abs_le.1 hε
  simp only [skw]
  by_cases h1q : q = loIdx c.gen
  · rw [h1q, GeomBraid.mid_lo]; rcases hsg with h | h <;> simp only [h] <;> nlinarith
  · by_cases h2q : q = hiIdx c.gen
    · rw [h2q, GeomBraid.mid_hi]; rcases hsg with h | h <;> simp only [h] <;> nlinarith
    · rw [GeomBraid.mid_other c h1q h2q]; simp; linarith [GeomBraid.one_le_lvl q]

/-- A small positive `λ` for two constraints. -/
lemma exists_small (a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) :
    ∃ t : ℝ, 0 < t ∧ t * |x| < a ∧ t * |y| < b := by
  have hd : 0 < |x| + |y| + 1 := by positivity
  refine ⟨min a b / (|x| + |y| + 1), div_pos (lt_min ha hb) hd, ?_, ?_⟩
  · have : min a b / (|x| + |y| + 1) * (|x| + |y| + 1) = min a b := div_mul_cancel₀ _ hd.ne'
    have h2 : 0 < min a b / (|x| + |y| + 1) := div_pos (lt_min ha hb) hd
    nlinarith [min_le_left a b, abs_nonneg y]
  · have : min a b / (|x| + |y| + 1) * (|x| + |y| + 1) = min a b := div_mul_cancel₀ _ hd.ne'
    have h2 : 0 < min a b / (|x| + |y| + 1) := div_pos (lt_min ha hb) hd
    nlinarith [min_le_right a b, abs_nonneg x]

end GenBraid

end QOU.MathlibExt.PL
