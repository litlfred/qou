import QOU.Transcendental.MathlibExt.QBorelLevel.Summable

/-!
# The solution given by the forward sums

Let `U` be convergent, `Λ = L^δ`, and let `Hₙ = ∑_{k ≥ 0} Λ^k t_{-(n+(k+1)δ)} U_{n+(k+1)δ}`. If
`Hₙ = 0` for all small `n`, then `Fₙ = t₋ₙ⁻¹ Hₙ` is a convergent solution of
`z^δ σ_q F - Λ F = U`. The bound rests on the inequality
`|t_{-(n+kδ)}| |t₀| ≤ |t₋ₙ| |t_{-kδ}|` for `n ≥ 0`.

Archimedean step: T1 exists_convergent_solution
-/

namespace MathlibExt.QBorelLevel

open Finset Filter Topology

variable {K E : Type*} [NontriviallyNormedField K] [NormedAddCommGroup E] [NormedSpace K E]
  [CompleteSpace E]

theorem exists_convergent_solution {q : Kˣ} (hq : 1 < ‖(q : K)‖) {δ : ℕ} (hδ : 0 < δ)
    {t : ℤ → K} (ht : IsLevelKernel q δ t) (ht0 : ∀ n, t n ≠ 0) (L : (E →L[K] E)ˣ) {U : ℤ → E}
    (hU : IsConvLaurent U) {N : ℤ}
    (hN : ∀ n < N, ∑' k : ℕ, ((L ^ (((k : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
        (t (-(n + (k + 1) * δ)) • U (n + (k + 1) * δ)) = 0) :
    ∃ F : ℤ → E, IsConvLaurent F ∧ ∀ n : ℤ, t (-(n - δ)) • F (n - δ)
      - ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (t (-n) • F n) = t (-n) • U n := by
  have hδ' : (δ : ℤ) ≠ 0 := by exact_mod_cast hδ.ne'
  have hmul : ∀ (a b : ℤ) (v : E), ((L ^ a : (E →L[K] E)ˣ) : E →L[K] E)
      (((L ^ b : (E →L[K] E)ˣ) : E →L[K] E) v) = ((L ^ (a + b) : (E →L[K] E)ˣ) : E →L[K] E) v := by
    intro a b v
    rw [zpow_add, Units.val_mul, ContinuousLinearMap.mul_apply]
  -- the terms of the forward sum, and their summability
  set T : ℤ → ℕ → E := fun n k => ((L ^ ((k : ℤ) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
    (t (-(n + (k + 1) * δ)) • U (n + (k + 1) * δ)) with hT
  have hS : ∀ n, Summable (T n) := by
    intro n
    have hinj : Function.Injective fun k : ℕ => n + ((k : ℤ) + 1) * δ := by
      intro a b hab
      have : ((a : ℤ) + 1) = b + 1 := mul_right_cancel₀ hδ' (add_left_cancel hab)
      omega
    have h1 := (Summable.of_norm (summable_norm_borel hq hδ ht L hU)).comp_injective hinj
    refine (((L ^ (-n - δ) : (E →L[K] E)ˣ) : E →L[K] E).summable h1).congr fun k => ?_
    simp only [Function.comp_apply, hT]
    rw [hmul]
    congr 3; ring
  have hΛ : ∀ n, ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (∑' k, T n k)
      = ∑' k : ℕ, ((L ^ (((k : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
        (t (-(n + (k + 1) * δ)) • U (n + (k + 1) * δ)) := by
    intro n
    rw [ContinuousLinearMap.map_tsum _ (hS n)]
    refine tsum_congr fun k => ?_
    simp only [hT]
    rw [hmul]
    congr 3; ring
  have hrec : ∀ n, ∑' k, T (n - δ) k
      = t (-n) • U n + ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (∑' k, T n k) := by
    intro n
    rw [hΛ, (hS (n - δ)).tsum_eq_zero_add]
    congr 1
    · have e : n - (δ : ℤ) + (((0 : ℕ) : ℤ) + 1) * δ = n := by push_cast; ring
      simp only [hT]
      rw [e]; simp
    · refine tsum_congr fun k => ?_
      simp only [hT]
      push_cast
      rw [show n - (δ : ℤ) + ((k : ℤ) + 1 + 1) * δ = n + (k + 1) * δ by ring]
  refine ⟨fun n => (t (-n))⁻¹ • ∑' k, T n k, ⟨⟨N, fun n hn => ?_⟩, ?_⟩, fun n => ?_⟩
  · have h1 := hN n hn
    rw [← hΛ] at h1
    have h2 : ∑' k, T n k = 0 := by
      have h3 := congrArg ((L ^ (-(δ : ℤ)) : (E →L[K] E)ˣ) : E →L[K] E) h1
      rw [hmul, map_zero, neg_add_cancel, zpow_zero] at h3
      simpa using h3
    simp only [h2, smul_zero]
  · obtain ⟨-, C, R, hR, hC⟩ := hU
    set M : ℝ := max 1 ‖(L : E →L[K] E)‖ with hM
    have hM1 : 1 ≤ M := le_max_left _ _
    have hpow : ∀ (n : ℕ) (v : E), ‖((L : E →L[K] E) ^ n) v‖ ≤ M ^ n * ‖v‖ := by
      intro n
      induction n with
      | zero => intro v; simp
      | succ n ih =>
        intro v
        rw [pow_succ, ContinuousLinearMap.mul_apply]
        calc _ ≤ M ^ n * ‖(L : E →L[K] E) v‖ := ih _
          _ ≤ M ^ n * (M * ‖v‖) := by
              gcongr
              exact (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr; exact le_max_right _ _)
          _ = _ := by ring
    have hratio : ∀ (n k : ℕ),
        ‖t (-((n : ℤ) + k * δ))‖ * ‖t 0‖ ≤ ‖t (-n)‖ * ‖t (-((k : ℤ) * δ))‖ := by
      intro n k
      induction k with
      | zero => simp
      | succ k ih =>
        have h1 := ht.neg_add ((n : ℤ) + k * δ)
        have h2 := ht.neg_add ((k : ℤ) * δ)
        rw [show (n : ℤ) + ((k + 1 : ℕ) : ℤ) * δ = n + k * δ + δ by push_cast; ring, h1,
          show ((k + 1 : ℕ) : ℤ) * (δ : ℤ) = k * δ + δ by push_cast; ring, h2, norm_mul, norm_mul]
        have h3 : ‖((q ^ (-((n : ℤ) + k * δ)) : Kˣ) : K)‖
            ≤ ‖((q ^ (-((k : ℤ) * δ)) : Kˣ) : K)‖ := by
          rw [Units.val_zpow_eq_zpow_val, Units.val_zpow_eq_zpow_val, norm_zpow, norm_zpow]
          exact zpow_le_zpow_right₀ hq.le (by omega)
        calc _ = ‖((q ^ (-((n : ℤ) + k * δ)) : Kˣ) : K)‖ * (‖t (-((n : ℤ) + k * δ))‖ * ‖t 0‖) := by
              ring
          _ ≤ ‖((q ^ (-((k : ℤ) * δ)) : Kˣ) : K)‖ * (‖t (-n)‖ * ‖t (-((k : ℤ) * δ))‖) := by gcongr
          _ = _ := by ring
    obtain ⟨B, hB0, hB⟩ := exists_kernel_bound hq hδ ht (2 * (M * R)) (by positivity)
    have ht00 : 0 < ‖t 0‖ := norm_pos_iff.2 (ht0 0)
    refine ⟨‖t 0‖⁻¹ * |C| * B * 2, R, hR, fun n => ?_⟩
    have htn : 0 < ‖t (-(n : ℤ))‖ := norm_pos_iff.2 (ht0 _)
    have hterm : ∀ k : ℕ, ‖T n k‖ ≤ ‖t (-(n : ℤ))‖ * (‖t 0‖⁻¹ * |C| * B * R ^ n) * (1 / 2) ^ k := by
      intro k
      have e1 : (n : ℤ) + ((k : ℤ) + 1) * δ = ((n + (k + 1) * δ : ℕ) : ℤ) := by push_cast; ring
      have h1 := hratio n (k + 1)
      have h2 := hB ((k + 1) * δ)
      have h3 := hC (n + (k + 1) * δ)
      have e2 : ((L ^ ((k : ℤ) * δ) : (E →L[K] E)ˣ) : E →L[K] E) = (L : E →L[K] E) ^ (k * δ) := by
        rw [← Units.val_pow_eq_pow_val, ← zpow_natCast]; push_cast; rfl
      have h4 : ‖t (-((n : ℤ) + ((k : ℤ) + 1) * δ))‖
          ≤ ‖t (-(n : ℤ))‖ * ‖t (-(((k : ℤ) + 1) * δ))‖ * ‖t 0‖⁻¹ := by
        rw [le_mul_inv_iff₀ ht00]; push_cast at h1; exact h1
      have h5 : M ^ (k * δ) ≤ M ^ ((k + 1) * δ) :=
        pow_le_pow_right₀ hM1 (Nat.mul_le_mul_right _ (Nat.le_succ k))
      have h6 : (1 / 2 : ℝ) ^ ((k + 1) * δ) ≤ (1 / 2) ^ k :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num)
          ((Nat.le_succ k).trans (Nat.le_mul_of_pos_right _ hδ))
      have h7 : (2 * (M * R)) ^ ((k + 1) * δ) * (1 / 2 : ℝ) ^ ((k + 1) * δ)
          = M ^ ((k + 1) * δ) * R ^ ((k + 1) * δ) := by
        rw [← mul_pow, ← mul_pow]; congr 1; ring
      push_cast at h2
      simp only [hT]
      rw [e2]
      refine (hpow _ _).trans ?_
      rw [norm_smul]
      calc M ^ (k * δ) * (‖t (-((n : ℤ) + ((k : ℤ) + 1) * δ))‖ * ‖U ((n : ℤ) + ((k : ℤ) + 1) * δ)‖)
          ≤ M ^ ((k + 1) * δ) * ((‖t (-(n : ℤ))‖ * ‖t (-(((k : ℤ) + 1) * δ))‖ * ‖t 0‖⁻¹)
              * (|C| * R ^ (n + (k + 1) * δ))) := by
            gcongr
            rw [e1]
            exact h3.trans (by gcongr; exact le_abs_self C)
        _ = ‖t (-(n : ℤ))‖ * (‖t 0‖⁻¹ * |C| * R ^ n) *
              (‖t (-(((k : ℤ) + 1) * δ))‖ * (2 * (M * R)) ^ ((k + 1) * δ))
                * (1 / 2) ^ ((k + 1) * δ) := by
            rw [pow_add]
            linear_combination (-(‖t (-(n : ℤ))‖ * (‖t 0‖⁻¹ * |C| * R ^ n) *
              ‖t (-(((k : ℤ) + 1) * δ))‖)) * h7
        _ ≤ ‖t (-(n : ℤ))‖ * (‖t 0‖⁻¹ * |C| * R ^ n) * B * (1 / 2) ^ k := by gcongr
        _ = _ := by ring
    have hsum := tsum_of_norm_bounded
      ((hasSum_geometric_two).mul_left (‖t (-(n : ℤ))‖ * (‖t 0‖⁻¹ * |C| * B * R ^ n))) hterm
    rw [norm_smul, norm_inv, inv_mul_le_iff₀ htn]
    calc _ ≤ _ := hsum
      _ = _ := by ring
  · simp only [smul_smul]
    rw [mul_inv_cancel₀ (ht0 _), mul_inv_cancel₀ (ht0 _), one_smul, one_smul, hrec]
    abel

end MathlibExt.QBorelLevel
