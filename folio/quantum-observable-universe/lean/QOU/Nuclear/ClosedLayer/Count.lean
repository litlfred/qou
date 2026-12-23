import Mathlib.Tactic

set_option autoImplicit false

/-!
# Counting the edges in one direction

The edges in one direction are indexed by `idx N`, `n = N + 1`: triples `(a, b, s)` with
`a, b ≤ N + 1` and `s, s' ≤ N`, where `a + b + s + s' = 2N`.
-/

namespace QOU.Nuclear.ClosedLayer

open Finset
/-- number of `s, s' ≤ N` with `s + s' + α + β = 2N` -/
def cN (N α β : ℕ) : ℕ := ((range (N+1)).filter fun s => α + β + s ≤ 2*N ∧ 2*N ≤ α + β + s + N).card
theorem cN_eq (N α β : ℕ) : cN N α β = (min N (2*N-α-β) + 1 - (N-α-β)) * (if α+β ≤ 2*N then 1 else 0) := by
  have : ((range (N+1)).filter fun s => α + β + s ≤ 2*N ∧ 2*N ≤ α + β + s + N) =
      if α+β ≤ 2*N then Finset.Ico (N-α-β) (min N (2*N-α-β) + 1) else ∅ := by
    ext s; split_ifs <;> simp <;> omega
  rw [cN, this]; split_ifs <;> simp
theorem inner (N i : ℕ) (h : i < N) : 2 * ∑ j ∈ range N, cN N (i+1) (j+1) + i*(i+1) + (N-1-i) =
    2*(N-1-i)*(i+3) + (N-1-i)*(N-1-i) + 2*(i+1)*N := by
  obtain ⟨J, rfl⟩ : ∃ J, N = J + (i+1) := ⟨N-(i+1), by omega⟩
  have e : J + (i+1) - 1 - i = J := by omega
  rw [e, sum_range_add]
  have h1 : ∀ m ≤ J, 2 * ∑ j ∈ range m, cN (J+(i+1)) (i+1) (j+1) + m = 2*m*(i+3) + m*m := by
    intro m; induction m with
    | zero => simp
    | succ m ih =>
      intro hm; have := ih (by omega)
      have h2 : cN (J+(i+1)) (i+1) (m+1) = i + m + 3 := by rw [cN_eq, if_pos (by omega)]; omega
      rw [sum_range_succ, h2]; nlinarith
  have h3 : ∀ m ≤ i+1, 2 * ∑ t ∈ range m, cN (J+(i+1)) (i+1) (J+t+1) + m*m = 2*m*(J+(i+1)) + m := by
    intro m; induction m with
    | zero => simp
    | succ m ih =>
      intro hm; have := ih (by omega)
      have h2 : cN (J+(i+1)) (i+1) (J+m+1) + m = J+(i+1) := by rw [cN_eq, if_pos (by omega)]; omega
      rw [sum_range_succ]; nlinarith
  have := h1 J le_rfl; have := h3 (i+1) le_rfl
  nlinarith
theorem bulk (N : ℕ) : 3 * ∑ i ∈ range N, ∑ j ∈ range N, cN N (i+1) (j+1) + N*(N+2) = 2*N*N*(N+2) := by
  have h : ∀ m ≤ N, 6 * ∑ i ∈ range m, ∑ j ∈ range N, cN N (i+1) (j+1) + 2*m*m*m + 6*m*m + 4*m =
      3*N*N*m + 3*N*m*m + 12*N*m := by
    intro m; induction m with
    | zero => simp
    | succ m ih =>
      intro hm; have h1 := ih (by omega)
      have h2 := inner N m (by omega)
      rw [sum_range_succ]
      generalize ∑ j ∈ range N, cN N (m+1) (j+1) = S at *
      generalize ∑ i ∈ range m, ∑ j ∈ range N, cN N (i+1) (j+1) = S' at *
      obtain ⟨K, hK⟩ : ∃ K, N = m + 1 + K := ⟨N-(m+1), by omega⟩
      have e : N - 1 - m = K := by omega
      rw [e] at h2; subst hK
      nlinarith
  have := h N le_rfl
  nlinarith
theorem edge0 (N : ℕ) : ∑ i ∈ range N, (cN N 0 (i+1) + cN N (N+1) (i+1)) = N*(N+1) := by
  have h : ∀ i ∈ range N, cN N 0 (i+1) + cN N (N+1) (i+1) = N+1 := by
    intro i hi; rw [mem_range] at hi
    rw [cN_eq, cN_eq]; split_ifs <;> omega
  rw [sum_congr rfl h]; simp
theorem cN_comm (N a b : ℕ) : cN N a b = cN N b a := by unfold cN; congr 1; ext s; simp; omega
variable {M : Type*} [AddCommMonoid M]
/-- occupancy of an edge with complementary coordinates `a, b` -/
def tV (N a b : ℕ) : ℕ := (if a ≤ N ∧ b ≤ N then 1 else 0) + (if 1 ≤ a ∧ 1 ≤ b then 1 else 0)
def oV (N a b : ℕ) : ℕ := (if 1 ≤ a ∧ b ≤ N then 1 else 0) + (if 1 ≤ b ∧ a ≤ N then 1 else 0)
def idx (N : ℕ) : Finset (ℕ × ℕ × ℕ) := (range (N+2) ×ˢ range (N+2) ×ˢ range (N+1)).filter fun x =>
  x.1 + x.2.1 + x.2.2 ≤ 2*N ∧ 2*N ≤ x.1 + x.2.1 + x.2.2 + N
theorem canon (N : ℕ) (f : ℕ → ℕ → M) : ∑ x ∈ idx N, f (tV N x.1 x.2.1) (oV N x.1 x.2.1) =
    f 1 0 + (2*N) • f 0 1 + (2*(N*(N+1))) • f 1 1 +
      (∑ i ∈ range N, ∑ j ∈ range N, cN N (i+1) (j+1)) • f 2 2 := by
  have h0 : ∑ x ∈ idx N, f (tV N x.1 x.2.1) (oV N x.1 x.2.1) =
      ∑ a ∈ range (N+2), ∑ b ∈ range (N+2), cN N a b • f (tV N a b) (oV N a b) := by
    rw [idx, sum_filter, sum_product]
    refine sum_congr rfl fun a _ => ?_
    rw [sum_product]
    refine sum_congr rfl fun b _ => ?_
    dsimp only
    rw [← sum_filter, sum_const, cN]
  have c1 : cN N 0 0 = 1 := by rw [cN_eq]; split_ifs <;> omega
  have c2 : cN N 0 (N+1) = N := by rw [cN_eq]; split_ifs <;> omega
  have c3 : cN N (N+1) (N+1) = 0 := by rw [cN_eq]; split_ifs <;> omega
  have t : ∀ a b, a < N → b < N → tV N (a+1) (b+1) = 2 ∧ oV N (a+1) (b+1) = 2 := by
    intro a b _ _; constructor <;> simp only [tV, oV] <;> split_ifs <;> omega
  have t0 : ∀ a, a < N → (tV N (a+1) 0 = 1 ∧ oV N (a+1) 0 = 1) ∧ (tV N 0 (a+1) = 1 ∧ oV N 0 (a+1) = 1)
      ∧ (tV N (a+1) (N+1) = 1 ∧ oV N (a+1) (N+1) = 1) ∧ (tV N (N+1) (a+1) = 1 ∧ oV N (N+1) (a+1) = 1) := by
    intro a _; refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> simp only [tV, oV] <;> split_ifs <;> omega
  have v0 : tV N 0 0 = 1 ∧ oV N 0 0 = 0 := by simp [tV, oV]
  have v1 : tV N 0 (N+1) = 0 ∧ oV N 0 (N+1) = 1 := by simp [tV, oV]
  have v2 : tV N (N+1) 0 = 0 ∧ oV N (N+1) 0 = 1 := by simp [tV, oV]
  have e0 : ∑ i ∈ range N, cN N 0 (i+1) • f 1 1 + ∑ i ∈ range N, cN N (N+1) (i+1) • f 1 1 =
      (N*(N+1)) • f 1 1 := by
    rw [← sum_smul, ← sum_smul, ← add_smul, ← sum_add_distrib, edge0]
  have row : ∀ a, a < N → ∑ b ∈ range (N+2), cN N (a+1) b • f (tV N (a+1) b) (oV N (a+1) b) =
      (∑ j ∈ range N, cN N (a+1) (j+1)) • f 2 2 + (cN N 0 (a+1) • f 1 1 + cN N (N+1) (a+1) • f 1 1) := by
    intro a ha
    obtain ⟨⟨p1, p2⟩, -, ⟨p3, p4⟩, -⟩ := t0 a ha
    rw [sum_range_succ, sum_range_succ', p1, p2, p3, p4, cN_comm N (a+1) 0, cN_comm N (a+1) (N+1),
      sum_smul, add_assoc]
    congr 1
    exact sum_congr rfl fun b hb => by rw [(t a b ha (mem_range.1 hb)).1, (t a b ha (mem_range.1 hb)).2]
  have r0 : ∑ b ∈ range (N+2), cN N 0 b • f (tV N 0 b) (oV N 0 b) =
      ∑ i ∈ range N, cN N 0 (i+1) • f 1 1 + f 1 0 + N • f 0 1 := by
    rw [sum_range_succ, sum_range_succ', v0.1, v0.2, v1.1, v1.2, c1, c2, one_smul]
    congr 2
    exact sum_congr rfl fun b hb => by rw [(t0 b (mem_range.1 hb)).2.1.1, (t0 b (mem_range.1 hb)).2.1.2]
  have rN : ∑ b ∈ range (N+2), cN N (N+1) b • f (tV N (N+1) b) (oV N (N+1) b) =
      ∑ i ∈ range N, cN N (N+1) (i+1) • f 1 1 + N • f 0 1 := by
    rw [sum_range_succ, sum_range_succ', v2.1, v2.2, c3, cN_comm N (N+1) 0, c2, zero_smul, add_zero]
    congr 1
    exact sum_congr rfl fun b hb => by rw [(t0 b (mem_range.1 hb)).2.2.2.1, (t0 b (mem_range.1 hb)).2.2.2.2]
  rw [h0, sum_range_succ, sum_range_succ', r0, rN,
    sum_congr rfl fun a ha => row a (mem_range.1 ha), sum_add_distrib, sum_add_distrib, e0, ← sum_smul]
  have x1 : (2*N) • f 0 1 = N • f 0 1 + N • f 0 1 := by rw [two_mul, add_smul]
  have x2 : (2*(N*(N+1))) • f 1 1 = (N*(N+1)) • f 1 1 + (∑ i ∈ range N, cN N 0 (i+1) • f 1 1 + ∑ i ∈ range N, cN N (N+1) (i+1) • f 1 1) := by
    rw [e0, two_mul, add_smul]
  rw [x1, x2]; abel

end QOU.Nuclear.ClosedLayer
