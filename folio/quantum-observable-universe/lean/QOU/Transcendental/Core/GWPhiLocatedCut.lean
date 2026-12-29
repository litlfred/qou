import QOU.Transcendental.Core.ComplexRatioTestLocatedCut
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric

/-!
# The Garoufalidis–Wheeler basic hypergeometric series `φ(A; B; q, t)` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Write `u_k` for the `k`-th term of `φ = Σ_k Π(A_i; q)_k / (Π(B_i; q)_k (q; q)_k) · t^k`. Then
`u_{k+1} = u_k · r_k` with `r_k = Π(1 − A_i q^k) / (Π(1 − B_i q^k)(1 − q^{k+1})) · t`.
Put `M = 1 + Σ‖A_i‖ + Σ‖B_i‖`, `η_k = M‖q‖^k`, `N = m + m' + 1` and `ρ = (1 + ‖t‖)/2`.
Since `(1+η)^m(1−η)^m ≤ 1` and `(1−η)^N ≥ 1 − Nη` (Bernoulli), we get
`‖r_k‖ ≤ ‖t‖/(1−η_k)^N ≤ ρ` as soon as `η_k ≤ (1 − ‖t‖/ρ)/(2N)`. That threshold is
explicit, so the ratio test with rate (`ComplexRatioTestLocatedCut`) makes the real and
imaginary parts of the partial sums located cuts for `‖q‖ < 1`, `‖t‖ < 1`.

Archimedean step: T2 phi_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GWPhiLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.ComplexRatioTestLocatedCut
  QOU.QCalculus.GaroufalidisWheelerHypergeometric

/-- **`φ(A; B; q, t)` is a pair of located cuts** for `‖q‖ < 1`, `‖t‖ < 1`: the real and
imaginary parts of its partial sums converge with geometric rate `(1 + ‖t‖)/2`. -/
theorem phi_convergesTo {m m' : ℕ} (A : Fin m → ℂ) (B : Fin m' → ℂ) {q t : ℂ}
    (hq : ‖q‖ < 1) (ht : ‖t‖ < 1) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, ((∏ i, qPochFin (A i) q k) /
        ((∏ i, qPochFin (B i) q k) * qPochFin q q k) * t ^ k)).re) (phi A B q t).re ∧
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, ((∏ i, qPochFin (A i) q k) /
        ((∏ i, qPochFin (B i) q k) * qPochFin q q k) * t ^ k)).im) (phi A B q t).im := by
  set u : ℕ → ℂ := fun k => (∏ i, qPochFin (A i) q k) /
    ((∏ i, qPochFin (B i) q k) * qPochFin q q k) * t ^ k with hu
  have hq0 : 0 ≤ ‖q‖ := norm_nonneg _
  have ht0 : 0 ≤ ‖t‖ := norm_nonneg _
  -- the step identity
  have hstep : ∀ k, u (k + 1) = u k * ((∏ i, (1 - A i * q ^ k)) /
      ((∏ i, (1 - B i * q ^ k)) * (1 - q * q ^ k)) * t) := by
    intro k
    simp only [hu, qPochFin, Finset.prod_range_succ, Finset.prod_mul_distrib, pow_succ,
      div_eq_mul_inv, mul_inv]
    ring
  -- constants
  set M : ℝ := 1 + ∑ i, ‖A i‖ + ∑ i, ‖B i‖ with hM
  have hM1 : 1 ≤ M := by
    have := Finset.sum_nonneg (fun i (_ : i ∈ Finset.univ) => norm_nonneg (A i))
    have := Finset.sum_nonneg (fun i (_ : i ∈ Finset.univ) => norm_nonneg (B i))
    linarith
  have hAM : ∀ i, ‖A i‖ ≤ M := fun i => by
    have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => norm_nonneg (A j))
      (Finset.mem_univ i)
    have := Finset.sum_nonneg (fun i (_ : i ∈ Finset.univ) => norm_nonneg (B i))
    linarith
  have hBM : ∀ i, ‖B i‖ ≤ M := fun i => by
    have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => norm_nonneg (B j))
      (Finset.mem_univ i)
    have := Finset.sum_nonneg (fun i (_ : i ∈ Finset.univ) => norm_nonneg (A i))
    linarith
  set ρ : ℝ := (1 + ‖t‖) / 2 with hρ
  have hρ0 : 0 < ρ := by positivity
  have hρ1 : ρ < 1 := by rw [hρ]; linarith
  have htρ : ‖t‖ < ρ := by rw [hρ]; linarith
  set N : ℕ := m + m' + 1 with hN
  have hN0 : (0 : ℝ) < N := by positivity
  set η₀ : ℝ := (1 - ‖t‖ / ρ) / (2 * N) with hη₀
  have hgap : 0 < 1 - ‖t‖ / ρ := by rw [sub_pos, div_lt_one hρ0]; exact htρ
  have hη₀0 : 0 < η₀ := by positivity
  have hNη : (N : ℝ) * η₀ ≤ (1 - ‖t‖ / ρ) / 2 := by
    rw [hη₀]; field_simp; nlinarith
  have hη₀1 : η₀ < 1 := by
    have h1 : (1 : ℝ) ≤ N := by
      rw [hN]; push_cast; linarith [(Nat.cast_nonneg m : (0:ℝ) ≤ m),
        (Nat.cast_nonneg m' : (0:ℝ) ≤ m')]
    have : 1 - ‖t‖ / ρ ≤ 1 := by
      have : 0 ≤ ‖t‖ / ρ := by positivity
      linarith
    nlinarith
  clear_value η₀ N ρ M
  -- the index
  obtain ⟨K₀, hK₀⟩ := exists_pow_lt_of_lt_one (div_pos hη₀0 (by linarith : (0:ℝ) < M)) hq
  refine (fun h => ⟨h.1, h.2.1⟩) (convergesTo_re_im_tsum_of_ratio (f := u) (K₀ := K₀)
    hρ0.le hρ1 fun k hk => ?_)
  -- the ratio bound at `k ≥ K₀`
  obtain ⟨η, hηdef⟩ : ∃ η : ℝ, η = M * ‖q‖ ^ k := ⟨_, rfl⟩
  have hη0 : 0 ≤ η := hηdef ▸ mul_nonneg (by linarith) (pow_nonneg hq0 k)
  have hηle : η ≤ η₀ := by
    have h1 : ‖q‖ ^ k ≤ ‖q‖ ^ K₀ := pow_le_pow_of_le_one hq0 hq.le hk
    have h2 : M * ‖q‖ ^ K₀ < η₀ := by
      rwa [lt_div_iff₀ (by linarith : (0:ℝ) < M), mul_comm] at hK₀
    calc η = M * ‖q‖ ^ k := hηdef
      _ ≤ M * ‖q‖ ^ K₀ := by gcongr
      _ ≤ η₀ := h2.le
  have hη1 : η < 1 := lt_of_le_of_lt hηle hη₀1
  have h1η : 0 < 1 - η := by linarith
  have hqk : ‖q‖ ^ k ≤ η := by
    rw [hηdef]; nlinarith [pow_nonneg hq0 k]
  have hnumA : ∀ i, ‖1 - A i * q ^ k‖ ≤ 1 + η := fun i => by
    calc ‖1 - A i * q ^ k‖ ≤ ‖(1 : ℂ)‖ + ‖A i * q ^ k‖ := norm_sub_le _ _
      _ = 1 + ‖A i‖ * ‖q‖ ^ k := by rw [norm_one, norm_mul, norm_pow]
      _ ≤ 1 + η := by rw [hηdef]; gcongr; exact hAM i
  have hdenB : ∀ i, 1 - η ≤ ‖1 - B i * q ^ k‖ := fun i => by
    have h := norm_sub_norm_le (1 : ℂ) (B i * q ^ k)
    rw [norm_one, norm_mul, norm_pow] at h
    have : ‖B i‖ * ‖q‖ ^ k ≤ η := by rw [hηdef]; gcongr; exact hBM i
    linarith
  have hdenQ : 1 - η ≤ ‖1 - q * q ^ k‖ := by
    have h := norm_sub_norm_le (1 : ℂ) (q * q ^ k)
    rw [norm_one, norm_mul, norm_pow] at h
    have : ‖q‖ * ‖q‖ ^ k ≤ η := by
      calc ‖q‖ * ‖q‖ ^ k ≤ 1 * ‖q‖ ^ k := by gcongr
        _ ≤ η := by rw [one_mul]; exact hqk
    linarith
  have hnum : ‖∏ i, (1 - A i * q ^ k)‖ ≤ (1 + η) ^ m := by
    rw [norm_prod]
    calc ∏ i, ‖1 - A i * q ^ k‖ ≤ ∏ _i : Fin m, (1 + η) :=
          Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) (fun i _ => hnumA i)
      _ = (1 + η) ^ m := by simp
  have hden : (1 - η) ^ m' * (1 - η) ≤ ‖(∏ i, (1 - B i * q ^ k)) * (1 - q * q ^ k)‖ := by
    rw [norm_mul, norm_prod]
    have : (1 - η) ^ m' ≤ ∏ i, ‖1 - B i * q ^ k‖ := by
      calc (1 - η) ^ m' = ∏ _i : Fin m', (1 - η) := by simp
        _ ≤ ∏ i, ‖1 - B i * q ^ k‖ :=
          Finset.prod_le_prod₀ (fun i _ => h1η.le) (fun i _ => hdenB i)
    exact mul_le_mul this hdenQ h1η.le (Finset.prod_nonneg fun i _ => norm_nonneg _)
  have hden0 : 0 < (1 - η) ^ m' * (1 - η) := mul_pos (pow_pos h1η m') h1η
  -- `(1+η)^m ≤ 1/(1−η)^m` and Bernoulli
  have hsq : (1 + η) ^ m * (1 - η) ^ m ≤ 1 := by
    rw [← mul_pow]
    exact pow_le_one₀ (by nlinarith) (by nlinarith)
  have hbern : 1 - (N : ℝ) * η ≤ (1 - η) ^ N := by
    have := one_add_mul_le_pow (show (-2 : ℝ) ≤ -η by linarith) N
    simpa [sub_eq_add_neg, mul_neg] using this
  have hpowN : (1 - η) ^ N = (1 - η) ^ m * ((1 - η) ^ m' * (1 - η)) := by
    rw [hN, pow_succ, pow_add]; ring
  have hNη' : (N : ℝ) * η ≤ (1 - ‖t‖ / ρ) / 2 :=
    le_trans (by gcongr) hNη
  have hkey : ‖t‖ ≤ ρ * (1 - η) ^ N := by
    have h1 : ‖t‖ / ρ ≤ 1 - (N : ℝ) * η := by linarith
    have h2 : ‖t‖ ≤ ρ * (1 - (N : ℝ) * η) := by
      rw [div_le_iff₀ hρ0] at h1; linarith
    exact h2.trans (mul_le_mul_of_nonneg_left hbern hρ0.le)
  -- assemble
  rw [hstep, norm_mul, mul_comm (‖u k‖)]
  refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
  rw [norm_mul, norm_div]
  have hDpos : 0 < ‖(∏ i, (1 - B i * q ^ k)) * (1 - q * q ^ k)‖ := lt_of_lt_of_le hden0 hden
  have hm0 : 0 < (1 - η) ^ m := pow_pos h1η m
  calc ‖∏ i, (1 - A i * q ^ k)‖ / ‖(∏ i, (1 - B i * q ^ k)) * (1 - q * q ^ k)‖ * ‖t‖
      ≤ (1 + η) ^ m / ((1 - η) ^ m' * (1 - η)) * ‖t‖ :=
        mul_le_mul_of_nonneg_right
          (div_le_div₀ (pow_nonneg (by linarith) _) hnum hden0 hden) ht0
    _ ≤ ρ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hden0]
      have e : (1 + η) ^ m * ‖t‖ * (1 - η) ^ m ≤ ‖t‖ :=
        calc (1 + η) ^ m * ‖t‖ * (1 - η) ^ m = ((1 + η) ^ m * (1 - η) ^ m) * ‖t‖ := by ring
          _ ≤ 1 * ‖t‖ := mul_le_mul_of_nonneg_right hsq ht0
          _ = ‖t‖ := one_mul _
      have : ‖t‖ ≤ ρ * ((1 - η) ^ m * ((1 - η) ^ m' * (1 - η))) := by rw [← hpowN]; exact hkey
      refine le_of_mul_le_mul_right ?_ hm0
      calc (1 + η) ^ m * ‖t‖ * (1 - η) ^ m ≤ ‖t‖ := e
        _ ≤ ρ * ((1 - η) ^ m * ((1 - η) ^ m' * (1 - η))) := this
        _ = ρ * ((1 - η) ^ m' * (1 - η)) * (1 - η) ^ m := by ring

end QOU.Transcendental.GWPhiLocatedCut
