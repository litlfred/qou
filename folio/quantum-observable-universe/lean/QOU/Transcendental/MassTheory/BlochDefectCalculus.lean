import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.PSeries
import QOU.Transcendental.Core.InvSquareRateLocatedCut

/-!
# The calculus of the weight-three defect `ζ(3) − Li₃(e^{−x})`

Bean `qou-l4t2`. This file proves, sorry-free and with no cited input, the three
derivative laws and three boundary values of the defect series

    F(x) = ∑_{n ≥ 1} (1 − e^{−n x}) / n³ = ζ(3) − Li₃(e^{−x}),

which is `deltaB3 (e^{x/2})` of `AlphaEmFormCConditionalContent`. With

    F₁(x) = ∑_{n ≥ 1} e^{−n x} / n² = Li₂(e^{−x}),     F₂(x) = log(1 − e^{−x}) = −Li₁(e^{−x}),

we prove for every `x > 0`:

* `hasDerivAt_F0`: `F′ = F₁` (termwise, `hasDerivAt_tsum_of_isPreconnected`);
* `hasDerivAt_F1`: `F₁′ = F₂` (termwise, then the logarithm series
  `∑ rⁿ/n = −log(1 − r)` at `r = e^{−x}`);
* `hasDerivAt_F2`: `F₂′ = 1/(eˣ − 1)` (chain rule);

and the three boundary values, along `x → 0⁺`:

* `tendsto_F0`: `F → 0` (continuity of the uniformly convergent series on `[0, ∞)`);
* `tendsto_F1`: `F₁ → ζ(2) = π²/6` (same, and Mathlib's `hasSum_zeta_two`);
* `tendsto_F2_sub_log`: `F₂(x) − log x → 0`, because `(1 − e^{−x})/x → 1` is the derivative
  of `1 − e^{−x}` at `0`.

These are exactly the six fields of `DefectCalculus` (`BlochDefectJetAssembly`), which turns
them into the exact `ħ`-expansion of `ζ(3) − Li₃(q⁻²)`: no estimate, the remainder is the
explicit Bernoulli jet. The inhabitant and the unconditional `BlochDefectJetExpansion` are in
`BlochDefectCalculusInstance`.

`F0_convergesTo`, `F1_convergesTo`: `F(y)` and `F₁(y)` are located cuts for every `y ≥ 0`, by the
rate `2/(n+1)` of their inverse-square majorants (coev routing, route (a), owner ruling
2026-11-30).

No real number enters except through `exp` and `log` of the variable; no measured value.
-/

namespace QOU.Archimedean
namespace BlochDefectCalculus

open Real Filter Topology Set

/-- Term `n` of `F`: `(1 − e^{−(n+1)y})/(n+1)³`. -/
noncomputable def g0 (n : ℕ) (y : ℝ) : ℝ := (1 - exp (-(((n : ℝ) + 1) * y))) / ((n : ℝ) + 1) ^ 3

/-- Term `n` of `F₁`: `e^{−(n+1)y}/(n+1)²`. -/
noncomputable def g1 (n : ℕ) (y : ℝ) : ℝ := exp (-(((n : ℝ) + 1) * y)) / ((n : ℝ) + 1) ^ 2

/-- Term `n` of `F₁′`: `−e^{−(n+1)y}/(n+1)`. -/
noncomputable def g2 (n : ℕ) (y : ℝ) : ℝ := -(exp (-(((n : ℝ) + 1) * y)) / ((n : ℝ) + 1))

/-- `F(y) = ∑_{n≥1} (1 − e^{−ny})/n³ = ζ(3) − Li₃(e^{−y})`. -/
noncomputable def F0 (y : ℝ) : ℝ := ∑' n : ℕ, g0 n y

/-- `F₁(y) = ∑_{n≥1} e^{−ny}/n² = Li₂(e^{−y})`. -/
noncomputable def F1 (y : ℝ) : ℝ := ∑' n : ℕ, g1 n y

/-- `F₂(y) = log(1 − e^{−y}) = −Li₁(e^{−y})`. -/
noncomputable def F2 (y : ℝ) : ℝ := log (1 - exp (-y))

/-! ## Elementary facts -/

theorem succ_pos' (n : ℕ) : (0 : ℝ) < (n : ℝ) + 1 := by positivity

/-- `e^{−(n+1)y} = (e^{−y})^{n+1}`. -/
theorem exp_neg_mul_eq_pow (n : ℕ) (y : ℝ) :
    exp (-(((n : ℝ) + 1) * y)) = exp (-y) ^ (n + 1) := by
  rw [← Real.exp_nat_mul]; push_cast; ring_nf

/-- For `y ≥ 0`, `e^{−(n+1)y} ≤ 1`. -/
theorem exp_neg_mul_le_one (n : ℕ) {y : ℝ} (hy : 0 ≤ y) : exp (-(((n : ℝ) + 1) * y)) ≤ 1 := by
  rw [exp_le_one_iff]; have := succ_pos' n; nlinarith

/-- `∑ 1/(n+1)^p` is summable for `p ≥ 2`. -/
theorem summable_inv_succ_pow {p : ℕ} (hp : 1 < p) :
    Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ p) := by
  have h := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr hp)
  simpa using h

/-! ## Termwise derivatives -/

theorem hasDerivAt_g0 (n : ℕ) (y : ℝ) : HasDerivAt (g0 n) (g1 n y) y := by
  have hc := succ_pos' n
  have h1 : HasDerivAt (fun y : ℝ => -(((n : ℝ) + 1) * y)) (-((n : ℝ) + 1)) y := by
    simpa using ((hasDerivAt_id y).const_mul ((n : ℝ) + 1)).neg
  have h2 := ((h1.exp).const_sub 1).div_const (((n : ℝ) + 1) ^ 3)
  convert h2 using 1
  unfold g1
  field_simp

theorem hasDerivAt_g1 (n : ℕ) (y : ℝ) : HasDerivAt (g1 n) (g2 n y) y := by
  have hc := succ_pos' n
  have h1 : HasDerivAt (fun y : ℝ => -(((n : ℝ) + 1) * y)) (-((n : ℝ) + 1)) y := by
    simpa using ((hasDerivAt_id y).const_mul ((n : ℝ) + 1)).neg
  have h2 := (h1.exp).div_const (((n : ℝ) + 1) ^ 2)
  convert h2 using 1
  unfold g2
  field_simp

/-! ## Bounds -/

theorem abs_g0_le (n : ℕ) {y : ℝ} (hy : 0 ≤ y) : ‖g0 n y‖ ≤ 1 / ((n : ℝ) + 1) ^ 3 := by
  have hc := succ_pos' n
  have he := exp_neg_mul_le_one n hy
  have hp := exp_pos (-(((n : ℝ) + 1) * y))
  rw [Real.norm_eq_abs, g0, abs_div, abs_of_pos (by positivity : (0:ℝ) < ((n:ℝ)+1)^3)]
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [abs_le]; constructor <;> linarith

theorem abs_g1_le (n : ℕ) {y : ℝ} (hy : 0 ≤ y) : ‖g1 n y‖ ≤ 1 / ((n : ℝ) + 1) ^ 2 := by
  have hc := succ_pos' n
  have he := exp_neg_mul_le_one n hy
  have hp := exp_pos (-(((n : ℝ) + 1) * y))
  rw [Real.norm_eq_abs, g1, abs_div, abs_of_pos hp,
    abs_of_pos (by positivity : (0:ℝ) < ((n:ℝ)+1)^2)]
  exact div_le_div_of_nonneg_right he (by positivity)

/-- On `y > a > 0`, `|g2 n y| ≤ (e^{−a})^{n+1}`. -/
theorem abs_g2_le (n : ℕ) {a y : ℝ} (hy : a < y) :
    ‖g2 n y‖ ≤ exp (-a) ^ (n + 1) := by
  have hc := succ_pos' n
  have hp := exp_pos (-(((n : ℝ) + 1) * y))
  rw [Real.norm_eq_abs, g2, abs_neg, abs_div, abs_of_pos hp, abs_of_pos hc,
    ← exp_neg_mul_eq_pow]
  calc exp (-(((n : ℝ) + 1) * y)) / ((n : ℝ) + 1) ≤ exp (-(((n : ℝ) + 1) * y)) := by
        apply div_le_self hp.le; linarith
    _ ≤ exp (-(((n : ℝ) + 1) * a)) := by
        apply exp_le_exp.mpr; nlinarith

theorem summable_g0 (y : ℝ) (hy : 0 ≤ y) : Summable (fun n => g0 n y) :=
  Summable.of_norm_bounded (summable_inv_succ_pow (by norm_num)) (fun n => abs_g0_le n hy)

/-! ## The three derivative laws -/

/-- **`F′ = F₁` on `x > 0`.** -/
theorem hasDerivAt_F0 {x : ℝ} (hx : 0 < x) : HasDerivAt F0 (F1 x) x := by
  unfold F0 F1
  exact hasDerivAt_tsum_of_isPreconnected (summable_inv_succ_pow (p := 2) (by norm_num))
    isOpen_Ioi isPreconnected_Ioi (fun n y _ => hasDerivAt_g0 n y)
    (fun n y hy => abs_g1_le n (le_of_lt hy)) (y₀ := x) hx (summable_g0 x hx.le) hx

/-- `∑ g2 n y = log(1 − e^{−y})` for `y > 0`. -/
theorem hasSum_g2 {y : ℝ} (hy : 0 < y) : HasSum (fun n => g2 n y) (F2 y) := by
  have hr0 : 0 < exp (-y) := exp_pos _
  have hr1 : exp (-y) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have h := (hasSum_pow_div_log_of_abs_lt_one (x := exp (-y))
    (by rw [abs_of_pos hr0]; exact hr1)).neg
  rw [neg_neg] at h
  convert h using 1
  funext n
  rw [g2, exp_neg_mul_eq_pow]

/-- **`F₁′ = F₂` on `x > 0`.** -/
theorem hasDerivAt_F1 {x : ℝ} (hx : 0 < x) : HasDerivAt F1 (F2 x) x := by
  have ha : (0 : ℝ) ≤ x / 2 := by linarith
  have hr : exp (-(x / 2)) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have hu : Summable (fun n : ℕ => exp (-(x / 2)) ^ (n + 1)) :=
    (summable_nat_add_iff 1).mpr
      (summable_geometric_of_lt_one (exp_pos _).le hr)
  have hx2 : x ∈ Ioi (x / 2) := by simp only [mem_Ioi]; linarith
  have h := hasDerivAt_tsum_of_isPreconnected hu isOpen_Ioi isPreconnected_Ioi
    (fun n y _ => hasDerivAt_g1 n y) (fun n y hy => abs_g2_le n hy) hx2
    (Summable.of_norm_bounded (summable_inv_succ_pow (p := 2) (by norm_num))
      (fun n => abs_g1_le n hx.le)) hx2
  unfold F1
  rwa [(hasSum_g2 hx).tsum_eq] at h

/-- **`F₂′ = 1/(eˣ − 1)` on `x > 0`.** -/
theorem hasDerivAt_F2 {x : ℝ} (hx : 0 < x) : HasDerivAt F2 (1 / (exp x - 1)) x := by
  have hlt : exp (-x) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have hne : 1 - exp (-x) ≠ 0 := by linarith
  have hex : 1 < exp x := by rw [one_lt_exp_iff]; exact hx
  have h := (((hasDerivAt_neg x).exp).const_sub 1).log hne
  unfold F2
  convert h using 1
  rw [Real.exp_neg]
  have h1 : exp x - 1 ≠ 0 := by linarith
  have h2 : exp x ≠ 0 := (exp_pos x).ne'
  field_simp

/-! ## The three boundary values -/

theorem continuousOn_F0 : ContinuousOn F0 (Ici 0) := by
  unfold F0
  refine continuousOn_tsum (fun n => ?_) (summable_inv_succ_pow (p := 3) (by norm_num))
    (fun n y hy => abs_g0_le n hy)
  exact (by unfold g0; fun_prop : Continuous (g0 n)).continuousOn

theorem continuousOn_F1 : ContinuousOn F1 (Ici 0) := by
  unfold F1
  refine continuousOn_tsum (fun n => ?_) (summable_inv_succ_pow (p := 2) (by norm_num))
    (fun n y hy => abs_g1_le n hy)
  exact (by unfold g1; fun_prop : Continuous (g1 n)).continuousOn

theorem F0_zero : F0 0 = 0 := by
  simp [F0, g0]

theorem F1_zero : F1 0 = π ^ 2 / 6 := by
  have h := (hasSum_nat_add_iff' 1).mpr hasSum_zeta_two
  simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero] at h
  norm_num at h
  unfold F1
  convert h.tsum_eq using 2 with n
  simp [g1]

theorem tendsto_of_continuousOn {f : ℝ → ℝ} (hf : ContinuousOn f (Ici 0)) :
    Tendsto f (𝓝[>] 0) (𝓝 (f 0)) :=
  ((hf 0 left_mem_Ici).mono Ioi_subset_Ici_self).tendsto

/-- **`F → 0` as `x → 0⁺`.** -/
theorem tendsto_F0 : Tendsto F0 (𝓝[>] 0) (𝓝 0) := by
  simpa [F0_zero] using tendsto_of_continuousOn continuousOn_F0

/-- **`F₁ → ζ(2) = π²/6` as `x → 0⁺`.** -/
theorem tendsto_F1 : Tendsto F1 (𝓝[>] 0) (𝓝 (π ^ 2 / 6)) := by
  simpa [F1_zero] using tendsto_of_continuousOn continuousOn_F1

/-- **`F₂(x) − log x → 0` as `x → 0⁺`.** -/
theorem tendsto_F2_sub_log : Tendsto (fun y => F2 y - log y) (𝓝[>] 0) (𝓝 0) := by
  -- slope of `1 − e^{−y}` at `0` tends to its derivative `1`
  have hd : HasDerivAt (fun y : ℝ => 1 - exp (-y)) 1 0 := by
    have := ((hasDerivAt_neg (0:ℝ)).exp).const_sub 1
    simpa using this
  have hs := (hasDerivAt_iff_tendsto_slope.mp hd).mono_left (nhdsWithin_mono _ (fun y (hy : 0 < y) => hy.ne'))
  have hlog : Tendsto (fun y => log (slope (fun y : ℝ => 1 - exp (-y)) 0 y)) (𝓝[>] 0)
      (𝓝 (log 1)) := ((continuousAt_log one_ne_zero).tendsto).comp hs
  rw [log_one] at hlog
  refine hlog.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with y (hy : 0 < y)
  have hlt : exp (-y) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  rw [slope_def_field]
  simp only [neg_zero, exp_zero, sub_self, sub_zero]
  rw [log_div (by linarith) hy.ne', F2]

/-! ## Agreement with `deltaB3` -/

/-- `deltaB3 (e^{y/2}) = F(y)` for every real `y`. -/
theorem deltaB3_exp_half (y : ℝ) :
    AlphaEmFormCConditionalContent.deltaB3 (exp (y / 2)) = F0 y := by
  unfold AlphaEmFormCConditionalContent.deltaB3 F0 g0
  congr 1; funext n
  have : (exp (y / 2) ^ 2)⁻¹ = exp (-y) := by
    rw [← Real.exp_nat_mul, ← Real.exp_neg]; congr 1; push_cast; ring
  rw [this, ← exp_neg_mul_eq_pow]; push_cast; ring_nf

theorem deltaB3_exp_half_fun :
    (fun y => AlphaEmFormCConditionalContent.deltaB3 (exp (y / 2))) = F0 :=
  funext deltaB3_exp_half

/-! ## `F` and `F₁` as located cuts -/

/-- **`F(y) = ζ(3) − Li₃(e^{−y})` is a located cut for `y ≥ 0`, by the rate `2/(n+1)`**
(coev routing, route (a)): `|g0 n y| ≤ 1/(n+1)³ ≤ 1/(n+1)²`. -/
theorem F0_convergesTo {y : ℝ} (hy : 0 ≤ y) :
    QOU.Core.CutLimit.ConvergesTo (fun n => ∑ k ∈ Finset.range n, g0 k y) (F0 y) :=
  QOU.Transcendental.InvSquareRateLocatedCut.convergesTo_tsum_of_abs_le_inv_sq fun k => by
    have hk : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
    have h3 : 1 / ((k : ℝ) + 1) ^ 3 ≤ 1 / ((k : ℝ) + 1) ^ 2 :=
      one_div_pow_le_one_div_pow_of_le hk (by norm_num)
    exact (Real.norm_eq_abs _ ▸ abs_g0_le k hy).trans h3

/-- **`F₁(y) = Li₂(e^{−y})` is a located cut for `y ≥ 0`, by the rate `2/(n+1)`**
(coev routing, route (a)): `|g1 n y| ≤ 1/(n+1)²`. -/
theorem F1_convergesTo {y : ℝ} (hy : 0 ≤ y) :
    QOU.Core.CutLimit.ConvergesTo (fun n => ∑ k ∈ Finset.range n, g1 k y) (F1 y) :=
  QOU.Transcendental.InvSquareRateLocatedCut.convergesTo_tsum_of_abs_le_inv_sq fun k =>
    Real.norm_eq_abs _ ▸ abs_g1_le k hy

end BlochDefectCalculus
end QOU.Archimedean
