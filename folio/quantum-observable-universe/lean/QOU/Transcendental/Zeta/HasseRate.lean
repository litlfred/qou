import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
/-!
# The Hasse series converges at the explicit rate `C/(N+1)`, for every `s`

Archimedean step: T2 QOU.Transcendental.Zeta.HasseRate.norm_tsum_sub_partial_le

For every complex `s` there is a constant `C` with
`‖Σ_n 2^{−n−1} Δ_n(s) − Σ_{n<N} 2^{−n−1} Δ_n(s)‖ ≤ C/(N+1)` for every `N`. With
`QOU.Core.CutLimit.convergesTo_of_rate`, the real and imaginary parts of the Hasse value are
located cuts with this modulus, not an ε–N limit.

**The constant.** Fix `k` with `Re s + k > 2`, and let `M_i = ∏_{l<k}‖s+l‖ · (i+1)^{−(Re s+k)}`,
Sondow's bound on `b_i(s) = Δ_k (l ↦ (i+1+l)^{−s})`. The tail from `N = J + k` on is at most
`2^{−k} Σ_{j ≥ J} u_j`, `u_j = 2^{−j−1} Σ_{i≤j} C(j,i) M_i` (`norm_term_le`). The weight
identity `(j+1) C(j,i) = (i+1) C(j+1,i+1)` makes `(j+1) u_j` twice the Euler transform of
`m_i = i M_{i−1}`, which is summable because `Re s + k > 2`; call its sum `V`. Then
`Σ_{j≥J} u_j ≤ V/(J+1)` and `C = (k+1) V + k T`, with `T` the absolute sum of the series
(covering `N < k`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.HasseRate

open QOU.Transcendental.Zeta.HasseConvergence Finset

/-- **The explicit rate.** For every `s` there is `C` with
`‖Σ_n 2^{−n−1} Δ_n(s) − Σ_{n<N} 2^{−n−1} Δ_n(s)‖ ≤ C/(N+1)` for all `N`. -/
theorem norm_tsum_sub_partial_le (s : ℂ) : ∃ C : ℝ, ∀ N : ℕ,
    ‖(∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s)
        - ∑ n ∈ range N, (1 / 2 : ℂ) ^ (n + 1) * delta n s‖ ≤ C / ((N : ℝ) + 1) := by
  obtain ⟨k, hk⟩ := exists_nat_gt (2 - s.re)
  set c : ℝ := s.re + k with hc
  set P : ℝ := ∏ l ∈ range k, ‖s + l‖ with hP
  have hP0 : 0 ≤ P := prod_nonneg fun _ _ => norm_nonneg _
  set M : ℕ → ℝ := fun i => P * ((i : ℝ) + 1) ^ (-c) with hM
  have hM0 : ∀ i, 0 ≤ M i := fun i => mul_nonneg hP0 (by positivity)
  set f : ℕ → ℂ := fun n => (1 / 2 : ℂ) ^ (n + 1) * delta n s with hf
  set u : ℕ → ℝ := fun j => (1 / 2 : ℝ) ^ (j + 1) *
    ∑ i ∈ range (j + 1), (j.choose i : ℝ) * M i with hu
  have hu0 : ∀ j, 0 ≤ u j := fun j => mul_nonneg (by positivity)
    (sum_nonneg fun i _ => mul_nonneg (by positivity) (hM0 i))
  -- `m_i = i M_{i−1} = P i^{1−c}` is summable
  set m : ℕ → ℝ := fun i => P * (i : ℝ) ^ (1 - c) with hm
  have hm0 : ∀ i, 0 ≤ m i := fun i => mul_nonneg hP0 (by positivity)
  have hms : Summable m := (Real.summable_nat_rpow.2 (by linarith)).mul_left P
  have hmM : ∀ i : ℕ, m (i + 1) = ((i : ℝ) + 1) * M i := fun i => by
    simp only [hm, hM]
    have hpos : (0 : ℝ) < (i : ℝ) + 1 := by positivity
    push_cast
    rw [show (1 : ℝ) - c = 1 + -c by ring, Real.rpow_add hpos, Real.rpow_one]
    ring
  have hm00 : m 0 = 0 := by
    simp only [hm, CharP.cast_eq_zero]
    rw [Real.zero_rpow (by linarith), mul_zero]
  -- Euler's transform of `m` is summable
  set E : ℕ → ℝ := fun n => (1 / 2 : ℝ) ^ (n + 1) * ∑ i ∈ range (n + 1), (n.choose i : ℝ) * m i
    with hE
  have hEs : Summable E := by
    have hMs : Summable fun i : ℕ => ‖(-1 : ℂ) ^ i * (m i : ℂ)‖ := hms.congr fun i => by
      rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_real,
        Real.norm_eq_abs, abs_of_nonneg (hm0 i)]
    have hterm : ∀ j : ℕ, (1 / 2 : ℂ) ^ (j + 1) *
        QOU.Core.NewtonDifference.fwdDiff j (fun i => (-1 : ℂ) ^ i * (m i : ℂ)) = ((E j : ℝ) : ℂ) := by
      intro j
      simp only [hE]
      rw [QOU.Core.NewtonDifference.fwdDiff]
      push_cast
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      have : (-1 : ℂ) ^ i * (-1 : ℂ) ^ i = 1 := by rw [← mul_pow]; norm_num
      linear_combination ((1 / 2 : ℂ) ^ (j + 1) * (j.choose i : ℂ) * (m i : ℂ)) * this
    have h := (QOU.Transcendental.Core.EulerTransform.hasSum_euler hMs).summable
    simp only [hterm] at h
    exact Complex.summable_ofReal.1 h
  -- the weight identity: `(j+1) u_j = 2 E_{j+1}`
  set v : ℕ → ℝ := fun j => ((j : ℝ) + 1) * u j with hv
  have hvE : ∀ j, v j = 2 * E (j + 1) := fun j => by
    simp only [hv, hu, hE]
    rw [sum_range_succ' _ (j + 1), hm00, mul_zero, add_zero, Finset.mul_sum, Finset.mul_sum,
      Finset.mul_sum, Finset.mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [hmM]
    have hc' : ((j + 1).choose (i + 1) : ℝ) * ((i : ℝ) + 1) = ((j : ℝ) + 1) * (j.choose i : ℝ) := by
      have := congrArg (fun x : ℕ => (x : ℝ)) (Nat.add_one_mul_choose_eq j i)
      push_cast at this; linarith
    rw [pow_succ]
    linear_combination (-(1 / 2 : ℝ) ^ (j + 1) * M i) * hc'
  have hvs : Summable v := ((summable_nat_add_iff 1).2 hEs).mul_left 2 |>.congr fun j => (hvE j).symm
  have hv0 : ∀ j, 0 ≤ v j := fun j => mul_nonneg (by positivity) (hu0 j)
  have huv : ∀ j, u j ≤ v j := fun j => by
    simp only [hv]; nlinarith [hu0 j, (Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have hus : Summable u := hvs.of_nonneg_of_le hu0 huv
  -- the terms are absolutely summable
  have hb : ∀ i, ‖tailTerm k s i‖ ≤ M i := fun i => norm_tailTerm_le k (by linarith) i
  have hfk : ∀ j, ‖f (j + k)‖ ≤ (1 / 2 : ℝ) ^ k * u j := fun j => norm_term_le k hb j
  have hFs : Summable fun n => ‖f n‖ :=
    (summable_nat_add_iff k).1 ((hus.mul_left _).of_nonneg_of_le (fun _ => norm_nonneg _) hfk)
  set V : ℝ := ∑' j, v j with hVdef
  set T : ℝ := ∑' n, ‖f n‖ with hTdef
  have hV0 : 0 ≤ V := tsum_nonneg hv0
  have hT0 : 0 ≤ T := tsum_nonneg fun _ => norm_nonneg _
  have hFtail : ∀ N, ∑' j, ‖f (j + N)‖ ≤ T := fun N => by
    rw [hTdef, ← hFs.sum_add_tsum_nat_add N]
    linarith [sum_nonneg fun n (_ : n ∈ range N) => norm_nonneg (f n)]
  have hvtail : ∀ J, ∑' j, v (j + J) ≤ V := fun J => by
    rw [hVdef, ← hvs.sum_add_tsum_nat_add J]
    linarith [sum_nonneg fun n (_ : n ∈ range J) => hv0 n]
  have hvu : ∀ j, v j = ((j : ℝ) + 1) * u j := fun j => rfl
  clear_value V T v E m u M
  refine ⟨((k : ℝ) + 1) * V + k * T, fun N => ?_⟩
  have hN1 : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  -- the error is the tail
  have herr : (∑' n, f n) - ∑ n ∈ range N, f n = ∑' j, f (j + N) := by
    rw [← hFs.of_norm.sum_add_tsum_nat_add N]; ring
  have htail : ‖∑' j, f (j + N)‖ ≤ ∑' j, ‖f (j + N)‖ :=
    norm_tsum_le_tsum_norm ((summable_nat_add_iff N).2 hFs)
  simp only [hf] at herr
  rw [herr]
  refine htail.trans ?_
  rw [le_div_iff₀ hN1]
  rcases lt_or_ge N k with hNk | hNk
  · -- `N < k`: the tail is at most `T`
    have h1 := hFtail N
    have h2 : (N : ℝ) + 1 ≤ k := by exact_mod_cast hNk
    nlinarith [mul_nonneg (by positivity : (0 : ℝ) ≤ (k : ℝ) + 1) hV0]
  · -- `N = J + k`: the tail is at most `V/(J+1)`
    obtain ⟨J, rfl⟩ : ∃ J, N = J + k := ⟨N - k, by omega⟩
    have hJ1 : (0 : ℝ) < (J : ℝ) + 1 := by positivity
    have hstep : ∀ j, ‖f (j + (J + k))‖ ≤ v (j + J) / ((J : ℝ) + 1) := fun j => by
      rw [show j + (J + k) = (j + J) + k by omega]
      refine (hfk (j + J)).trans ?_
      rw [le_div_iff₀ hJ1, hvu]
      have hjJ : (J : ℝ) + 1 ≤ ((j + J : ℕ) : ℝ) + 1 := by
        push_cast; linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
      have hk1 : (1 / 2 : ℝ) ^ k ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
      have hk0 : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ k := by positivity
      have hu' := hu0 (j + J)
      have hA : (1 / 2 : ℝ) ^ k * u (j + J) ≤ u (j + J) := by nlinarith
      have hB : u (j + J) * ((J : ℝ) + 1) ≤ u (j + J) * (((j + J : ℕ) : ℝ) + 1) :=
        mul_le_mul_of_nonneg_left hjJ hu'
      have hC : (1 / 2 : ℝ) ^ k * u (j + J) * ((J : ℝ) + 1) ≤ u (j + J) * ((J : ℝ) + 1) :=
        mul_le_mul_of_nonneg_right hA hJ1.le
      linarith
    have h1 : ∑' j, ‖f (j + (J + k))‖ ≤ V / ((J : ℝ) + 1) := by
      have hs1 : Summable fun j => ‖f (j + (J + k))‖ :=
        (summable_nat_add_iff (f := fun n => ‖f n‖) (J + k)).2 hFs
      have hs2 : Summable fun j => v (j + J) := (summable_nat_add_iff (f := v) J).2 hvs
      refine (Summable.tsum_le_tsum hstep hs1 (hs2.div_const _)).trans ?_
      rw [tsum_div_const]
      exact div_le_div_of_nonneg_right (hvtail J) hJ1.le
    have h2 : ((J + k : ℕ) : ℝ) + 1 ≤ ((k : ℝ) + 1) * ((J : ℝ) + 1) := by
      have hJk : (0 : ℝ) ≤ (J : ℝ) * k := mul_nonneg (Nat.cast_nonneg J) (Nat.cast_nonneg k)
      push_cast; linarith
    have h3 : V / ((J : ℝ) + 1) * (((J + k : ℕ) : ℝ) + 1) ≤ ((k : ℝ) + 1) * V := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hJ1]
      calc V * (((J + k : ℕ) : ℝ) + 1) ≤ V * (((k : ℝ) + 1) * ((J : ℝ) + 1)) :=
            mul_le_mul_of_nonneg_left h2 hV0
        _ = ((k : ℝ) + 1) * V * ((J : ℝ) + 1) := by ring
    have h4 : 0 ≤ (k : ℝ) * T := mul_nonneg (Nat.cast_nonneg k) hT0
    exact (mul_le_mul_of_nonneg_right h1 (by positivity)).trans
      (h3.trans (le_add_of_nonneg_right h4))

end QOU.Transcendental.Zeta.HasseRate
