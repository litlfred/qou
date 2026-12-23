/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Moves

set_option autoImplicit false

/-!
# The three-strand motion of the braid relation

The braid relation `σᵢ σᵢ₊₁ σᵢ = σᵢ₊₁ σᵢ σᵢ₊₁` moves three strands, at the positions
`g, g + 1, g + 2`, on a slab of seven breakpoints `0, …, 6`. The three strands `a`, `b`, `c`
(starting at positions `g`, `g + 1`, `g + 2`) are recorded by their depth below the level
`-(g + 1)`, in `[0, 2]`, and their height `z` (`GenBraid.tripSt`); every other strand stays at
its level.

## The motion

In both words every pair of the three strands crosses exactly once, and with the same strand on
top: `a` and `b` with the sign `ε₁` of the first crossing, `a` and `c` with the sign `ε₂` of the
second, `b` and `c` with the sign `ε₃` of the third. When "over" is a total order on `{a, b, c}`
(it is unless the pattern is cyclic, `ε₁ = ε₃ ≠ ε₂`), give the three strands constant, distinct
heights `za, zb, zc` in that order on the inner breakpoints `1, …, 5`. With the heights apart,
the depths can move freely there. So three straight-line steps join the two word pictures:

1. **layer**: the heights at breakpoints `1, …, 5` of the first word's picture go to
   `za, zb, zc` (`tA1 → lA1`, …);
2. **slide**: the depths at breakpoints `1, …, 5` go from those of the first word to those of
   the second (`lA1 → lA2`, …);
3. **unlayer**: the heights go back to those of the second word's picture (`lA2 → tA2`, …).

## Why the strands never meet

Two straight pieces whose ends differ by vectors `D₀`, `D₁` never meet when one linear
functional `ℓ` is positive at `D₀` and `D₁`: along the piece the difference is a convex
combination of `D₀` and `D₁` (`slabDistinct_of_sep`). Along a straight-line step the ends of each
piece move linearly as well, so one functional positive at the four end differences of a piece
(at the start and at the end of the step) separates the pair throughout the step
(`sep4_lerp`). For the three strands these functionals are `α · Δy + β · Δz`, `α, β ∈ {-1, 0, 1}`,
found piece by piece (`tripOK_layer`, `tripOK_slide`, `tripOK_unlayer`). A strand of the triple and a strand outside it are told apart
by `y`: the triple lives in the band `-(g + 3) ≤ y ≤ -(g + 1)`, every other strand at a level
outside it (`tripSt_sep4`).

## What is a DEFINITION here

* `GenBraid.lin α β v` — the functional `α · v.1 + β · v.2`.
* `GenBraid.Sep4 X Y p p' k` — one functional separates `p` from `p'` at both ends of piece `k`
  in both states `X`, `Y`.
* `GenBraid.tripSt g A B C` — the three strands at positions `g, g + 1, g + 2` at depths and
  heights `A`, `B`, `C`, the other strands at their levels.
* `GenBraid.TripOK L A B C A' B' C'` — depths in `[0, 2]` and the three pairs separated piece by
  piece, along the step from `(A, B, C)` to `(A', B', C')`.
* `GenBraid.st7`, `tA1 … tC2`, `lA1 … lC2` — the states of the motion.
* `GenBraid.zA`, `zB`, `zC` — the layered heights `(ε₁ + ε₂)/2`, `(ε₃ - ε₁)/2`, `(-ε₂ - ε₃)/2`:
  for an acyclic pattern they are `-1, 0, 1` in the order "over".

## What is a THEOREM here

* `GenBraid.slabDistinct_of_sep` — **a functional positive at both ends of a piece separates
  the strands on it.**
* `GenBraid.slabDistinct_lerp` — **`Sep4` on every piece keeps the strands apart along the
  straight-line step.**
* `GenBraid.tripSt_sep4` — **`TripOK` gives `Sep4` for all strands of the triple state.**
* `GenBraid.tripSt_fst_le` — the triple stays at `y ≤ -1`.
* `GenBraid.tripOK_layer`, `tripOK_slide`, `tripOK_unlayer` — **for every acyclic sign
  pattern the three steps keep the triple apart.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl lvl_injective)

namespace GenBraid

variable {n : ℕ}

/-! ## Separating functionals -/

/-- The functional `α · v.1 + β · v.2`. -/
def lin (α β : ℝ) (v : ℝ × ℝ) : ℝ := α * v.1 + β * v.2

lemma lin_comb (α β a b : ℝ) (v w : ℝ × ℝ) :
    lin α β (a • v + b • w) = a * lin α β v + b * lin α β w := by
  simp only [lin, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

lemma lin_neg_sub (α β : ℝ) (v w : ℝ × ℝ) : lin (-α) (-β) (v - w) = lin α β (w - v) := by
  simp only [lin, Prod.fst_sub, Prod.snd_sub]; ring

/-- A convex combination of two positive numbers is positive. -/
lemma convex_pos {x y u : ℝ} (hx : 0 < x) (hy : 0 < y) (hu : u ∈ Icc (0 : ℝ) 1) :
    0 < (1 - u) * x + u * y := by
  obtain ⟨hu0, hu1⟩ := hu
  rcases eq_or_lt_of_le hu1 with rfl | hlt
  · simpa using hy
  · nlinarith [mul_pos (by linarith : (0 : ℝ) < 1 - u) hx, mul_nonneg hu0 hy.le]

/-- **A functional positive at both ends of a piece separates the strands on it.** -/
theorem slabDistinct_of_sep {L : ℕ} {S : Fin n → ℕ → ℝ × ℝ}
    (h : ∀ k < L, ∀ p p' : Fin n, p ≠ p' → ∃ α β : ℝ,
      0 < lin α β (S p k - S p' k) ∧ 0 < lin α β (S p (k + 1) - S p' (k + 1))) :
    SlabDistinct L S := by
  intro k hk u hu p p' he
  by_contra hne
  obtain ⟨α, β, h1, h2⟩ := h k hk p p' hne
  have e : (1 - u) • (S p k - S p' k) + u • (S p (k + 1) - S p' (k + 1)) = 0 := by
    rw [smul_sub, smul_sub, sub_add_sub_comm, he, sub_self]
  have := congrArg (lin α β) e
  rw [lin_comb] at this
  have h0 : lin α β 0 = 0 := by simp [lin]
  rw [h0] at this
  linarith [convex_pos h1 h2 hu]

/-- **One functional separates `p` from `p'` at both ends of piece `k`, in both states.** -/
def Sep4 (X Y : Fin n → ℕ → ℝ × ℝ) (p p' : Fin n) (k : ℕ) : Prop :=
  ∃ α β : ℝ, 0 < lin α β (X p k - X p' k) ∧ 0 < lin α β (X p (k + 1) - X p' (k + 1)) ∧
    0 < lin α β (Y p k - Y p' k) ∧ 0 < lin α β (Y p (k + 1) - Y p' (k + 1))

lemma Sep4.symm {X Y : Fin n → ℕ → ℝ × ℝ} {p p' : Fin n} {k : ℕ} (h : Sep4 X Y p p' k) :
    Sep4 X Y p' p k := by
  obtain ⟨α, β, h1, h2, h3, h4⟩ := h
  refine ⟨-α, -β, ?_, ?_, ?_, ?_⟩ <;> rw [lin_neg_sub] <;> assumption

/-- **`Sep4` on every piece keeps the strands apart along the straight-line step.** -/
theorem slabDistinct_lerp {L : ℕ} {X Y : Fin n → ℕ → ℝ × ℝ}
    (h : ∀ k < L, ∀ p p' : Fin n, p ≠ p' → Sep4 X Y p p' k) :
    ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct L fun q k => (1 - s) • X q k + s • Y q k := by
  intro s hs
  refine slabDistinct_of_sep fun k hk p p' hne => ?_
  obtain ⟨α, β, h1, h2, h3, h4⟩ := h k hk p p' hne
  refine ⟨α, β, ?_, ?_⟩
  · have e : (1 - s) • X p k + s • Y p k - ((1 - s) • X p' k + s • Y p' k) =
        (1 - s) • (X p k - X p' k) + s • (Y p k - Y p' k) := by
      rw [smul_sub, smul_sub]; abel
    rw [e, lin_comb]; exact convex_pos h1 h3 hs
  · have e : (1 - s) • X p (k + 1) + s • Y p (k + 1) - ((1 - s) • X p' (k + 1) + s • Y p' (k + 1)) =
        (1 - s) • (X p (k + 1) - X p' (k + 1)) + s • (Y p (k + 1) - Y p' (k + 1)) := by
      rw [smul_sub, smul_sub]; abel
    rw [e, lin_comb]; exact convex_pos h2 h4 hs

/-! ## Three strands -/

/-- **The three strands at positions `g, g + 1, g + 2`** at depths below `-(g + 1)` and heights
`A k`, `B k`, `C k`; every other strand at its level. -/
def tripSt (g : ℕ) (A B C : ℕ → ℝ × ℝ) (q : Fin n) (k : ℕ) : ℝ × ℝ :=
  if q.val = g then (-(g : ℝ) - 1 - (A k).1, (A k).2)
  else if q.val = g + 1 then (-(g : ℝ) - 1 - (B k).1, (B k).2)
  else if q.val = g + 2 then (-(g : ℝ) - 1 - (C k).1, (C k).2)
  else (-lvl q, 0)

section trip

variable (g : ℕ) (A B C : ℕ → ℝ × ℝ) {q : Fin n} (k : ℕ)

lemma tripSt_a (h : q.val = g) : tripSt g A B C q k = (-(g : ℝ) - 1 - (A k).1, (A k).2) := by
  simp [tripSt, h]

lemma tripSt_b (h : q.val = g + 1) :
    tripSt g A B C q k = (-(g : ℝ) - 1 - (B k).1, (B k).2) := by
  simp [tripSt, h]

lemma tripSt_c (h : q.val = g + 2) :
    tripSt g A B C q k = (-(g : ℝ) - 1 - (C k).1, (C k).2) := by
  simp [tripSt, h]

lemma tripSt_o (h1 : q.val ≠ g) (h2 : q.val ≠ g + 1) (h3 : q.val ≠ g + 2) :
    tripSt g A B C q k = (-lvl q, 0) := by
  simp [tripSt, h1, h2, h3]

end trip

/-- The difference of two strands of the triple at depths and heights `X k`, `Y k`. -/
def dd (X Y : ℕ → ℝ × ℝ) (k : ℕ) : ℝ × ℝ := ((Y k).1 - (X k).1, (X k).2 - (Y k).2)

lemma sub_trip (g : ℝ) (x y : ℝ × ℝ) : (-g - 1 - x.1, x.2) - (-g - 1 - y.1, y.2) =
    (y.1 - x.1, x.2 - y.2) := by
  ext <;> simp

/-- One functional positive at the four end differences of piece `k`, for strands at depths and
heights `X`, `Y` (start of the step) and `X'`, `Y'` (end of the step). -/
def DSep (X Y X' Y' : ℕ → ℝ × ℝ) (k : ℕ) : Prop :=
  ∃ α β : ℝ, 0 < lin α β (dd X Y k) ∧ 0 < lin α β (dd X Y (k + 1)) ∧
    0 < lin α β (dd X' Y' k) ∧ 0 < lin α β (dd X' Y' (k + 1))

/-- **The step from `(A, B, C)` to `(A', B', C')` keeps the triple apart**: depths in `[0, 2]`
and each pair separated on every piece. -/
def TripOK (L : ℕ) (A B C A' B' C' : ℕ → ℝ × ℝ) : Prop :=
  (∀ k ≤ L, (A k).1 ∈ Icc (0 : ℝ) 2 ∧ (B k).1 ∈ Icc (0 : ℝ) 2 ∧ (C k).1 ∈ Icc (0 : ℝ) 2 ∧
    (A' k).1 ∈ Icc (0 : ℝ) 2 ∧ (B' k).1 ∈ Icc (0 : ℝ) 2 ∧ (C' k).1 ∈ Icc (0 : ℝ) 2) ∧
  ∀ k < L, DSep A B A' B' k ∧ DSep A C A' C' k ∧ DSep B C B' C' k

/-- A strand of the triple at depth in `[0, 2]` against a strand outside it. -/
lemma trip_out (g : ℕ) {q : Fin n} (h1 : q.val ≠ g) (h2 : q.val ≠ g + 1) (h3 : q.val ≠ g + 2) :
    ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ ∀ d : ℝ, d ∈ Icc (0 : ℝ) 2 →
      0 < σ * ((-(g : ℝ) - 1 - d) - -lvl q) := by
  unfold lvl
  rcases Nat.lt_or_gt_of_ne h1 with h | h
  · refine ⟨-1, Or.inr rfl, fun d hd => ?_⟩
    have : (q.val : ℝ) + 1 ≤ g := by exact_mod_cast h
    linarith [hd.1]
  · refine ⟨1, Or.inl rfl, fun d hd => ?_⟩
    have : (g : ℝ) + 3 ≤ q.val := by exact_mod_cast (by omega : g + 3 ≤ q.val)
    linarith [hd.2]

/-- **`TripOK` gives `Sep4` for all strands of the triple state.** -/
theorem tripSt_sep4 (g L : ℕ) (A B C A' B' C' : ℕ → ℝ × ℝ) (h : TripOK L A B C A' B' C') :
    ∀ k < L, ∀ p p' : Fin n, p ≠ p' →
      Sep4 (tripSt g A B C) (tripSt g A' B' C') p p' k := by
  obtain ⟨hd, hs⟩ := h
  intro k hk p p' hne
  -- two strands of the triple
  have inner : ∀ {X Y X' Y' : ℕ → ℝ × ℝ} {q q' : Fin n}, DSep X Y X' Y' k →
      (∀ j, tripSt g A B C q j = (-(g : ℝ) - 1 - (X j).1, (X j).2)) →
      (∀ j, tripSt g A B C q' j = (-(g : ℝ) - 1 - (Y j).1, (Y j).2)) →
      (∀ j, tripSt g A' B' C' q j = (-(g : ℝ) - 1 - (X' j).1, (X' j).2)) →
      (∀ j, tripSt g A' B' C' q' j = (-(g : ℝ) - 1 - (Y' j).1, (Y' j).2)) →
      Sep4 (tripSt g A B C) (tripSt g A' B' C') q q' k := by
    intro X Y X' Y' q q' hD e1 e2 e3 e4
    obtain ⟨α, β, h1, h2, h3, h4⟩ := hD
    refine ⟨α, β, ?_, ?_, ?_, ?_⟩ <;> first | rw [e1, e2] | rw [e3, e4]
    all_goals rw [sub_trip]; assumption
  -- a strand of the triple against one outside it
  have outer : ∀ {q q' : Fin n}, (q.val = g ∨ q.val = g + 1 ∨ q.val = g + 2) →
      q'.val ≠ g → q'.val ≠ g + 1 → q'.val ≠ g + 2 →
      Sep4 (tripSt g A B C) (tripSt g A' B' C') q q' k := by
    intro q q' hq h1 h2 h3
    obtain ⟨σ, -, hσ⟩ := trip_out g h1 h2 h3
    have eo : ∀ (X Y Z : ℕ → ℝ × ℝ) j, tripSt g X Y Z q' j = (-lvl q', 0) := fun X Y Z j =>
      tripSt_o g X Y Z j h1 h2 h3
    have key : ∀ (X Y Z : ℕ → ℝ × ℝ) j, j ≤ L → (X j).1 ∈ Icc (0 : ℝ) 2 →
        (Y j).1 ∈ Icc (0 : ℝ) 2 → (Z j).1 ∈ Icc (0 : ℝ) 2 →
        0 < lin σ 0 (tripSt g X Y Z q j - tripSt g X Y Z q' j) := by
      intro X Y Z j _ hX hY hZ
      rw [eo]
      rcases hq with hq | hq | hq
      · rw [tripSt_a g X Y Z j hq]; simpa [lin] using hσ _ hX
      · rw [tripSt_b g X Y Z j hq]; simpa [lin] using hσ _ hY
      · rw [tripSt_c g X Y Z j hq]; simpa [lin] using hσ _ hZ
    have a0 := hd k hk.le
    have a1 := hd (k + 1) hk
    exact ⟨σ, 0, key A B C k hk.le a0.1 a0.2.1 a0.2.2.1, key A B C (k + 1) hk a1.1 a1.2.1 a1.2.2.1,
      key A' B' C' k hk.le a0.2.2.2.1 a0.2.2.2.2.1 a0.2.2.2.2.2,
      key A' B' C' (k + 1) hk a1.2.2.2.1 a1.2.2.2.2.1 a1.2.2.2.2.2⟩
  have cls : ∀ q : Fin n, q.val = g ∨ q.val = g + 1 ∨ q.val = g + 2 ∨
      (q.val ≠ g ∧ q.val ≠ g + 1 ∧ q.val ≠ g + 2) := by
    intro q; omega
  obtain ⟨sAB, sAC, sBC⟩ := hs k hk
  have fa := fun (X Y Z : ℕ → ℝ × ℝ) {q : Fin n} (h : q.val = g) j => tripSt_a g X Y Z j h
  have fb := fun (X Y Z : ℕ → ℝ × ℝ) {q : Fin n} (h : q.val = g + 1) j => tripSt_b g X Y Z j h
  have fc := fun (X Y Z : ℕ → ℝ × ℝ) {q : Fin n} (h : q.val = g + 2) j => tripSt_c g X Y Z j h
  have ne : p.val ≠ p'.val := fun e => hne (Fin.ext e)
  rcases cls p with hp | hp | hp | ⟨h1, h2, h3⟩ <;>
    rcases cls p' with hp' | hp' | hp' | ⟨h1', h2', h3'⟩
  all_goals first
    | (exfalso; omega)
    | exact inner sAB (fa _ _ _ hp) (fb _ _ _ hp') (fa _ _ _ hp) (fb _ _ _ hp')
    | exact inner sAC (fa _ _ _ hp) (fc _ _ _ hp') (fa _ _ _ hp) (fc _ _ _ hp')
    | exact inner sBC (fb _ _ _ hp) (fc _ _ _ hp') (fb _ _ _ hp) (fc _ _ _ hp')
    | exact (inner sAB (fa _ _ _ hp') (fb _ _ _ hp) (fa _ _ _ hp') (fb _ _ _ hp)).symm
    | exact (inner sAC (fa _ _ _ hp') (fc _ _ _ hp) (fa _ _ _ hp') (fc _ _ _ hp)).symm
    | exact (inner sBC (fb _ _ _ hp') (fc _ _ _ hp) (fb _ _ _ hp') (fc _ _ _ hp)).symm
    | exact outer (by omega) h1' h2' h3'
    | exact (outer (by omega) h1 h2 h3).symm
    | skip
  -- two strands outside the triple
  refine ⟨if p.val < p'.val then 1 else -1, 0, ?_⟩
  simp only [tripSt_o g _ _ _ _ h1 h2 h3, tripSt_o g _ _ _ _ h1' h2' h3']
  have hv : 0 < (if p.val < p'.val then 1 else -1) * (-lvl p - -lvl p') := by
    unfold lvl
    split_ifs with hlt
    · have : (p.val : ℝ) < p'.val := by exact_mod_cast hlt
      linarith
    · have : (p'.val : ℝ) < p.val := by exact_mod_cast (by omega : p'.val < p.val)
      linarith
  simp only [lin, Prod.fst_sub, Prod.snd_sub, sub_self, mul_zero, add_zero]
  exact ⟨hv, hv, hv, hv⟩

lemma tripSt_fst_le (g L : ℕ) (A B C : ℕ → ℝ × ℝ)
    (hd : ∀ k ≤ L, (A k).1 ∈ Icc (0 : ℝ) 2 ∧ (B k).1 ∈ Icc (0 : ℝ) 2 ∧ (C k).1 ∈ Icc (0 : ℝ) 2)
    (q : Fin n) (k : ℕ) (hk : k ≤ L) : (tripSt g A B C q k).1 ≤ -1 := by
  have hg : (0 : ℝ) ≤ g := Nat.cast_nonneg g
  obtain ⟨ha, hb, hc⟩ := hd k hk
  unfold tripSt
  split_ifs
  · simp only; linarith [ha.1]
  · simp only; linarith [hb.1]
  · simp only; linarith [hc.1]
  · simp only; linarith [one_le_lvl q]

lemma TripOK.left {L : ℕ} {A B C A' B' C' : ℕ → ℝ × ℝ} (h : TripOK L A B C A' B' C') :
    ∀ k ≤ L, (A k).1 ∈ Icc (0 : ℝ) 2 ∧ (B k).1 ∈ Icc (0 : ℝ) 2 ∧ (C k).1 ∈ Icc (0 : ℝ) 2 :=
  fun k hk => ⟨(h.1 k hk).1, (h.1 k hk).2.1, (h.1 k hk).2.2.1⟩

lemma TripOK.right {L : ℕ} {A B C A' B' C' : ℕ → ℝ × ℝ} (h : TripOK L A B C A' B' C') :
    ∀ k ≤ L, (A' k).1 ∈ Icc (0 : ℝ) 2 ∧ (B' k).1 ∈ Icc (0 : ℝ) 2 ∧ (C' k).1 ∈ Icc (0 : ℝ) 2 :=
  fun k hk => ⟨(h.1 k hk).2.2.2.1, (h.1 k hk).2.2.2.2.1, (h.1 k hk).2.2.2.2.2⟩

/-! ## The states of the motion -/

/-- A state of one strand on breakpoints `0, …, 6`: depth below `-(g + 1)`, and height. -/
def st7 (a0 a1 a2 a3 a4 a5 a6 : ℝ × ℝ) (k : ℕ) : ℝ × ℝ :=
  if k = 0 then a0 else if k = 1 then a1 else if k = 2 then a2 else if k = 3 then a3
  else if k = 4 then a4 else if k = 5 then a5 else a6

/-- The picture of the first word `σᵢ^ε₁ σᵢ₊₁^ε₂ σᵢ^ε₃`. -/
noncomputable def tA1 (e₁ e₂ : ℝ) : ℕ → ℝ × ℝ :=
  st7 (0, 0) (1 / 2, e₁) (1, 0) (3 / 2, e₂) (2, 0) (2, 0) (2, 0)
noncomputable def tB1 (e₁ e₃ : ℝ) : ℕ → ℝ × ℝ :=
  st7 (1, 0) (1 / 2, -e₁) (0, 0) (0, 0) (0, 0) (1 / 2, e₃) (1, 0)
noncomputable def tC1 (e₂ e₃ : ℝ) : ℕ → ℝ × ℝ :=
  st7 (2, 0) (2, 0) (2, 0) (3 / 2, -e₂) (1, 0) (1 / 2, -e₃) (0, 0)
/-- The first word's depths, at the layered heights. -/
noncomputable def lA1 (z : ℝ) : ℕ → ℝ × ℝ :=
  st7 (0, 0) (1 / 2, z) (1, z) (3 / 2, z) (2, z) (2, z) (2, 0)
noncomputable def lB1 (z : ℝ) : ℕ → ℝ × ℝ :=
  st7 (1, 0) (1 / 2, z) (0, z) (0, z) (0, z) (1 / 2, z) (1, 0)
noncomputable def lC1 (z : ℝ) : ℕ → ℝ × ℝ :=
  st7 (2, 0) (2, z) (2, z) (3 / 2, z) (1, z) (1 / 2, z) (0, 0)
/-- The second word's depths, at the layered heights. -/
noncomputable def lA2 (z : ℝ) : ℕ → ℝ × ℝ :=
  st7 (0, 0) (0, z) (0, z) (1 / 2, z) (1, z) (3 / 2, z) (2, 0)
noncomputable def lB2 (z : ℝ) : ℕ → ℝ × ℝ :=
  st7 (1, 0) (3 / 2, z) (2, z) (2, z) (2, z) (3 / 2, z) (1, 0)
noncomputable def lC2 (z : ℝ) : ℕ → ℝ × ℝ :=
  st7 (2, 0) (3 / 2, z) (1, z) (1 / 2, z) (0, z) (0, z) (0, 0)
/-- The picture of the second word `σᵢ₊₁^ε₃ σᵢ^ε₂ σᵢ₊₁^ε₁`. -/
noncomputable def tA2 (e₁ e₂ : ℝ) : ℕ → ℝ × ℝ :=
  st7 (0, 0) (0, 0) (0, 0) (1 / 2, e₂) (1, 0) (3 / 2, e₁) (2, 0)
noncomputable def tB2 (e₁ e₃ : ℝ) : ℕ → ℝ × ℝ :=
  st7 (1, 0) (3 / 2, e₃) (2, 0) (2, 0) (2, 0) (3 / 2, -e₁) (1, 0)
noncomputable def tC2 (e₂ e₃ : ℝ) : ℕ → ℝ × ℝ :=
  st7 (2, 0) (3 / 2, -e₃) (1, 0) (1 / 2, -e₂) (0, 0) (0, 0) (0, 0)

/-- Try the separating functionals `α · Δy + β · Δz`, `α, β ∈ {-1, 0, 1}`, on one piece. -/
macro "trip_sep" : tactic => `(tactic| first
  | (refine ⟨1, 0, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done)
  | (refine ⟨-1, 0, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done)
  | (refine ⟨0, 1, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done)
  | (refine ⟨0, -1, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done)
  | (refine ⟨1, 1, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done)
  | (refine ⟨1, -1, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done)
  | (refine ⟨-1, 1, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done)
  | (refine ⟨-1, -1, ?_, ?_, ?_, ?_⟩ <;> norm_num [lin] <;> done))

/-- Check `TripOK 6` for a straight-line step between two states with numeral signs. -/
macro "trip_ok" : tactic => `(tactic| (
  refine ⟨fun k hk => ?_, fun k hk => ?_⟩
  · interval_cases k <;> norm_num [st7, Set.mem_Icc]
  · interval_cases k <;> refine ⟨?_, ?_, ?_⟩ <;> simp only [DSep, dd, st7] <;> norm_num <;>
      trip_sep))

/-- The layered heights: the strand on top in each crossing is higher. For signs `±1` they are
`-1`, `0`, `1` in some order, unless the pattern is cyclic. -/
noncomputable def zA (e₁ e₂ : ℝ) : ℝ := (e₁ + e₂) / 2
noncomputable def zB (e₁ e₃ : ℝ) : ℝ := (e₃ - e₁) / 2
noncomputable def zC (e₂ e₃ : ℝ) : ℝ := (-e₂ - e₃) / 2

section steps

variable (e₁ e₂ e₃ : ℝ) (h₁ : e₁ = 1 ∨ e₁ = -1) (h₂ : e₂ = 1 ∨ e₂ = -1) (h₃ : e₃ = 1 ∨ e₃ = -1)
  (hcyc : ¬ (e₃ = e₁ ∧ e₂ = -e₁))
include h₁ h₂ h₃ hcyc

set_option maxHeartbeats 1600000 in
/-- **Layer**: the first word's picture to its depths at the layered heights. -/
theorem tripOK_layer : TripOK 6 (tA1 e₁ e₂) (tB1 e₁ e₃) (tC1 e₂ e₃)
    (lA1 (zA e₁ e₂)) (lB1 (zB e₁ e₃)) (lC1 (zC e₂ e₃)) := by
  rcases h₁ with rfl | rfl <;> rcases h₂ with rfl | rfl <;> rcases h₃ with rfl | rfl <;>
    norm_num at hcyc <;> simp only [tA1, tB1, tC1, lA1, lB1, lC1, zA, zB, zC] <;> trip_ok

set_option maxHeartbeats 1600000 in
/-- **Slide**: at the layered heights, the first word's depths to the second word's. -/
theorem tripOK_slide : TripOK 6 (lA1 (zA e₁ e₂)) (lB1 (zB e₁ e₃)) (lC1 (zC e₂ e₃))
    (lA2 (zA e₁ e₂)) (lB2 (zB e₁ e₃)) (lC2 (zC e₂ e₃)) := by
  rcases h₁ with rfl | rfl <;> rcases h₂ with rfl | rfl <;> rcases h₃ with rfl | rfl <;>
    norm_num at hcyc <;> simp only [lA1, lB1, lC1, lA2, lB2, lC2, zA, zB, zC] <;> trip_ok

set_option maxHeartbeats 1600000 in
/-- **Unlayer**: the second word's depths at the layered heights to its picture. -/
theorem tripOK_unlayer : TripOK 6 (lA2 (zA e₁ e₂)) (lB2 (zB e₁ e₃)) (lC2 (zC e₂ e₃))
    (tA2 e₁ e₂) (tB2 e₁ e₃) (tC2 e₂ e₃) := by
  rcases h₁ with rfl | rfl <;> rcases h₂ with rfl | rfl <;> rcases h₃ with rfl | rfl <;>
    norm_num at hcyc <;> simp only [lA2, lB2, lC2, tA2, tB2, tC2, zA, zB, zC] <;> trip_ok

end steps

end GenBraid

end QOU.MathlibExt.PL
