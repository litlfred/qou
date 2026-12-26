import QOU.Core.Cech.EdgeSubdivComplex
import QOU.Core.Cech.SimplexPieces
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.Cech.EdgeSubdivMaps — subdividing an edge in barycentric coordinates

For the stellar subdivision `sub F a b` of an edge, over an ordered commutative `ℚ`-algebra `K`:

* `fwd` sends new barycentric coordinates to old ones (half of the new vertex goes to each end),
  and `bwd` is its piecewise-linear inverse, `q_m = 2 min(p_a, p_b)`.
* `fwd_mem`, `bwd_mem`, `fwd_bwd`, `bwd_fwd`: they are mutually inverse between `Real4 (sub F a b)`
  and `Real4 F`.
* `bwd_none_pos`, `bwd_a_pos`, `bwd_b_pos`, `bwd_some_pos`: the new stars in old coordinates.
* `sum_hw_mul`: the new vertex is the midpoint, `2 ∑ h_w g_w = g_a + g_b`.

Only the element `half`, the image of `1/2 ∈ ℚ`, is used; no field and no `ℝ`. Continuity over `ℝ`
is in `QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv`. No `sorry`, no axiom, no empirical
input.

Archimedean step: none.
-/

namespace CentralExtension.Cech.PL

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra ℚ K]
variable {V : Type} [Fintype V] [DecidableEq V]
variable {F : Finset (Finset V)} {a b : V}

/-- The image of `1/2 ∈ ℚ`. -/
def half : K := algebraMap ℚ K (1 / 2)

theorem half_add_half : (half + half : K) = 1 := by
  unfold half; rw [← map_add, ← map_one (algebraMap ℚ K)]; norm_num

theorem two_mul_half : (2 * half : K) = 1 := by rw [two_mul, half_add_half]

theorem half_pos' : (0 : K) < half := by
  by_contra h
  have h1 := half_add_half (K := K)
  have h2 := zero_lt_one (α := K)
  linarith [not_lt.1 h]

/-! ### The two maps -/

/-- Weight with which the new vertex feeds `w`. -/
def hw (a b w : V) : K := if w = a ∨ w = b then half else 0

/-- New barycentric coordinates to old ones. -/
def fwd (a b : V) (q : Option V → K) : V → K :=
  fun w => q (some w) + hw a b w * q none

/-- Old barycentric coordinates to new ones. -/
def bwd (a b : V) (p : V → K) : Option V → K
  | none => 2 * min (p a) (p b)
  | some w => p w - 2 * hw a b w * min (p a) (p b)

theorem sum_hw (hab : a ≠ b) : ∑ w, (hw a b w : K) = 1 := by
  have : ∀ w, (hw a b w : K) = (if w = a then half else 0) + (if w = b then half else 0) := by
    intro w; unfold hw
    by_cases h1 : w = a
    · subst h1; simp [hab]
    · by_cases h2 : w = b
      · subst h2; simp [h1]
      · simp [h1, h2]
  simp only [this, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  exact half_add_half

theorem hw_nonneg (w : V) : 0 ≤ (hw a b w : K) := by
  unfold hw; split_ifs
  · exact half_pos'.le
  · exact le_rfl

theorem hw_a : (hw a b a : K) = half := by simp [hw]
theorem hw_b : (hw a b b : K) = half := by simp [hw]
theorem hw_other {w : V} (ha : w ≠ a) (hb : w ≠ b) : (hw a b w : K) = 0 := by simp [hw, ha, hb]

theorem sum_option (q : Option V → K) : ∑ x, q x = q none + ∑ w, q (some w) :=
  Fintype.sum_option q

theorem fwd_mem (hab : a ≠ b) {q : Option V → K} (hq : q ∈ Real4 (sub F a b)) :
    fwd a b q ∈ Real4 F := by
  obtain ⟨hq0, hq1, g, hg, hqg⟩ := hq
  obtain ⟨f, hf, hsome, hnone⟩ := sub_over hg
  refine ⟨fun w => add_nonneg (hq0 _) (mul_nonneg (hw_nonneg w) (hq0 _)), ?_, f, hf, fun w hw' => ?_⟩
  · unfold fwd
    rw [Finset.sum_add_distrib, ← Finset.sum_mul, sum_hw hab, one_mul, ← hq1, sum_option]
    ring
  · unfold fwd at hw'
    by_cases h1 : 0 < q (some w)
    · exact hsome w (hqg _ h1)
    · have h2 : 0 < hw a b w * q none := by linarith [hq0 (some w)]
      have hn : 0 < q none := pos_of_mul_pos_right h2 (hw_nonneg w)
      have hw0 : (hw a b w : K) ≠ 0 := fun h => by rw [h, zero_mul] at h2; exact lt_irrefl _ h2
      obtain ⟨ha, hb⟩ := hnone (hqg _ hn)
      unfold hw at hw0
      split_ifs at hw0 with h
      · rcases h with rfl | rfl <;> assumption
      · exact (hw0 rfl).elim

theorem bwd_mem (hab : a ≠ b) {p : V → K} (hp : p ∈ Real4 F) : bwd a b p ∈ Real4 (sub F a b) := by
  obtain ⟨hp0, hp1, f, hf, hpf⟩ := hp
  set m := min (p a) (p b) with hm
  have hm0 : 0 ≤ m := le_min (hp0 a) (hp0 b)
  have hnn : ∀ w, 0 ≤ p w - 2 * hw a b w * m := by
    intro w
    by_cases h1 : w = a
    · subst h1; rw [hw_a, two_mul_half, one_mul]; linarith [min_le_left (p w) (p b)]
    · by_cases h2 : w = b
      · subst h2; rw [hw_b, two_mul_half, one_mul]; linarith [min_le_right (p a) (p w)]
      · rw [hw_other h1 h2, mul_zero, zero_mul, sub_zero]; exact hp0 w
  refine ⟨fun x => ?_, ?_, ?_⟩
  · cases x with
    | none => simp only [bwd]; linarith
    | some w => exact hnn w
  · rw [sum_option]
    simp only [bwd]
    rw [Finset.sum_sub_distrib, hp1, ← Finset.sum_mul, ← Finset.mul_sum, sum_hw hab]
    ring
  · by_cases hboth : a ∈ f ∧ b ∈ f
    · rcases le_total (p a) (p b) with hle | hle
      · refine ⟨insert none ((f.erase a).image some), mem_sub.2 (Or.inr ⟨f, hf, hboth.1, hboth.2,
          Or.inr rfl⟩), fun x hx => ?_⟩
        cases x with
        | none => simp
        | some w =>
          simp only [bwd] at hx
          simp only [Finset.mem_insert, Finset.mem_image, Finset.mem_erase, reduceCtorEq, false_or,
            Option.some.injEq]
          refine ⟨w, ⟨fun e => ?_, ?_⟩, rfl⟩
          · subst e; rw [hw_a, min_eq_left hle, two_mul_half, one_mul, sub_self] at hx
            exact lt_irrefl _ hx
          · exact hpf w (by linarith [mul_nonneg (mul_nonneg (zero_le_two : (0 : K) ≤ 2)
              (hw_nonneg (a := a) (b := b) w)) hm0])
      · refine ⟨insert none ((f.erase b).image some), mem_sub.2 (Or.inr ⟨f, hf, hboth.1, hboth.2,
          Or.inl rfl⟩), fun x hx => ?_⟩
        cases x with
        | none => simp
        | some w =>
          simp only [bwd] at hx
          simp only [Finset.mem_insert, Finset.mem_image, Finset.mem_erase, reduceCtorEq, false_or,
            Option.some.injEq]
          refine ⟨w, ⟨fun e => ?_, ?_⟩, rfl⟩
          · subst e; rw [hw_b, min_eq_right hle, two_mul_half, one_mul, sub_self] at hx
            exact lt_irrefl _ hx
          · exact hpf w (by linarith [mul_nonneg (mul_nonneg (zero_le_two : (0 : K) ≤ 2)
              (hw_nonneg (a := a) (b := b) w)) hm0])
    · have hm' : m = 0 := by
        by_cases ha : a ∈ f
        · have hb : b ∉ f := fun hb => hboth ⟨ha, hb⟩
          have : p b = 0 := le_antisymm (not_lt.1 fun h => hb (hpf b h)) (hp0 b)
          rw [hm, this]; exact min_eq_right (hp0 a)
        · have : p a = 0 := le_antisymm (not_lt.1 fun h => ha (hpf a h)) (hp0 a)
          rw [hm, this]; exact min_eq_left (hp0 b)
      refine ⟨f.image some, mem_sub.2 (Or.inl ⟨f, hf, hboth, rfl⟩), fun x hx => ?_⟩
      cases x with
      | none => simp only [bwd] at hx; rw [← hm, hm'] at hx; simp at hx
      | some w =>
        simp only [bwd] at hx; rw [← hm, hm'] at hx
        simp only [mul_zero, sub_zero] at hx
        exact Finset.mem_image_of_mem _ (hpf w hx)

theorem fwd_bwd (_hab : a ≠ b) (p : V → K) : fwd a b (bwd a b p) = p := by
  funext w
  simp only [fwd, bwd]
  ring

theorem min_eq_zero_of_mem {q : Option V → K} (hq : q ∈ Real4 (sub F a b)) :
    min (q (some a)) (q (some b)) = 0 := by
  obtain ⟨hq0, -, g, hg, hqg⟩ := hq
  by_cases ha : 0 < q (some a)
  · have hb : q (some b) = 0 := le_antisymm
      (not_lt.1 fun hb => sub_not_both hg ⟨hqg _ ha, hqg _ hb⟩) (hq0 _)
    rw [hb]; exact min_eq_right (hq0 _)
  · have : q (some a) = 0 := le_antisymm (not_lt.1 ha) (hq0 _)
    rw [this]; exact min_eq_left (hq0 _)

theorem bwd_fwd (_hab : a ≠ b) {q : Option V → K} (hq : q ∈ Real4 (sub F a b)) :
    bwd a b (fwd a b q) = q := by
  have hmin : min (fwd a b q a) (fwd a b q b) = half * q none := by
    simp only [fwd, hw_a, hw_b]
    rw [add_comm (q (some a)), add_comm (q (some b)), min_add_add_left, min_eq_zero_of_mem hq,
      add_zero]
  funext x
  cases x with
  | none => simp only [bwd]; rw [hmin, ← mul_assoc, two_mul_half, one_mul]
  | some w =>
    simp only [bwd]; rw [hmin]; simp only [fwd]
    linear_combination (-(hw a b w * q none)) * two_mul_half (K := K)

/-! ### The new stars in old coordinates -/

theorem bwd_none_pos {p : V → K} : 0 < bwd a b p none ↔ 0 < p a ∧ 0 < p b := by
  simp only [bwd]
  constructor
  · intro h; have := lt_min_iff.1 (by linarith : 0 < min (p a) (p b)); exact this
  · intro h; have := lt_min_iff.2 h; linarith

theorem bwd_a_pos (_hab : a ≠ b) {p : V → K} : 0 < bwd a b p (some a) ↔ p b < p a := by
  simp only [bwd, hw_a]
  rw [two_mul_half, one_mul, sub_pos, min_lt_iff]
  simp

theorem bwd_b_pos (_hab : a ≠ b) {p : V → K} : 0 < bwd a b p (some b) ↔ p a < p b := by
  simp only [bwd, hw_b]
  rw [two_mul_half, one_mul, sub_pos, min_lt_iff]
  simp

theorem bwd_some_pos {w : V} (ha : w ≠ a) (hb : w ≠ b) {p : V → K} :
    0 < bwd a b p (some w) ↔ 0 < p w := by
  simp [bwd, hw_other ha hb]

/-- **The new vertex is the midpoint.** -/
theorem sum_hw_mul (hab : a ≠ b) (g : V → K) : 2 * ∑ w, hw a b w * g w = g a + g b := by
  have : ∀ w, hw a b w * g w = (if w = a then half * g w else 0) +
      (if w = b then half * g w else 0) := by
    intro w; unfold hw
    by_cases h1 : w = a
    · subst h1; simp [hab]
    · by_cases h2 : w = b
      · subst h2; simp [h1]
      · simp [h1, h2]
  simp only [this, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  linear_combination (g a + g b) * two_mul_half (K := K)

end CentralExtension.Cech.PL
