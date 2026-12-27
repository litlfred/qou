/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.ColouringCocycle

set_option autoImplicit false

/-!
# Locally constant functions on the regions of a braid diagram

A locally constant function off the projection of the braid is constant on every convex cell that misses the projection.
The regions are chains of such cells, so the function is determined by its values at the points `P s j`
(`Shape.exists_P`), and these values change along a crossing only in the region between its two strands (`Shape.P_step`).
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

/-- Closed half planes are convex. -/
theorem convex_half_le (a b c : ℝ) : Convex ℝ {q : ℝ × ℝ | 0 ≤ a * q.1 + b * q.2 + c} := by
  rintro ⟨x, y⟩ h ⟨x', y'⟩ h' u v hu hv huv
  simp only [mem_setOf_eq] at h h'
  simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, mem_setOf_eq]
  have e : a * (u * x + v * x') + b * (u * y + v * y') + c = u * (a * x + b * y + c) + v * (a * x' + b * y' + c) := by
    linear_combination (-c) * huv
  rw [e]
  exact add_nonneg (mul_nonneg hu h) (mul_nonneg hv h')

namespace Shape

variable {B : Shape} {K : Type*} {σ : ℝ × ℝ → K}

/-- A part of a crossing cut out by two lines and two heights. -/
def cell (s : ℕ) (a b c a' b' c' lo hi : ℝ) : Set (ℝ × ℝ) :=
  {q | (s : ℝ) ≤ q.1 ∧ q.1 ≤ s + 1 ∧ 0 < a * q.1 + b * q.2 + c ∧ 0 < a' * q.1 + b' * q.2 + c' ∧ lo < -q.2 ∧ -q.2 < hi}

/-- Cells are convex. -/
theorem convex_cell (s : ℕ) (a b c a' b' c' lo hi : ℝ) : Convex ℝ (cell s a b c a' b' c' lo hi) := by
  have : cell s a b c a' b' c' lo hi = {q : ℝ × ℝ | 0 ≤ 1 * q.1 + 0 * q.2 + -s} ∩ {q : ℝ × ℝ | 0 ≤ (-1) * q.1 + 0 * q.2 + (s + 1)} ∩
      {q : ℝ × ℝ | 0 < a * q.1 + b * q.2 + c} ∩ {q : ℝ × ℝ | 0 < a' * q.1 + b' * q.2 + c'} ∩
      {q : ℝ × ℝ | 0 < 0 * q.1 + (-1) * q.2 + -lo} ∩ {q : ℝ × ℝ | 0 < 0 * q.1 + 1 * q.2 + hi} := by
    ext q
    constructor
    · rintro ⟨h1, h2, h3, h4, h5, h6⟩
      refine ⟨⟨⟨⟨⟨?_, ?_⟩, h3⟩, h4⟩, ?_⟩, ?_⟩ <;> simp only [mem_setOf_eq] <;> linarith
    · rintro ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩
      simp only [mem_setOf_eq] at h1 h2 h5 h6
      exact ⟨by linarith, by linarith, h3, h4, by linarith, by linarith⟩
  rw [this]
  exact (((((convex_half_le _ _ _).inter (convex_half_le _ _ _)).inter (convex_half _ _ _)).inter
    (convex_half _ _ _)).inter (convex_half _ _ _)).inter (convex_half _ _ _)

/-- The regions over a crossing. -/
theorem mem_W_strip {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (h0 : (s : ℝ) ≤ q.1) (h1 : q.1 ≤ s + 1) (hy : q.2 < 0) :
    q ∈ B.W ↔ ∀ j ∈ Icc 1 B.n, -q.2 ≠ B.Y s (q.1 - s) j := by
  have e : q = ((s : ℝ) + (q.1 - s), q.2) := by ext <;> simp
  rw [mem_W_iff]
  have key := fun z => strip_fibre (B := B) hs (ξ := q.1 - s) ⟨by linarith, by linarith⟩ hy z
  rw [← e] at key
  constructor
  · exact fun H j hj h => H _ ((key _).2 ⟨j, hj, h, rfl⟩)
  · rintro H z hz
    obtain ⟨j, hj, h, -⟩ := (key z).1 hz
    exact H j hj h

/-- The regions near a crossing. -/
theorem mem_W_of_signs {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (h0 : (s : ℝ) ≤ q.1) (h1 : q.1 ≤ s + 1)
    (h2 : (B.g s : ℝ) < -q.2) (h3 : -q.2 < B.g s + 3) (hf : f B s q ≠ 0) (hk : k B s q ≠ 0) : q ∈ B.W := by
  have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
  rw [mem_W_strip hs h0 h1 (by linarith)]
  intro j hj e
  unfold f at hf
  unfold k at hk
  unfold Y at e
  split_ifs at e with a b
  · have a' : (j : ℝ) = B.g s + 1 := by exact_mod_cast a
    exact hf (by linarith)
  · have a' : (j : ℝ) = B.g s + 2 := by exact_mod_cast b
    exact hk (by linarith)
  · rw [e] at h2 h3
    have : B.g s < j := by exact_mod_cast h2
    have : j < B.g s + 3 := by exact_mod_cast h3
    omega

/-- The regions away from a crossing. -/
theorem mem_W_of_far {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (h0 : (s : ℝ) ≤ q.1) (h1 : q.1 ≤ s + 1) {j : ℕ}
    (h2 : (j : ℝ) < -q.2) (h3 : j < B.g s ∧ -q.2 < j + 1 ∨ B.g s + 2 < j ∧ -q.2 < j + 1 ∨ j = B.n) : q ∈ B.W := by
  have hg := B.g_le s hs
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  rw [mem_W_strip hs h0 h1 (by linarith)]
  intro i hi e
  have hY : (i : ℝ) = B.Y s (q.1 - s) i ∨ ((B.g s : ℝ) + 1 ≤ B.Y s (q.1 - s) i ∧ B.Y s (q.1 - s) i ≤ B.g s + 2) := by
    unfold Y; split_ifs with a b
    · have a' : (i : ℝ) = B.g s + 1 := by exact_mod_cast a
      right; constructor <;> linarith
    · have a' : (i : ℝ) = B.g s + 2 := by exact_mod_cast b
      right; constructor <;> linarith
    · left; rfl
  rw [← e] at hY
  rcases h3 with ⟨a, b⟩ | ⟨a, b⟩ | a
  · have a' : (j : ℝ) + 1 ≤ B.g s := by exact_mod_cast a
    rcases hY with h | ⟨h, -⟩
    · rw [← h] at h2 b
      have : j < i := by exact_mod_cast h2
      have : i < j + 1 := by exact_mod_cast b
      omega
    · linarith
  · have a' : (B.g s : ℝ) + 2 + 1 ≤ j := by exact_mod_cast a
    rcases hY with h | ⟨-, h⟩
    · rw [← h] at h2 b
      have : j < i := by exact_mod_cast h2
      have : i < j + 1 := by exact_mod_cast b
      omega
    · linarith
  · rcases hY with h | ⟨-, h⟩
    · rw [← h] at h2
      have : j < i := by exact_mod_cast h2
      have := hi.2
      omega
    · have : (B.g s : ℝ) + 2 ≤ j := by rw [a]; exact_mod_cast hg
      linarith

variable (hσ : ∀ q ∈ B.W, ∀ᶠ q' in 𝓝 q, σ q' = σ q)

include hσ

/-- The function is constant on the parts of a region near a crossing. -/
theorem const_signs {s : ℕ} (hs : s < B.m) (ε δ : ℝ) {q q' : ℝ × ℝ}
    (h : (s : ℝ) ≤ q.1 ∧ q.1 ≤ s + 1 ∧ 0 < ε * f B s q ∧ 0 < δ * k B s q ∧ (B.g s : ℝ) < -q.2 ∧ -q.2 < B.g s + 3)
    (h' : (s : ℝ) ≤ q'.1 ∧ q'.1 ≤ s + 1 ∧ 0 < ε * f B s q' ∧ 0 < δ * k B s q' ∧ (B.g s : ℝ) < -q'.2 ∧ -q'.2 < B.g s + 3) :
    σ q = σ q' := by
  have hC : {q : ℝ × ℝ | (s : ℝ) ≤ q.1 ∧ q.1 ≤ s + 1 ∧ 0 < ε * f B s q ∧ 0 < δ * k B s q ∧ (B.g s : ℝ) < -q.2 ∧ -q.2 < B.g s + 3}
      = cell s (-ε) (-ε) (ε * (s - B.g s - 1)) δ (-δ) (δ * (-(B.g s : ℝ) - 2 - s)) (B.g s) (B.g s + 3) := by
    ext p
    unfold cell f k
    simp only [mem_setOf_eq]
    rw [show ε * (-p.2 - (B.g s + 1) - (p.1 - s)) = -ε * p.1 + -ε * p.2 + ε * (s - B.g s - 1) by ring,
      show δ * (-p.2 - (B.g s + 2) + (p.1 - s)) = δ * p.1 + -δ * p.2 + δ * (-(B.g s : ℝ) - 2 - s) by ring]
  refine eq_of_convex hσ (hC ▸ convex_cell _ _ _ _ _ _ _ _ _) ?_ h h'
  rintro p ⟨a1, a2, a3, a4, a5, a6⟩
  exact mem_W_of_signs hs a1 a2 a5 a6 (fun e => by rw [e, mul_zero] at a3; exact lt_irrefl _ a3)
    (fun e => by rw [e, mul_zero] at a4; exact lt_irrefl _ a4)

/-- The function is constant on the parts of a region away from a crossing. -/
theorem const_far {s : ℕ} (hs : s < B.m) {j : ℕ} (hj : j < B.g s ∨ B.g s + 2 < j ∨ j = B.n) {q q' : ℝ × ℝ}
    (h : (s : ℝ) ≤ q.1 ∧ q.1 ≤ s + 1 ∧ (j : ℝ) < -q.2 ∧ (j = B.n ∨ -q.2 < j + 1))
    (h' : (s : ℝ) ≤ q'.1 ∧ q'.1 ≤ s + 1 ∧ (j : ℝ) < -q'.2 ∧ (j = B.n ∨ -q'.2 < j + 1)) : σ q = σ q' := by
  let hi : ℝ := if j = B.n then max (-q.2) (-q'.2) + 1 else j + 1
  have hhi : ∀ p : ℝ × ℝ, (p = q ∨ p = q') → (j = B.n ∨ -p.2 < j + 1) → -p.2 < hi := by
    intro p hp h
    simp only [hi]
    split_ifs with e
    · have a1 := le_max_left (-q.2) (-q'.2)
      have a2 := le_max_right (-q.2) (-q'.2)
      rcases hp with rfl | rfl <;> linarith
    · exact h.resolve_left e
  refine eq_of_convex hσ (convex_cell s 0 0 1 0 0 1 j hi) ?_
    ⟨h.1, h.2.1, by norm_num, by norm_num, h.2.2.1, hhi q (Or.inl rfl) h.2.2.2⟩
    ⟨h'.1, h'.2.1, by norm_num, by norm_num, h'.2.2.1, hhi q' (Or.inr rfl) h'.2.2.2⟩
  rintro p ⟨a1, a2, -, -, a5, a6⟩
  refine mem_W_of_far hs a1 a2 a5 ?_
  by_cases e : j = B.n
  · exact Or.inr (Or.inr e)
  · simp only [hi, if_neg e] at a6
    rcases hj with hj | hj | hj
    exacts [Or.inl ⟨hj, a6⟩, Or.inr (Or.inl ⟨hj, a6⟩), absurd hj e]

/-- **Every region over a crossing has a standard point.** -/
theorem exists_P_strip {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (h0 : (s : ℝ) ≤ q.1) (h1 : q.1 ≤ s + 1) (hy : q.2 < 0) (hq : q ∈ B.W) :
    ∃ s' ≤ B.m, ∃ j ≤ B.n, σ q = σ (P s' j) := by
  have hg := B.g_le s hs
  have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
  have hW := (mem_W_strip hs h0 h1 hy).1 hq
  by_cases hn : (B.n : ℝ) < -q.2
  · refine ⟨s, hs.le, B.n, le_rfl, const_far hσ hs (Or.inr (Or.inr rfl)) ⟨h0, h1, hn, Or.inl rfl⟩ ⟨le_rfl, ?_, ?_, Or.inl rfl⟩⟩ <;>
      unfold P <;> simp only <;> linarith
  rw [not_lt] at hn
  obtain ⟨j, hj1, hj2⟩ : ∃ j : ℕ, (j : ℝ) < -q.2 ∧ -q.2 ≤ j + 1 := by
    have hc : 0 < ⌈-q.2⌉₊ := Nat.ceil_pos.2 (by linarith)
    refine ⟨⌈-q.2⌉₊ - 1, Nat.lt_ceil.1 (by omega), ?_⟩
    have := Nat.le_ceil (-q.2)
    push_cast [Nat.one_le_iff_ne_zero.2 hc.ne']
    linarith
  have hjn : j < B.n := by exact_mod_cast hj1.trans_le hn
  by_cases hfar : j < B.g s ∨ B.g s + 2 < j
  · have hlt : -q.2 < j + 1 := by
      refine lt_of_le_of_ne hj2 fun e => hW (j + 1) ⟨by omega, by omega⟩ ?_
      rw [e]; unfold Y; rw [if_neg (by omega), if_neg (by omega)]; push_cast; ring
    refine ⟨s, hs.le, j, hjn.le, const_far hσ hs (hfar.imp id Or.inl) ⟨h0, h1, hj1, Or.inr hlt⟩ ⟨le_rfl, ?_, ?_, Or.inr ?_⟩⟩ <;>
      unfold P <;> simp only <;> linarith
  · push_neg at hfar
    have a1 : (B.g s : ℝ) ≤ j := by exact_mod_cast hfar.1
    have a2 : (j : ℝ) ≤ B.g s + 2 := by exact_mod_cast hfar.2
    have hlt : -q.2 < B.g s + 3 := by
      refine lt_of_le_of_ne (by linarith) fun e => ?_
      have : (B.g s : ℝ) + 2 ≤ j := by linarith
      have : B.g s + 2 ≤ j := by exact_mod_cast this
      refine hW (B.g s + 3) ⟨by omega, by omega⟩ ?_
      rw [e]; unfold Y; rw [if_neg (by omega), if_neg (by omega)]; push_cast; ring
    have hf : f B s q ≠ 0 := fun e => hW (B.g s + 1) ⟨by omega, by omega⟩ (by
      unfold Y; rw [if_pos rfl]; unfold f at e; push_cast; linarith)
    have hk : k B s q ≠ 0 := fun e => hW (B.g s + 2) ⟨by omega, by omega⟩ (by
      unfold Y; rw [if_neg (by omega), if_pos rfl]; unfold k at e; push_cast; linarith)
    rcases lt_or_gt_of_ne hf with hf | hf <;> rcases lt_or_gt_of_ne hk with hk | hk
    · refine ⟨s, hs.le, B.g s, by omega, const_signs hσ hs (-1) (-1) ⟨h0, h1, by linarith, by linarith, by linarith, hlt⟩ ⟨le_rfl, ?_, ?_, ?_, ?_, ?_⟩⟩ <;>
        unfold P <;> simp only [f, k] <;> linarith
    · refine ⟨s + 1, hs, B.g s + 1, by omega, const_signs hσ hs (-1) 1 ⟨h0, h1, by linarith, by linarith, by linarith, hlt⟩ ⟨?_, ?_, ?_, ?_, ?_, ?_⟩⟩ <;>
        unfold P <;> simp only [f, k] <;> push_cast <;> linarith
    · refine ⟨s, hs.le, B.g s + 1, by omega, const_signs hσ hs 1 (-1) ⟨h0, h1, by linarith, by linarith, by linarith, hlt⟩ ⟨le_rfl, ?_, ?_, ?_, ?_, ?_⟩⟩ <;>
        unfold P <;> simp only [f, k] <;> push_cast <;> linarith
    · refine ⟨s, hs.le, B.g s + 2, by omega, const_signs hσ hs 1 1 ⟨h0, h1, by linarith, by linarith, by linarith, hlt⟩ ⟨le_rfl, ?_, ?_, ?_, ?_, ?_⟩⟩ <;>
        unfold P <;> simp only [f, k] <;> push_cast <;> linarith

/-- A region that does not end at a crossing keeps its value. -/
theorem P_step {s : ℕ} (hs : s < B.m) {j : ℕ} (hj : j ≤ B.n) (hne : j ≠ B.g s + 1) : σ (P (s + 1) j) = σ (P s j) := by
  have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
  by_cases h : j < B.g s ∨ B.g s + 2 < j ∨ j = B.n
  · refine const_far hσ hs h ⟨?_, ?_, ?_, Or.inr ?_⟩ ⟨le_rfl, ?_, ?_, Or.inr ?_⟩ <;>
      unfold P <;> simp only <;> push_cast <;> linarith
  · push_neg at h
    have : j = B.g s ∨ j = B.g s + 2 := by omega
    rcases this with rfl | rfl
    · refine const_signs hσ hs (-1) (-1) ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ ⟨le_rfl, ?_, ?_, ?_, ?_, ?_⟩ <;>
        unfold P <;> simp only [f, k] <;> push_cast <;> linarith
    · refine const_signs hσ hs 1 1 ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ ⟨le_rfl, ?_, ?_, ?_, ?_, ?_⟩ <;>
        unfold P <;> simp only [f, k] <;> push_cast <;> linarith

omit hσ in
/-- The open rectangles around the axis by inequalities. -/
theorem ρ_lt_iff {q : ℝ × ℝ} {c : ℝ} : B.ρ q < c ↔ q.1 - B.m < c ∧ -q.1 < c ∧ q.2 < c ∧ -q.2 < c := by
  unfold ρ QOU.MathlibExt.PL.GeomBraid.closureLevel
  rw [max_lt_iff, max_lt_iff, abs_lt]
  constructor
  · rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨a, b, d, by linarith⟩
  · rintro ⟨a, b, c, d⟩; exact ⟨⟨a, b⟩, by linarith, c⟩

omit hσ in
/-- The outside of a rectangle around the axis by inequalities. -/
theorem lt_ρ_iff {q : ℝ × ℝ} {c : ℝ} : c < B.ρ q ↔ c < q.1 - B.m ∨ c < -q.1 ∨ c < q.2 ∨ c < -q.2 := by
  unfold ρ QOU.MathlibExt.PL.GeomBraid.closureLevel
  rw [lt_max_iff, lt_max_iff, lt_abs, or_assoc]

omit hσ in
/-- The rectangles around the axis are convex. -/
theorem convex_ρ_lt (c : ℝ) : Convex ℝ {q : ℝ × ℝ | B.ρ q < c} := by
  have : {q : ℝ × ℝ | B.ρ q < c} = {q : ℝ × ℝ | 0 < (-1) * q.1 + 0 * q.2 + (B.m + c)} ∩ {q : ℝ × ℝ | 0 < 1 * q.1 + 0 * q.2 + c} ∩
      {q : ℝ × ℝ | 0 < 0 * q.1 + (-1) * q.2 + c} ∩ {q : ℝ × ℝ | 0 < 0 * q.1 + 1 * q.2 + c} := by
    ext q
    simp only [mem_setOf_eq, mem_inter_iff, ρ_lt_iff]
    constructor
    · rintro ⟨h1, h2, h3, h4⟩; refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩ <;> linarith
    · rintro ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  rw [this]
  exact (((convex_half _ _ _).inter (convex_half _ _ _)).inter (convex_half _ _ _)).inter (convex_half _ _ _)

/-- **A region outside the strip is connected.** -/
theorem const_outer {lo hi : ℝ} (h0 : 0 ≤ lo) (hgap : ∀ j ∈ Icc 1 B.n, ¬(lo < (j : ℝ) ∧ (j : ℝ) < hi)) {q q' : ℝ × ℝ}
    (hq : q ∉ B.Strip ∧ lo < B.ρ q ∧ B.ρ q < hi) (hq' : q' ∉ B.Strip ∧ lo < B.ρ q' ∧ B.ρ q' < hi) : σ q = σ q' := by
  have hm0 : (0 : ℝ) ≤ B.m := Nat.cast_nonneg _
  obtain ⟨a, ha, ha'⟩ : ∃ a, lo < a ∧ a < hi := ⟨B.ρ q, hq.2⟩
  have hsub : ∀ C : Set (ℝ × ℝ), (∀ p ∈ C, p ∉ B.Strip ∧ lo < B.ρ p) → Convex ℝ C → ∀ p ∈ C, ∀ p' ∈ C, B.ρ p < hi → B.ρ p' < hi →
      σ p = σ p' := by
    intro C hC hc p hp p' hp' h h'
    refine eq_of_convex hσ (hc.inter (convex_ρ_lt hi)) ?_ ⟨hp, h⟩ ⟨hp', h'⟩
    rintro x ⟨hx, hx'⟩ j hj e
    rw [R_outer (hC x hx).1] at e
    exact hgap j hj ⟨e ▸ (hC x hx).2, e ▸ hx'⟩
  let C1 : Set (ℝ × ℝ) := {q | 0 ≤ (-1) * q.1 + 0 * q.2 + 0} ∩ {q | 0 < 0 * q.1 + (-1) * q.2 + -lo}
  let C2 : Set (ℝ × ℝ) := {q | 0 < (-1) * q.1 + 0 * q.2 + -lo}
  let C3 : Set (ℝ × ℝ) := {q | 0 < 0 * q.1 + 1 * q.2 + -lo}
  let C4 : Set (ℝ × ℝ) := {q | 0 < 1 * q.1 + 0 * q.2 + (-B.m - lo)}
  let C5 : Set (ℝ × ℝ) := {q | 0 ≤ 1 * q.1 + 0 * q.2 + -B.m} ∩ {q | 0 < 0 * q.1 + (-1) * q.2 + -lo}
  have s1 := hsub C1 (by
    rintro p ⟨p1, p2⟩; simp only [mem_setOf_eq] at p1 p2
    exact ⟨fun h => by linarith [h.1], lt_ρ_iff.2 (Or.inr (Or.inr (Or.inr (by linarith))))⟩) ((convex_half_le _ _ _).inter (convex_half _ _ _))
  have s2 := hsub C2 (by
    rintro p p1; simp only [C2, mem_setOf_eq] at p1
    exact ⟨fun h => by linarith [h.1], lt_ρ_iff.2 (Or.inr (Or.inl (by linarith)))⟩) (convex_half _ _ _)
  have s3 := hsub C3 (by
    rintro p p1; simp only [C3, mem_setOf_eq] at p1
    exact ⟨fun h => by linarith [h.2.2], lt_ρ_iff.2 (Or.inr (Or.inr (Or.inl (by linarith))))⟩) (convex_half _ _ _)
  have s4 := hsub C4 (by
    rintro p p1; simp only [C4, mem_setOf_eq] at p1
    exact ⟨fun h => by linarith [h.2.1], lt_ρ_iff.2 (Or.inl (by linarith))⟩) (convex_half _ _ _)
  have s5 := hsub C5 (by
    rintro p ⟨p1, p2⟩; simp only [mem_setOf_eq] at p1 p2
    exact ⟨fun h => by linarith [h.2.1], lt_ρ_iff.2 (Or.inr (Or.inr (Or.inr (by linarith))))⟩) ((convex_half_le _ _ _).inter (convex_half _ _ _))
  have r : ∀ x y : ℝ, (x = -a ∨ x = B.m + a) → (y = a ∨ y = -a) → B.ρ (x, y) < hi := by
    rintro x y (rfl | rfl) (rfl | rfl) <;> refine ρ_lt_iff.2 ⟨?_, ?_, ?_, ?_⟩ <;> simp only <;> linarith
  have r1 := r (-a) (-a) (Or.inl rfl) (Or.inr rfl)
  have r2 := r (-a) a (Or.inl rfl) (Or.inl rfl)
  have r3 := r (B.m + a) a (Or.inr rfl) (Or.inl rfl)
  have r4 := r (B.m + a) (-a) (Or.inr rfl) (Or.inr rfl)
  have e12 := s2 (-a, -a) (by simp only [C2, mem_setOf_eq]; linarith) (-a, a) (by simp only [C2, mem_setOf_eq]; linarith) r1 r2
  have e23 := s3 (-a, a) (by simp only [C3, mem_setOf_eq]; linarith) (B.m + a, a) (by simp only [C3, mem_setOf_eq]; linarith) r2 r3
  have e34 := s4 (B.m + a, a) (by simp only [C4, mem_setOf_eq]; linarith) (B.m + a, -a) (by simp only [C4, mem_setOf_eq]; linarith) r3 r4
  have all : ∀ p : ℝ × ℝ, p ∉ B.Strip ∧ lo < B.ρ p ∧ B.ρ p < hi → σ p = σ (-a, -a) := by
    rintro p ⟨p1, p2, p3⟩
    rcases lt_ρ_iff.1 p2 with h | h | h | h
    · rw [e12, e23, e34]
      exact s4 p (by simp only [C4, mem_setOf_eq]; linarith) _ (by simp only [C4, mem_setOf_eq]; linarith) p3 r4
    · exact s2 p (by simp only [C2, mem_setOf_eq]; linarith) _ (by simp only [C2, mem_setOf_eq]; linarith) p3 r1
    · rw [e12]
      exact s3 p (by simp only [C3, mem_setOf_eq]; linarith) _ (by simp only [C3, mem_setOf_eq]; linarith) p3 r2
    · by_cases hx : p.1 ≤ 0
      · exact s1 p ⟨by simp only [mem_setOf_eq]; linarith, by simp only [mem_setOf_eq]; linarith⟩ _
          ⟨by simp only [mem_setOf_eq]; linarith, by simp only [mem_setOf_eq]; linarith⟩ p3 r1
      · have hx' : (B.m : ℝ) ≤ p.1 := not_lt.1 fun h' => p1 ⟨not_le.1 hx, h', by linarith⟩
        rw [e12, e23, e34]
        exact s5 p ⟨by simp only [mem_setOf_eq]; linarith, by simp only [mem_setOf_eq]; linarith⟩ _
          ⟨by simp only [mem_setOf_eq]; linarith, by simp only [mem_setOf_eq]; linarith⟩ p3 r4
  rw [all q hq, all q' hq']

omit hσ in
/-- The distance of `P s j` from the axis. -/
theorem ρ_P {s : ℕ} (hs : s ≤ B.m) (j : ℕ) : B.ρ (P s j) = j + 1 / 2 := by
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  rw [ρ_strip (Nat.cast_nonneg s) (by unfold P; simp only; exact_mod_cast hs) (by unfold P; simp only; linarith)]
  unfold P; ring

omit hσ in
/-- The points `P 0 j` and `P m j` are outside of the open strip. -/
theorem P_not_strip {s : ℕ} (hs : s = 0 ∨ s = B.m) (j : ℕ) : P s j ∉ B.Strip := by
  rintro ⟨h1, h2, -⟩
  unfold P at h1 h2
  rcases hs with rfl | rfl
  · simp at h1
  · exact lt_irrefl _ h2

/-- The region at the axis. -/
theorem const_core {q q' : ℝ × ℝ} (hq : B.ρ q < 1) (hq' : B.ρ q' < 1) : σ q = σ q' := by
  refine eq_of_convex hσ (convex_ρ_lt 1) ?_ hq hq'
  intro p hp
  have hp : B.ρ p < 1 := hp
  rw [mem_W_iff]
  intro z hz
  rcases mem_strip_cases (B := B) p with h | ⟨s, hs, ξ, hξ, y, hy, rfl⟩
  · obtain ⟨-, j, hj, e⟩ := (outer_fibre h z).1 hz
    rw [e] at hp
    have : j < 1 := by exact_mod_cast hp
    have := hj.1; omega
  · obtain ⟨j, hj, e, -⟩ := (strip_fibre hs hξ hy z).1 hz
    have := one_le_Y (B := B) (s := s) hξ hj.1
    have := (ρ_lt_iff.1 hp).2.2.2
    simp only at this
    linarith

/-- The values at the end of the braid are the values at its beginning: the regions are joined outside of the strip. -/
theorem P_close (j : ℕ) : σ (P B.m j) = σ (P 0 j) := by
  have h1 := ρ_P (B := B) le_rfl j
  have h2 := ρ_P (B := B) (Nat.zero_le _) j
  refine const_outer hσ (lo := j) (hi := j + 1) (Nat.cast_nonneg j) ?_ ⟨P_not_strip (Or.inr rfl) j, ?_, ?_⟩ ⟨P_not_strip (Or.inl rfl) j, ?_, ?_⟩
  · rintro i - ⟨a, b⟩
    have : j < i := by exact_mod_cast a
    have : i < j + 1 := by exact_mod_cast b
    omega
  all_goals first | rw [h1] | rw [h2]
  all_goals linarith

/-- **Every region has a standard point.** -/
theorem exists_P {q : ℝ × ℝ} (hq : q ∈ B.W) : ∃ s ≤ B.m, ∃ j ≤ B.n, σ q = σ (P s j) := by
  rcases mem_strip_cases (B := B) q with h | ⟨s, hs, ξ, hξ, y, hy, rfl⟩
  · by_cases h1 : B.ρ q < 1
    · exact ⟨0, Nat.zero_le _, 0, Nat.zero_le _, const_core hσ h1 (by rw [ρ_P (Nat.zero_le _)]; norm_num)⟩
    rw [not_lt] at h1
    have hW : ∀ j ∈ Icc 1 B.n, (j : ℝ) ≠ B.ρ q := fun j hj => by have := hq j hj; rwa [R_outer h] at this
    by_cases hn : (B.n : ℝ) < B.ρ q
    · refine ⟨0, Nat.zero_le _, B.n, le_rfl, const_outer hσ (lo := B.n) (hi := B.ρ q + B.n + 1) (Nat.cast_nonneg _) ?_ ⟨h, hn, ?_⟩
        ⟨P_not_strip (Or.inl rfl) _, ?_, ?_⟩⟩
      · rintro i hi ⟨a, -⟩
        have : B.n < i := by exact_mod_cast a
        have := hi.2; omega
      · have : (0 : ℝ) ≤ B.n := Nat.cast_nonneg _
        linarith
      · rw [ρ_P (Nat.zero_le _)]; linarith
      · rw [ρ_P (Nat.zero_le _)]; linarith
    · rw [not_lt] at hn
      have hf : (⌊B.ρ q⌋₊ : ℝ) ≤ B.ρ q := Nat.floor_le (by linarith)
      have hf1 : 1 ≤ ⌊B.ρ q⌋₊ := Nat.le_floor (by exact_mod_cast h1)
      have hf2 : ⌊B.ρ q⌋₊ ≤ B.n := by exact_mod_cast hf.trans hn
      have hlt := lt_of_le_of_ne hf (hW _ ⟨hf1, hf2⟩)
      refine ⟨0, Nat.zero_le _, ⌊B.ρ q⌋₊, hf2, const_outer hσ (lo := ⌊B.ρ q⌋₊) (hi := ⌊B.ρ q⌋₊ + 1) (Nat.cast_nonneg _) ?_
        ⟨h, hlt, Nat.lt_floor_add_one _⟩ ⟨P_not_strip (Or.inl rfl) _, ?_, ?_⟩⟩
      · rintro i - ⟨a, b⟩
        have : ⌊B.ρ q⌋₊ < i := by exact_mod_cast a
        have : i < ⌊B.ρ q⌋₊ + 1 := by exact_mod_cast b
        omega
      · rw [ρ_P (Nat.zero_le _)]; linarith
      · rw [ρ_P (Nat.zero_le _)]; linarith
  · exact exists_P_strip hσ hs (by simp only; linarith [hξ.1]) (by simp only; linarith [hξ.2]) hy hq

end Shape
end BraidKnotOctonion.ClosedBraidPlane
