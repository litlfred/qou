import MathlibExt.ReflectedUnimodal
import QOU.Transcendental.MassTheory.FiveTwoVolume.PochNorm

/-!
# The remainder of the reduction to a single sum

Archimedean step: T3 remainder_bound
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset QCalculus.Rogers QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist ComplexConjugate

/-- **The remainder is of the size of the figure-eight knot.** Put `q = e^{2πi/N}`, `S = Σ_l (q)_l² (q⁻¹)_l`, `T = Σ_{j<N} (q)_j` and
`φ = Σ_{j<N/6} (q)_j`. Then `N² q K = S (T - φ) + E` for the Kashaev sum `K` of `5₂`, where `|φ| ≤ N` and `|E| ≤ 2 N⁵ Σ_l |(q)_l|²`. The last sum is
the Kashaev invariant of the figure-eight knot. -/
theorem remainder_bound {N : ℕ} (hN : N ≠ 0) {q : ℂ} (hq : q = cexp (2 * Real.pi * I / N)) : ∃ φ : ℂ, ‖φ‖ ≤ N ∧
    ‖(N : ℂ) ^ 2 * (q * ∑ i ∈ range N, q ^ i * poch q q i ^ 2 * ∑ j ∈ range (i + 1), q ^ (j ^ 2 + j) * gaussBinom q i j) -
      (∑ l ∈ range N, poch q q l ^ 2 * poch (conj q) (conj q) l) * (∑ j ∈ range N, poch q q j - φ)‖ ≤
      2 * N ^ 5 * ∑ l ∈ range N, ‖poch q q l‖ ^ 2 := by
  obtain ⟨dec, inc, hl, refl⟩ := norm_poch_root hN hq
  have h0 : 0 < N := Nat.pos_of_ne_zero hN
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast h0
  have hprim : IsPrimitiveRoot q N := hq ▸ isPrimitiveRoot_exp N hN
  have hqn : ‖q‖ = 1 := hprim.norm'_eq_one hN
  have hp : q * conj q = 1 := by rw [mul_conj, normSq_eq_norm_sq, hqn]; norm_num
  have hreg : ∀ j, 0 < j → j < N → IsLeftRegular (1 - q ^ j) := fun j h1 h2 =>
    IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (sub_ne_zero.2 fun h => hprim.pow_ne_one_of_pos_of_lt h1.ne' h2 h.symm)
  have key := fiveTwo_single hreg hprim.pow_eq_one hp h0
  rw [hl] at key
  have hpc : ∀ l, poch (conj q) (conj q) l = conj (poch q q l) := fun l => by simp [poch, map_prod]
  set a : ℕ → ℝ := fun l => ‖poch q q l‖ with ha
  set A : ℝ := ∑ l ∈ range N, a l ^ 2 with hA
  have a0 : a 0 = 1 := by simp [ha, poch]
  have an : ∀ l, 0 ≤ a l := fun l => norm_nonneg _
  have sh : MathlibExt.ReflectedUnimodal.Shape N a A := ⟨h0, an, a0, dec, inc, refl, fun l h =>
    single_le_sum (f := fun l => a l ^ 2) (fun i _ => sq_nonneg _) (mem_range.2 h)⟩
  have hA1 := sh.one_le
  obtain ⟨m0, hm0, hm0'⟩ : ∃ m0, 6 * m0 ≤ N ∧ N < 6 * (m0 + 1) := ⟨N / 6, by omega, by omega⟩
  have mid : ∀ l y, l < N → (N - 1 - l ≤ y ∧ y < m0 ∨ m0 ≤ y ∧ y < N - 1 - l) → a l ^ 3 * a y ≤ N * A := fun l y hl h =>
    sh.cube_mul_le hm0 hm0' hl h
  clear_value A
  set F : ℕ → ℂ := fun m => ∑ j ∈ range m, poch q q j with hF
  have hmN : m0 ≤ N := by omega
  refine ⟨F m0, ?_, ?_⟩
  · refine (norm_sum_le_of_le _ (f := fun j => poch q q j) (n := fun _ => (1 : ℝ)) fun j hj => ?_).trans ?_
    · have := mem_range.1 hj
      exact a0 ▸ dec 0 j (Nat.zero_le _) (by omega)
    · simp; exact_mod_cast hmN
  have hG : ∀ l < N, ‖poch q q l ^ 2 * conj (poch q q l) * (F m0 - F (N - 1 - l))‖ ≤ N ^ 2 * A := fun l hl => by
    have h1 : ‖poch q q l ^ 2 * conj (poch q q l)‖ = a l ^ 3 := by rw [norm_mul, norm_pow, RCLike.norm_conj]; ring
    rw [norm_mul, h1]
    have h2 : ∀ u v : ℕ, u ≤ v → v ≤ N → (∀ y, u ≤ y → y < v → a l ^ 3 * a y ≤ N * A) → a l ^ 3 * ‖F v - F u‖ ≤ N ^ 2 * A := fun u v huv hv h => by
      rw [hF, ← sum_Ico_eq_sub _ huv]
      calc a l ^ 3 * ‖∑ y ∈ Ico u v, poch q q y‖ ≤ a l ^ 3 * ∑ y ∈ Ico u v, a y := by have := an l; gcongr; exact norm_sum_le _ _
        _ ≤ ∑ y ∈ Ico u v, N * A := by rw [mul_sum]; exact sum_le_sum fun y hy => h y (mem_Ico.1 hy).1 (mem_Ico.1 hy).2
        _ = (v - u : ℕ) * (N * A) := by simp
        _ ≤ N * (N * A) := by gcongr; exact_mod_cast (show v - u ≤ N by omega)
        _ = _ := by ring
    rcases le_total (N - 1 - l) m0 with h | h
    · exact h2 _ _ h hmN fun y h1 h2 => mid l y hl (.inl ⟨h1, h2⟩)
    · rw [norm_sub_rev]; exact h2 _ _ h (by omega) fun y h1 h2 => mid l y hl (.inr ⟨h1, h2⟩)
  have hT : ∀ l < N, ∑ s ∈ range (l + 1), poch q q (N - 1 - s) = F N - F (N - 1 - l) := fun l hl => by
    have h1 := sum_range_add_sum_Ico (fun j => poch q q j) (show N - 1 - l ≤ N by omega)
    have h2 := sum_Ico_reflect (fun j => poch q q j) 0 (show l + 1 ≤ N - 1 + 1 by omega)
    rw [← range_eq_Ico, show N - 1 + 1 - (l + 1) = N - 1 - l by omega, show N - 1 + 1 - 0 = N by omega] at h2
    rw [h2, hF]; simp only; rw [← h1]; ring
  have e : (N : ℂ) ^ 2 * (q * ∑ i ∈ range N, q ^ i * poch q q i ^ 2 * ∑ j ∈ range (i + 1), q ^ (j ^ 2 + j) * gaussBinom q i j) -
      (∑ l ∈ range N, poch q q l ^ 2 * poch (conj q) (conj q) l) * (F N - F m0) =
      ∑ l ∈ range N, poch q q l ^ 2 * conj (poch q q l) * (F m0 - F (N - 1 - l)) -
        N * ∑ l ∈ range N, poch q q l ^ 2 * ∑ k ∈ Ico (l + 1) N, conj q ^ (k * (l + 1)) * poch q q (N - 1 - k) := by
    rw [key, sum_mul, sub_right_comm, ← sum_sub_distrib]
    congr 1
    refine sum_congr rfl fun l hl => ?_
    rw [hT l (mem_range.1 hl), hpc]; ring
  rw [e]
  refine (norm_sub_le _ _).trans ?_
  have b1 : ‖∑ l ∈ range N, poch q q l ^ 2 * conj (poch q q l) * (F m0 - F (N - 1 - l))‖ ≤ N * (N ^ 2 * A) := by
    refine (norm_sum_le_of_le _ fun l hl => hG l (mem_range.1 hl)).trans (le_of_eq ?_); simp
  have b2 : ‖∑ l ∈ range N, poch q q l ^ 2 * ∑ k ∈ Ico (l + 1) N, conj q ^ (k * (l + 1)) * poch q q (N - 1 - k)‖ ≤ N * (N * (N ^ 2 * A)) := by
    refine (norm_sum_le_of_le _ (n := fun _ => N * (N ^ 2 * A)) fun l hl => ?_).trans (le_of_eq (by simp))
    have hl := mem_range.1 hl
    rw [mul_sum]
    refine (norm_sum_le_of_le _ (n := fun _ => N ^ 2 * A) fun k hk => ?_).trans ?_
    · have hk := mem_Ico.1 hk
      rw [norm_mul, norm_mul, norm_pow, norm_pow, RCLike.norm_conj, hqn, one_pow, one_mul]
      exact sh.sq_mul_le (by omega)
    · simp only [sum_const, Nat.card_Ico, nsmul_eq_mul]
      gcongr; exact_mod_cast (show N - (l + 1) ≤ N by omega)
  have hA0 : 0 ≤ A := by linarith
  have h35 : (N : ℝ) ^ 3 ≤ N ^ 5 := pow_le_pow_right₀ hNr (by norm_num)
  rw [norm_mul, Complex.norm_natCast]
  calc _ ≤ N * (N ^ 2 * A) + N * (N * (N * (N ^ 2 * A))) := by gcongr
    _ = N ^ 3 * A + N ^ 5 * A := by ring
    _ ≤ N ^ 5 * A + N ^ 5 * A := by gcongr
    _ = _ := by ring

end QOU.Mass.FiveTwoVolume
