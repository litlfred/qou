import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The van der Corput second-derivative test (discrete form)

For a real sequence `u` whose second differences lie in `[λ, hλ]` on `[0, N]`,
`‖∑_{n<N} e(u n)‖ ≤ 10 (h N √λ + 1/√λ)`, with `e(x) = exp(2πix)`.

The proof is the classical one. Kusmin–Landau: when the first differences `D` are monotone and stay
in `[k + δ, k + 1 − δ]`, write `e(u_j) = c_j (e(u_{j+1}) − e(u_j))` with
`c_j = 1/(e(D_j) − 1) = −1/2 − (i/2) cot(π D_j)`; the imaginary parts are monotone, so summation by
parts bounds the sum by `2 + 3/(2δ)`. Then split the indices by the integer `k = ⌊D + δ⌋`: on the good
indices of a class Kusmin–Landau applies, the bad ones (`D` within `δ` of `k`) number at most
`2δ/λ + 1`, and there are at most `hλN + 2` classes. Take `δ = √λ`.

Used for the `A^(-2/3)` coefficient `5M/3` of `prop:fcc-site-sum-ball-limit` (bean qou-5m3c).

Archimedean step: T3 vdc2_seq
-/

open Real Complex Finset

namespace QOU.ExpSum

/-- `e(x) = exp(2πix)`. -/
noncomputable def e (x : ℝ) : ℂ := Complex.exp (2 * π * x * Complex.I)

set_option maxHeartbeats 4000000 in
/-- **van der Corput second-derivative test, discrete form.** If the second differences of `u`
lie in `[λ, hλ]` on `[0, N]`, then `‖∑_{n<N} e (u n)‖ ≤ 10 (h N √λ + 1/√λ)`. -/
theorem vdc2_seq (u : ℕ → ℝ) (N : ℕ) (lam h : ℝ) (hl : 0 < lam) (hh : 1 ≤ h)
    (hD : ∀ n, n + 1 < N → lam ≤ (u (n + 2) - u (n + 1)) - (u (n + 1) - u n) ∧
      (u (n + 2) - u (n + 1)) - (u (n + 1) - u n) ≤ h * lam) :
    ‖∑ n ∈ range N, e (u n)‖ ≤ 10 * (h * N * Real.sqrt lam + 1 / Real.sqrt lam) := by
  have norm_e : ∀ (x : ℝ), ‖e x‖ = 1 := by
    intro x
    rw [e, show (2 * π * x * Complex.I : ℂ) = ((2 * π * x : ℝ) : ℂ) * Complex.I by push_cast; ring,
      Complex.norm_exp_ofReal_mul_I]
  have abel_bound : ∀ (c z : ℕ → ℂ) (N : ℕ) (hz : ∀ j, ‖z j‖ = 1) (hrec : ∀ j < N, z j = c j * (z (j + 1) - z j)) (hre : ∀ j < N, (c j).re = -1 / 2) (hmono : ∀ j, j + 1 < N → (c j).im ≤ (c (j + 1)).im) (B : ℝ) (hB0 : 0 ≤ B) (hB : ∀ j < N, |(c j).im| ≤ B), ‖∑ j ∈ range N, z j‖ ≤ 1 + 6 * B := by
    intro c z N hz hrec hre hmono B hB0 hB
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp; linarith
    have e1 : ∑ j ∈ range N, z j = ∑ j ∈ range N, c j • (z (j + 1) - z j) :=
      sum_congr rfl fun j hj => by rw [smul_eq_mul, ← hrec j (mem_range.mp hj)]
    have hG : ∀ n, ∑ i ∈ range n, (z (i + 1) - z i) = z n - z 0 := fun n => sum_range_sub z n
    rw [e1, sum_range_by_parts, hG]
    simp_rw [hG]
    have hz2 : ∀ n, ‖z n - z 0‖ ≤ 2 := fun n => (norm_sub_le _ _).trans (by rw [hz, hz]; norm_num)
    have hdiff : ∀ i, i + 1 < N → ‖c (i + 1) - c i‖ = (c (i + 1)).im - (c i).im := by
      intro i hi
      have hr : (c (i + 1) - c i).re = 0 := by
        rw [Complex.sub_re, hre _ hi, hre _ (by omega)]; ring
      rw [← Complex.re_add_im (c (i + 1) - c i), hr, Complex.ofReal_zero, zero_add, Complex.norm_mul,
        Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, Complex.sub_im,
        abs_of_nonneg (by linarith [hmono i hi])]
    have htel : ∑ i ∈ range (N - 1), ‖c (i + 1) - c i‖ = (c (N - 1)).im - (c 0).im := by
      rw [sum_congr rfl fun i hi => hdiff i (by have := mem_range.mp hi; omega)]
      exact sum_range_sub (fun i => (c i).im) (N - 1)
    have hcN : ‖c (N - 1)‖ ≤ 1 / 2 + B := by
      calc ‖c (N - 1)‖ ≤ |(c (N - 1)).re| + |(c (N - 1)).im| := Complex.norm_le_abs_re_add_abs_im _
        _ ≤ 1 / 2 + B := by rw [hre _ (by omega)]; norm_num; exact hB _ (by omega)
    calc ‖c (N - 1) • (z N - z 0) - ∑ i ∈ range (N - 1), (c (i + 1) - c i) • (z (i + 1) - z 0)‖
        ≤ ‖c (N - 1) • (z N - z 0)‖ + ‖∑ i ∈ range (N - 1), (c (i + 1) - c i) • (z (i + 1) - z 0)‖ :=
          norm_sub_le _ _
      _ ≤ (1 / 2 + B) * 2 + ∑ i ∈ range (N - 1), ‖c (i + 1) - c i‖ * 2 := by
          gcongr
          · rw [norm_smul]; exact mul_le_mul hcN (hz2 _) (norm_nonneg _) (by linarith)
          · refine (norm_sum_le _ _).trans (sum_le_sum fun i _ => ?_)
            rw [norm_smul]; exact mul_le_mul_of_nonneg_left (hz2 _) (norm_nonneg _)
      _ ≤ 1 + 6 * B := by
          rw [← sum_mul, htel]
          have h0 := hB 0 hN; have h1 := hB (N - 1) (by omega)
          rw [abs_le] at h0 h1
          nlinarith
  have e_eq : ∀ (x : ℝ), e x = (Real.cos (2 * π * x) : ℂ) + (Real.sin (2 * π * x) : ℂ) * Complex.I := by
    intro x
    rw [e, show (2 * π * x * Complex.I : ℂ) = ((2 * π * x : ℝ) : ℂ) * Complex.I by push_cast; ring,
      Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  have inv_e_sub_one : ∀ (Δ : ℝ) (hs : Real.sin (π * Δ) ≠ 0), 1 / (e Δ - 1) = -1 / 2 - Complex.I / 2 * ((Real.cos (π * Δ) / Real.sin (π * Δ) : ℝ) : ℂ) := by
    intro Δ hs
    have h2c : Real.cos (2 * π * Δ) = 1 - 2 * Real.sin (π * Δ) ^ 2 := by
      rw [show 2 * π * Δ = 2 * (π * Δ) by ring, Real.cos_two_mul, Real.cos_sq']; ring
    have h2s : Real.sin (2 * π * Δ) = 2 * Real.sin (π * Δ) * Real.cos (π * Δ) := by
      rw [show 2 * π * Δ = 2 * (π * Δ) by ring, Real.sin_two_mul]
    have hpy := Real.sin_sq_add_cos_sq (π * Δ)
    have key : (e Δ - 1) * (-1 / 2 - Complex.I / 2 * ((Real.cos (π * Δ) / Real.sin (π * Δ) : ℝ) : ℂ)) = 1 := by
      rw [e_eq, h2c, h2s]
      generalize Real.sin (π * Δ) = S at *
      generalize Real.cos (π * Δ) = C at *
      apply Complex.ext
      · simp only [Complex.mul_re, Complex.sub_re, Complex.add_re, Complex.ofReal_re, Complex.mul_im,
          Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.one_re, Complex.sub_im, Complex.add_im,
          Complex.one_im, Complex.div_re, Complex.div_im, Complex.neg_re, Complex.neg_im]
        norm_num
        field_simp
        nlinarith [hpy]
      · simp only [Complex.mul_re, Complex.sub_re, Complex.add_re, Complex.ofReal_re, Complex.mul_im,
          Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.one_re, Complex.sub_im, Complex.add_im,
          Complex.one_im, Complex.div_re, Complex.div_im, Complex.neg_re, Complex.neg_im]
        norm_num
        field_simp
        ring
    exact (eq_one_div_of_mul_eq_one_right key).symm
  have sin_pi_ge : ∀ (Δ δ : ℝ) (h0 : 0 ≤ δ) (h1 : δ ≤ Δ) (h2 : Δ ≤ 1 - δ), 2 * δ ≤ Real.sin (π * Δ) := by
    intro Δ δ h0 h1 h2
    have hπ := Real.pi_pos
    rcases le_total Δ (1 / 2) with h | h
    · have := Real.mul_le_sin (x := π * Δ) (by nlinarith) (by nlinarith)
      have e : 2 / π * (π * Δ) = 2 * Δ := by field_simp
      linarith
    · have := Real.mul_le_sin (x := π * (1 - Δ)) (by nlinarith) (by nlinarith)
      have e : 2 / π * (π * (1 - Δ)) = 2 * (1 - Δ) := by field_simp
      have hs : Real.sin (π * (1 - Δ)) = Real.sin (π * Δ) := by
        rw [show π * (1 - Δ) = π - π * Δ by ring, Real.sin_pi_sub]
      linarith
  have cot_le : ∀ (a b : ℝ) (ha : 0 < Real.sin (π * a)) (hb : 0 < Real.sin (π * b)) (hab : a ≤ b) (hb1 : b - a ≤ 1), Real.cos (π * b) / Real.sin (π * b) ≤ Real.cos (π * a) / Real.sin (π * a) := by
    intro a b ha hb hab hb1
    rw [div_le_div_iff₀ hb ha]
    have h := Real.sin_nonneg_of_nonneg_of_le_pi (x := π * (b - a)) (by nlinarith [Real.pi_pos])
      (by nlinarith [Real.pi_pos])
    rw [show π * (b - a) = π * b - π * a by ring, Real.sin_sub] at h
    linarith
  have e_add_int : ∀ (x : ℝ) (k : ℤ), e (x + k) = e x := by
    intro x k
    have h1 : e (k : ℝ) = 1 := by
      rw [e]; convert Complex.exp_int_mul_two_pi_mul_I k using 2; push_cast; ring
    have : e (x + k) = e x * e k := by
      rw [e, e, e, ← Complex.exp_add]; congr 1; push_cast; ring
    rw [this, h1, mul_one]
  have kusmin_landau_seq : ∀ (u : ℕ → ℝ) (s M : ℕ) (k : ℤ) (δ : ℝ) (hδ : 0 < δ) (hr : ∀ j < M, k + δ ≤ u (s + j + 1) - u (s + j) ∧ u (s + j + 1) - u (s + j) ≤ k + 1 - δ) (hm : ∀ j, j + 1 < M → u (s + j + 1) - u (s + j) ≤ u (s + (j + 1) + 1) - u (s + (j + 1))), ‖∑ j ∈ range (M + 1), e (u (s + j))‖ ≤ 2 + 3 / (2 * δ) := by
    intro u s M k δ hδ hr hm
    set Δ : ℕ → ℝ := fun j => u (s + j + 1) - u (s + j) - k with hΔ
    have hΔr : ∀ j < M, δ ≤ Δ j ∧ Δ j ≤ 1 - δ := fun j hj => by
      simp only [hΔ]; constructor <;> linarith [(hr j hj).1, (hr j hj).2]
    have hΔm : ∀ j, j + 1 < M → Δ j ≤ Δ (j + 1) := fun j hj => by
      simp only [hΔ]; linarith [hm j hj]
    have hsin : ∀ j < M, 2 * δ ≤ Real.sin (π * Δ j) := fun j hj =>
      sin_pi_ge _ _ hδ.le (hΔr j hj).1 (hΔr j hj).2
    set z : ℕ → ℂ := fun j => e (u (s + j)) with hz
    set c : ℕ → ℂ := fun j => 1 / (e (Δ j) - 1) with hc
    have hcform : ∀ j < M, c j = -1 / 2 - Complex.I / 2 *
        ((Real.cos (π * Δ j) / Real.sin (π * Δ j) : ℝ) : ℂ) := fun j hj =>
      inv_e_sub_one _ (by linarith [hsin j hj])
    have he_add : ∀ a b : ℝ, e (a + b) = e a * e b := fun a b => by
      rw [e, e, e, ← Complex.exp_add]; congr 1; push_cast; ring
    have hrec : ∀ j < M, z j = c j * (z (j + 1) - z j) := by
      intro j hj
      have hne : e (Δ j) - 1 ≠ 0 := by
        intro h0
        have := hcform j hj
        rw [hc] at this; simp only [h0, div_zero] at this
        have h2 := congrArg Complex.re this
        simp only [Complex.zero_re, Complex.sub_re, Complex.mul_re, Complex.ofReal_re,
          Complex.ofReal_im, Complex.div_re, Complex.I_re, Complex.I_im, Complex.neg_re,
          Complex.one_re, mul_zero, zero_mul, sub_zero] at h2
        norm_num at h2
      have hz1 : z (j + 1) = z j * e (Δ j) := by
        simp only [hz]; rw [← he_add]
        rw [show u (s + (j + 1)) = (u (s + j) + Δ j) + k by simp only [hΔ]; rw [← add_assoc]; ring,
          e_add_int]
      rw [hz1, hc]; field_simp
    have hre : ∀ j < M, (c j).re = -1 / 2 := fun j hj => by
      rw [hcform j hj]; generalize Real.cos (π * Δ j) / Real.sin (π * Δ j) = w; simp
    have him : ∀ j < M, (c j).im = -(1 / 2) * (Real.cos (π * Δ j) / Real.sin (π * Δ j)) :=
      fun j hj => by
        rw [hcform j hj]; generalize Real.cos (π * Δ j) / Real.sin (π * Δ j) = w; simp
    have hmono : ∀ j, j + 1 < M → (c j).im ≤ (c (j + 1)).im := by
      intro j hj
      rw [him j (by omega), him (j + 1) hj]
      have := cot_le (Δ j) (Δ (j + 1)) (by linarith [hsin j (by omega)])
        (by linarith [hsin (j + 1) hj])
        (hΔm j hj) (by linarith [(hΔr j (by omega)).1, (hΔr (j + 1) hj).2])
      linarith
    have hB : ∀ j < M, |(c j).im| ≤ 1 / (4 * δ) := by
      intro j hj
      rw [him j hj, abs_mul, abs_div, abs_of_pos (by linarith [hsin j hj] : 0 < Real.sin (π * Δ j))]
      have hc1 := Real.abs_cos_le_one (π * Δ j)
      have hs := hsin j hj
      have hsp : 0 < Real.sin (π * Δ j) := by linarith
      have h1 : |Real.cos (π * Δ j)| / Real.sin (π * Δ j) ≤ 1 / (2 * δ) := by
        rw [div_le_div_iff₀ hsp (by positivity)]; nlinarith
      calc |-(1 / 2 : ℝ)| * (|Real.cos (π * Δ j)| / Real.sin (π * Δ j))
          ≤ 1 / 2 * (1 / (2 * δ)) := by
            rw [show |-(1 / 2 : ℝ)| = 1 / 2 by norm_num]; gcongr
        _ = 1 / (4 * δ) := by field_simp; ring
    have hab := abel_bound c z M (fun j => norm_e _) hrec hre hmono (1 / (4 * δ)) (by positivity) hB
    rw [sum_range_succ]
    calc ‖∑ j ∈ range M, z j + z M‖ ≤ ‖∑ j ∈ range M, z j‖ + ‖z M‖ := norm_add_le _ _
      _ ≤ (1 + 6 * (1 / (4 * δ))) + 1 := by rw [norm_e]; linarith
      _ = 2 + 3 / (2 * δ) := by field_simp; ring
  have hsq : 0 < Real.sqrt lam := Real.sqrt_pos.2 hl
  have htriv : ‖∑ n ∈ range N, e (u n)‖ ≤ N := by
    refine (norm_sum_le _ _).trans ?_
    simp [norm_e]
  rcases le_or_gt (1 / 4) lam with hbig | hsmall
  · have : (1 / 2 : ℝ) ≤ Real.sqrt lam := by
      rw [show (1 / 2 : ℝ) = Real.sqrt (1 / 4) by
        rw [show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_le_sqrt hbig
    have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
    have h1 : (1 / 2 : ℝ) ≤ h * Real.sqrt lam := by nlinarith
    have h2 := mul_le_mul_of_nonneg_left h1 hN
    have : (N : ℝ) ≤ 10 * (h * N * Real.sqrt lam) := by nlinarith
    have : 0 ≤ 10 * (1 / Real.sqrt lam) := by positivity
    linarith
  set δ := Real.sqrt lam with hδdef
  have hδ2 : δ * δ = lam := Real.mul_self_sqrt hl.le
  have hδh : δ < 1 / 2 := by nlinarith
  set D : ℕ → ℝ := fun n => u (n + 1) - u n with hDdef
  have hgap : ∀ n m, n ≤ m → m < N → (m - n : ℝ) * lam ≤ D m - D n ∧
      D m - D n ≤ (m - n : ℝ) * (h * lam) := by
    intro n m hnm hm
    induction m, hnm using Nat.le_induction with
    | base => simp
    | succ m hnm ih =>
      have := ih (by omega)
      have h2 := hD m (by omega)
      simp only [hDdef] at this ⊢
      push_cast
      constructor <;> nlinarith [h2.1, h2.2, this.1, this.2]
  have hDmono : ∀ n m, n ≤ m → m < N → D n ≤ D m := fun n m h1 h2 => by
    have := (hgap n m h1 h2).1
    have : (0 : ℝ) ≤ (m - n : ℝ) := by
      have := (Nat.cast_le (α := ℝ)).2 h1; linarith
    nlinarith
  set κ : ℕ → ℤ := fun n => ⌊D n + δ⌋ with hκdef
  have hfl : ∀ n, (κ n : ℝ) ≤ D n + δ ∧ D n + δ < κ n + 1 := fun n =>
    ⟨Int.floor_le _, Int.lt_floor_add_one _⟩
  have hκm : ∀ n m, n ≤ m → m < N → κ n ≤ κ m := fun n m h1 h2 =>
    Int.floor_mono (by linarith [hDmono n m h1 h2])
  rcases Nat.eq_zero_or_pos N with hN0 | hNpos
  · subst hN0; simp; positivity
  -- one class `κ = k`
  have hclass : ∀ k : ℤ, ‖∑ n ∈ (range N).filter (fun n => κ n = k), e (u n)‖ ≤ 5 / δ := by
    intro k
    set F := (range N).filter (fun n => κ n = k) with hF
    have hmemF : ∀ n, n ∈ F ↔ n < N ∧ κ n = k := fun n => by simp [hF]
    rw [← Finset.sum_filter_add_sum_filter_not F (fun n => (k : ℝ) + δ ≤ D n)]
    refine (norm_add_le _ _).trans ?_
    -- the good indices: an interval, bounded by Kusmin–Landau
    have hgood : ‖∑ n ∈ F.filter (fun n => (k : ℝ) + δ ≤ D n), e (u n)‖ ≤ 2 + 3 / (2 * δ) := by
      set G := F.filter (fun n => (k : ℝ) + δ ≤ D n) with hG
      by_cases hne : G.Nonempty
      swap
      · rw [Finset.not_nonempty_iff_eq_empty.1 hne]; simp; positivity
      have hmemG : ∀ n, n ∈ G ↔ n < N ∧ κ n = k ∧ (k : ℝ) + δ ≤ D n := fun n => by
        rw [hG, Finset.mem_filter, hmemF, and_assoc]
      set a := G.min' hne
      set b := G.max' hne
      have ha := (hmemG a).1 (G.min'_mem hne)
      have hb := (hmemG b).1 (G.max'_mem hne)
      have hab : a ≤ b := G.min'_le _ (G.max'_mem hne)
      have hGI : G = Finset.Ico a (b + 1) := by
        ext n
        rw [Finset.mem_Ico]
        constructor
        · intro hn; exact ⟨G.min'_le _ hn, Nat.lt_succ_of_le (G.le_max' _ hn)⟩
        · rintro ⟨h1, h2⟩
          have h2' : n ≤ b := Nat.le_of_lt_succ h2
          refine (hmemG n).2 ⟨by omega, le_antisymm ?_ ?_, ?_⟩
          · rw [← hb.2.1]; exact hκm n b h2' hb.1
          · rw [← ha.2.1]; exact hκm a n h1 (by omega)
          · linarith [ha.2.2, hDmono a n h1 (by omega)]
      rw [hGI, Finset.sum_Ico_eq_sum_range, show b + 1 - a = (b - a) + 1 by omega]
      refine kusmin_landau_seq u a (b - a) k δ hsq ?_ ?_
      · intro j hj
        have hm : a + j ∈ G := by rw [hGI, Finset.mem_Ico]; omega
        have := (hmemG _).1 hm
        have hf := hfl (a + j)
        rw [this.2.1] at hf
        have e1 : u (a + j + 1) - u (a + j) = D (a + j) := rfl
        rw [e1]; constructor <;> linarith [this.2.2, hf.2]
      · intro j hj
        have e1 : u (a + j + 1) - u (a + j) = D (a + j) := rfl
        have e2 : u (a + (j + 1) + 1) - u (a + (j + 1)) = D (a + (j + 1)) := rfl
        rw [e1, e2]; exact hDmono _ _ (by omega) (by omega)
    -- the bad indices: few of them
    have hbad : ‖∑ n ∈ F.filter (fun n => ¬ ((k : ℝ) + δ ≤ D n)), e (u n)‖ ≤ 2 / δ + 1 := by
      set B := F.filter (fun n => ¬ ((k : ℝ) + δ ≤ D n)) with hB
      refine (norm_sum_le _ _).trans ?_
      simp only [norm_e, Finset.sum_const, nsmul_eq_mul, mul_one]
      by_cases hne : B.Nonempty
      swap
      · rw [Finset.not_nonempty_iff_eq_empty.1 hne]; simp; positivity
      have hmemB : ∀ n, n ∈ B ↔ n < N ∧ κ n = k ∧ ¬ ((k : ℝ) + δ ≤ D n) := fun n => by
        rw [hB, Finset.mem_filter, hmemF, and_assoc]
      set a := B.min' hne
      set b := B.max' hne
      have ha := (hmemB a).1 (B.min'_mem hne)
      have hb := (hmemB b).1 (B.max'_mem hne)
      have hab : a ≤ b := B.min'_le _ (B.max'_mem hne)
      have hsub : B ⊆ Finset.Icc a b := fun n hn =>
        Finset.mem_Icc.2 ⟨B.min'_le _ hn, B.le_max' _ hn⟩
      have hcard : (B.card : ℝ) ≤ (b - a : ℕ) + 1 := by
        have := Finset.card_le_card hsub
        rw [Nat.card_Icc] at this
        have : B.card ≤ (b - a) + 1 := by omega
        exact_mod_cast this
      have hfa := hfl a
      rw [ha.2.1] at hfa
      have hg := (hgap a b hab hb.1).1
      have hba : ((b - a : ℕ) : ℝ) = (b : ℝ) - a := by push_cast [Nat.cast_sub hab]; ring
      have hlt : ((b - a : ℕ) : ℝ) * lam < 2 * δ := by
        rw [hba]; push_neg at hb; linarith [hb.2.2, hfa.1]
      have : ((b - a : ℕ) : ℝ) ≤ 2 / δ := by
        rw [le_div_iff₀ hsq]; rw [← hδ2] at hlt; nlinarith
      linarith
    have : 2 + 3 / (2 * δ) + (2 / δ + 1) ≤ 5 / δ := by
      rw [show 5 / δ = 3 / (2 * δ) + 2 / δ + 3 / (2 * δ) by field_simp; ring]
      have : 3 ≤ 3 / (2 * δ) := by rw [le_div_iff₀ (by positivity)]; nlinarith
      linarith
    linarith
  -- assemble over the classes
  set K0 := κ 0
  set K1 := κ (N - 1)
  have hmaps : ∀ n ∈ range N, κ n ∈ Finset.Icc K0 K1 := fun n hn => by
    rw [Finset.mem_range] at hn
    exact Finset.mem_Icc.2 ⟨hκm 0 n (Nat.zero_le _) hn, hκm n (N - 1) (by omega) (by omega)⟩
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  refine (norm_sum_le _ _).trans ?_
  refine (Finset.sum_le_sum (fun k _ => hclass k)).trans ?_
  rw [Finset.sum_const, nsmul_eq_mul, Int.card_Icc]
  have hK : K0 ≤ K1 := hκm 0 (N - 1) (Nat.zero_le _) (by omega)
  have hcardR : (((K1 + 1 - K0).toNat : ℕ) : ℝ) = (K1 : ℝ) + 1 - K0 := by
    have hnn : (0 : ℤ) ≤ K1 + 1 - K0 := by omega
    have h' : (((K1 + 1 - K0).toNat : ℕ) : ℤ) = K1 + 1 - K0 := Int.toNat_of_nonneg hnn
    calc (((K1 + 1 - K0).toNat : ℕ) : ℝ) = ((((K1 + 1 - K0).toNat : ℕ) : ℤ) : ℝ) := by norm_cast
      _ = _ := by rw [h']; push_cast; ring
  rw [hcardR]
  have h0 := hfl 0
  have h1 := hfl (N - 1)
  have hg := (hgap 0 (N - 1) (Nat.zero_le _) (by omega)).2
  have hN1 : ((N - 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast Nat.sub_le N 1
  have hKK : (K1 : ℝ) + 1 - K0 ≤ h * lam * N + 2 := by
    have : ((N - 1 : ℕ) : ℝ) - ((0 : ℕ) : ℝ) ≤ N := by simp
    have hhl : 0 ≤ h * lam := by positivity
    nlinarith
  calc ((K1 : ℝ) + 1 - K0) * (5 / δ) ≤ (h * lam * N + 2) * (5 / δ) := by gcongr
    _ = 5 * (h * N * δ) + 10 / δ := by rw [← hδ2]; field_simp; ring
    _ ≤ 10 * (h * N * δ + 1 / δ) := by
      have : 0 ≤ h * N * δ := by positivity
      rw [show 10 * (h * N * δ + 1 / δ) = 10 * (h * N * δ) + 10 / δ by ring]; linarith

end QOU.ExpSum
