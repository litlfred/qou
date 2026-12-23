import QOU.Transcendental.MathlibExt.Kesten.Norm

/-!
# The fusion half-line

The fusion graph of the two-dimensional representation `V₁` of `U_q(sl₂)`, for `q > 0`, is the
half-line `0 - 1 - 2 - ⋯`, with the quantum integers `[n + 1]_q` as positive eigenvector and the
eigenvalue `[2]_q = q + q⁻¹`.

* `halfLine_norm`: the norm on `ℓ²(ℕ)` is `2`, for every `q`;
* `halfLine_amenable_iff`: the graph with the weights `[n + 1]_q` is amenable exactly when `q = 1`.

-- Ref: [popa1994]; [banica1998-quantum-subfactors] Corollary 6.2.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.WeightedGraph

/-- The quantum integer `[n + 1]_q = q^n + q^{n-2} + ⋯ + q^{-n}`. -/
noncomputable def qint (q : ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => q * qint q n + q⁻¹ ^ (n + 1)

theorem qint_pos {q : ℝ} (hq : 0 < q) : ∀ n, 0 < qint q n
  | 0 => one_pos
  | n + 1 => add_pos (mul_pos hq (qint_pos hq n)) (pow_pos (inv_pos.2 hq) _)

theorem qint_add {q : ℝ} (hq : 0 < q) (n : ℕ) :
    qint q (n + 2) + qint q n = (q + q⁻¹) * qint q (n + 1) := by
  have h : q⁻¹ * q = 1 := inv_mul_cancel₀ hq.ne'
  simp only [qint]
  linear_combination -(qint q n) * h

theorem qint_one (n : ℕ) : qint 1 n = n + 1 := by
  induction n with
  | zero => simp [qint]
  | succ n ih => rw [qint, ih]; simp

/-- The neighbours of `n` on the half-line. -/
noncomputable def halfLineRow : ℕ → ℕ →₀ ℝ
  | 0 => Finsupp.single 1 1
  | n + 1 => Finsupp.single n 1 + Finsupp.single (n + 2) 1

theorem halfLineRow_apply (m n : ℕ) :
    halfLineRow m n = if m = n + 1 ∨ n = m + 1 then 1 else 0 := by
  cases m with
  | zero => simp [halfLineRow, Finsupp.single_apply, eq_comm]
  | succ m =>
    simp only [halfLineRow, Finsupp.add_apply, Finsupp.single_apply]
    split_ifs <;> first | omega | norm_num

/-- The fusion graph of `V₁`. -/
noncomputable def halfLine (q : ℝ) (hq : 0 < q) : WeightedGraph ℕ ℝ where
  N := halfLineRow
  d := qint q
  D := q + q⁻¹
  nonneg m n := by rw [halfLineRow_apply]; split_ifs <;> norm_num
  symm m n := by simp only [halfLineRow_apply, or_comm]
  d_pos := qint_pos hq
  eigen n := by
    cases n with
    | zero => simp [halfLineRow, qint]
    | succ n =>
      rw [halfLineRow, Finsupp.sum_add_index' (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _,
        Finsupp.sum_single_index (zero_mul _), Finsupp.sum_single_index (zero_mul _), one_mul,
        one_mul, ← qint_add hq, add_comm]

theorem halfLine_amenable_one : (halfLine 1 one_pos).Amenable := by
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_gt (6 / ε)
  have hmass : ∀ n : ℕ, ((n : ℝ) + 1) ^ 3 ≤ 3 * (halfLine 1 one_pos).mass (range (n + 1)) := by
    intro n
    induction n with
    | zero => simp [mass, halfLine, qint]
    | succ n ih =>
      rw [mass, sum_range_succ, ← mass, mul_add]
      change _ ≤ _ + 3 * qint 1 (n + 1) ^ 2
      rw [qint_one]; push_cast
      nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have hbd : (halfLine 1 one_pos).boundary (range (n + 1)) ≤ ((n : ℝ) + 1) * (n + 2) := by
    have hV : ∀ a ∈ range (n + 1), ((halfLine 1 one_pos).N a).support ⊆ range (n + 2) := by
      intro a ha b hb
      have h : halfLineRow a b ≠ 0 := Finsupp.mem_support_iff.1 hb
      rw [halfLineRow_apply] at h
      have h' : a = b + 1 ∨ b = a + 1 := by by_contra h'; exact h (if_neg h')
      rw [mem_range] at *; omega
    rw [boundary_eq _ hV]
    have hsd : range (n + 2) \ range (n + 1) = {n + 1} := by
      ext k; simp only [mem_sdiff, mem_range, mem_singleton]; omega
    rw [hsd, sum_eq_single_of_mem n (by simp)]
    · rw [sum_singleton]
      change halfLineRow n (n + 1) * qint 1 n * qint 1 (n + 1) ≤ _
      rw [halfLineRow_apply, if_pos (.inr rfl), qint_one, qint_one]
      push_cast; linarith
    · intro a ha hne
      rw [sum_singleton]
      change halfLineRow a (n + 1) * _ * _ = 0
      rw [halfLineRow_apply, if_neg (by rw [mem_range] at ha; omega)]; ring
  refine ⟨range (n + 1), ⟨0, by simp⟩, hbd.trans ?_⟩
  have h1 := hmass n
  have h2 : 6 < ε * n := by rwa [div_lt_iff₀ hε, mul_comm] at hn
  have h3 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have h4 := mul_le_mul_of_nonneg_left h1 hε.le
  nlinarith [mul_pos (show (0 : ℝ) < (n : ℝ) + 1 by linarith) (show (0 : ℝ) < (n : ℝ) + 1 by linarith),
    mul_nonneg (sq_nonneg ((n : ℝ) + 1)) (by linarith : 0 ≤ ε * n + ε - 6)]

/-- The norm of the half-line on `ℓ²(ℕ)` is `2`. -/
theorem halfLine_norm (𝕜 : Type*) [RCLike 𝕜] {q : ℝ} (hq : 0 < q) :
    ‖(halfLine q hq).l2op 𝕜‖ = 2 := by
  have h := ((halfLine 1 one_pos).norm_eq_iff (𝕜 := 𝕜)).2 halfLine_amenable_one
  rw [(halfLine q hq).l2op_congr (halfLine 1 one_pos) rfl, h]
  change (1 : ℝ) + 1⁻¹ = 2
  norm_num

/-- The dimension function `[n + 1]_q` is amenable exactly when `q = 1`. -/
theorem halfLine_amenable_iff {q : ℝ} (hq : 0 < q) : (halfLine q hq).Amenable ↔ q = 1 := by
  rw [← (halfLine q hq).norm_eq_iff (𝕜 := ℝ), halfLine_norm]
  change 2 = q + q⁻¹ ↔ _
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  constructor
  · intro e
    have : (q - 1) ^ 2 = 0 := by linear_combination (-q) * e + (-1 : ℝ) * h
    exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this)
  · rintro rfl; norm_num

/-- A graph that is the half-line, with eigenvalue `2`, is amenable. -/
theorem amenable_of_halfLine {I : Type*} [DecidableEq I] (G : WeightedGraph I ℝ) (e : I ≃ ℕ)
    (hN : ∀ a b, G.N a b = if e a = e b + 1 ∨ e b = e a + 1 then 1 else 0) (hD : G.D = 2) :
    G.Amenable := by
  refine Amenable.of_relabel G e (((G.relabel e).norm_eq_iff (𝕜 := ℝ)).1 ?_)
  have h : (G.relabel e).N = (halfLine 1 one_pos).N := by
    refine funext fun m => Finsupp.ext fun n => ?_
    change G.N (e.symm m) (e.symm n) = halfLineRow m n
    rw [hN, halfLineRow_apply, e.apply_symm_apply, e.apply_symm_apply]
  rw [l2op_congr _ _ h, halfLine_norm]
  exact hD.symm

end MathlibExt.WeightedGraph
