import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Filling a contractible loop by small cells

Let `n P Q` be numbers attached to pairs of near points of a dense set, such that the sum around
every small cell vanishes. Then the sum along a fine subdivision of a contractible loop vanishes
(`sum_loop_eq_zero`). For numbers with a defect `w` on the cells, the sum along the loop is the sum
of the defects of the cells of the filling (`sum_loop_eq`). The number of cells is the same for all
loops near a given one.

Archimedean step: T1 uniform continuity of the homotopy on the unit square
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M]

/-- Points of a dense set near given points; points of the set are kept. -/
lemma exists_near {T : Set M} (hT : Dense T) {δ : ℝ} (hδ : 0 < δ) :
    ∃ u : M → M, (∀ x, u x ∈ T ∧ dist (u x) x < δ) ∧ ∀ x ∈ T, u x = x := by
  have h1 : ∀ x : M, ∃ y, (y ∈ T ∧ dist y x < δ) ∧ (x ∈ T → y = x) := fun x => by
    by_cases hx : x ∈ T
    · exact ⟨x, ⟨hx, by rwa [dist_self]⟩, fun _ => rfl⟩
    · obtain ⟨y, hy, hyT⟩ := hT.exists_mem_open Metric.isOpen_ball ⟨x, Metric.mem_ball_self hδ⟩
      exact ⟨y, ⟨hy, hyT⟩, fun h => absurd h hx⟩
  choose u hu using h1
  exact ⟨u, fun x => (hu x).1, fun x hx => (hu x).2 hx⟩

/-- **The sum along a loop is the sum of the defects of the cells.** -/
theorem sum_loop_eq {T : Set M} (hT : Dense T) {δ : ℝ} (hδ : 0 < δ) {H : ℝ × ℝ → M}
    (hH : ContinuousOn H (Icc 0 1 ×ˢ Icc 0 1)) (hp : ∀ τ ∈ Icc (0 : ℝ) 1, H (τ, 1) = H (τ, 0))
    {c : M} (hc : ∀ t ∈ Icc (0 : ℝ) 1, H (1, t) = c) :
    ∃ (N : ℕ) (ρ : ℝ), 0 < ρ ∧ ∀ b : ℝ → M, (∀ t ∈ Icc (0 : ℝ) 1, dist (b t) (H (0, t)) ≤ δ / 6) →
      b 1 = b 0 → ∀ (K : ℕ) (t : ℕ → ℝ), t 0 = 0 → t K = 1 →
      (∀ j, t j ∈ Icc (0 : ℝ) 1) → (∀ j < K, dist (t (j + 1)) (t j) < ρ) →
      (∀ j, b (t j) ∈ T) → ∃ P : ℕ → ℕ → M, (∀ i j, P i j ∈ T) ∧
        (∀ j, P 0 j = b (t j)) ∧
        (∀ i < N, ∀ j < K, dist (P i j) (P i (j + 1)) < δ ∧ dist (P i (j + 1)) (P (i + 1) (j + 1))
          < δ ∧ dist (P i j) (P (i + 1) j) < δ ∧ dist (P (i + 1) j) (P (i + 1) (j + 1)) < δ) ∧
        ∀ n : M → M → ℝ, (∀ P ∈ T, n P P = 0) →
          ∑ j ∈ Finset.range K, n (b (t j)) (b (t (j + 1))) =
            ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range K, (n (P i j) (P i (j + 1)) +
              n (P i (j + 1)) (P (i + 1) (j + 1)) - n (P (i + 1) j) (P (i + 1) (j + 1)) -
                n (P i j) (P (i + 1) j)) := by
  have hδ3 : 0 < δ / 3 := by linarith
  obtain ⟨u, hu, -⟩ := exists_near hT hδ3
  have h1 := (isCompact_Icc.prod isCompact_Icc).uniformContinuousOn_of_continuous hH
  obtain ⟨ρ, hρ, h2⟩ := Metric.uniformContinuousOn_iff.1 h1 (δ / 3) hδ3
  obtain ⟨N', hN'⟩ := exists_nat_one_div_lt hρ
  have hN0 : (0 : ℝ) < ((N' + 1 : ℕ) : ℝ) := by positivity
  refine ⟨N' + 1, ρ, hρ, fun b hbH hbc K t t0 tK ht htρ hbT => ?_⟩
  let τ : ℕ → ℝ := fun i => i / ((N' + 1 : ℕ) : ℝ)
  have hτ : ∀ i ≤ N' + 1, τ i ∈ Icc (0 : ℝ) 1 := fun i hi =>
    ⟨by positivity, (div_le_one hN0).2 (by exact_mod_cast hi)⟩
  have hττ : ∀ i, dist (τ (i + 1)) (τ i) < ρ := fun i => by
    have : τ (i + 1) - τ i = 1 / ((N' : ℝ) + 1) := by
      simp only [τ]; push_cast; ring
    rw [Real.dist_eq, this, abs_of_pos (by positivity)]
    exact hN'
  -- the vertices: the first row lies on the loop
  let f : ℕ → ℝ → M := fun i r => if i = 0 then b r else u (H (τ i, r))
  have hf : ∀ i, ∀ r ∈ Icc (0 : ℝ) 1, dist (f i r) (H (τ i, r)) < δ / 3 := fun i r hr => by
    by_cases hi : i = 0
    · have h0 : τ i = 0 := by simp [τ, hi]
      simp only [f, if_pos hi, h0]
      linarith [hbH r hr]
    · simp only [f, if_neg hi]; exact (hu _).2
  let P : ℕ → ℕ → M := fun i j => f i (t j)
  have hP0 : ∀ j, P 0 j = b (t j) := fun j => if_pos rfl
  have hPT : ∀ i j, P i j ∈ T := fun i j => by
    by_cases hi : i = 0
    · subst hi; rw [hP0]; exact hbT j
    · simp only [P, f, if_neg hi]; exact (hu _).1
  have near : ∀ i i', ∀ r ∈ Icc (0 : ℝ) 1, ∀ r' ∈ Icc (0 : ℝ) 1, τ i ∈ Icc (0 : ℝ) 1 →
      τ i' ∈ Icc (0 : ℝ) 1 → dist (τ i, r) (τ i', r') < ρ → dist (f i r) (f i' r') < δ :=
    fun i i' r hr r' hr' hi hi' hd => by
      have a1 := hf i r hr
      have a2 := hf i' r' hr'
      have a3 := h2 _ ⟨hi, hr⟩ _ ⟨hi', hr'⟩ hd
      have a4 := dist_triangle4 (f i r) (H (τ i, r)) (H (τ i', r')) (f i' r')
      rw [dist_comm (H (τ i', r'))] at a4
      linarith
  have hor : ∀ i ≤ N' + 1, ∀ j < K, dist (P i j) (P i (j + 1)) < δ := fun i hi j hj =>
    near i i _ (ht j) _ (ht _) (hτ i hi) (hτ i hi) (by
      rw [Prod.dist_eq, dist_self, dist_comm]
      exact max_lt hρ (htρ j hj))
  have ver : ∀ i < N' + 1, ∀ j, dist (P i j) (P (i + 1) j) < δ := fun i hi j =>
    near i (i + 1) _ (ht j) _ (ht j) (hτ i hi.le) (hτ (i + 1) hi) (by
      rw [Prod.dist_eq, dist_self, dist_comm]
      exact max_lt (hττ i) hρ)
  refine ⟨P, hPT, hP0, fun i hi j hj => ⟨hor i hi.le j hj, ver i hi (j + 1),
    ver i hi j, hor (i + 1) hi j hj⟩, fun n hn => ?_⟩
  let S : ℕ → ℝ := fun i => ∑ j ∈ Finset.range K, n (P i j) (P i (j + 1))
  have hS : ∀ i ∈ Finset.range (N' + 1), ∑ j ∈ Finset.range K, (n (P i j) (P i (j + 1)) +
      n (P i (j + 1)) (P (i + 1) (j + 1)) - n (P (i + 1) j) (P (i + 1) (j + 1)) -
        n (P i j) (P (i + 1) j)) = S i - S (i + 1) := fun i hi => by
    have b1 : ∑ j ∈ Finset.range K, (n (P i (j + 1)) (P (i + 1) (j + 1)) -
        n (P i j) (P (i + 1) j)) = 0 := by
      rw [Finset.sum_range_sub fun j => n (P i j) (P (i + 1) j)]
      have b2 : ∀ i ≤ N' + 1, P i K = P i 0 := fun i hi => by
        simp only [P, tK, t0, f, hp _ (hτ i hi), hbc]
      have hi' := Finset.mem_range.1 hi
      rw [b2 i hi'.le, b2 (i + 1) hi', sub_self]
    have b3 : ∀ j, n (P i j) (P i (j + 1)) + n (P i (j + 1)) (P (i + 1) (j + 1)) -
        n (P (i + 1) j) (P (i + 1) (j + 1)) - n (P i j) (P (i + 1) j) =
        n (P i j) (P i (j + 1)) - n (P (i + 1) j) (P (i + 1) (j + 1)) +
          (n (P i (j + 1)) (P (i + 1) (j + 1)) - n (P i j) (P (i + 1) j)) := fun j => by ring
    simp only [b3]
    rw [Finset.sum_add_distrib, b1, add_zero, Finset.sum_sub_distrib]
  rw [Finset.sum_congr rfl hS, Finset.sum_range_sub']
  have hlast : S (N' + 1) = 0 := by
    refine Finset.sum_eq_zero fun j _ => ?_
    have c1 : τ (N' + 1) = 1 := div_self hN0.ne'
    have c2 : ∀ j, P (N' + 1) j = u c := fun j => by
      simp only [P, f, if_neg (Nat.succ_ne_zero N'), c1, hc _ (ht j)]
    rw [c2, c2]
    exact hn _ (hu c).1
  rw [hlast, sub_zero]
  exact Finset.sum_congr rfl fun j _ => by rw [hP0, hP0]

/-- **The sum along a contractible loop vanishes.** -/
theorem sum_loop_eq_zero {T : Set M} (hT : Dense T) {δ : ℝ} (hδ : 0 < δ) {n : M → M → ℝ}
    (hn : ∀ P ∈ T, n P P = 0) (hcell : ∀ P ∈ T, ∀ Q ∈ T, ∀ R ∈ T, ∀ S ∈ T, dist P Q < δ →
      dist Q R < δ → dist P S < δ → dist S R < δ → n P Q + n Q R = n S R + n P S)
    {H : ℝ × ℝ → M} (hH : ContinuousOn H (Icc 0 1 ×ˢ Icc 0 1))
    (hp : ∀ τ ∈ Icc (0 : ℝ) 1, H (τ, 1) = H (τ, 0)) {c : M}
    (hc : ∀ t ∈ Icc (0 : ℝ) 1, H (1, t) = c) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ (K : ℕ) (t : ℕ → ℝ), t 0 = 0 → t K = 1 →
      (∀ j, t j ∈ Icc (0 : ℝ) 1) → (∀ j < K, dist (t (j + 1)) (t j) < ρ) →
      (∀ j, H (0, t j) ∈ T) →
      ∑ j ∈ Finset.range K, n (H (0, t j)) (H (0, t (j + 1))) = 0 := by
  obtain ⟨N, ρ, hρ, h⟩ := sum_loop_eq hT hδ hH hp hc
  refine ⟨ρ, hρ, fun K t t0 tK ht htρ hb => ?_⟩
  obtain ⟨P, hP, -, hd, hs⟩ := h (fun t => H (0, t))
    (fun t _ => by rw [dist_self]; linarith) (hp 0 ⟨le_rfl, zero_le_one⟩) K t t0 tK ht htρ hb
  refine (hs n hn).trans ?_
  refine Finset.sum_eq_zero fun i hi => Finset.sum_eq_zero fun j hj => ?_
  obtain ⟨d1, d2, d3, d4⟩ := hd i (Finset.mem_range.1 hi) j (Finset.mem_range.1 hj)
  have := hcell _ (hP i j) _ (hP i (j + 1)) _ (hP (i + 1) (j + 1)) _ (hP (i + 1) j) d1 d2 d3 d4
  linarith

/-- A fine subdivision of `[0, 1]` that avoids a finite set. -/
lemma exists_subdivision {Z : Set ℝ} (hZ : Z.Finite) (h0 : (0 : ℝ) ∉ Z) (h1 : (1 : ℝ) ∉ Z) {ρ : ℝ}
    (hρ : 0 < ρ) : ∃ (K : ℕ) (t : ℕ → ℝ), t 0 = 0 ∧ t K = 1 ∧ (∀ j, t j ∈ Icc (0 : ℝ) 1) ∧
      (∀ j < K, t j < t (j + 1) ∧ dist (t (j + 1)) (t j) < ρ) ∧ ∀ j, t j ∉ Z := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show 0 < ρ / 2 by linarith)
  let r : ℝ := 1 / ((N : ℝ) + 1)
  have hr : 0 < r := by positivity
  have hrN : r * ((N : ℝ) + 1) = 1 := by simp only [r]; field_simp
  have key : ∀ j : ℕ, ∃ s : ℝ, s ∉ Z ∧ (j = 0 → s = 0) ∧ (N + 1 ≤ j → s = 1) ∧
      (0 < j → j < N + 1 → |s - j * r| < r / 4) := fun j => by
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · exact ⟨0, h0, fun _ => rfl, fun h => by omega, fun h => by omega⟩
    by_cases hj' : N + 1 ≤ j
    · exact ⟨1, h1, fun h => by omega, fun _ => rfl, fun _ h => by omega⟩
    · have hd : Dense Zᶜ := hZ.countable.dense_compl ℝ
      obtain ⟨s, hs, hsZ⟩ := hd.exists_mem_open Metric.isOpen_ball
        ⟨j * r, Metric.mem_ball_self (show 0 < r / 4 by linarith)⟩
      exact ⟨s, hs, fun h => by omega, fun h => absurd h hj', fun _ _ => hsZ⟩
  choose t ht0 ht1 ht2 ht3 using key
  have hb : ∀ j ≤ N + 1, |t j - j * r| < r / 4 := fun j hj => by
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [ht1 0 rfl]; simpa using hr
    rcases hj.lt_or_eq with h | rfl
    · exact ht3 j hj0 h
    · have : ((N + 1 : ℕ) : ℝ) * r = 1 := by push_cast; linarith
      rw [ht2 _ le_rfl, this, sub_self, abs_zero]; linarith
  refine ⟨N + 1, t, ht1 0 rfl, ht2 _ le_rfl, fun j => ?_, fun j hj => ?_, ht0⟩
  · rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [ht1 0 rfl]; exact ⟨le_rfl, zero_le_one⟩
    rcases Nat.lt_or_ge j (N + 1) with h | h
    · have a1 := abs_lt.1 (hb j h.le)
      have a2 : (1 : ℝ) ≤ j := by exact_mod_cast hj0
      have a3 : (j : ℝ) + 1 ≤ N + 1 := by exact_mod_cast h
      constructor <;> nlinarith
    · rw [ht2 j h]; exact ⟨zero_le_one, le_rfl⟩
  · have a1 := abs_lt.1 (hb j hj.le)
    have a2 := abs_lt.1 (hb (j + 1) hj)
    push_cast at a2
    have a3 : ((j : ℝ) + 1) * r = j * r + r := by ring
    rw [a3] at a2
    have a4 : r < ρ / 2 := hN
    refine ⟨by linarith, ?_⟩
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith

end MathlibExt.KhesinClosed
