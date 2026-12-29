import MathlibExt.CurvePieces.Times
import Mathlib.Data.Fin.VecNotation

/-!
# Pieces of curves, joined and reversed curves

Pieces of a curve in unit time (`piece`), joined curves (`jn`, `cat`, `joinPath`), reversed
curves (`rev`), the boundary of a cell (`bdry`), ladders, and curves that do not meet (`Apart`).
The curves take values in any type: no topology is used.
-/

set_option autoImplicit false

open Set

namespace MathlibExt.KhesinClosed

section

variable {M : Type*}

/-- The piece of `b` between the times `u` and `v`, run through in unit time. -/
def piece {Y : Type*} (b : ℝ → Y) (u v s : ℝ) : Y := b (u + s * (v - u))

lemma piece_zero {Y : Type*} (b : ℝ → Y) (u v : ℝ) : piece b u v 0 = b u := by simp [piece]

lemma piece_one {Y : Type*} (b : ℝ → Y) (u v : ℝ) : piece b u v 1 = b v := by simp [piece]

/-- First `e`, then `e'`, in unit time. -/
noncomputable def jn {Y : Type*} (e e' : ℝ → Y) (s : ℝ) : Y :=
  if s ≤ 1 / 2 then e (2 * s) else e' (2 * s - 1)

lemma jn_left {Y : Type*} (e e' : ℝ → Y) {s : ℝ} (h : s ≤ 1 / 2) : jn e e' s = e (2 * s) := if_pos h

lemma jn_zero {Y : Type*} (e e' : ℝ → Y) : jn e e' 0 = e 0 := by
  rw [jn_left _ _ (by norm_num), mul_zero]

lemma jn_one {Y : Type*} (e e' : ℝ → Y) : jn e e' 1 = e' 1 := by
  rw [jn, if_neg (by norm_num)]; norm_num

lemma jn_right {Y : Type*} {e e' : ℝ → Y} (he : e 1 = e' 0) {s : ℝ} (h : 1 / 2 ≤ s) :
    jn e e' s = e' (2 * s - 1) := by
  rcases h.lt_or_eq with h | rfl
  · exact if_neg (not_le.2 h)
  · rw [jn_left _ _ le_rfl]; norm_num [he]

lemma jn_mem {Y : Type*} {e e' : ℝ → Y} {A : Set Y} (h : ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ A)
    (h' : ∀ s ∈ Icc (0 : ℝ) 1, e' s ∈ A) : ∀ s ∈ Icc (0 : ℝ) 1, jn e e' s ∈ A := fun s hs => by
  rcases le_or_gt s (1 / 2) with h1 | h1
  · rw [jn_left _ _ h1]; exact h _ ⟨by linarith [hs.1], by linarith⟩
  · rw [jn, if_neg (not_le.2 h1)]; exact h' _ ⟨by linarith, by linarith [hs.2]⟩

/-- The parts of joined curves. -/
lemma jn_parts {e e' : ℝ → M} {S : Set M} (he : e 1 = e' 0)
    (h : ∀ s ∈ Icc (0 : ℝ) 1, jn e e' s ∈ S) :
    (∀ s ∈ Icc (0 : ℝ) 1, e s ∈ S) ∧ ∀ s ∈ Icc (0 : ℝ) 1, e' s ∈ S := by
  constructor
  · intro t ht
    have := h (t / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rwa [jn_left _ _ (by linarith [ht.2]), mul_div_cancel₀ _ (two_ne_zero)] at this
  · intro t ht
    have := h ((t + 1) / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rwa [jn_right he (by linarith [ht.1]), mul_div_cancel₀ _ (two_ne_zero), add_sub_cancel_right]
      at this

/-- First the path of `τ`, then the path of `ρ`. -/
noncomputable def joinPath {M : Type*} (τ ρ : ℝ → M → M) (s : ℝ) (x : M) : M :=
  if s ≤ 1 / 2 then τ (2 * s) x else ρ (2 * s - 1) (τ 1 x)

lemma joinPath_left {M : Type*} (τ ρ : ℝ → M → M) {s : ℝ} (hs : s ≤ 1 / 2) (x : M) :
    joinPath τ ρ s x = τ (2 * s) x := if_pos hs

lemma joinPath_right {M : Type*} {τ ρ : ℝ → M → M} {s : ℝ} (hs : 1 / 2 ≤ s) {x : M}
    (h : ρ 0 (τ 1 x) = τ 1 x) : joinPath τ ρ s x = ρ (2 * s - 1) (τ 1 x) := by
  rcases hs.lt_or_eq with h1 | h1
  · exact if_neg (not_le.2 h1)
  · subst h1
    rw [joinPath_left _ _ le_rfl]
    norm_num [h]

end

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

/-- First `η` on `[0, a]`, then `η'`. -/
noncomputable def cat {Y : Type*} (a : ℝ) (η η' : ℝ → Y) (t : ℝ) : Y :=
  if t < a then η t else η' (t - a)

/-- The reversed curve. -/
def rev {Y : Type*} (a : ℝ) (η : ℝ → Y) (t : ℝ) : Y := η (a - t)

lemma cat_of_lt {t : ℝ} (h : t < a) : cat a η η' t = η t := if_pos h

lemma cat_of_ge {t : ℝ} (h : a ≤ t) : cat a η η' t = η' (t - a) := if_neg (not_lt.2 h)

lemma cat_of_le (he : η a = η' 0) {t : ℝ} (h : t ≤ a) : cat a η η' t = η t := by
  rcases h.lt_or_eq with h | rfl
  · exact cat_of_lt h
  · rw [cat_of_ge le_rfl, sub_self, he]

end

section

variable {M : Type*}

/-- The end points of the edges of a cell. -/
structure CellEnds {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : Prop where
  h₁ : e₁ 1 = e₂ 0
  h₂ : e₂ 1 = e₃ 1
  h₃ : e₃ 0 = e₄ 1
  h₄ : e₄ 0 = e₁ 0

/-- The curves do not meet. -/
def Apart (a b : ℝ → M) : Prop := ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ b t

lemma rev_mem {Y : Type*} {e : ℝ → Y} {A : Set Y} (h : ∀ s ∈ Icc (0 : ℝ) 1, e s ∈ A) :
    ∀ s ∈ Icc (0 : ℝ) 1, rev 1 e s ∈ A := fun s hs =>
  h _ ⟨by linarith [hs.2], by linarith [hs.1]⟩

/-- The boundary of a cell: `e₁`, `e₂`, then `e₃` and `e₄` backwards, in unit time. -/
noncomputable def bdry {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : ℝ → Y :=
  jn (jn e₁ e₂) (jn (rev 1 e₃) (rev 1 e₄))

lemma bdry_joints {Y : Type*} {e₁ e₂ e₃ e₄ : ℝ → Y} (hc : CellEnds e₁ e₂ e₃ e₄) :
    rev 1 e₃ 1 = rev 1 e₄ 0 ∧ jn e₁ e₂ 1 = jn (rev 1 e₃) (rev 1 e₄) 0 := by
  refine ⟨?_, ?_⟩
  · simp only [rev, sub_self, sub_zero]; exact hc.h₃
  · rw [jn_one, jn_zero, rev, sub_zero]; exact hc.h₂

/-- The four edges of the cell `j` of a ladder. -/
noncomputable def ladder {Y : Type*} (b b' : ℝ → Y) (t : ℕ → ℝ) (r : ℕ → ℝ → Y) (j : ℕ) :
    Fin 4 → ℝ → Y :=
  ![piece b (t j) (t (j + 1)), r (j + 1), piece b' (t j) (t (j + 1)), r j]

lemma ladder_ends {b b' : ℝ → M} {t : ℕ → ℝ} {r : ℕ → ℝ → M} {j : ℕ}
    (h0 : r j 0 = b (t j)) (h1 : r j 1 = b' (t j)) (h0' : r (j + 1) 0 = b (t (j + 1)))
    (h1' : r (j + 1) 1 = b' (t (j + 1))) : CellEnds (ladder b b' t r j 0) (ladder b b' t r j 1)
      (ladder b b' t r j 2) (ladder b b' t r j 3) :=
  ⟨(piece_one _ _ _).trans h0'.symm, h1'.trans (piece_one _ _ _).symm,
    (piece_zero _ _ _).trans h1.symm, h0.trans (piece_zero _ _ _).symm⟩

lemma jn_apart {c c' e : ℝ → M} (h : Apart c e) (h' : Apart c' e) : Apart (jn c c') e :=
  fun s hs t ht => (jn_mem (A := {x | x ≠ e t}) (fun s hs => h s hs t ht)
    (fun s hs => h' s hs t ht) s hs)

lemma apart_iff {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L) (hL' : 0 < L') :
    (∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 L', a s ≠ b t) ↔
      Apart (fun s => a (L * s)) fun s => b (L' * s) := by
  refine ⟨fun h s hs t ht => h _ (ml_mem hL hs) _ (ml_mem hL' ht), fun h s hs t ht => ?_⟩
  have h1 := h _ (dv_mem hL hs).1 _ (dv_mem hL' ht).1
  beta_reduce at h1
  rwa [(dv_mem hL hs).2, (dv_mem hL' ht).2] at h1

end

end MathlibExt.KhesinClosed
