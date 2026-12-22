import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import QOU.Transcendental.MathlibExt.QEulerSeries

/-!
# MathlibExt.QGammaClassicalLimit — `Γ_q(x) → Γ(x)` as `q → 1⁻`

For real `x > 0` (place 4c of the `q`-Gamma plan, issue #11976).

* `qGammaReal_logConvex`: `Γ_q` is log-convex, by Hölder's inequality on the Jackson sum, whose
  weights `(q^{n+1};q)_∞` are positive.
* `stage_bounds`: log-convexity and `Γ_q(x+1) = [x]_q Γ_q(x)` put `Γ_q(x)`, `0 < x < 1`, between
  two finite expressions in `q`-brackets, for each `n`.
* `tendsto_qGammaReal`: the brackets tend to the classical ones as `q → 1⁻`, and the two classical
  bounds tend to `Γ(x)` as `n → ∞`.

The infinite product does not converge uniformly in `q` near 1; the two-sided bound avoids it.

Archimedean step: T1 tendsto_qGammaReal

-- Ref: [askey1978] R. Askey, *The q-gamma and q-beta functions*, Applicable Analysis 8(2)
--   (1978), 125–141; [gasper-rahman2004] G. Gasper, M. Rahman, *Basic Hypergeometric Series*,
--   2nd ed., CUP 2004, §1.10.
-/

set_option autoImplicit false
namespace MathlibExt.QGammaClassicalLimit
open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

/-- The real `q`-Gamma function `Γ_q(x) = (1 − q)^{1−x} (q;q)_∞ / (q^x;q)_∞`. -/
noncomputable def qGammaReal (q x : ℝ) : ℝ :=
  (1 - q) ^ (1 - x) * (pochInf q q / pochInf q (q ^ x))

/-- `[x]_q = (1 − q^x)/(1 − q)`. -/
noncomputable def qBracket (q x : ℝ) : ℝ := (1 - q ^ x) / (1 - q)

variable {q : ℝ}

theorem norm_lt (h0 : 0 < q) (h1 : q < 1) : ‖q‖ < 1 := by rwa [Real.norm_of_nonneg h0.le]

theorem rpow_norm_lt (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) : ‖q ^ x‖ < 1 := by
  rw [Real.norm_of_nonneg (Real.rpow_nonneg h0.le x)]; exact Real.rpow_lt_one h0.le h1 hx

theorem pochInf_pos (h0 : 0 < q) (h1 : q < 1) {z : ℝ} (hz0 : 0 ≤ z) (hz : z < 1) :
    0 < pochInf q z := by
  have hq := norm_lt h0 h1
  refine lt_of_le_of_ne (ge_of_tendsto' (tendsto_cPoch hq z) fun N => ?_)
    (pochInf_ne_zero hq (by rwa [Real.norm_of_nonneg hz0])).symm
  refine prod_nonneg fun i _ => sub_nonneg.mpr ?_
  exact mul_le_one₀ hz.le (by positivity) (pow_le_one₀ h0.le h1.le)

theorem qGammaReal_pos (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) : 0 < qGammaReal q x :=
  mul_pos (Real.rpow_pos_of_pos (by linarith) _)
    (div_pos (pochInf_pos h0 h1 h0.le h1)
      (pochInf_pos h0 h1 (Real.rpow_nonneg h0.le x) (Real.rpow_lt_one h0.le h1 hx)))

theorem qBracket_pos (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) : 0 < qBracket q x :=
  div_pos (sub_pos.mpr (Real.rpow_lt_one h0.le h1 hx)) (by linarith)

theorem qGammaReal_one (h0 : 0 < q) (h1 : q < 1) : qGammaReal q 1 = 1 := by
  simp [qGammaReal, (pochInf_pos h0 h1 h0.le h1).ne']

theorem qGammaReal_add_one (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) :
    qGammaReal q (x + 1) = qBracket q x * qGammaReal q x := by
  have a := (pochInf_pos h0 h1 (Real.rpow_nonneg h0.le (x + 1))
    (Real.rpow_lt_one h0.le h1 (by linarith : 0 < x + 1))).ne'
  have b : 1 - q ^ x ≠ 0 := (sub_pos.mpr (Real.rpow_lt_one h0.le h1 hx)).ne'
  have c : 1 - q ≠ 0 := by linarith
  have e : (1 - q) ^ (1 - x) = (1 - q) ^ (1 - (x + 1)) * (1 - q) := by
    rw [show 1 - x = (1 - (x + 1)) + 1 by ring, Real.rpow_add (by linarith), Real.rpow_one]
  have s := pochInf_shift (norm_lt h0 h1) (q ^ x)
  rw [← Real.rpow_add_one h0.ne'] at s
  rw [qGammaReal, qGammaReal, qBracket, s, e]
  field_simp

/-- The Jackson sum with weights `(q^{n+1};q)_∞ > 0`. -/
theorem hasSum_real (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) :
    HasSum (fun n : ℕ => (q ^ x) ^ n * pochInf q (q ^ (n + 1)))
      (pochInf q q / pochInf q (q ^ x)) :=
  hasSum_jackson (norm_lt h0 h1) (rpow_norm_lt h0 h1 hx)

/-- **`Γ_q` is log-convex**: `Γ_q(ax + by) ≤ Γ_q(x)^a Γ_q(y)^b`, by Hölder on the Jackson sum. -/
theorem qGammaReal_logConvex (h0 : 0 < q) (h1 : q < 1) {x y a b : ℝ} (hx : 0 < x) (hy : 0 < y)
    (ha : 0 < a) (hb : 0 < b) (hab : a + b = 1) :
    qGammaReal q (a * x + b * y) ≤ qGammaReal q x ^ a * qGammaReal q y ^ b := by
  have hw : ∀ n : ℕ, 0 < pochInf q (q ^ (n + 1)) := fun n =>
    pochInf_pos h0 h1 (by positivity) (pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero n))
  have hpos : ∀ (t : ℝ) (n : ℕ), 0 < (q ^ t) ^ n * pochInf q (q ^ (n + 1)) := fun t n =>
    mul_pos (pow_pos (Real.rpow_pos_of_pos h0 t) n) (hw n)
  have hinv : ∀ {c : ℝ}, 0 < c → ∀ (t : ℝ) (n : ℕ),
      (((q ^ t) ^ n * pochInf q (q ^ (n + 1))) ^ c) ^ (1 / c) =
        (q ^ t) ^ n * pochInf q (q ^ (n + 1)) := fun hc t n => by
    rw [← Real.rpow_mul (hpos t n).le, mul_one_div_cancel hc.ne', Real.rpow_one]
  have hpq : (1 / a).HolderConjugate (1 / b) := by
    refine Real.holderConjugate_iff.mpr ⟨?_, by simpa using hab⟩
    rw [lt_div_iff₀ ha]; linarith
  have H := Real.inner_le_Lp_mul_Lq_tsum_of_nonneg' hpq
    (f := fun n : ℕ => ((q ^ x) ^ n * pochInf q (q ^ (n + 1))) ^ a)
    (g := fun n : ℕ => ((q ^ y) ^ n * pochInf q (q ^ (n + 1))) ^ b)
    (fun n => Real.rpow_nonneg (hpos x n).le _) (fun n => Real.rpow_nonneg (hpos y n).le _)
    (by simpa only [hinv ha] using (hasSum_real h0 h1 hx).summable)
    (by simpa only [hinv hb] using (hasSum_real h0 h1 hy).summable)
  simp only [hinv ha, hinv hb, (hasSum_real h0 h1 hx).tsum_eq, (hasSum_real h0 h1 hy).tsum_eq,
    one_div_one_div] at H
  have hterm : ∀ n : ℕ, ((q ^ x) ^ n * pochInf q (q ^ (n + 1))) ^ a *
      ((q ^ y) ^ n * pochInf q (q ^ (n + 1))) ^ b =
      (q ^ (a * x + b * y)) ^ n * pochInf q (q ^ (n + 1)) := fun n => by
    have e1 : ∀ t : ℝ, (q ^ t) ^ n = q ^ (t * n) := fun t => by
      rw [Real.rpow_mul h0.le, Real.rpow_natCast]
    rw [e1, e1, e1, Real.mul_rpow (Real.rpow_nonneg h0.le _) (hw n).le,
      Real.mul_rpow (Real.rpow_nonneg h0.le _) (hw n).le, ← Real.rpow_mul h0.le,
      ← Real.rpow_mul h0.le, mul_mul_mul_comm, ← Real.rpow_add h0, ← Real.rpow_add (hw n), hab,
      Real.rpow_one]
    congr 2; ring
  simp only [hterm, (hasSum_real h0 h1 (by positivity : 0 < a * x + b * y)).tsum_eq] at H
  have hc : (0 : ℝ) < 1 - q := by linarith
  have hQ : ∀ {t : ℝ}, 0 < t → 0 ≤ pochInf q q / pochInf q (q ^ t) := fun ht =>
    (hasSum_real h0 h1 ht).nonneg fun n => (hpos _ n).le
  have e2 : (1 - q) ^ (1 - (a * x + b * y)) =
      ((1 - q) ^ (1 - x)) ^ a * ((1 - q) ^ (1 - y)) ^ b := by
    rw [← Real.rpow_mul hc.le, ← Real.rpow_mul hc.le, ← Real.rpow_add hc]
    congr 1; linear_combination (-1 : ℝ) * hab
  rw [qGammaReal, qGammaReal, qGammaReal, Real.mul_rpow (Real.rpow_nonneg hc.le _) (hQ hx),
    Real.mul_rpow (Real.rpow_nonneg hc.le _) (hQ hy), e2, mul_mul_mul_comm]
  exact mul_le_mul_of_nonneg_left H (by positivity)

theorem qGammaReal_add_nat (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) (n : ℕ) :
    qGammaReal q (x + n) = (∏ i ∈ range n, qBracket q (x + i)) * qGammaReal q x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, ← add_assoc, qGammaReal_add_one h0 h1 (by positivity), ih,
      prod_range_succ]; ring

/-- The `n`-th stage `∏_{i<n} [i+1]_q / ∏_{i≤n} [x+i]_q`. -/
noncomputable def stage (q x : ℝ) (n : ℕ) : ℝ :=
  (∏ i ∈ range n, qBracket q (1 + i)) / ∏ i ∈ range (n + 1), qBracket q (x + i)

/-- The two-sided bound of `Γ_q(x)`, `0 < x < 1`, by stages continuous in `q`. -/
theorem stage_bounds (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) (hx1 : x < 1) (n : ℕ) :
    stage q x n * (qBracket q (n + 1) * qBracket q (n + 1 + x) ^ (x - 1)) ≤ qGammaReal q x ∧
    qGammaReal q x ≤ stage q x n * qBracket q (n + 1) ^ x := by
  have hP : 0 < ∏ i ∈ range (n + 1), qBracket q (x + i) :=
    prod_pos fun i _ => qBracket_pos h0 h1 (by positivity)
  have hn : (0 : ℝ) < n + 1 := by positivity
  have hb := qBracket_pos h0 h1 hn
  have hb' := qBracket_pos h0 h1 (by positivity : 0 < (n : ℝ) + 1 + x)
  have hG : qGammaReal q (n + 1) = ∏ i ∈ range n, qBracket q (1 + i) := by
    rw [add_comm, qGammaReal_add_nat h0 h1 one_pos, qGammaReal_one h0 h1, mul_one]
  have hGpos : 0 < qGammaReal q (n + 1) := qGammaReal_pos h0 h1 hn
  have hX : qGammaReal q (n + 1 + x) =
      (∏ i ∈ range (n + 1), qBracket q (x + i)) * qGammaReal q x := by
    rw [← qGammaReal_add_nat h0 h1 hx]; congr 1; push_cast; ring
  have hXpos : 0 < qGammaReal q (n + 1 + x) := qGammaReal_pos h0 h1 (by positivity)
  constructor
  · have h := qGammaReal_logConvex h0 h1 (x := n + 1 + x) (y := n + 1 + x + 1) (a := x)
      (b := 1 - x) (by positivity) (by positivity) hx (by linarith) (by ring)
    rw [show x * (n + 1 + x) + (1 - x) * (n + 1 + x + 1) = (n + 1 : ℝ) + 1 by ring,
      qGammaReal_add_one h0 h1 hn, qGammaReal_add_one h0 h1 (by positivity : 0 < (n:ℝ) + 1 + x),
      Real.mul_rpow hb'.le hXpos.le, mul_left_comm, ← Real.rpow_add hXpos,
      show x + (1 - x) = 1 by ring, Real.rpow_one, hX, hG] at h
    rw [stage, div_mul_eq_mul_div, div_le_iff₀ hP]
    have hinv : qBracket q (n + 1 + x) ^ (1 - x) * qBracket q (n + 1 + x) ^ (x - 1) = 1 := by
      rw [← Real.rpow_add hb']; simp
    have h' := mul_le_mul_of_nonneg_right h (Real.rpow_nonneg hb'.le (x - 1))
    linear_combination h' + (∏ i ∈ range (n + 1), qBracket q (x + i)) * qGammaReal q x * hinv
  · have h := qGammaReal_logConvex h0 h1 (x := n + 1) (y := n + 1 + 1) (a := 1 - x) (b := x)
      hn (by positivity) (by linarith) hx (by ring)
    rw [show (1 - x) * (n + 1) + x * (n + 1 + 1) = (n : ℝ) + 1 + x by ring,
      qGammaReal_add_one h0 h1 hn, Real.mul_rpow hb.le hGpos.le, mul_left_comm,
      ← Real.rpow_add hGpos, show 1 - x + x = 1 by ring, Real.rpow_one, hX, hG] at h
    rw [stage, div_mul_eq_mul_div, le_div_iff₀ hP]
    linarith

/-- `[x]_q → x` as `q → 1⁻`. -/
theorem tendsto_qBracket (x : ℝ) : Tendsto (fun q => qBracket q x) (𝓝[<] 1) (𝓝 x) := by
  have h := (Real.hasDerivAt_rpow_const (x := 1) (p := x) (Or.inl one_ne_zero))
  rw [hasDerivAt_iff_tendsto_slope] at h
  simp only [Real.one_rpow, mul_one] at h
  refine (h.mono_left (nhdsWithin_mono _ fun a (ha : a < 1) => ha.ne)).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with q hq
  have h1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_lt hq)
  have h2 : 1 - q ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  rw [slope_def_field, qBracket, Real.one_rpow, div_eq_div_iff h1 h2]; ring

/-- The classical stage `n!/∏_{i≤n} (x+i)`. -/
noncomputable def stageOne (x : ℝ) (n : ℕ) : ℝ :=
  (∏ i ∈ range n, (1 + i : ℝ)) / ∏ i ∈ range (n + 1), (x + i)

theorem tendsto_stage {x : ℝ} (hx : 0 < x) (n : ℕ) :
    Tendsto (fun q => stage q x n) (𝓝[<] 1) (𝓝 (stageOne x n)) :=
  (tendsto_finset_prod _ fun i _ => tendsto_qBracket _).div
    (tendsto_finset_prod _ fun i _ => tendsto_qBracket _)
    (prod_pos fun i _ => by positivity).ne'

theorem tendsto_ratio (c : ℝ) :
    Tendsto (fun n : ℕ => ((n : ℝ) + 1 + c) / n) atTop (𝓝 1) := by
  have h := (tendsto_const_div_atTop_nhds_zero_nat (1 + c)).const_add 1
  rw [add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := by positivity
  field_simp; ring

theorem tendsto_stageOne (x : ℝ) :
    Tendsto (fun n : ℕ => stageOne x n * (n : ℝ) ^ x) atTop (𝓝 (Real.Gamma x)) := by
  refine (Real.GammaSeq_tendsto_Gamma x).congr fun n => ?_
  have : ∏ i ∈ range n, (1 + i : ℝ) = n.factorial := by
    rw [← prod_range_add_one_eq_factorial]; push_cast
    exact prod_congr rfl fun i _ => add_comm _ _
  rw [Real.GammaSeq, stageOne, this]; ring

/-- The upper and lower classical stages both tend to `Γ(x)`. -/
theorem tendsto_stageOne_bounds {x : ℝ} (hx : 0 < x) :
    Tendsto (fun n : ℕ => stageOne x n * ((n + 1) * ((n : ℝ) + 1 + x) ^ (x - 1))) atTop
      (𝓝 (Real.Gamma x)) ∧
    Tendsto (fun n : ℕ => stageOne x n * ((n : ℝ) + 1) ^ x) atTop (𝓝 (Real.Gamma x)) := by
  have r0 := tendsto_ratio 0
  simp only [add_zero] at r0
  constructor
  · have h := (tendsto_stageOne x).mul (r0.mul ((tendsto_ratio x).rpow_const
      (p := x - 1) (Or.inl one_ne_zero)))
    simp only [Real.one_rpow, mul_one] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have hn' : (0 : ℝ) < n := by positivity
    rw [Real.div_rpow (by positivity) hn'.le, Real.rpow_sub_one hn'.ne' x]
    have := (Real.rpow_pos_of_pos hn' x).ne'
    field_simp
  · have h := (tendsto_stageOne x).mul (r0.rpow_const (p := x) (Or.inl one_ne_zero))
    simp only [Real.one_rpow, mul_one] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have hn' : (0 : ℝ) < n := by positivity
    rw [Real.div_rpow (by positivity) hn'.le]
    have := (Real.rpow_pos_of_pos hn' x).ne'
    field_simp

theorem eventually_unit : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 :=
  (eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds one_pos)).and self_mem_nhdsWithin

theorem tendsto_qGammaReal_of_lt_one {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    Tendsto (fun q => qGammaReal q x) (𝓝[<] 1) (𝓝 (Real.Gamma x)) := by
  obtain ⟨hl, hu⟩ := tendsto_stageOne_bounds hx
  rw [tendsto_order]
  constructor
  · intro a ha
    obtain ⟨n, hn⟩ := (hl.eventually_const_lt ha).exists
    have ht := (tendsto_stage hx n).mul ((tendsto_qBracket (n + 1)).mul
      ((tendsto_qBracket (n + 1 + x)).rpow_const (p := x - 1) (Or.inl (by positivity))))
    filter_upwards [ht.eventually_const_lt hn, eventually_unit] with q h1 h2
    exact h1.trans_le (stage_bounds h2.1 h2.2 hx hx1 n).1
  · intro a ha
    obtain ⟨n, hn⟩ := (hu.eventually_lt_const ha).exists
    have ht := (tendsto_stage hx n).mul
      ((tendsto_qBracket (n + 1)).rpow_const (p := x) (Or.inl (by positivity)))
    filter_upwards [ht.eventually_lt_const hn, eventually_unit] with q h1 h2
    exact (stage_bounds h2.1 h2.2 hx hx1 n).2.trans_lt h1

/-- **The classical limit**: `Γ_q(x) → Γ(x)` as `q → 1⁻`, for every real `x > 0`. -/
theorem tendsto_qGammaReal {x : ℝ} (hx : 0 < x) :
    Tendsto (fun q => qGammaReal q x) (𝓝[<] 1) (𝓝 (Real.Gamma x)) := by
  have step : ∀ (n : ℕ) (y : ℝ), 0 < y → y ≤ 1 →
      Tendsto (fun q => qGammaReal q (y + n)) (𝓝[<] 1) (𝓝 (Real.Gamma (y + n))) := by
    intro n y hy hy1
    induction n with
    | zero =>
      rcases hy1.lt_or_eq with h | rfl
      · simpa using tendsto_qGammaReal_of_lt_one hy h
      · simp only [Nat.cast_zero, add_zero, Real.Gamma_one]
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [eventually_unit] with q h using (qGammaReal_one h.1 h.2).symm
    | succ n ih =>
      have hp : 0 < y + n := by positivity
      rw [Nat.cast_succ, ← add_assoc, Real.Gamma_add_one hp.ne']
      refine ((tendsto_qBracket (y + n)).mul ih).congr' ?_
      filter_upwards [eventually_unit] with q h using (qGammaReal_add_one h.1 h.2 hp).symm
  have hc : 0 < ⌈x⌉₊ := Nat.ceil_pos.mpr hx
  have h1 := Nat.le_ceil x
  have h2 := Nat.ceil_lt_add_one hx.le
  have hcast : ((⌈x⌉₊ - 1 : ℕ) : ℝ) = ⌈x⌉₊ - 1 := by rw [Nat.cast_sub hc]; simp
  have := step (⌈x⌉₊ - 1) (x - (⌈x⌉₊ - 1 : ℕ)) (by rw [hcast]; linarith)
    (by rw [hcast]; linarith)
  simpa using this

end MathlibExt.QGammaClassicalLimit
