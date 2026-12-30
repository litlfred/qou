import ElectricalNetworks.WeightedGraph.Amenable
import MathlibExt.QStepBasic
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# The fusion half-line

The fusion graph of the two-dimensional representation `V₁` of `U_q(sl₂)` is the half-line `0 - 1 - 2 - ⋯`, with the quantum
integers `[n + 1]_q` as eigenvector and the eigenvalue `[2]_q = q + q⁻¹`. Here `q` is a unit of a commutative ring. For an ordered
ring and `q > 0` this is a weighted graph (`halfLine`).

* `halfLine_form_le`: `⟨x, N x⟩ ≤ 2 ⟨x, x⟩`, for every `q`;
* `halfLine_amenable_iff`: over an archimedean ordered commutative ring the graph with the weights `[n + 1]_q` is amenable exactly when `q = 1`;
* `amenable_of_halfLine`: a graph that is the half-line, with eigenvalue `2`, is amenable.

-- Ref: [popa1994]; [banica1998-quantum-subfactors] Corollary 6.2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset QStep

namespace MathlibExt.WeightedGraph

/-- The neighbours of `n` on the half-line. -/
noncomputable def halfLineRow (K : Type*) [CommRing K] : ℕ → ℕ →₀ K
  | 0 => Finsupp.single 1 1
  | n + 1 => Finsupp.single n 1 + Finsupp.single (n + 2) 1

theorem halfLineRow_apply {K : Type*} [CommRing K] (m n : ℕ) :
    halfLineRow K m n = if m = n + 1 ∨ n = m + 1 then 1 else 0 := by
  cases m with
  | zero => simp [halfLineRow, Finsupp.single_apply, eq_comm]
  | succ m =>
    simp only [halfLineRow, Finsupp.add_apply, Finsupp.single_apply]
    split_ifs <;> first | omega | norm_num

section ring

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem qIntSym_succ_pos {q : Kˣ} (hq : 0 < (q : K)) (n : ℕ) :
    0 < qIntSym (q : K) (↑q⁻¹ : K) (n + 1) :=
  sum_pos (fun _ _ => mul_pos (pow_pos hq _) (pow_pos (Units.inv_pos.2 hq) _)) ⟨0, by simp⟩

theorem qIntSym_unit_one (n : ℕ) : qIntSym ((1 : Kˣ) : K) (↑(1 : Kˣ)⁻¹ : K) n = n := by
  simp [qIntSym]

/-- The fusion graph of `V₁`. -/
noncomputable def halfLine (q : Kˣ) (hq : 0 < (q : K)) : WeightedGraph ℕ K where
  N := halfLineRow K
  d n := qIntSym (q : K) (↑q⁻¹ : K) (n + 1)
  D := q + ((q⁻¹ : Kˣ) : K)
  nonneg m n := by rw [halfLineRow_apply]; split_ifs <;> norm_num
  symm m n := by simp only [halfLineRow_apply, or_comm]
  d_pos := qIntSym_succ_pos hq
  eigen n := by
    cases n with
    | zero => simp [halfLineRow, qIntSym_two]
    | succ n =>
      rw [halfLineRow, Finsupp.sum_add_index' (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _,
        Finsupp.sum_single_index (zero_mul _), Finsupp.sum_single_index (zero_mul _), one_mul,
        one_mul, ← qIntSym_add_two, Units.mul_inv, one_mul, add_comm]

/-- The quadratic form of the half-line is at most `2 ⟨x, x⟩`. The matrix does not depend on `q`. -/
theorem halfLine_form_le (q : Kˣ) (hq : 0 < (q : K)) (x : ℕ →₀ K) : ip x ((halfLine q hq).op x) ≤ 2 * ip x x := by
  have h := (halfLine (1 : Kˣ) one_pos).form_le_D x
  rw [op_congr (halfLine q hq) (H := halfLine 1 one_pos) rfl]
  have e : (halfLine (1 : Kˣ) one_pos).D = 2 := by change ((1 : Kˣ) : K) + ((1⁻¹ : Kˣ) : K) = 2; simp; norm_num
  rwa [e] at h

theorem halfLine_amenable_one [Archimedean K] : (halfLine (1 : Kˣ) one_pos).Amenable := by
  intro ε m hε hm
  obtain ⟨n, hn⟩ := Archimedean.arch (6 * m) hε
  rw [nsmul_eq_mul] at hn
  have hmass : ∀ n : ℕ, ((n : K) + 1) ^ 3 ≤ 3 * (halfLine (1 : Kˣ) one_pos).mass (range (n + 1)) := by
    intro n
    induction n with
    | zero => simp [mass, halfLine, qIntSym]
    | succ n ih =>
      rw [mass, sum_range_succ, ← mass, mul_add]
      change _ ≤ _ + 3 * qIntSym ((1 : Kˣ) : K) (↑(1 : Kˣ)⁻¹ : K) (n + 1 + 1) ^ 2
      rw [qIntSym_unit_one]; push_cast
      nlinarith [(Nat.cast_nonneg n : (0 : K) ≤ n)]
  have hbd : (halfLine (1 : Kˣ) one_pos).boundary (range (n + 1)) ≤ ((n : K) + 1) * (n + 2) := by
    have hV : ∀ a ∈ range (n + 1), ((halfLine (1 : Kˣ) one_pos).N a).support ⊆ range (n + 2) := by
      intro a ha b hb
      have h : halfLineRow K a b ≠ 0 := Finsupp.mem_support_iff.1 hb
      rw [halfLineRow_apply] at h
      have h' : a = b + 1 ∨ b = a + 1 := by by_contra h'; exact h (if_neg h')
      rw [mem_range] at *; omega
    rw [boundary_eq _ hV]
    have hsd : range (n + 2) \ range (n + 1) = {n + 1} := by
      ext k; simp only [mem_sdiff, mem_range, mem_singleton]; omega
    rw [hsd, sum_eq_single_of_mem n (by simp)]
    · rw [sum_singleton]
      change halfLineRow K n (n + 1) * qIntSym ((1 : Kˣ) : K) (↑(1 : Kˣ)⁻¹ : K) (n + 1) *
        qIntSym ((1 : Kˣ) : K) (↑(1 : Kˣ)⁻¹ : K) (n + 1 + 1) ≤ _
      rw [halfLineRow_apply, if_pos (.inr rfl), qIntSym_unit_one, qIntSym_unit_one]
      push_cast; linarith
    · intro a ha hne
      rw [sum_singleton]
      change halfLineRow K a (n + 1) * _ * _ = 0
      rw [halfLineRow_apply, if_neg (by rw [mem_range] at ha; omega)]; ring
  refine ⟨range (n + 1), ⟨0, by simp⟩, (mul_le_mul_of_nonneg_left hbd hm.le).trans ?_⟩
  have h1 := hmass n
  have h3 : (0 : K) ≤ n := Nat.cast_nonneg n
  have h4 := mul_le_mul_of_nonneg_left h1 hε.le
  have h5 := mul_le_mul_of_nonneg_right hn (sq_nonneg ((n : K) + 1))
  have h6 := mul_nonneg hm.le h3
  have h7 := mul_nonneg h6 h3
  have h8 := mul_nonneg hε.le (sq_nonneg ((n : K) + 1))
  nlinarith

/-- The dimension function `[n + 1]_q` is amenable exactly when `q = 1`. -/
theorem halfLine_amenable_iff [Archimedean K] {q : Kˣ} (hq : 0 < (q : K)) : (halfLine q hq).Amenable ↔ q = 1 := by
  constructor
  · intro hA
    have h2 : (q : K) + ((q⁻¹ : Kˣ) : K) ≤ 2 := by
      by_contra hlt
      obtain ⟨x, hx, h⟩ := (halfLine q hq).amenable_iff_form.1 hA (q + ((q⁻¹ : Kˣ) : K) - 2) 2 (by linarith) two_pos
      change (2 * ((q : K) + ((q⁻¹ : Kˣ) : K)) - _) * _ ≤ _ at h
      have h1 := h.trans (mul_le_mul_of_nonneg_left (halfLine_form_le q hq x) zero_le_two)
      rw [← mul_assoc] at h1
      linarith [le_of_mul_le_mul_right h1 (ip_self_pos hx)]
    have h : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
    have h3 : ((q : K) - 1) ^ 2 ≤ 0 := by nlinarith [mul_le_mul_of_nonneg_left h2 hq.le]
    exact Units.ext (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h3 (sq_nonneg _))))
  · rintro rfl; exact halfLine_amenable_one

/-- A graph that is the half-line, with eigenvalue `2`, is amenable. -/
theorem amenable_of_halfLine [Archimedean K] {I : Type*} [DecidableEq I] (G : WeightedGraph I K) (e : I ≃ ℕ)
    (hN : ∀ a b, G.N a b = if e a = e b + 1 ∨ e b = e a + 1 then 1 else 0) (hD : G.D = 2) :
    G.Amenable := by
  refine Amenable.of_relabel G e ((G.relabel e).amenable_iff_form.2 ?_)
  have h : (G.relabel e).N = (halfLine (1 : Kˣ) one_pos).N := by
    refine funext fun m => Finsupp.ext fun n => ?_
    change G.N (e.symm m) (e.symm n) = halfLineRow K m n
    rw [hN, halfLineRow_apply, e.apply_symm_apply, e.apply_symm_apply]
  have h1 := (halfLine (1 : Kˣ) one_pos).amenable_iff_form.1 halfLine_amenable_one
  have e : (halfLine (1 : Kˣ) one_pos).D = (G.relabel e).D := by
    change ((1 : Kˣ) : K) + ((1⁻¹ : Kˣ) : K) = G.D; rw [hD]; simp; norm_num
  rwa [op_congr _ h, ← e]

end ring

end MathlibExt.WeightedGraph
