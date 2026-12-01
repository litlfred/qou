import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Order.Filter.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.QStep

/-!
# The Stokes Jacobian `F(q) = q / (ln q)²` of the CAL-2 relation

Owner ruling (2026-11-29): the CAL-2 relation is

  `m_μ / m_e = Vol(4₁) · F(q)`,   `F(q) = q / (ln q)²`,

obtained from `M = −∂ log Z / ∂ℏ_q` with `ℏ_q = 1 − q⁻¹` and `log Z ≈ Vol / ln q`.
This file proves four facts about that relation, over `ℝ`, sorry-free.

1. `stokesJacobian_hasDerivAt` — the chain rule. With `ℏ = 1 − 1/q` (so `q = 1/(1−ℏ)`
   and `ln q = −log(1 − ℏ)`), the function `ℏ ↦ −Vol / (−log(1 − ℏ))` has derivative
   `Vol · q / (ln q)²` at `ℏ = 1 − 1/q`, for every `q > 1`.
2. The `1/12` asymptotic. `stokesJacobian_sub_hbar_bounds` is a two-sided bound with explicit
   constants: for `0 < x ≤ 1/2`,
     `1/12 ≤ eˣ/x² − 1/(1 − e⁻ˣ)² ≤ 1/12 + x/4`
   (the lower bound holds for every `x > 0`). The limits
   `tendsto_exp_div_sq_sub_hbar` (`x → 0⁺`) and `tendsto_stokesJacobian_sub_hbar`
   (`q → 1⁺`, with `x = ln q`) follow by squeezing. This is the REAL statement, not a
   formal-power-series one.
3. `mass_ratio_eq_volume_ratio` — cancellation: if `m(K) = S_K · F` for every hyperbolic `K`
   with a common `F ≠ 0`, then `m(a)/m(b) = S_a/S_b`. Pure field algebra.
4. Signs: `stokesJacobian_pos` (`F(q) > 0` for `q > 1`) and
   `stokesJacobian_gt_inv_hbar_sq` (`F(q) > 1/ℏ_q²`, in fact `F(q) − 1/ℏ_q² ≥ 1/12`).

No physics is assumed here: `Vol` is an arbitrary real number, and item 3 is stated for an
arbitrary predicate `hyperbolic`. The physical content of the ruling (which `Vol`, which
`S_K`) is not formalised in this file.
-/

namespace QOU.Observations.ConnectorStokesJacobian

open Real Filter Topology Finset

/-- The Stokes Jacobian `F(q) = q / (ln q)²`. -/
noncomputable def stokesJacobian (q : ℝ) : ℝ := q / (Real.log q) ^ 2

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbarQ (q : ℝ) : ℝ := QOU.Core.QStep.stepBwd (1 / q)
/-! ## Item 1: the chain rule -/

/-- **Chain rule.** For `q > 1`, `d/dℏ [−Vol / (−log(1 − ℏ))]` at `ℏ = 1 − 1/q`
equals `Vol · q / (ln q)²`: with `log Z = Vol / ln q`, `M = −∂ log Z / ∂ℏ_q` is
`Vol · F(q)`. -/
theorem stokesJacobian_hasDerivAt (V q : ℝ) (hq : 1 < q) :
    HasDerivAt (fun h : ℝ => -V / (-Real.log (1 - h)))
      (V * stokesJacobian q) (hbarQ q) := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h1 : 1 - hbarQ q = 1 / q := by unfold hbarQ; ring
  have hne1 : 1 - hbarQ q ≠ 0 := by rw [h1]; positivity
  have hlog : Real.log (1 - hbarQ q) = -Real.log q := by
    rw [h1, one_div, Real.log_inv]
  have hlogq : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have hsub : HasDerivAt (fun h : ℝ => 1 - h) (-1) (hbarQ q) := by
    simpa using (hasDerivAt_id (hbarQ q)).const_sub 1
  have hl : HasDerivAt (fun h : ℝ => -Real.log (1 - h)) (-((-1) / (1 - hbarQ q)))
      (hbarQ q) := (hsub.log hne1).neg
  have hden : -Real.log (1 - hbarQ q) ≠ 0 := by rw [hlog]; simpa using hlogq
  have hd := (hasDerivAt_const (hbarQ q) (-V)).div hl hden
  refine hd.congr_deriv ?_
  rw [hlog, h1]
  unfold stokesJacobian
  field_simp
  ring

/-! ## Item 2: the `1/12` asymptotic -/

/-- The degree-4 Taylor polynomial of `eˣ − 1`. -/
private noncomputable def taylor4 (x : ℝ) : ℝ := x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24

private lemma remainder_nonneg {x : ℝ} (hx : 0 ≤ x) :
    0 ≤ Real.exp x - 1 - taylor4 x := by
  have h := Real.sum_le_exp_of_nonneg hx 5
  simp [Finset.sum_range_succ, Nat.factorial, taylor4] at h ⊢
  linarith

private lemma remainder_le {x : ℝ} (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    Real.exp x - 1 - taylor4 x ≤ x ^ 5 / 100 := by
  have h := Real.exp_bound' hx hx1 (n := 5) (by norm_num)
  simp [Finset.sum_range_succ, Nat.factorial, taylor4] at h ⊢
  nlinarith [pow_nonneg hx 5]

/-- The exact numerator identity: with `E = eˣ`,
`E/x² − 1/(1 − E⁻¹)² − 1/12 = N / (12 x² (E−1)²)`. -/
private lemma key_identity {x : ℝ} (hx : 0 < x) :
    Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2 - 1 / 12 =
      (12 * Real.exp x * ((Real.exp x - 1) ^ 2 - x ^ 2 * Real.exp x)
        - x ^ 2 * (Real.exp x - 1) ^ 2) / (12 * x ^ 2 * (Real.exp x - 1) ^ 2) := by
  have hE : 0 < Real.exp x := Real.exp_pos x
  have hE1 : Real.exp x - 1 ≠ 0 := by
    have := Real.add_one_lt_exp hx.ne'; linarith
  have hE2 : 1 - Real.exp (-x) ≠ 0 := by
    rw [Real.exp_neg]
    intro h
    apply hE1
    field_simp at h
    linarith
  rw [Real.exp_neg] at hE2 ⊢
  field_simp

/-- The numerator as a polynomial in `x` and the Taylor remainder `t`, with all coefficients
non-negative. -/
private lemma numerator_expand (x t : ℝ) :
    (12 * (1 + taylor4 x + t) * ((taylor4 x + t) ^ 2 - x ^ 2 * (1 + taylor4 x + t))
        - x ^ 2 * (taylor4 x + t) ^ 2) =
      12*t^3 + 3*t^2*x^4/2 + 6*t^2*x^3 + 5*t^2*x^2 + 36*t^2*x + 12*t^2 + t*x^8/16
        + t*x^7/2 + 17*t*x^6/12 + 14*t*x^5/3 + 9*t*x^4 + 14*t*x^3 + 24*t*x^2 + 24*t*x
        + x^12/1152 + x^11/96 + 29*x^10/576 + 3*x^9/16 + 71*x^8/144 + 11*x^7/12
        + 5*x^6/4 + x^5 := by
  unfold taylor4; ring

/-- **Two-sided bound** (item 2). For `x > 0`, `eˣ/x² − 1/(1 − e⁻ˣ)² ≥ 1/12`;
for `0 < x ≤ 1/2` also `≤ 1/12 + x/4`. -/
theorem stokesJacobian_sub_hbar_bounds {x : ℝ} (hx : 0 < x) :
    1 / 12 ≤ Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2 ∧
      (x ≤ 1 / 2 → Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2 ≤ 1 / 12 + x / 4) := by
  have hkey := key_identity hx
  obtain ⟨t, ht⟩ : ∃ t, t = Real.exp x - 1 - taylor4 x := ⟨_, rfl⟩
  have hEt : Real.exp x = 1 + taylor4 x + t := by rw [ht]; ring
  have hu : Real.exp x - 1 = taylor4 x + t := by rw [hEt]; ring
  rw [hu] at hkey
  rw [hEt] at hkey ⊢
  rw [numerator_expand] at hkey
  have ht0 : 0 ≤ t := ht ▸ remainder_nonneg hx.le
  have hux : x ≤ taylor4 x + t := by
    have : 0 ≤ x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 := by positivity
    unfold taylor4; linarith
  have hux0 : 0 < taylor4 x + t := lt_of_lt_of_le hx hux
  have hden : 0 < 12 * x ^ 2 * (taylor4 x + t) ^ 2 := by positivity
  constructor
  · have hN : 0 ≤ 12*t^3 + 3*t^2*x^4/2 + 6*t^2*x^3 + 5*t^2*x^2 + 36*t^2*x + 12*t^2
        + t*x^8/16 + t*x^7/2 + 17*t*x^6/12 + 14*t*x^5/3 + 9*t*x^4 + 14*t*x^3 + 24*t*x^2
        + 24*t*x + x^12/1152 + x^11/96 + 29*x^10/576 + 3*x^9/16 + 71*x^8/144 + 11*x^7/12
        + 5*x^6/4 + x^5 := by positivity
    have := div_nonneg hN hden.le
    linarith
  · intro hx2
    have ht1 : t ≤ x ^ 5 / 100 := ht ▸ remainder_le hx.le (by linarith)
    -- write `t = s · x⁵` with `0 ≤ s ≤ 1/100`
    obtain ⟨s, hs⟩ : ∃ s, s = t / x ^ 5 := ⟨_, rfl⟩
    have hx5 : 0 < x ^ 5 := by positivity
    have hts : t = s * x ^ 5 := by rw [hs]; field_simp
    have hs0 : 0 ≤ s := hs ▸ div_nonneg ht0 hx5.le
    have hs1 : s ≤ 1 / 100 := by
      rw [hs, div_le_iff₀ hx5]; linarith
    have hR : 12*s^3*x^10 + 3*s^2*x^9/2 + 6*s^2*x^8 + 5*s^2*x^7 + 36*s^2*x^6 + 12*s^2*x^5
        + s*x^8/16 + s*x^7/2 + 17*s*x^6/12 + 14*s*x^5/3 + 9*s*x^4 + 14*s*x^3 + 24*s*x^2
        + 24*s*x + x^7/1152 + x^6/96 + 29*x^5/576 + 3*x^4/16 + 71*x^3/144 + 11*x^2/12
        + 5*x/4 + 1 ≤ 3 := by
      have hx0 : 0 ≤ x := hx.le
      calc _ ≤ 12*(1/100:ℝ)^3*(1/2:ℝ)^10 + 3*(1/100:ℝ)^2*(1/2:ℝ)^9/2
            + 6*(1/100:ℝ)^2*(1/2:ℝ)^8 + 5*(1/100:ℝ)^2*(1/2:ℝ)^7 + 36*(1/100:ℝ)^2*(1/2:ℝ)^6
            + 12*(1/100:ℝ)^2*(1/2:ℝ)^5 + (1/100:ℝ)*(1/2:ℝ)^8/16 + (1/100:ℝ)*(1/2:ℝ)^7/2
            + 17*(1/100:ℝ)*(1/2:ℝ)^6/12 + 14*(1/100:ℝ)*(1/2:ℝ)^5/3 + 9*(1/100:ℝ)*(1/2:ℝ)^4
            + 14*(1/100:ℝ)*(1/2:ℝ)^3 + 24*(1/100:ℝ)*(1/2:ℝ)^2 + 24*(1/100:ℝ)*(1/2:ℝ)
            + (1/2:ℝ)^7/1152 + (1/2:ℝ)^6/96 + 29*(1/2:ℝ)^5/576 + 3*(1/2:ℝ)^4/16
            + 71*(1/2:ℝ)^3/144 + 11*(1/2:ℝ)^2/12 + 5*(1/2:ℝ)/4 + 1 := by gcongr
        _ ≤ 3 := by norm_num
    have hNle : 12*t^3 + 3*t^2*x^4/2 + 6*t^2*x^3 + 5*t^2*x^2 + 36*t^2*x + 12*t^2
        + t*x^8/16 + t*x^7/2 + 17*t*x^6/12 + 14*t*x^5/3 + 9*t*x^4 + 14*t*x^3 + 24*t*x^2
        + 24*t*x + x^12/1152 + x^11/96 + 29*x^10/576 + 3*x^9/16 + 71*x^8/144 + 11*x^7/12
        + 5*x^6/4 + x^5 ≤ 3 * x ^ 5 := by
      have heq : 12*t^3 + 3*t^2*x^4/2 + 6*t^2*x^3 + 5*t^2*x^2 + 36*t^2*x + 12*t^2
        + t*x^8/16 + t*x^7/2 + 17*t*x^6/12 + 14*t*x^5/3 + 9*t*x^4 + 14*t*x^3 + 24*t*x^2
        + 24*t*x + x^12/1152 + x^11/96 + 29*x^10/576 + 3*x^9/16 + 71*x^8/144 + 11*x^7/12
        + 5*x^6/4 + x^5 = x ^ 5 * (12*s^3*x^10 + 3*s^2*x^9/2 + 6*s^2*x^8 + 5*s^2*x^7
        + 36*s^2*x^6 + 12*s^2*x^5 + s*x^8/16 + s*x^7/2 + 17*s*x^6/12 + 14*s*x^5/3
        + 9*s*x^4 + 14*s*x^3 + 24*s*x^2 + 24*s*x + x^7/1152 + x^6/96 + 29*x^5/576
        + 3*x^4/16 + 71*x^3/144 + 11*x^2/12 + 5*x/4 + 1) := by rw [hts]; ring
      rw [heq]
      have := mul_le_mul_of_nonneg_left hR hx5.le
      linarith
    -- denominator ≥ 12 x⁴
    have hden' : 12 * x ^ 4 ≤ 12 * x ^ 2 * (taylor4 x + t) ^ 2 := by
      have h2 : x ^ 2 ≤ (taylor4 x + t) ^ 2 := pow_le_pow_left₀ hx.le hux 2
      calc 12 * x ^ 4 = 12 * x ^ 2 * x ^ 2 := by ring
        _ ≤ 12 * x ^ 2 * (taylor4 x + t) ^ 2 := by gcongr
    have hq : (12*t^3 + 3*t^2*x^4/2 + 6*t^2*x^3 + 5*t^2*x^2 + 36*t^2*x + 12*t^2
        + t*x^8/16 + t*x^7/2 + 17*t*x^6/12 + 14*t*x^5/3 + 9*t*x^4 + 14*t*x^3 + 24*t*x^2
        + 24*t*x + x^12/1152 + x^11/96 + 29*x^10/576 + 3*x^9/16 + 71*x^8/144 + 11*x^7/12
        + 5*x^6/4 + x^5) / (12 * x ^ 2 * (taylor4 x + t) ^ 2) ≤ x / 4 := by
      rw [div_le_iff₀ hden]
      refine hNle.trans ?_
      have hx4' : (0:ℝ) ≤ x / 4 := by positivity
      calc 3 * x ^ 5 = x / 4 * (12 * x ^ 4) := by ring
        _ ≤ x / 4 * (12 * x ^ 2 * (taylor4 x + t) ^ 2) :=
          mul_le_mul_of_nonneg_left hden' hx4'
    rw [← sub_le_iff_le_add', hkey]
    exact hq

/-- **`x → 0⁺` limit** (item 2): `eˣ/x² − 1/(1 − e⁻ˣ)² → 1/12`. -/
theorem tendsto_exp_div_sq_sub_hbar :
    Tendsto (fun x : ℝ => Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2)
      (𝓝[>] 0) (𝓝 (1 / 12)) := by
  have hup : Tendsto (fun x : ℝ => 1 / 12 + x / 4) (𝓝[>] 0) (𝓝 (1 / 12)) := by
    have : Tendsto (fun x : ℝ => 1 / 12 + x / 4) (𝓝 0) (𝓝 (1 / 12 + 0 / 4)) :=
      (tendsto_const_nhds.add (tendsto_id.div_const 4))
    simpa using this.mono_left nhdsWithin_le_nhds
  have hev : ∀ᶠ x in 𝓝[>] (0:ℝ), x ∈ Set.Ioo 0 (1 / 2) :=
    Ioo_mem_nhdsGT (by norm_num)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
  · filter_upwards [hev] with x hx
    exact (stokesJacobian_sub_hbar_bounds hx.1).1
  · filter_upwards [hev] with x hx
    exact (stokesJacobian_sub_hbar_bounds hx.1).2 hx.2.le

/-- The `q`-form of the bound: for `q > 1`, `F(q) − 1/ℏ_q² = eˣ/x² − 1/(1−e⁻ˣ)²`
with `x = ln q`. -/
private lemma stokesJacobian_sub_eq {q : ℝ} (hq : 0 < q) :
    stokesJacobian q - 1 / hbarQ q ^ 2 =
      Real.exp (Real.log q) / (Real.log q) ^ 2 -
        1 / (1 - Real.exp (-Real.log q)) ^ 2 := by
  unfold stokesJacobian hbarQ
  rw [Real.exp_log hq, Real.exp_neg, Real.exp_log hq, one_div q]

/-- **`q → 1⁺` limit** (item 2): `q/(ln q)² − 1/ℏ_q² → 1/12`. -/
theorem tendsto_stokesJacobian_sub_hbar :
    Tendsto (fun q : ℝ => stokesJacobian q - 1 / hbarQ q ^ 2) (𝓝[>] 1) (𝓝 (1 / 12)) := by
  have hlog : Tendsto Real.log (𝓝[>] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
    · have h := (Real.continuousAt_log one_ne_zero).tendsto
      rw [Real.log_one] at h
      exact h.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with q hq
      exact Real.log_pos hq
  have hc := tendsto_exp_div_sq_sub_hbar.comp hlog
  refine hc.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with q hq
  have hq0 : (0:ℝ) < q := lt_trans one_pos hq
  simp only [Function.comp]
  rw [stokesJacobian_sub_eq hq0]

/-! ## Item 4: signs -/

/-- `F(q) > 0` for `q > 1`. -/
theorem stokesJacobian_pos {q : ℝ} (hq : 1 < q) : 0 < stokesJacobian q := by
  have : 0 < Real.log q := Real.log_pos hq
  unfold stokesJacobian; positivity

/-- `F(q) − 1/ℏ_q² ≥ 1/12` for every `q > 1`. -/
theorem stokesJacobian_sub_hbar_ge {q : ℝ} (hq : 1 < q) :
    1 / 12 ≤ stokesJacobian q - 1 / hbarQ q ^ 2 := by
  rw [stokesJacobian_sub_eq (lt_trans one_pos hq)]
  exact (stokesJacobian_sub_hbar_bounds (Real.log_pos hq)).1

/-- `F(q) > 1/ℏ_q²` for every `q > 1`. -/
theorem stokesJacobian_gt_inv_hbar_sq {q : ℝ} (hq : 1 < q) :
    1 / hbarQ q ^ 2 < stokesJacobian q := by
  have := stokesJacobian_sub_hbar_ge hq
  linarith

/-! ## Item 3: cancellation -/

/-- **Cancellation.** If `m K = S K · F` for every hyperbolic `K`, with a common `F ≠ 0`,
then for hyperbolic `a, b` the mass ratio is the `S`-ratio; `F` drops out. -/
theorem mass_ratio_eq_volume_ratio {K ι : Type*} [Field K]
    (hyperbolic : ι → Prop) (m S : ι → K) (F : K) (hF : F ≠ 0)
    (hm : ∀ k, hyperbolic k → m k = S k * F) {a b : ι}
    (ha : hyperbolic a) (hb : hyperbolic b) :
    m a / m b = S a / S b := by
  rw [hm a ha, hm b hb, mul_div_mul_right _ _ hF]

/-! ## Item 5: the `Â²` factorisation of `1/ℏ_q²` -/

/-- The `Â` generating function `Â(x) = (x/2) / sinh(x/2)`. -/
noncomputable def Ahat (x : ℝ) : ℝ := (x / 2) / Real.sinh (x / 2)

/-- **`Â²` identity.** For real `t ≠ 0`,
`1/(1 − e⁻ᵗ)² = eᵗ/t² · Â(t)²`. Elementary: `4 sinh²(t/2) = eᵗ (1 − e⁻ᵗ)²`. -/
theorem inv_one_sub_exp_neg_sq_eq {t : ℝ} (ht : t ≠ 0) :
    1 / (1 - Real.exp (-t)) ^ 2 = Real.exp t / t ^ 2 * Ahat t ^ 2 := by
  unfold Ahat
  have ha : 0 < Real.exp (t / 2) := Real.exp_pos _
  have hsh : Real.sinh (t / 2) ≠ 0 := by
    have h2 : t / 2 ≠ 0 := by intro h; apply ht; linarith
    exact Real.sinh_ne_zero.mpr h2
  have h1 : 1 - Real.exp (-t) ≠ 0 := by
    intro h
    have : Real.exp (-t) = Real.exp 0 := by rw [Real.exp_zero]; linarith
    exact ht (by simpa using Real.exp_injective this)
  have hsinh : Real.sinh (t / 2) = (Real.exp (t / 2) - (Real.exp (t / 2))⁻¹) / 2 := by
    rw [Real.sinh_eq, Real.exp_neg]
  have he : Real.exp t = Real.exp (t / 2) ^ 2 := by
    rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
  have hen : Real.exp (-t) = ((Real.exp (t / 2))⁻¹) ^ 2 := by
    rw [Real.exp_neg, he, inv_pow]
  rw [hsinh] at hsh ⊢
  rw [hen] at h1 ⊢
  rw [he]
  have hane : Real.exp (t / 2) ≠ 0 := ha.ne'
  field_simp

/-- **`q`-form.** For `q > 1`, `1/ℏ_q² = F(q) · Â(ln q)²`, where `F(q) = q/(ln q)²` is the
Stokes Jacobian. So the carrier `Vol/ℏ_q²` is the Stokes form `Vol · F(q)` times `Â(ln q)²`. -/
theorem inv_hbarQ_sq_eq_stokesJacobian_mul_Ahat_sq {q : ℝ} (hq : 1 < q) :
    1 / hbarQ q ^ 2 = stokesJacobian q * Ahat (Real.log q) ^ 2 := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have hl : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have h := inv_one_sub_exp_neg_sq_eq hl
  rw [Real.exp_neg, Real.exp_log hq0] at h
  unfold hbarQ stokesJacobian
  rw [one_div q, h]

/-! ## Item 6: lattice sum versus integral

`1/ln q = ∫₀^∞ q^{-s} ds` is the Laplace integral of the constant density `1`. The
two lemmas below give the same density summed over the integer lattice `s = n`: the sums
are `1/ℏ_q` and its derivative-side partner `1/ℏ_q²`. So the carrier and the Stokes form
read the same Borel data, one by a lattice sum and one by an integral; the `Â²` factor of
item 5 is the Euler–Maclaurin difference between the two. -/

/-- `Σ_{n ≥ 0} q^{-n} = 1/ℏ_q` for `q > 1`. -/
theorem hasSum_inv_pow_inv_hbarQ {q : ℝ} (hq : 1 < q) :
    HasSum (fun n : ℕ => (q⁻¹) ^ n) (hbarQ q)⁻¹ := by
  have h0 : 0 ≤ q⁻¹ := inv_nonneg.2 (by linarith)
  have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have h := hasSum_geometric_of_lt_one h0 h1
  unfold hbarQ
  rw [one_div]
  exact h

/-- `Σ_{n ≥ 0} (n + 1) q^{-n} = 1/ℏ_q²` for `q > 1`. -/
theorem hasSum_succ_mul_inv_pow_inv_hbarQ_sq {q : ℝ} (hq : 1 < q) :
    HasSum (fun n : ℕ => ((n : ℝ) + 1) * (q⁻¹) ^ n) ((hbarQ q)⁻¹ ^ 2) := by
  have h0 : 0 ≤ q⁻¹ := inv_nonneg.2 (by linarith)
  have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hn : ‖q⁻¹‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg h0]; exact h1
  have hA := hasSum_coe_mul_geometric_of_norm_lt_one hn
  have hB := hasSum_geometric_of_lt_one h0 h1
  have hne : (1 : ℝ) - q⁻¹ ≠ 0 := by linarith
  have hsum := hA.add hB
  have hf : (fun n : ℕ => ((n : ℝ) + 1) * (q⁻¹) ^ n)
      = fun n : ℕ => (n : ℝ) * (q⁻¹) ^ n + (q⁻¹) ^ n := by
    funext n; ring
  rw [hf]
  convert hsum using 1
  unfold hbarQ
  rw [one_div]
  field_simp
  ring

end QOU.Observations.ConnectorStokesJacobian
