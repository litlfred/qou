/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles

/-!
# Cutting a round circle into arcs at marked points

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (circle segments).

A round circle `{c + ρ e^{2π i u}}` is cut at the turns `T 0 < T 1 < … < T n = T 0 + 1`. Segment
`k < n` is the arc from turn `T k` to turn `T (k + 1)`, run at constant speed over `[0, 1]`. The
segments cover the circle, each is an arc when `n ≥ 2`, two of them meet only at ends, and a point
whose turn is congruent to a mark meets every segment only at an end.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

/-- The point at turn `u` of the circle of radius `ρ` about `c`. -/
noncomputable def turn (c : ℂ) (ρ : ℝ) (u : ℝ) : ℂ := circ c ρ (2 * Real.pi * u)

theorem continuous_turn (c : ℂ) (ρ : ℝ) : Continuous (turn c ρ) :=
  (continuous_circ c ρ).comp (continuous_const.mul continuous_id)

theorem turn_eq_iff {c : ℂ} {ρ : ℝ} (hρ : ρ ≠ 0) {u v : ℝ} :
    turn c ρ u = turn c ρ v ↔ ∃ m : ℤ, u = v + m := by
  unfold turn circ
  constructor
  · intro h
    have h' : exp (((2 * Real.pi * u : ℝ) : ℂ) * I) = exp (((2 * Real.pi * v : ℝ) : ℂ) * I) :=
      mul_left_cancel₀ (by exact_mod_cast hρ) (add_left_cancel h)
    rw [Complex.exp_eq_exp_iff_exists_int] at h'
    obtain ⟨m, hm⟩ := h'
    refine ⟨m, ?_⟩
    have him := congrArg Complex.im hm
    simp at him
    have h2 : 2 * Real.pi * (u - (v + m)) = 0 := by linear_combination him
    rcases mul_eq_zero.1 h2 with h3 | h3
    · exact absurd h3 (by positivity)
    · linarith
  · rintro ⟨m, rfl⟩
    congr 2
    rw [Complex.exp_eq_exp_iff_exists_int]
    exact ⟨m, by push_cast; ring⟩

theorem turn_add_int (c : ℂ) (ρ : ℝ) (u : ℝ) (m : ℤ) : turn c ρ (u + m) = turn c ρ u := by
  by_cases hρ : ρ = 0
  · simp [turn, circ, hρ]
  · exact (turn_eq_iff hρ).2 ⟨m, rfl⟩

theorem turn_mem_sphere (c : ℂ) {ρ : ℝ} (hρ : 0 ≤ ρ) (u : ℝ) : turn c ρ u ∈ Metric.sphere c ρ :=
  circ_mem_sphere c hρ _

/-- Every point of the circle is at some turn in `[a, a + 1)`. -/
theorem exists_turn (c : ℂ) (ρ : ℝ) (a : ℝ) {z : ℂ} (hz : z ∈ Metric.sphere c ρ) :
    ∃ u ∈ Ico a (a + 1), turn c ρ u = z := by
  obtain ⟨θ, -, rfl⟩ := sphere_subset_circ_image c ρ hz
  set u₀ := θ / (2 * Real.pi)
  have hu₀ : turn c ρ u₀ = circ c ρ θ := by
    simp only [turn, u₀]; congr 1; field_simp
  refine ⟨u₀ - ⌊u₀ - a⌋, ⟨?_, ?_⟩, ?_⟩
  · linarith [Int.floor_le (u₀ - a)]
  · linarith [Int.lt_floor_add_one (u₀ - a)]
  · rw [← hu₀, sub_eq_add_neg, ← Int.cast_neg, turn_add_int]

variable {T : ℕ → ℝ} {n : ℕ}

theorem le_of_mono (hT : ∀ k < n, T k < T (k + 1)) {k l : ℕ} (hkl : k ≤ l) (hl : l ≤ n) :
    T k ≤ T l := by
  induction l with
  | zero => obtain rfl : k = 0 := by omega
            exact le_rfl
  | succ l ih =>
    rcases Nat.lt_or_ge k (l + 1) with h | h
    · exact (ih (by omega) (by omega)).trans (hT l (by omega)).le
    · obtain rfl : k = l + 1 := by omega
      exact le_rfl

theorem lt_of_mono (hT : ∀ k < n, T k < T (k + 1)) {k l : ℕ} (hkl : k < l) (hl : l ≤ n) :
    T k < T l :=
  (hT k (by omega)).trans_le (le_of_mono hT (by omega) hl)

theorem eq_of_T_eq (hT : ∀ k < n, T k < T (k + 1)) {k l : ℕ} (hk : k ≤ n) (hl : l ≤ n)
    (h : T k = T l) : k = l := by
  rcases lt_trichotomy k l with h' | h' | h'
  · exact absurd h (lt_of_mono hT h' hl).ne
  · exact h'
  · exact absurd h.symm (lt_of_mono hT h' hk).ne

/-- The turn of segment `k` at time `s`. -/
def ang (T : ℕ → ℝ) (k : ℕ) (s : ℝ) : ℝ := T k + s * (T (k + 1) - T k)

theorem ang_zero (k : ℕ) : ang T k 0 = T k := by simp [ang]

theorem ang_one (k : ℕ) : ang T k 1 = T (k + 1) := by simp [ang]

theorem continuous_ang (k : ℕ) : Continuous (ang T k) := by unfold ang; fun_prop

section
variable (hT : ∀ k < n, T k < T (k + 1))
include hT

theorem ang_mem {k : ℕ} (hk : k < n) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    T k ≤ ang T k s ∧ ang T k s ≤ T (k + 1) := by
  have := hT k hk
  unfold ang
  constructor <;> nlinarith [hs.1, hs.2]

theorem ang_inj {k : ℕ} (hk : k < n) {s s' : ℝ} (h : ang T k s = ang T k s') : s = s' := by
  have := hT k hk
  unfold ang at h
  have h2 : (s - s') * (T (k + 1) - T k) = 0 := by linear_combination h
  rcases mul_eq_zero.1 h2 with h3 | h3
  · linarith
  · linarith

theorem ang_eq_left {k : ℕ} (hk : k < n) {s : ℝ} (h : ang T k s = T k) : s = 0 :=
  ang_inj hT hk (h.trans (ang_zero k).symm)

theorem ang_eq_right {k : ℕ} (hk : k < n) {s : ℝ} (h : ang T k s = T (k + 1)) : s = 1 :=
  ang_inj hT hk (h.trans (ang_one k).symm)

variable (hn : T n = T 0 + 1)
include hn

theorem ang_range {k : ℕ} (hk : k < n) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    T 0 ≤ ang T k s ∧ ang T k s ≤ T 0 + 1 := by
  have h := ang_mem hT hk hs
  exact ⟨(le_of_mono hT (Nat.zero_le k) hk.le).trans h.1,
    hn ▸ h.2.trans (le_of_mono hT (by omega) le_rfl)⟩

/-- A turn congruent to a mark, inside `[T 0, T n]`, is a mark. -/
theorem eq_T_of_congr {u : ℝ} (hu : T 0 ≤ u ∧ u ≤ T 0 + 1) {a : ℕ} (ha : a ≤ n) {m : ℤ}
    (h : u = T a + m) : ∃ b ≤ n, (b = a ∨ b = 0 ∨ b = n) ∧ u = T b := by
  have h0 : T 0 ≤ T a := le_of_mono hT (Nat.zero_le a) ha
  have h1 : T a ≤ T 0 + 1 := hn ▸ le_of_mono hT ha le_rfl
  have hm1 : (m : ℝ) ≤ 1 := by linarith
  have hm2 : (-1 : ℝ) ≤ m := by linarith
  have hm : -1 ≤ m ∧ m ≤ 1 := ⟨by exact_mod_cast hm2, by exact_mod_cast hm1⟩
  obtain ⟨hl, hr⟩ := hm
  rcases (by omega : m = -1 ∨ m = 0 ∨ m = 1) with rfl | rfl | rfl
  · refine ⟨0, Nat.zero_le _, Or.inr (Or.inl rfl), ?_⟩
    push_cast at h
    have : T a = T n := le_antisymm (le_of_mono hT ha le_rfl) (by linarith)
    linarith
  · exact ⟨a, ha, Or.inl rfl, by simpa using h⟩
  · refine ⟨n, le_rfl, Or.inr (Or.inr rfl), ?_⟩
    push_cast at h
    have : T a = T 0 := le_antisymm (by linarith) h0
    linarith

/-- On a segment, a turn congruent to a mark is at an end. -/
theorem ends_of_congr {k : ℕ} (hk : k < n) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {a : ℕ}
    (ha : a ≤ n) {m : ℤ} (h : ang T k s = T a + m) : s = 0 ∨ s = 1 := by
  obtain ⟨b, hb, -, hu⟩ := eq_T_of_congr hT hn (ang_range hT hn hk hs) ha h
  have hm := ang_mem hT hk hs
  rcases Nat.lt_or_ge b (k + 1) with h1 | h1
  · rcases Nat.lt_or_ge b k with h2 | h2
    · have := lt_of_mono hT h2 hk.le; linarith
    · obtain rfl : b = k := by omega
      exact Or.inl (ang_eq_left hT hk hu)
  · rcases Nat.lt_or_ge (k + 1) b with h2 | h2
    · have := lt_of_mono hT h2 hb; linarith
    · obtain rfl : b = k + 1 := by omega
      exact Or.inr (ang_eq_right hT hk hu)

variable {c : ℂ} {ρ : ℝ} (hρ : 0 < ρ)
include hρ

/-- Two segments meet only at ends. -/
theorem seg_meet {k k' : ℕ} (hk : k < n) (hk' : k' < n) {s s' : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (hs' : s' ∈ Icc (0 : ℝ) 1) (h : turn c ρ (ang T k s) = turn c ρ (ang T k' s')) :
    (k = k' ∧ s = s') ∨ ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1)) := by
  obtain ⟨m, hm⟩ := (turn_eq_iff hρ.ne').1 h
  have r := ang_range hT hn hk hs
  have r' := ang_range hT hn hk' hs'
  have h1 := ang_mem hT hk hs
  have h1' := ang_mem hT hk' hs'
  have hm1 : (m : ℝ) ≤ 1 := by linarith
  have hm2 : (-1 : ℝ) ≤ m := by linarith
  have hml : -1 ≤ m := by exact_mod_cast hm2
  have hmr : m ≤ 1 := by exact_mod_cast hm1
  rcases (by omega : m = -1 ∨ m = 0 ∨ m = 1) with rfl | rfl | rfl
  · -- the first is at the start, the second at the end
    push_cast at hm
    have e1 : ang T k s = T 0 := by linarith
    have e2 : ang T k' s' = T n := by linarith
    refine Or.inr ⟨ends_of_congr hT hn hk hs (Nat.zero_le n) (m := 0) (by simp [e1]),
      ends_of_congr hT hn hk' hs' le_rfl (m := 0) (by simp [e2])⟩
  · simp only [Int.cast_zero, add_zero] at hm
    rcases lt_trichotomy k k' with hlt | rfl | hlt
    · have a1 : T (k + 1) ≤ T k' := le_of_mono hT hlt hk'.le
      have e1 : ang T k s = T (k + 1) := by linarith
      have e2 : ang T k' s' = T k' := by linarith
      exact Or.inr ⟨Or.inr (ang_eq_right hT hk e1), Or.inl (ang_eq_left hT hk' e2)⟩
    · exact Or.inl ⟨rfl, ang_inj hT hk hm⟩
    · have a1 : T (k' + 1) ≤ T k := le_of_mono hT hlt hk.le
      have e1 : ang T k s = T k := by linarith
      have e2 : ang T k' s' = T (k' + 1) := by linarith
      exact Or.inr ⟨Or.inl (ang_eq_left hT hk e1), Or.inr (ang_eq_right hT hk' e2)⟩
  · push_cast at hm
    have e1 : ang T k s = T n := by linarith
    have e2 : ang T k' s' = T 0 := by linarith
    refine Or.inr ⟨ends_of_congr hT hn hk hs le_rfl (m := 0) (by simp [e1]),
      ends_of_congr hT hn hk' hs' (Nat.zero_le n) (m := 0) (by simp [e2])⟩

/-- With at least two marks, each segment is injective. -/
theorem seg_injOn (h2 : 2 ≤ n) {k : ℕ} (hk : k < n) :
    InjOn (fun s => turn c ρ (ang T k s)) (Icc 0 1) := by
  intro s hs s' hs' h
  obtain ⟨m, hm⟩ := (turn_eq_iff hρ.ne').1 h
  have h1 := ang_mem hT hk hs
  have h1' := ang_mem hT hk hs'
  -- the segment spans less than a whole turn
  have hlen : T (k + 1) - T k < 1 := by
    rcases Nat.lt_or_ge 0 k with hk0 | hk0
    · have := lt_of_mono hT hk0 hk.le
      have := le_of_mono hT (by omega : k + 1 ≤ n) le_rfl
      linarith
    · obtain rfl : k = 0 := by omega
      have := lt_of_mono hT (by omega : 1 < n) le_rfl
      linarith
  have hm1 : (m : ℝ) < 1 := by linarith
  have hm2 : (-1 : ℝ) < m := by linarith
  have hm0 : m = 0 := by
    have a : -1 < m := by exact_mod_cast hm2
    have b : m < 1 := by exact_mod_cast hm1
    omega
  subst hm0
  exact ang_inj hT hk (by simpa using hm)

/-- The segments cover the circle. -/
theorem exists_seg (h1 : 1 ≤ n) {z : ℂ} (hz : z ∈ Metric.sphere c ρ) :
    ∃ k < n, ∃ s ∈ Icc (0 : ℝ) 1, turn c ρ (ang T k s) = z := by
  obtain ⟨u, hu, rfl⟩ := exists_turn c ρ (T 0) hz
  set k := Nat.findGreatest (fun k => T k ≤ u) (n - 1)
  have hk : k < n := by have := Nat.findGreatest_le (P := fun k => T k ≤ u) (n - 1); omega
  have hTk : T k ≤ u := Nat.findGreatest_spec (P := fun k => T k ≤ u) (Nat.zero_le _) hu.1
  have hTk1 : u < T (k + 1) := by
    by_contra hc
    push_neg at hc
    rcases Nat.lt_or_ge (k + 1) n with h | h
    · have := Nat.le_findGreatest (P := fun k => T k ≤ u) (m := k + 1) (n := n - 1) (by omega) hc
      omega
    · have e : k + 1 = n := by omega
      rw [e, hn] at hc
      linarith [hu.2]
  have hpos := hT k hk
  refine ⟨k, hk, (u - T k) / (T (k + 1) - T k), ⟨?_, ?_⟩, ?_⟩
  · exact div_nonneg (by linarith) (by linarith)
  · rw [div_le_one (by linarith)]; linarith
  · congr 1
    simp only [ang]
    rw [div_mul_cancel₀ _ (by linarith : T (k + 1) - T k ≠ 0)]
    ring

end

/-- **Marks from a finite set of turns.** Sort the turns, then add the midpoint of each gap. The
even marks are the given turns, the odd marks are the midpoints. -/
theorem exists_marks (M : Finset ℝ) (hM : ∀ u ∈ M, 0 ≤ u ∧ u < 1) (h3 : 3 ≤ M.card) :
    ∃ (T : ℕ → ℝ) (n : ℕ), 6 ≤ n ∧ n % 2 = 0 ∧ (∀ k < n, T k < T (k + 1)) ∧
      T n = T 0 + 1 ∧ ∀ u ∈ M, ∃ a ≤ n, a % 2 = 0 ∧ T a = u := by
  set r := M.card with hr
  have hr0 : 0 < r := by omega
  set f := M.orderEmbOfFin rfl
  let B : ℕ → ℝ := fun k => if h : k < r then f ⟨k, h⟩ else f ⟨0, hr0⟩ + 1
  have hfM : ∀ i, f i ∈ M := fun i => Finset.orderEmbOfFin_mem M rfl i
  have hB : ∀ k < r, B k < B (k + 1) := by
    intro k hk
    simp only [B, dif_pos hk]
    by_cases h : k + 1 < r
    · rw [dif_pos h]
      exact f.strictMono (Fin.mk_lt_mk.2 (Nat.lt_succ_self k))
    · rw [dif_neg h]
      have := (hM _ (hfM ⟨k, hk⟩)).2
      have := (hM _ (hfM ⟨0, hr0⟩)).1
      linarith
  let T : ℕ → ℝ := fun j => if j % 2 = 0 then B (j / 2) else (B (j / 2) + B (j / 2 + 1)) / 2
  refine ⟨T, 2 * r, by omega, by omega, ?_, ?_, ?_⟩
  · intro j hj
    have hk : j / 2 < r := by omega
    have := hB _ hk
    rcases Nat.mod_two_eq_zero_or_one j with h | h
    · have h1 : (j + 1) % 2 = 1 := by omega
      have h2 : (j + 1) / 2 = j / 2 := by omega
      simp only [T, h, h1, h2, if_true, one_ne_zero, if_false]
      linarith
    · have h1 : (j + 1) % 2 = 0 := by omega
      have h2 : (j + 1) / 2 = j / 2 + 1 := by omega
      simp only [T, h, h1, h2, if_true, one_ne_zero, if_false]
      linarith
  · simp [T, B, hr0]
  · intro u hu
    have : u ∈ Set.range f := by rw [Finset.range_orderEmbOfFin]; exact hu
    obtain ⟨i, rfl⟩ := this
    refine ⟨2 * i, by omega, by omega, ?_⟩
    have h1 : 2 * (i : ℕ) / 2 = i := by omega
    have hi : (i : ℕ) < r := i.isLt
    simp [T, B, h1, hi]

/-- An odd mark is congruent to no even mark. -/
theorem odd_not_congr {T : ℕ → ℝ} {n : ℕ} (hT : ∀ k < n, T k < T (k + 1)) (hn : T n = T 0 + 1)
    (hn2 : n % 2 = 0) {a b : ℕ} (ha : a ≤ n) (hb : b ≤ n) (ha2 : a % 2 = 1) (hb2 : b % 2 = 0)
    (m : ℤ) : T a ≠ T b + m := by
  intro h
  have hr : T 0 ≤ T a ∧ T a ≤ T 0 + 1 :=
    ⟨le_of_mono hT (Nat.zero_le a) ha, hn ▸ le_of_mono hT ha le_rfl⟩
  obtain ⟨c, hc, hc', he⟩ := eq_T_of_congr hT hn hr hb h
  have := eq_of_T_eq hT ha hc he
  rcases hc' with rfl | rfl | rfl <;> omega

end Arcs

end MathlibExt.Rado
