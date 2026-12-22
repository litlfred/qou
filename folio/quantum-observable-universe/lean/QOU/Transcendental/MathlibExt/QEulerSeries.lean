import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.QRothe

/-!
# MathlibExt.QEulerSeries — Euler's two `q`-series and the Jackson sum

Over any complete normed field, for `‖q‖ < 1`:

* `pochInf_eq_tsum_eulerTerm`: `(z;q)_∞ = Σ (−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n` for every `z`,
  the infinite form of Rothe's theorem (`QOU.Core.QRothe.rothe`);
* `pochInf_mul_tsum_recTerm`: `(z;q)_∞ · Σ zⁿ/(q;q)_n = 1` for `‖z‖ < 1`;
* `hasSum_jackson`: `Σ zⁿ (q^{n+1};q)_∞ = (q;q)_∞/(z;q)_∞` for `‖z‖ < 1`, which at `z = q^x` is
  the Jackson integral of the `q`-Gamma function (place 3 of the `q`-Gamma plan, issue #11976).

Both series satisfy a first-order `q`-difference equation, term by term; iterating it `N` times
and letting `N → ∞` gives the product. The base field may be real, complex or `p`-adic.

Archimedean step: T2 pochInf_mul_tsum_recTerm

-- Ref: [gasper-rahman2004] G. Gasper, M. Rahman, *Basic Hypergeometric Series*, 2nd ed.,
--   CUP 2004, §1.3 (Euler's identities) and §1.10–1.11 (the `q`-Gamma function, Jackson integral).
-/

set_option autoImplicit false
namespace MathlibExt.QEulerSeries
open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]

/-- `(z;q)_∞ = ∏_{n ≥ 0} (1 − z qⁿ)`. -/
noncomputable def pochInf (q z : 𝕜) : 𝕜 := ∏' n : ℕ, (1 - z * q ^ n)

/-- The `n`-th term `zⁿ/(q;q)_n`. -/
noncomputable def recTerm (q z : 𝕜) (n : ℕ) : 𝕜 := z ^ n / qPoch q n

/-- The `n`-th term `(−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n`. -/
noncomputable def eulerTerm (q z : 𝕜) (n : ℕ) : 𝕜 := (-1) ^ n * q ^ tri n * z ^ n / qPoch q n

theorem one_sub_pow_ne_zero {q : 𝕜} (hq : ‖q‖ < 1) (n : ℕ) : 1 - q ^ (n + 1) ≠ 0 := by
  intro h
  have h1 : ‖q ^ (n + 1)‖ = 1 := by rw [← sub_eq_zero.mp h, norm_one]
  rw [norm_pow] at h1
  exact absurd h1 (pow_lt_one₀ (norm_nonneg q) hq (Nat.succ_ne_zero n)).ne

theorem qPoch_succ (q : 𝕜) (n : ℕ) : qPoch q (n + 1) = qPoch q n * (1 - q ^ (n + 1)) := by
  simp [qPoch, prod_range_succ]

theorem qPoch_ne_zero {q : 𝕜} (hq : ‖q‖ < 1) (n : ℕ) : qPoch q n ≠ 0 :=
  prod_ne_zero_iff.mpr fun i _ => one_sub_pow_ne_zero hq i

theorem tendsto_norm_one_sub {q : 𝕜} (hq : ‖q‖ < 1) :
    Tendsto (fun n : ℕ => ‖1 - q ^ (n + 1)‖) atTop (𝓝 1) := by
  have h := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).comp (tendsto_add_atTop_nat 1)
  simpa using (h.const_sub (1 : 𝕜)).norm

/-- A sequence with `a (n+1) (1 − q^{n+1}) = u n · a n` and `u n → 0` in norm below 1 is summable. -/
theorem summable_of_step [CompleteSpace 𝕜] {q : 𝕜} (hq : ‖q‖ < 1) {a u : ℕ → 𝕜} {l : ℝ} (hl : l < 1)
    (hu : Tendsto (fun n => ‖u n‖) atTop (𝓝 l))
    (h : ∀ n, a (n + 1) * (1 - q ^ (n + 1)) = u n * a n) : Summable fun n => ‖a n‖ := by
  obtain ⟨r, hlr, hr1⟩ := exists_between hl
  have hlim : Tendsto (fun n => r * ‖1 - q ^ (n + 1)‖) atTop (𝓝 r) := by
    simpa using (tendsto_norm_one_sub hq).const_mul r
  refine summable_of_ratio_norm_eventually_le (r := r) hr1 ?_
  filter_upwards [hu.eventually_lt hlim hlr] with n hn
  have hpos : 0 < ‖1 - q ^ (n + 1)‖ := norm_pos_iff.mpr (one_sub_pow_ne_zero hq n)
  have h1 : ‖a (n + 1)‖ * ‖1 - q ^ (n + 1)‖ = ‖u n‖ * ‖a n‖ := by
    rw [← norm_mul, h, norm_mul]
  rw [norm_norm, norm_norm]
  refine le_of_mul_le_mul_right ?_ hpos
  rw [h1]
  nlinarith [mul_le_mul_of_nonneg_right hn.le (norm_nonneg (a n))]

theorem recTerm_step {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) (n : ℕ) :
    recTerm q z (n + 1) * (1 - q ^ (n + 1)) = z * recTerm q z n := by
  have h1 := qPoch_ne_zero hq n
  have h2 := one_sub_pow_ne_zero hq n
  rw [recTerm, recTerm, qPoch_succ]
  field_simp
  ring

theorem eulerTerm_step {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) (n : ℕ) :
    eulerTerm q z (n + 1) * (1 - q ^ (n + 1)) = -(z * q ^ n) * eulerTerm q z n := by
  have h1 := qPoch_ne_zero hq n
  have h2 := one_sub_pow_ne_zero hq n
  rw [eulerTerm, eulerTerm, qPoch_succ, tri_succ]
  field_simp
  ring

theorem recTerm_scale (q z c : 𝕜) (n : ℕ) : recTerm q (z * c) n = c ^ n * recTerm q z n := by
  rw [recTerm, recTerm, mul_pow]; ring

theorem eulerTerm_scale (q z c : 𝕜) (n : ℕ) : eulerTerm q (z * c) n = c ^ n * eulerTerm q z n := by
  rw [eulerTerm, eulerTerm, mul_pow]; ring

variable [CompleteSpace 𝕜]

theorem summable_recTerm {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    Summable fun n => ‖recTerm q z n‖ :=
  summable_of_step hq hz tendsto_const_nhds (recTerm_step hq z)

theorem summable_eulerTerm {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) :
    Summable fun n => ‖eulerTerm q z n‖ := by
  refine summable_of_step (l := 0) hq one_pos ?_ (eulerTerm_step hq z)
  simpa using ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul z).norm

/-- A series `S(w) = Σ cⁿ-scaled terms`, evaluated along `w = z qᴺ`, tends to its constant term. -/
theorem tendsto_scaled {q : 𝕜} (hq : ‖q‖ < 1) {a : ℕ → 𝕜} (ha : Summable fun n => ‖a n‖) :
    Tendsto (fun N : ℕ => ∑' n, (q ^ N) ^ n * a n) atTop (𝓝 (a 0)) := by
  have h := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
    (f := fun N n => (q ^ N) ^ n * a n) (g := fun n => if n = 0 then a 0 else 0) ha ?_ ?_
  · simpa using h
  · intro n
    rcases n with _ | n
    · simp
    · have h0 := ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).pow (n + 1)).mul_const (a (n + 1))
      simpa using h0
  · refine Eventually.of_forall fun N n => ?_
    rw [norm_mul, norm_pow, norm_pow]
    exact mul_le_of_le_one_left (norm_nonneg _)
      (pow_le_one₀ (by positivity) (pow_le_one₀ (norm_nonneg q) hq.le))

theorem tendsto_cPoch {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) :
    Tendsto (fun N => cPoch q z N) atTop (𝓝 (pochInf q z)) := by
  have hs : Summable fun n : ℕ => ‖-(z * q ^ n)‖ := by
    simp only [norm_neg, norm_mul, norm_pow]
    exact (summable_geometric_of_lt_one (norm_nonneg q) hq).mul_left _
  have hm : Multipliable fun n : ℕ => (1 - z * q ^ n) := by
    simpa [sub_eq_add_neg] using multipliable_one_add_of_summable hs
  exact hm.tendsto_prod_tprod_nat

/-- `(1 − z) Σ zⁿ/(q;q)_n = Σ (zq)ⁿ/(q;q)_n`. -/
theorem tsum_recTerm_shift {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    (1 - z) * ∑' n, recTerm q z n = ∑' n, recTerm q (z * q) n := by
  have hs := (summable_recTerm hq hz).of_norm
  have hzq : ‖z * q‖ < 1 := by
    rw [norm_mul]; exact mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg z) hz hq.le
  have hs' := (summable_recTerm hq hzq).of_norm
  have h1 : ∑' n, (recTerm q z n - recTerm q (z * q) n) = z * ∑' n, recTerm q z n := by
    rw [(hs.sub hs').tsum_eq_zero_add, ← tsum_mul_left]
    simp only [recTerm_scale, pow_zero, one_mul, sub_self, zero_add]
    refine tsum_congr fun n => ?_
    rw [← recTerm_step hq z n]; ring
  rw [hs.tsum_sub hs'] at h1
  linear_combination h1

/-- `Σ (−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n = (1 − z) Σ (−1)ⁿ q^{n(n−1)/2} (zq)ⁿ/(q;q)_n`. -/
theorem tsum_eulerTerm_shift {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) :
    ∑' n, eulerTerm q z n = (1 - z) * ∑' n, eulerTerm q (z * q) n := by
  have hs := (summable_eulerTerm hq z).of_norm
  have hs' := (summable_eulerTerm hq (z * q)).of_norm
  have h1 : ∑' n, (eulerTerm q z n - eulerTerm q (z * q) n) =
      -z * ∑' n, eulerTerm q (z * q) n := by
    rw [(hs.sub hs').tsum_eq_zero_add, ← tsum_mul_left]
    simp only [eulerTerm_scale, pow_zero, one_mul, sub_self, zero_add]
    refine tsum_congr fun n => ?_
    linear_combination eulerTerm_step hq z n
  rw [hs.tsum_sub hs'] at h1
  linear_combination h1

/-- **Euler's second series**: `(z;q)_∞ · Σ zⁿ/(q;q)_n = 1` for `‖q‖, ‖z‖ < 1`. -/
theorem pochInf_mul_tsum_recTerm {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    pochInf q z * ∑' n, recTerm q z n = 1 := by
  have hN : ∀ N, cPoch q z N * ∑' n, recTerm q z n = ∑' n, (q ^ N) ^ n * recTerm q z n := by
    intro N
    induction N with
    | zero => simp [cPoch]
    | succ N ih =>
      have hz' : ‖z * q ^ N‖ < 1 := by
        rw [norm_mul, norm_pow]
        exact mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg z) hz
          (pow_le_one₀ (norm_nonneg q) hq.le)
      have h := tsum_recTerm_shift hq hz'
      simp only [recTerm_scale q z, mul_assoc z, ← pow_succ] at h
      rw [cPoch_succ, mul_right_comm, ih, ← h]; ring
  have h1 := (tendsto_cPoch hq z).mul_const (∑' n, recTerm q z n)
  simp only [hN] at h1
  have h2 := tendsto_scaled hq (summable_recTerm hq hz)
  have h3 : recTerm q z 0 = 1 := by simp [recTerm, qPoch]
  rw [h3] at h2
  exact tendsto_nhds_unique h1 h2

/-- **Euler's first series**: `(z;q)_∞ = Σ (−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n` for `‖q‖ < 1`, all `z`. -/
theorem pochInf_eq_tsum_eulerTerm {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) :
    pochInf q z = ∑' n, eulerTerm q z n := by
  have hN : ∀ N, ∑' n, eulerTerm q z n = cPoch q z N * ∑' n, (q ^ N) ^ n * eulerTerm q z n := by
    intro N
    induction N with
    | zero => simp [cPoch]
    | succ N ih =>
      have h := tsum_eulerTerm_shift hq (z * q ^ N)
      simp only [eulerTerm_scale q z, mul_assoc z, ← pow_succ] at h
      rw [cPoch_succ, ih, h]; ring
  have h2 := tendsto_scaled hq (summable_eulerTerm hq z)
  have h3 : eulerTerm q z 0 = 1 := by simp [eulerTerm, qPoch, tri]
  rw [h3] at h2
  have h1 := (tendsto_cPoch hq z).mul h2
  simp only [← hN, mul_one] at h1
  exact tendsto_nhds_unique h1 tendsto_const_nhds

theorem pochInf_ne_zero {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) : pochInf q z ≠ 0 :=
  left_ne_zero_of_mul_eq_one (pochInf_mul_tsum_recTerm hq hz)

theorem pochInf_shift {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) :
    pochInf q z = (1 - z) * pochInf q (z * q) := by
  rw [pochInf_eq_tsum_eulerTerm hq, pochInf_eq_tsum_eulerTerm hq, tsum_eulerTerm_shift hq]

/-- `(q;q)_∞ = (q;q)_n (q^{n+1};q)_∞`. -/
theorem pochInf_self_split {q : 𝕜} (hq : ‖q‖ < 1) (n : ℕ) :
    pochInf q q = qPoch q n * pochInf q (q ^ (n + 1)) := by
  induction n with
  | zero => simp [qPoch]
  | succ n ih =>
    rw [ih, pochInf_shift hq (q ^ (n + 1)), qPoch_succ, ← pow_succ]; ring

/-- **The Jackson sum equals the product**:
`Σ_n zⁿ (q^{n+1};q)_∞ = (q;q)_∞ / (z;q)_∞` for `‖q‖, ‖z‖ < 1`. At `z = q^x` the left side is the
Jackson integral of `Γ_q(x)`, up to the factor `(1 − q)^{1−x}`. -/
theorem hasSum_jackson {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    HasSum (fun n => z ^ n * pochInf q (q ^ (n + 1))) (pochInf q q / pochInf q z) := by
  have h := (summable_recTerm hq hz).of_norm.hasSum.mul_left (pochInf q q)
  have h1 : pochInf q q * ∑' n, recTerm q z n = pochInf q q / pochInf q z := by
    rw [eq_div_iff (pochInf_ne_zero hq hz), mul_assoc, mul_comm (∑' n, _),
      pochInf_mul_tsum_recTerm hq hz, mul_one]
  rw [h1] at h
  refine h.congr_fun fun n => ?_
  have := qPoch_ne_zero hq n
  rw [pochInf_self_split hq n, recTerm]; field_simp

/-- `1/(z;q)_∞ = Σ zⁿ/(q;q)_n`. -/
theorem inv_pochInf {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    (pochInf q z)⁻¹ = ∑' n, recTerm q z n :=
  inv_eq_of_mul_eq_one_right (pochInf_mul_tsum_recTerm hq hz)

omit [CompleteSpace 𝕜] in
/-- `‖zⁿ/(q;q)_n‖` grows with `‖z‖`. -/
theorem norm_recTerm_mono (q : 𝕜) {z w : 𝕜} (h : ‖z‖ ≤ ‖w‖) (n : ℕ) :
    ‖recTerm q z n‖ ≤ ‖recTerm q w n‖ := by
  rw [recTerm, recTerm, norm_div, norm_div, norm_pow, norm_pow]
  exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg z) h n) (norm_nonneg _)

/-- `1/(z;q)_∞` is bounded on `‖z‖ ≤ ‖w‖ < 1` by the majorant series at `w`. -/
theorem norm_inv_pochInf_le {q z w : 𝕜} (hq : ‖q‖ < 1) (hw : ‖w‖ < 1) (h : ‖z‖ ≤ ‖w‖) :
    ‖(pochInf q z)⁻¹‖ ≤ ∑' n, ‖recTerm q w n‖ := by
  have hz : ‖z‖ < 1 := h.trans_lt hw
  have s1 : Summable fun n => ‖recTerm q z n‖ := summable_recTerm hq hz
  have s2 : Summable fun n => ‖recTerm q w n‖ := summable_recTerm hq hw
  rw [inv_pochInf hq hz]
  exact (norm_tsum_le_tsum_norm s1).trans (Summable.tsum_le_tsum (norm_recTerm_mono q h) s1 s2)

end MathlibExt.QEulerSeries
