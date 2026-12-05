import QOU.Transcendental.MassTheory.BernoulliInvExpSeries
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.SmoothSeries
import QOU.Transcendental.MassTheory.BlochDefectExactJet
import QOU.Transcendental.Core.GeometricSeriesLocatedCut

/-!
# The Li₃ expansion near 1: the jet side, and the assembly

Bean `qou-l4t2`. Turns the cited `BlochDefectJetExpansion` (`BlochDefectExactJet`) into a
theorem, modulo the calculus of the defining series, which is stated as `DefectCalculus`.

With `x = 2ħ`, put `G₀ = mainPart + P₀`, `P₀(x) = Σ_m e_{2m+4} x^{2m+4}`.

* `hasDerivAt_tsum_pow`, `summable_lc`, `hasDerivAt_P`: termwise derivatives of the jet on
  `|x| < 2π`, with coefficient bounds from Euler's `ζ(2k)`.
* `hasDerivAt_G0`, `hasDerivAt_G1`, `hasDerivAt_G2`: the third derivative of `G₀` is
  `1/(eˣ − 1)` on `(0, 2π)`, using the exact Bernoulli series
  (`BernoulliInvExpSeries.hasSum_bernoulli_inv_exp_sub_one`) and
  `k(k−1)(k−2)e_k = B_{k−2}/(k−2)!` (`jetCoeff_third_deriv`).
* `tendsto_G0`, `tendsto_G1`, `tendsto_G2_sub_log`: `G₀ → 0`, `G₀' → ζ(2)`, `G₀'' − log x → 0`
  at `0⁺`.
* `eq_zero_of_deriv_zero`: zero derivative and zero limit at `0⁺` force zero on `(0, b)`.
* `deltaB3_eq_G0`, `blochDefectJetExpansion_of`: given `DefectCalculus` (the series
  `Σ(1 − e^{−nx})/n³` has third derivative `1/(eˣ − 1)` and the matching limits at `0⁺`),
  the expansion holds **exactly** for every `0 < ħ < π`: an instance of
  `BlochDefectJetExpansion`. No estimate enters; the cut `deltaB3_jet_cut` is then a statement
  about truncation only.

* `P_convergesTo`: each level series `P i x` (`i ≤ 3`, `|x| < 2π`) is a located cut, by the
  geometric rate `r = (x/2π)²` from the same `ζ(2k)` coefficient bound (coev routing,
  route (a), owner ruling 2026-11-30).

`DefectCalculus` is supplied by the polylogarithm library (thread "Build polylogarithm
infrastructure in Lean").
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BlochDefectJetAssembly

open Real QOU.Core.BlochDefectJet QOU.Archimedean.BlochDefectExactJet


/-- Termwise derivative of `Σ c_m y^{2m+j}` on `(−R, R)`. -/
theorem hasDerivAt_tsum_pow (c : ℕ → ℝ) (j : ℕ) (hj : 1 ≤ j) (R : ℝ)
    (hs : Summable fun m : ℕ => |c m| * ((2 * m + j : ℕ) : ℝ) * R ^ (2 * m + j - 1))
    (x : ℝ) (hx : |x| < R) :
    HasDerivAt (fun y => ∑' m : ℕ, c m * y ^ (2 * m + j))
      (∑' m : ℕ, c m * ((2 * m + j : ℕ) : ℝ) * x ^ (2 * m + j - 1)) x := by
  have hR : 0 < R := lt_of_le_of_lt (abs_nonneg x) hx
  refine hasDerivAt_tsum_of_isPreconnected (t := Set.Ioo (-R) R) (y₀ := 0)
    (g := fun m y => c m * y ^ (2 * m + j))
    (g' := fun m y => c m * ((2 * m + j : ℕ) : ℝ) * y ^ (2 * m + j - 1)) hs isOpen_Ioo
    isPreconnected_Ioo (fun m y _ => ?_) (fun m y hy => ?_) ⟨by linarith, hR⟩ ?_
    ⟨by linarith [neg_abs_le x], lt_of_le_of_lt (le_abs_self x) hx⟩
  · have := (hasDerivAt_pow (2 * m + j) y).const_mul (c m)
    convert this using 1
    push_cast; ring
  · rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_pow, Nat.abs_cast]
    have hy' : |y| ≤ R := abs_le.mpr ⟨hy.1.le, hy.2.le⟩
    gcongr
  · have : (fun m : ℕ => c m * (0 : ℝ) ^ (2 * m + j)) = fun _ => 0 := by
      funext m; rw [zero_pow (by omega), mul_zero]
    rw [this]; exact summable_zero

/-- The level-`i` coefficients: `c i m = e_{2m+4}·(2m+4)⋯(2m+5−i)`. -/
noncomputable def lc : ℕ → ℕ → ℝ
  | 0, m => (jetCoeff (2 * m + 4) : ℝ)
  | i + 1, m => lc i m * ((2 * m + (4 - i) : ℕ) : ℝ)

theorem lc_three (m : ℕ) :
    lc 3 m = (bernoulli (2 * m + 2) : ℝ) / (2 * m + 2).factorial := by
  have h := jetCoeff_third_deriv (2 * m + 4) (by omega)
  have e1 : 2 * m + 4 - 1 = 2 * m + 3 := by omega
  have e2 : 2 * m + 4 - 2 = 2 * m + 2 := by omega
  rw [e1, e2] at h
  simp only [lc]
  have hq : ((jetCoeff (2 * m + 4) : ℚ) : ℝ) * ((2 * m + 4 : ℕ) : ℝ) * ((2 * m + 3 : ℕ) : ℝ) *
      ((2 * m + 2 : ℕ) : ℝ) = (((2 * m + 4 : ℕ) : ℚ) * ((2 * m + 3 : ℕ) : ℚ) *
        ((2 * m + 2 : ℕ) : ℚ) * jetCoeff (2 * m + 4) : ℚ) := by push_cast; ring
  rw [show 4 - 0 = 4 by rfl, show 4 - 1 = 3 by rfl, show 4 - 2 = 2 by rfl, hq, h]
  push_cast; ring

theorem abs_lc_three_le (m : ℕ) : |lc 3 m| ≤ π ^ 2 / 3 * ((1 / (2 * π)) ^ 2) ^ (m + 1) := by
  rw [lc_three]
  have hB := abs_bernoulli_even_le (m + 1) (by omega)
  rw [show 2 * (m + 1) = 2 * m + 2 by ring, show 2 * m + 2 - 1 = 2 * m + 1 by omega] at hB
  have hpi : 0 < π := pi_pos
  have hF : (0 : ℝ) < (2 * m + 2).factorial := by exact_mod_cast Nat.factorial_pos _
  rw [abs_div, abs_of_pos hF, div_le_iff₀ hF]
  calc |(bernoulli (2 * m + 2) : ℝ)| ≤ π ^ 2 / 6 * (2 * m + 2).factorial / (2 ^ (2 * m + 1) * π ^ (2 * m + 2)) := by
        exact_mod_cast hB
    _ = π ^ 2 / 3 * ((1 / (2 * π)) ^ 2) ^ (m + 1) * (2 * m + 2).factorial := by
        rw [← pow_mul, div_pow, one_pow, mul_pow, show 2 * (m + 1) = 2 * m + 2 by ring,
          show 2 * m + 2 = (2 * m + 1) + 1 by ring, pow_succ 2 (2 * m + 1)]
        field_simp
        ring

theorem abs_lc_le (i m : ℕ) (hi : i ≤ 3) : |lc i m| ≤ |lc 3 m| := by
  have step : ∀ i, i < 3 → |lc i m| ≤ |lc (i + 1) m| := by
    intro i hi
    simp only [lc]
    rw [abs_mul, Nat.abs_cast]
    have : (1 : ℝ) ≤ ((2 * m + (4 - i) : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ 2 * m + (4 - i))
    nlinarith [abs_nonneg (lc i m)]
  interval_cases i
  · exact (step 0 (by norm_num)).trans ((step 1 (by norm_num)).trans (step 2 (by norm_num)))
  · exact (step 1 (by norm_num)).trans (step 2 (by norm_num))
  · exact step 2 (by norm_num)
  · exact le_rfl

theorem summable_lc (i j : ℕ) (hi : i ≤ 3) (R : ℝ) (hR0 : 0 ≤ R) (hR : R < 2 * π) :
    Summable fun m : ℕ => |lc i m| * R ^ (2 * m + j) := by
  have hpi : 0 < π := pi_pos
  set s : ℝ := (R / (2 * π)) ^ 2
  have hs0 : 0 ≤ s := by positivity
  have hs1 : s < 1 := by
    have h1 : R / (2 * π) < 1 := by rw [div_lt_one (by positivity)]; exact hR
    have h0 : 0 ≤ R / (2 * π) := by positivity
    show (R / (2 * π)) ^ 2 < 1; nlinarith
  have hg : Summable fun m : ℕ => π ^ 2 / 3 * (1 / (2 * π)) ^ 2 * R ^ j * s ^ m :=
    (summable_geometric_of_lt_one hs0 hs1).mul_left _
  refine Summable.of_nonneg_of_le (fun m => by positivity) (fun m => ?_) hg
  calc |lc i m| * R ^ (2 * m + j) ≤ (π ^ 2 / 3 * ((1 / (2 * π)) ^ 2) ^ (m + 1)) * R ^ (2 * m + j) := by
        gcongr; exact (abs_lc_le i m hi).trans (abs_lc_three_le m)
    _ = π ^ 2 / 3 * (1 / (2 * π)) ^ 2 * R ^ j * s ^ m := by
        simp only [s]
        rw [div_eq_mul_one_div R]
        ring

/-- The level-`i` power series `Σ_m lc i m · x^{2m+4−i}`. -/
noncomputable def P (i : ℕ) (x : ℝ) : ℝ := ∑' m : ℕ, lc i m * x ^ (2 * m + (4 - i))

theorem hasDerivAt_P (i : ℕ) (hi : i < 3) (x : ℝ) (hx : |x| < 2 * π) :
    HasDerivAt (P i) (P (i + 1) x) x := by
  have hpi : 0 < π := pi_pos
  set R := (|x| + 2 * π) / 2
  have hR0 : 0 ≤ R := by positivity
  have hxR : |x| < R := by simp only [R]; linarith
  have hR : R < 2 * π := by simp only [R]; linarith
  have hs : Summable fun m : ℕ => |lc i m| * ((2 * m + (4 - i) : ℕ) : ℝ) * R ^ (2 * m + (4 - i) - 1) := by
    have := summable_lc (i + 1) (3 - i) (by omega) R hR0 hR
    convert this using 2 with m
    simp only [lc]
    rw [abs_mul, Nat.abs_cast, show 2 * m + (4 - i) - 1 = 2 * m + (3 - i) by omega]
  have h := hasDerivAt_tsum_pow (lc i) (4 - i) (by omega) R hs x hxR
  convert h using 1
  simp only [P, lc]
  congr 1; funext m
  rw [show 2 * m + (4 - (i + 1)) = 2 * m + (4 - i) - 1 by omega]

theorem P_three (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) :
    P 3 x = 1 / (Real.exp x - 1) - 1 / x + 1 / 2 := by
  rw [← (QOU.Archimedean.BernoulliInvExpSeries.hasSum_bernoulli_inv_exp_sub_one x hx hx2).tsum_eq]
  simp only [P]
  congr 1; funext m
  rw [lc_three]

/-- The jet side `G = main + P₀` and its first two derivatives. -/
noncomputable def G0 (x : ℝ) : ℝ := mainPart x + P 0 x
noncomputable def G1 (x : ℝ) : ℝ := π ^ 2 / 6 + x * Real.log x - x - x ^ 2 / 4 + P 1 x
noncomputable def G2 (x : ℝ) : ℝ := Real.log x - x / 2 + P 2 x

theorem hasDerivAt_G0 (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) : HasDerivAt G0 (G1 x) x := by
  have hxa : |x| < 2 * π := by rw [abs_of_pos hx]; exact hx2
  have hP := hasDerivAt_P 0 (by norm_num) x hxa
  have hlog := Real.hasDerivAt_log hx.ne'
  have hm : HasDerivAt mainPart (π ^ 2 / 6 + x * Real.log x - x - x ^ 2 / 4) x := by
    unfold mainPart
    rw [jetCoeff_three]
    have h1 := ((hasDerivAt_id x).const_mul (π ^ 2 / 6))
    have h2 := ((hasDerivAt_pow 2 x).div_const 2).mul (hlog.sub_const (3 / 2))
    have h3 := (hasDerivAt_pow 3 x).const_mul (((-1 / 12 : ℚ) : ℝ))
    convert (h1.add h2).add h3 using 1
    push_cast; field_simp; ring
  convert hm.add hP using 1

theorem hasDerivAt_G1 (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) : HasDerivAt G1 (G2 x) x := by
  have hxa : |x| < 2 * π := by rw [abs_of_pos hx]; exact hx2
  have hP := hasDerivAt_P 1 (by norm_num) x hxa
  have hlog := Real.hasDerivAt_log hx.ne'
  have h := ((((hasDerivAt_const x (π ^ 2 / 6)).add ((hasDerivAt_id x).mul hlog)).sub
    (hasDerivAt_id x)).sub ((hasDerivAt_pow 2 x).div_const 4)).add hP
  convert h using 1
  simp only [G2, id]; push_cast; field_simp; ring

theorem hasDerivAt_G2 (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) :
    HasDerivAt G2 (1 / (Real.exp x - 1)) x := by
  have hxa : |x| < 2 * π := by rw [abs_of_pos hx]; exact hx2
  have hP := hasDerivAt_P 2 (by norm_num) x hxa
  have hlog := Real.hasDerivAt_log hx.ne'
  have h := (hlog.sub ((hasDerivAt_id x).div_const 2)).add hP
  convert h using 1
  rw [show (2 + 1 : ℕ) = 3 from rfl, P_three x hx hx2]; field_simp; ring

open Filter Topology Set in
/-- A function on `(0, b)` with zero derivative and limit `0` at `0⁺` vanishes. -/
theorem eq_zero_of_deriv_zero {f f' : ℝ → ℝ} {b : ℝ}
    (hd : ∀ x ∈ Ioo 0 b, HasDerivAt f (f' x) x) (h0 : ∀ x ∈ Ioo 0 b, f' x = 0)
    (hlim : Tendsto f (𝓝[>] 0) (𝓝 0)) : ∀ x ∈ Ioo 0 b, f x = 0 := by
  intro x hx
  have hconst : ∀ y ∈ Ioo 0 x, f y = f x := by
    intro y hy
    obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope f f' hy.2
      (fun z hz => (hd z ⟨lt_of_lt_of_le hy.1 hz.1, lt_of_le_of_lt hz.2 hx.2⟩).continuousAt.continuousWithinAt)
      (fun z hz => hd z ⟨lt_trans hy.1 hz.1, lt_trans hz.2 hx.2⟩)
    rw [h0 c ⟨lt_trans hy.1 hc.1, lt_trans hc.2 hx.2⟩] at hcd
    have hne : x - y ≠ 0 := by linarith [hy.2]
    field_simp at hcd
    linarith
  have hev : f =ᶠ[𝓝[>] 0] fun _ => f x := by
    filter_upwards [Ioo_mem_nhdsGT hx.1] with y hy using hconst y hy
  have ht : Tendsto f (𝓝[>] 0) (𝓝 (f x)) := (tendsto_congr' hev).mpr tendsto_const_nhds
  exact tendsto_nhds_unique ht hlim

/-- The jet series `P₀` is the sum of the even terms. -/
theorem hasSum_evenTerm_P0 (x : ℝ) (hx : |x| < 2 * π) : HasSum (evenTerm x) (P 0 x) := by
  have hs : Summable fun m : ℕ => |lc 0 m| * |x| ^ (2 * m + 4) :=
    summable_lc 0 4 (by norm_num) |x| (abs_nonneg x) hx
  have hs' : Summable (evenTerm x) := by
    refine Summable.of_norm_bounded hs (fun m => ?_)
    simp only [evenTerm, lc, Real.norm_eq_abs, abs_mul, abs_pow]; exact le_rfl
  convert hs'.hasSum using 1

open Filter Topology Set

theorem continuousAt_P (i : ℕ) (hi : i < 3) : ContinuousAt (P i) 0 :=
  (hasDerivAt_P i hi 0 (by rw [abs_zero]; positivity)).continuousAt

theorem P_zero (i : ℕ) (hi : i < 4) : P i 0 = 0 := by
  simp only [P]
  rw [show (fun m : ℕ => lc i m * (0 : ℝ) ^ (2 * m + (4 - i))) = fun _ => 0 from
    funext fun m => by rw [zero_pow (by omega), mul_zero]]
  exact tsum_zero

theorem tendsto_G0 : Tendsto G0 (𝓝[>] 0) (𝓝 0) := by
  have hc : ContinuousAt (fun x : ℝ => π ^ 2 / 6 * x + (x * (x * Real.log x)) / 2 - 3 / 4 * x ^ 2 +
      (jetCoeff 3 : ℝ) * x ^ 3 + P 0 x) 0 := by
    have hml : ContinuousAt (fun x : ℝ => x * Real.log x) 0 := continuous_mul_log.continuousAt
    have hP := continuousAt_P 0 (by norm_num)
    fun_prop (disch := assumption)
  have h := (hc.continuousWithinAt (s := Ioi (0 : ℝ))).tendsto
  simp only [mul_zero, zero_mul, zero_div, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, sub_zero, add_zero, P_zero 0 (by norm_num)] at h
  refine h.congr (fun x => ?_)
  simp only [G0, mainPart]; ring

theorem tendsto_G1 : Tendsto G1 (𝓝[>] 0) (𝓝 (π ^ 2 / 6)) := by
  have hc : ContinuousAt (fun x : ℝ => π ^ 2 / 6 + x * Real.log x - x - x ^ 2 / 4 + P 1 x) 0 := by
    have hml : ContinuousAt (fun x : ℝ => x * Real.log x) 0 := continuous_mul_log.continuousAt
    have hP := continuousAt_P 1 (by norm_num)
    fun_prop (disch := assumption)
  have h := (hc.continuousWithinAt (s := Ioi (0 : ℝ))).tendsto
  simpa [P_zero 1 (by norm_num)] using h

theorem tendsto_G2_sub_log : Tendsto (fun x => G2 x - Real.log x) (𝓝[>] 0) (𝓝 0) := by
  have hc : ContinuousAt (fun x : ℝ => -(x / 2) + P 2 x) 0 := by
    have hP := continuousAt_P 2 (by norm_num)
    fun_prop (disch := assumption)
  have h := (hc.continuousWithinAt (s := Ioi (0 : ℝ))).tendsto
  simp only [zero_div, neg_zero, P_zero 2 (by norm_num), add_zero] at h
  refine h.congr (fun x => ?_)
  simp only [G2]; ring

/-- What the defining series side has to supply: `F(x) = deltaB3 (e^{x/2})`, i.e.
`Σ_{n ≥ 1}(1 − e^{−nx})/n³`, has `F''' = 1/(eˣ − 1)` on `(0, 2π)`, `F → 0`, `F' → ζ(2)` and
`F'' − log x → 0` at `0⁺`. -/
structure DefectCalculus (F1 F2 : ℝ → ℝ) : Prop where
  d0 : ∀ x ∈ Ioo 0 (2 * π),
    HasDerivAt (fun y => QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3 (Real.exp (y / 2)))
      (F1 x) x
  d1 : ∀ x ∈ Ioo 0 (2 * π), HasDerivAt F1 (F2 x) x
  d2 : ∀ x ∈ Ioo 0 (2 * π), HasDerivAt F2 (1 / (Real.exp x - 1)) x
  l0 : Tendsto (fun y => QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3 (Real.exp (y / 2)))
    (𝓝[>] 0) (𝓝 0)
  l1 : Tendsto F1 (𝓝[>] 0) (𝓝 (π ^ 2 / 6))
  l2 : Tendsto (fun y => F2 y - Real.log y) (𝓝[>] 0) (𝓝 0)

/-- **The expansion, from the calculus facts.** On `(0, 2π)`, `deltaB3 (e^{x/2}) = G₀(x)`. -/
theorem deltaB3_eq_G0 {F1 F2 : ℝ → ℝ} (hF : DefectCalculus F1 F2) :
    ∀ x ∈ Ioo 0 (2 * π),
      QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3 (Real.exp (x / 2)) = G0 x := by
  have hpi : 0 < π := pi_pos
  -- level 2
  have e2 := eq_zero_of_deriv_zero (f := fun x => F2 x - G2 x) (f' := fun _ => 0)
    (fun x hx => by
      have := (hF.d2 x hx).sub (hasDerivAt_G2 x hx.1 hx.2); simpa using this)
    (fun _ _ => rfl)
    (by have := hF.l2.sub tendsto_G2_sub_log; simpa using this)
  -- level 1
  have e1 := eq_zero_of_deriv_zero (f := fun x => F1 x - G1 x) (f' := fun x => F2 x - G2 x)
    (fun x hx => (hF.d1 x hx).sub (hasDerivAt_G1 x hx.1 hx.2)) e2
    (by have := hF.l1.sub tendsto_G1; simpa using this)
  -- level 0
  have e0 := eq_zero_of_deriv_zero
    (f := fun x => QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3 (Real.exp (x / 2)) - G0 x)
    (f' := fun x => F1 x - G1 x)
    (fun x hx => (hF.d0 x hx).sub (hasDerivAt_G0 x hx.1 hx.2)) e1
    (by have := hF.l0.sub tendsto_G0; simpa using this)
  intro x hx
  have := e0 x hx
  simp only at this
  linarith

/-- **The cited hypothesis, discharged** given the calculus facts. -/
theorem blochDefectJetExpansion_of {F1 F2 : ℝ → ℝ} (hF : DefectCalculus F1 F2) (ħ : ℝ)
    (h0 : 0 < ħ) (hπ : ħ < π) : BlochDefectJetExpansion ħ := by
  refine ⟨h0, hπ, ?_⟩
  have hx : 2 * ħ ∈ Ioo 0 (2 * π) := ⟨by linarith, by linarith⟩
  have hE := deltaB3_eq_G0 hF (2 * ħ) hx
  rw [show 2 * ħ / 2 = ħ by ring] at hE
  rw [hE, G0, add_sub_cancel_left]
  have hev := hasSum_evenTerm_P0 (2 * ħ) (by rw [abs_of_pos (by linarith)]; linarith)
  have hinj : Function.Injective (fun m : ℕ => 2 * m + 4) := by
    intro a b hab; simp only at hab; omega
  have hzero : ∀ k ∉ Set.range (fun m : ℕ => 2 * m + 4), jetTerm (2 * ħ) k = 0 := by
    intro k hk
    unfold jetTerm
    split_ifs with h4
    · have hodd : Odd k := by
        rcases Nat.even_or_odd k with he | ho
        · exfalso; obtain ⟨j, rfl⟩ := he
          exact hk ⟨j - 2, by simp only; omega⟩
        · exact ho
      have h5 : 5 ≤ k := by obtain ⟨j, rfl⟩ := hodd; omega
      rw [jetCoeff_odd_eq_zero k hodd h5]; simp
    · rfl
  refine (hinj.hasSum_iff hzero).mp ?_
  convert hev using 1
  funext m
  simp [jetTerm, evenTerm, Function.comp]

/-! ### `P i x` as a located cut -/

/-- **`P i x` is a located cut, by the geometric rate `(x/2π)²`** (coev routing, route (a)):
for `i ≤ 3` and `|x| < 2π` the partial sums of `Σ_m lc i m · x^{2m+4−i}` converge to `P i x`
with `|term m| ≤ (π²/3)(1/2π)²|x|^{4−i} · ((x/2π)²)^m`. -/
theorem P_convergesTo (i : ℕ) (hi : i ≤ 3) {x : ℝ} (hx : |x| < 2 * π) :
    QOU.Core.CutLimit.ConvergesTo
      (fun n => ∑ m ∈ Finset.range n, lc i m * x ^ (2 * m + (4 - i))) (P i x) := by
  have hpi : 0 < π := pi_pos
  have hr0 : (0 : ℝ) ≤ (x / (2 * π)) ^ 2 := sq_nonneg _
  have hr1 : (x / (2 * π)) ^ 2 < 1 := by
    rw [← sq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 * π)]
    have h1 : |x| / (2 * π) < 1 := by rw [div_lt_one (by positivity)]; exact hx
    have h0 : 0 ≤ |x| / (2 * π) := by positivity
    nlinarith
  refine QOU.Transcendental.GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric
    (C := π ^ 2 / 3 * (1 / (2 * π)) ^ 2 * |x| ^ (4 - i)) hr0 hr1 fun m => ?_
  calc |lc i m * x ^ (2 * m + (4 - i))| = |lc i m| * |x| ^ (2 * m + (4 - i)) := by
        rw [abs_mul, abs_pow]
    _ ≤ (π ^ 2 / 3 * ((1 / (2 * π)) ^ 2) ^ (m + 1)) * |x| ^ (2 * m + (4 - i)) := by
        gcongr; exact (abs_lc_le i m hi).trans (abs_lc_three_le m)
    _ = π ^ 2 / 3 * (1 / (2 * π)) ^ 2 * |x| ^ (4 - i) * ((x / (2 * π)) ^ 2) ^ m := by
        rw [show (x / (2 * π)) ^ 2 = (1 / (2 * π)) ^ 2 * |x| ^ 2 by rw [sq_abs]; ring,
          mul_pow, pow_succ ((1 / (2 * π)) ^ 2) m, pow_add |x| (2 * m) (4 - i), pow_mul |x| 2 m]
        ring

end BlochDefectJetAssembly
end QOU.Archimedean
