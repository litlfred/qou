import Mathlib.Analysis.SpecialFunctions.Trigonometric.EulerSineProd
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.NumberTheory.LSeries.RiemannZeta
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# The Clausen / Lobachevsky "horn" series

Lewin, *Polylogarithms and Associated Functions*, §4.2 (eqs. (4.24)–(4.28)) and §7.1:
for `0 < θ < 2π`

    Cl₂(θ) = θ − θ log θ + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n}),

and, with `Λ(θ) = Cl₂(2θ)/2`, for `0 < θ < π`

    Λ(θ) = θ − θ log(2θ) + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) π^{2n}).

The input is the **log-sinc power series** (Lewin (4.23)): for `|x| < π`

    log(sin x / x) = − Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n}).

## Route

1. *Log-sinc series.* Euler's sine product (`Real.tendsto_euler_sin_prod`) gives
   `sin x / x = Π_k (1 − x²/(k²π²))`; take logs, expand each
   `−log(1 − a) = Σ_n aⁿ/n`, and swap the double sum (all terms `≥ 0`,
   `summable_prod_of_nonneg`). The inner sum over `k` is `ζ(2n)`.
2. *Horn series.* The corpus proves `Cl₂'(θ) = −log(2 sin(θ/2))` on `(0, 2π)`
   (`QOU.Knot.hasDerivAt_Cl_2_series`). Since
   `−log(2 sin(θ/2)) = −log θ − log(sin(θ/2)/(θ/2))`, the right-hand side has the
   same derivative (termwise differentiation, `hasDerivAt_tsum_of_isPreconnected`,
   with the geometric bound `ζ(2n) ≤ ζ(2)`, `(θ/2π)^{2n}`). Both sides are `0` at
   `θ = 0` and continuous on `[0, θ]` (`θ log θ → 0`), so the mean value theorem
   identifies them.
3. *Two-sided bounds.* Every series term is `≥ 0` for `θ > 0`, so partial sums are
   lower bounds; the tail after `N` terms is at most a geometric series with ratio
   `(θ/2π)²`, giving a closed-form upper bound.

## Conventions

* `zetaR s = Σ_{k≥0} 1/k^s` (the `k = 0` term is `1/0 = 0` for `s ≠ 0`), the
  real Riemann zeta value at a natural number; `riemannZeta_natCast_eq_zetaR` and
  `zetaR_two_mul_eq_bernoulli` relate it to Mathlib's `riemannZeta` and to the
  rational Bernoulli form `ζ(2n) = (−1)^{n+1} B_{2n} (2π)^{2n} / (2 (2n)!)`.
* All series are indexed by `n : ℕ`; the `n = 0` term carries the factor `1/n = 1/0 = 0`
  in Lean, so it vanishes and the sums are the `n ≥ 1` sums of the literature.
* `log(sin x) − log x` is `QOU.Knot.FigureEightVolume.logSinc x`
  (`KashaevEndpointSplit.lean`); `hasSum_log_sin_sub_log` is stated in that
  unfolded form so it can be used there without importing this file's cone.

-- Ref: [lewin1981] Polylogarithms and Associated Functions, §4.2, §7.1
-/

namespace QOU.Transcendental.Polylog.ClausenHorn

open Real Set Filter Topology
open scoped Nat

/-! ### Real zeta values -/

/-- The real Riemann zeta value at a natural number `s`, as the series
`ζ(s) = Σ_{k≥1} 1/k^s` (written over all `k ≥ 0`; the `k = 0` term is `0`). -/
noncomputable def zetaR (s : ℕ) : ℝ := ∑' k : ℕ, 1 / (k : ℝ) ^ s

/-- For `s > 1` the series `Σ 1/k^s` converges. -/
theorem summable_zetaR {s : ℕ} (hs : 1 < s) : Summable (fun k : ℕ => 1 / (k : ℝ) ^ s) :=
  Real.summable_one_div_nat_pow.2 hs

/-- For `s > 1`, `Σ_{k≥0} 1/(k+1)^s = ζ(s)`. -/
theorem hasSum_zetaR_succ {s : ℕ} (hs : 1 < s) :
    HasSum (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ s) (zetaR s) := by
  have h := (summable_zetaR hs).hasSum
  rw [← hasSum_nat_add_iff' 1] at h
  have hs0 : s ≠ 0 := by omega
  simpa [Finset.sum_range_one, hs0, zetaR] using h

/-- `ζ(s) ≥ 0`. -/
theorem zetaR_nonneg (s : ℕ) : 0 ≤ zetaR s :=
  tsum_nonneg fun k => by positivity

/-- `ζ` is non-increasing on the integers `> 1`: if `1 < s ≤ t` then `ζ(t) ≤ ζ(s)`. -/
theorem zetaR_le_of_le {s t : ℕ} (hs : 1 < s) (hst : s ≤ t) : zetaR t ≤ zetaR s := by
  unfold zetaR
  refine Summable.tsum_le_tsum (fun k => ?_) (summable_zetaR (by omega)) (summable_zetaR hs)
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp [show t ≠ 0 by omega, show s ≠ 0 by omega]
  · have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
    exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ hk1 hst)

/-- `ζ(2) = π²/6` (Mathlib's Basel problem). -/
theorem zetaR_two : zetaR 2 = π ^ 2 / 6 := hasSum_zeta_two.tsum_eq

/-- **Bernoulli form.** For `n ≥ 1`, `ζ(2n) = (−1)^{n+1} B_{2n} (2π)^{2n} / (2 (2n)!)`,
from Mathlib's `hasSum_zeta_nat`. -/
theorem zetaR_two_mul_eq_bernoulli {n : ℕ} (hn : n ≠ 0) :
    zetaR (2 * n) =
      (-1 : ℝ) ^ (n + 1) * bernoulli (2 * n) * (2 * π) ^ (2 * n) / (2 * (2 * n)!) := by
  rw [zetaR, (hasSum_zeta_nat hn).tsum_eq]
  obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
  have h1 : 2 * (j + 1) - 1 = 2 * j + 1 := by omega
  have h2 : (2 : ℝ) ^ (2 * (j + 1)) = 2 * 2 ^ (2 * j + 1) := by ring
  rw [h1, mul_pow, h2]
  field_simp

/-- `ζ(s)` (real series) is Mathlib's `riemannZeta s` for natural `s > 1`. -/
theorem riemannZeta_natCast_eq_zetaR {s : ℕ} (hs : 1 < s) :
    riemannZeta s = (zetaR s : ℂ) := by
  rw [zeta_nat_eq_tsum_of_gt_one hs, zetaR, Complex.ofReal_tsum]
  congr 1
  funext k
  push_cast
  rfl

/-! ### The log-sinc power series -/

/-- Core double-series computation: for `0 < |u| < 1`,
`−log(sin(πu)/(πu)) = Σ_{m≥0} ζ(2(m+1)) (u²)^{m+1} / (m+1)`. -/
private lemma hasSum_neg_log_sinc_core {u : ℝ} (hu : |u| < 1) (hu0 : u ≠ 0) :
    HasSum (fun m : ℕ => zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) / (m + 1))
      (-Real.log (Real.sin (π * u) / (π * u))) := by
  set a : ℕ → ℝ := fun j => u ^ 2 / ((j : ℝ) + 1) ^ 2 with ha
  have hu2 : u ^ 2 < 1 := (sq_lt_one_iff_abs_lt_one u).2 hu
  have ha0 : ∀ j, 0 ≤ a j := fun j => by positivity
  have ha1 : ∀ j, a j < 1 := fun j => by
    simp only [ha]
    rw [div_lt_one (by positivity)]
    have : (1 : ℝ) ≤ ((j : ℝ) + 1) ^ 2 :=
      one_le_pow₀ (by linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)])
    linarith
  set F : ℕ × ℕ → ℝ := fun p => a p.2 ^ (p.1 + 1) / (p.1 + 1) with hF
  have hF0 : 0 ≤ F := fun p => by
    simp only [hF, Pi.zero_apply]
    exact div_nonneg (pow_nonneg (ha0 _) _) (by positivity)
  have hinner : ∀ m : ℕ, HasSum (fun j => F (m, j))
      (zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) / (m + 1)) := by
    intro m
    have h := (hasSum_zetaR_succ (s := 2 * (m + 1)) (by omega)).mul_left
      ((u ^ 2) ^ (m + 1) / (m + 1))
    convert h using 1
    · funext j
      simp only [hF, ha]
      rw [div_pow, ← pow_mul, ← pow_mul]
      field_simp
    · ring
  have houter : ∀ j : ℕ, HasSum (fun m => F (m, j)) (-Real.log (1 - a j)) := by
    intro j
    have h := Real.hasSum_pow_div_log_of_abs_lt_one (x := a j)
      (by rw [abs_of_nonneg (ha0 j)]; exact ha1 j)
    simpa [hF] using h
  have hsumm : Summable F := by
    rw [summable_prod_of_nonneg hF0]
    refine ⟨fun m => (hinner m).summable, ?_⟩
    refine Summable.of_nonneg_of_le (fun m => tsum_nonneg (fun j => hF0 _)) (fun m => ?_)
      ((summable_geometric_of_lt_one (sq_nonneg u) hu2).mul_left (zetaR 2))
    rw [(hinner m).tsum_eq]
    have hm1 : (1 : ℝ) ≤ (m : ℝ) + 1 := by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
    calc zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) / (m + 1)
        ≤ zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) :=
          div_le_self (mul_nonneg (zetaR_nonneg _) (pow_nonneg (sq_nonneg u) _)) hm1
      _ ≤ zetaR 2 * (u ^ 2) ^ m :=
          mul_le_mul (zetaR_le_of_le (by norm_num) (by omega))
            (pow_le_pow_of_le_one (sq_nonneg u) hu2.le (by omega))
            (pow_nonneg (sq_nonneg u) _) (zetaR_nonneg 2)
  have hS := hsumm.hasSum
  have h1 := hS.prod_fiberwise hinner
  have h2 : HasSum (fun j => -Real.log (1 - a j)) (∑' p, F p) := by
    have : HasSum (F ∘ (Equiv.prodComm ℕ ℕ)) (∑' p, F p) :=
      (Equiv.prodComm ℕ ℕ).hasSum_iff.2 hS
    exact this.prod_fiberwise (fun j => houter j)
  have hπu : π * u ≠ 0 := mul_ne_zero pi_ne_zero hu0
  have hsin : Real.sin (π * u) ≠ 0 := by
    have hb := abs_lt.1 hu
    rw [Ne, Real.sin_eq_zero_iff_of_lt_of_lt (by nlinarith [pi_pos]) (by nlinarith [pi_pos])]
    exact hπu
  have hP : Tendsto (fun n => ∏ j ∈ Finset.range n, (1 - a j)) atTop
      (𝓝 (Real.sin (π * u) / (π * u))) := by
    refine ((Real.tendsto_euler_sin_prod u).div_const (π * u)).congr (fun n => ?_)
    rw [mul_div_cancel_left₀ _ hπu]
  have hlog : Tendsto (fun n => ∑ j ∈ Finset.range n, -Real.log (1 - a j)) atTop
      (𝓝 (-Real.log (Real.sin (π * u) / (π * u)))) := by
    refine (hP.log (div_ne_zero hsin hπu)).neg.congr (fun n => ?_)
    rw [Real.log_prod _ _ (fun j _ => (sub_pos.2 (ha1 j)).ne'), Finset.sum_neg_distrib]
  have huniq := tendsto_nhds_unique h2.tendsto_sum_nat hlog
  rwa [huniq] at h1

/-- **Log-sinc power series** (Lewin (4.23)). For `|x| < π`,
`−log(sin x / x) = Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n})`
(the `n = 0` term is `0` because of the factor `1/n`; at `x = 0` both sides are `0`). -/
theorem hasSum_neg_log_sin_div {x : ℝ} (hx : |x| < π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * x ^ (2 * n) / (n * π ^ (2 * n)))
      (-Real.log (Real.sin x / x)) := by
  rcases eq_or_ne x 0 with rfl | hx0
  · convert hasSum_zero using 1
    · funext n
      rcases n with _ | n <;> simp
    · simp
  have hu : |x / π| < 1 := by
    rw [abs_div, abs_of_pos pi_pos, div_lt_one pi_pos]; exact hx
  have hu0 : x / π ≠ 0 := div_ne_zero hx0 pi_ne_zero
  have h := hasSum_neg_log_sinc_core hu hu0
  rw [mul_div_cancel₀ _ pi_ne_zero] at h
  refine (hasSum_nat_add_iff' 1).1 ?_
  simp only [Finset.sum_range_one, Nat.cast_zero, zero_mul, div_zero, sub_zero]
  convert h using 1
  funext m
  push_cast
  rw [div_pow, div_pow, ← pow_mul, ← pow_mul]
  field_simp

/-- **Log-sinc power series, log form.** For `|x| < π`,
`log(sin x / x) = −Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n})`. -/
theorem hasSum_log_sin_div {x : ℝ} (hx : |x| < π) :
    HasSum (fun n : ℕ => -(zetaR (2 * n) * x ^ (2 * n) / (n * π ^ (2 * n))))
      (Real.log (Real.sin x / x)) := by
  simpa using (hasSum_neg_log_sin_div hx).neg

/-- **Log-sinc power series, `logSinc` form.** For `0 < x < π`,
`log(sin x) − log x = −Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n})`; the left side is the corpus's
`QOU.Knot.FigureEightVolume.logSinc x`. -/
theorem hasSum_log_sin_sub_log {x : ℝ} (h0 : 0 < x) (hpi : x < π) :
    HasSum (fun n : ℕ => -(zetaR (2 * n) * x ^ (2 * n) / (n * π ^ (2 * n))))
      (Real.log (Real.sin x) - Real.log x) := by
  rw [← Real.log_div (Real.sin_pos_of_pos_of_lt_pi h0 hpi).ne' h0.ne']
  exact hasSum_log_sin_div (by rw [abs_of_pos h0]; exact hpi)

/-! ### The horn series -/

/-- The `m`-th horn term `ζ(2(m+1)) y^{2m+3} / ((m+1)(2m+3)(2π)^{2(m+1)})`. -/
private noncomputable def hornTerm (m : ℕ) (y : ℝ) : ℝ :=
  zetaR (2 * (m + 1)) * y ^ (2 * m + 3) / ((m + 1) * (2 * m + 3) * (2 * π) ^ (2 * (m + 1)))

/-- Its derivative `ζ(2(m+1))/(m+1) · (y²/(2π)²)^{m+1}`. -/
private noncomputable def hornDeriv (m : ℕ) (y : ℝ) : ℝ :=
  zetaR (2 * (m + 1)) / (m + 1) * (y ^ 2 / (2 * π) ^ 2) ^ (m + 1)

/-- Every horn term vanishes at `y = 0`. -/
private lemma hornTerm_zero (m : ℕ) : hornTerm m 0 = 0 := by
  simp [hornTerm]

/-- `d/dy hornTerm m y = hornDeriv m y`. -/
private lemma hasDerivAt_hornTerm (m : ℕ) (y : ℝ) : HasDerivAt (hornTerm m) (hornDeriv m y) y := by
  have h := (hasDerivAt_pow (2 * m + 3) y).const_mul
    (zetaR (2 * (m + 1)) / ((m + 1) * (2 * m + 3) * (2 * π) ^ (2 * (m + 1))))
  convert h using 1
  · funext z
    simp only [hornTerm]
    ring
  · simp only [hornDeriv, show 2 * m + 3 - 1 = 2 * (m + 1) by omega]
    rw [div_pow, ← pow_mul, ← pow_mul]
    push_cast
    field_simp

/-- On `(−ρ, ρ)`, `|hornDeriv m y| ≤ ζ(2) (ρ²/(2π)²)^{m+1}`. -/
private lemma norm_hornDeriv_le {ρ y : ℝ} (hy : y ∈ Ioo (-ρ) ρ) (m : ℕ) :
    ‖hornDeriv m y‖ ≤ zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2) ^ (m + 1) := by
  have hy2 : y ^ 2 ≤ ρ ^ 2 := by nlinarith [hy.1, hy.2]
  have hnn : 0 ≤ hornDeriv m y := by
    unfold hornDeriv
    exact mul_nonneg (div_nonneg (zetaR_nonneg _) (by positivity)) (by positivity)
  rw [Real.norm_eq_abs, abs_of_nonneg hnn]
  unfold hornDeriv
  have hm1 : (1 : ℝ) ≤ (m : ℝ) + 1 := by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
  calc zetaR (2 * (m + 1)) / (m + 1) * (y ^ 2 / (2 * π) ^ 2) ^ (m + 1)
      ≤ zetaR (2 * (m + 1)) * (y ^ 2 / (2 * π) ^ 2) ^ (m + 1) := by
        gcongr
        exact div_le_self (zetaR_nonneg _) hm1
    _ ≤ zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2) ^ (m + 1) := by
        gcongr
        · exact zetaR_nonneg 2
        · exact zetaR_le_of_le (by norm_num) (by omega)

/-- For `0 < ρ < 2π` the geometric majorant `ζ(2) (ρ²/(2π)²)^{m+1}` is summable. -/
private lemma summable_hornBound {ρ : ℝ} (hρ0 : 0 < ρ) (hρ : ρ < 2 * π) :
    Summable (fun m : ℕ => zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2) ^ (m + 1)) := by
  have hq0 : 0 ≤ ρ ^ 2 / (2 * π) ^ 2 := by positivity
  have hq1 : ρ ^ 2 / (2 * π) ^ 2 < 1 := by
    rw [div_lt_one (by positivity)]
    exact pow_lt_pow_left₀ hρ hρ0.le (by norm_num)
  exact ((summable_geometric_of_lt_one hq0 hq1).mul_left
    (zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2))).congr (fun m => by ring)

/-- Termwise differentiation of the horn series on `(−ρ, ρ)`, `ρ < 2π`. -/
private lemma hasDerivAt_tsum_hornTerm {ρ y : ℝ} (hρ0 : 0 < ρ) (hρ : ρ < 2 * π)
    (hy : y ∈ Ioo (-ρ) ρ) :
    HasDerivAt (fun z => ∑' m, hornTerm m z) (∑' m, hornDeriv m y) y :=
  hasDerivAt_tsum_of_isPreconnected (summable_hornBound hρ0 hρ) isOpen_Ioo isPreconnected_Ioo
    (fun m y _ => hasDerivAt_hornTerm m y) (fun m y hy => norm_hornDeriv_le hy m)
    (y₀ := 0) ⟨by linarith, hρ0⟩ (by simpa [hornTerm_zero] using summable_zero) hy

/-- The horn series converges on `(−ρ, ρ)`, `ρ < 2π`. -/
private lemma summable_hornTerm {ρ y : ℝ} (hρ0 : 0 < ρ) (hρ : ρ < 2 * π)
    (hy : y ∈ Ioo (-ρ) ρ) : Summable (fun m => hornTerm m y) :=
  summable_of_summable_hasDerivAt_of_isPreconnected (summable_hornBound hρ0 hρ) isOpen_Ioo
    isPreconnected_Ioo (fun m y _ => hasDerivAt_hornTerm m y)
    (fun m y hy => norm_hornDeriv_le hy m) (y₀ := 0) ⟨by linarith, hρ0⟩
    (by simpa [hornTerm_zero] using summable_zero) hy

/-- The derivative series sums to `−log(sin(θ/2)/(θ/2))` on `(0, 2π)`. -/
private lemma hasSum_hornDeriv {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun m => hornDeriv m θ) (-Real.log (Real.sin (θ / 2) / (θ / 2))) := by
  have hu : |θ / (2 * π)| < 1 := by
    rw [abs_of_pos (by positivity), div_lt_one (by positivity)]; exact h2
  have h := hasSum_neg_log_sinc_core hu (by positivity)
  have he : π * (θ / (2 * π)) = θ / 2 := by field_simp
  rw [he] at h
  convert h using 1
  funext m
  simp only [hornDeriv]
  rw [div_pow θ (2 * π) 2]
  ring

/-- Horn identity for the corpus `Cl_2`, in `m`-indexed form. -/
private lemma Cl_2_eq_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    ClausenFunctionMathlibFiller.Cl_2 θ = θ - θ * Real.log θ + ∑' m, hornTerm m θ := by
  set ρ := (θ + 2 * π) / 2 with hρdef
  have hρ0 : 0 < ρ := by rw [hρdef]; linarith
  have hρ : ρ < 2 * π := by rw [hρdef]; linarith
  have hθρ : θ < ρ := by rw [hρdef]; linarith
  set Fn : ℝ → ℝ := fun y =>
    ClausenFunctionMathlibFiller.Cl_2 y - (y - y * Real.log y + ∑' m, hornTerm m y) with hFn
  have hFd : ∀ y ∈ Ioo 0 θ, HasDerivAt Fn 0 y := by
    intro y hy
    have hy0 : 0 < y := hy.1
    have hy2 : y < 2 * π := by linarith [hy.2]
    have hC := QOU.Knot.hasDerivAt_Cl_2_series hy0 hy2
    have hR := ((hasDerivAt_id' y).sub (Real.hasDerivAt_mul_log hy0.ne')).add
      (hasDerivAt_tsum_hornTerm hρ0 hρ ⟨by linarith, by linarith [hy.2]⟩)
    have key := hC.sub hR
    rw [(hasSum_hornDeriv hy0 hy2).tsum_eq] at key
    have hs : 0 < Real.sin (y / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
    have hsplit : 2 * Real.sin (y / 2) = y * (Real.sin (y / 2) / (y / 2)) := by
      field_simp
    rw [hsplit, Real.log_mul hy0.ne' (by positivity)] at key
    convert key using 1
    ring
  have hcont : ContinuousOn Fn (Icc 0 θ) := by
    refine QOU.Knot.continuous_Cl_2.continuousOn.sub ?_
    refine ((continuous_id.sub Real.continuous_mul_log).continuousOn).add ?_
    intro y hy
    exact (hasDerivAt_tsum_hornTerm hρ0 hρ
      ⟨by linarith [hy.1], by linarith [hy.2]⟩).continuousAt.continuousWithinAt
  obtain ⟨c, _, hcd⟩ := exists_hasDerivAt_eq_slope Fn (fun _ => 0) h0 hcont hFd
  have hF0 : Fn 0 = 0 := by simp [hFn, hornTerm_zero]
  rw [hF0, sub_zero, sub_zero, eq_comm, div_eq_zero_iff] at hcd
  rcases hcd with h | h
  · simp only [hFn] at h
    linarith
  · linarith

/-- Summability and sum of the `m`-indexed horn series. -/
private lemma hasSum_hornTerm {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun m => hornTerm m θ) (ClausenFunctionMathlibFiller.Cl_2 θ - θ + θ * Real.log θ) := by
  have hs := summable_hornTerm (ρ := (θ + 2 * π) / 2) (by linarith) (by linarith)
    (y := θ) ⟨by linarith, by linarith⟩
  convert hs.hasSum using 1
  rw [Cl_2_eq_horn h0 h2]
  ring

/-- **Clausen horn series** (Lewin (4.28)), corpus `Cl_2` form. For `0 < θ < 2π`,
`Cl₂(θ) − θ + θ log θ = Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`
(the `n = 0` term is `0` because of the factor `1/n`). -/
theorem hasSum_Cl_2_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)))
      (ClausenFunctionMathlibFiller.Cl_2 θ - θ + θ * Real.log θ) := by
  refine (hasSum_nat_add_iff' 1).1 ?_
  simp only [Finset.sum_range_one, Nat.cast_zero, zero_mul, mul_zero, zero_add, div_zero,
    sub_zero]
  convert hasSum_hornTerm h0 h2 using 1
  funext m
  simp only [hornTerm]
  push_cast
  ring

/-- **Clausen horn series** (Lewin (4.28)). For `0 < θ < 2π`,
`Cl₂(θ) − θ + θ log θ = Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`,
i.e. `Cl₂(θ) = θ − θ log θ + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`. -/
theorem hasSum_clausenTwo_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)))
      (Clausen.clausenTwo θ - θ + θ * Real.log θ) := by
  rw [Clausen.clausenTwo_eq_Cl_2]
  exact hasSum_Cl_2_horn h0 h2

/-- **Clausen horn series, closed form.** For `0 < θ < 2π`,
`Cl₂(θ) = θ − θ log θ + Σ_{n≥1} ζ(2n) θ^{2n+1} / (n (2n+1) (2π)^{2n})`. -/
theorem clausenTwo_eq_horn {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    Clausen.clausenTwo θ = θ - θ * Real.log θ +
      ∑' n : ℕ, zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) := by
  rw [(hasSum_clausenTwo_horn h0 h2).tsum_eq]
  ring

/-! ### Two-sided truncation bounds -/

/-- For `θ > 0` every horn term `ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n})` is `≥ 0`. -/
private lemma hornN_nonneg {θ : ℝ} (h0 : 0 < θ) (n : ℕ) :
    0 ≤ zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) :=
  div_nonneg (mul_nonneg (zetaR_nonneg _) (pow_nonneg h0.le _)) (by positivity)

/-- **Lower bound.** For `0 < θ < 2π` and every `N`, the truncated horn series is a lower
bound: `θ − θ log θ + Σ_{n=1}^{N} ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n}) ≤ Cl₂(θ)`
(the sum is written over `n < N+1`; its `n = 0` term is `0`). -/
theorem horn_partial_le_clausenTwo {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) (N : ℕ) :
    θ - θ * Real.log θ +
        ∑ n ∈ Finset.range (N + 1),
          zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) ≤
      Clausen.clausenTwo θ := by
  have := sum_le_hasSum (Finset.range (N + 1)) (fun n _ => hornN_nonneg h0 n)
    (hasSum_clausenTwo_horn h0 h2)
  linarith

/-- **Upper bound (geometric tail).** For `0 < θ < 2π` and every `N`,
`Cl₂(θ) ≤ θ − θ log θ + Σ_{n=1}^{N} ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n})
  + ζ(2N+2) θ^{2N+3} / ((N+1)(2N+3)(2π)^{2N+2} (1 − (θ/2π)²))`:
the tail is dominated by a geometric series of ratio `(θ/2π)²`. -/
theorem clausenTwo_le_horn_partial_add {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) (N : ℕ) :
    Clausen.clausenTwo θ ≤
      θ - θ * Real.log θ +
        ∑ n ∈ Finset.range (N + 1),
          zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) +
        zetaR (2 * (N + 1)) * θ ^ (2 * N + 3) /
          ((N + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) * (1 - (θ / (2 * π)) ^ 2)) := by
  set f : ℕ → ℝ := fun n =>
    zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) with hf
  have H := hasSum_clausenTwo_horn h0 h2
  have Ht := (hasSum_nat_add_iff' (N + 1)).2 H
  set q : ℝ := (θ / (2 * π)) ^ 2 with hq
  have hq0 : 0 ≤ q := sq_nonneg _
  have hq1 : q < 1 := by
    rw [hq, sq_lt_one_iff_abs_lt_one, abs_of_pos (by positivity), div_lt_one (by positivity)]
    exact h2
  set K : ℝ := θ ^ (2 * N + 3) / (2 * π) ^ (2 * (N + 1)) with hK
  have hK0 : 0 ≤ K := by positivity
  set c : ℝ := zetaR (2 * (N + 1)) / ((N + 1) * (2 * N + 3)) with hc
  have hg := (hasSum_geometric_of_lt_one hq0 hq1).mul_left (c * K)
  have hterm : ∀ j : ℕ, f (j + (N + 1)) ≤ c * K * q ^ j := by
    intro j
    have hπ : (0 : ℝ) < 2 * π := by positivity
    have hfj : f (j + (N + 1)) =
        zetaR (2 * (j + (N + 1))) / (((j + (N + 1) : ℕ) : ℝ) * (2 * ((j + (N + 1) : ℕ) : ℝ) + 1))
          * K * q ^ j := by
      simp only [hf, hK, hq]
      rw [div_pow]
      have e1 : θ ^ (2 * (j + (N + 1)) + 1) = θ ^ (2 * N + 3) * θ ^ (2 * j) := by
        rw [← pow_add]; congr 1; ring
      have e2 : (2 * π) ^ (2 * (j + (N + 1))) = (2 * π) ^ (2 * (N + 1)) * (2 * π) ^ (2 * j) := by
        rw [← pow_add]; congr 1; ring
      rw [e1, e2, div_pow (θ ^ 2), ← pow_mul, ← pow_mul]
      have : (0 : ℝ) < ((j + (N + 1) : ℕ) : ℝ) := by positivity
      field_simp
    rw [hfj]
    gcongr
    · exact div_le_div₀ (zetaR_nonneg _) (zetaR_le_of_le (by omega) (by omega))
        (by positivity) (by push_cast; nlinarith)
  have hle := hasSum_le hterm Ht hg
  have hval : c * K * (1 - q)⁻¹ = zetaR (2 * (N + 1)) * θ ^ (2 * N + 3) /
      ((N + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) * (1 - q)) := by
    have : (1 : ℝ) - q ≠ 0 := by linarith
    simp only [hc, hK]
    field_simp
  rw [hval] at hle
  have := H.tsum_eq
  linarith

/-- **Upper bound with `ζ(2) = π²/6`.** For `0 < θ < 2π` and every `N`,
`Cl₂(θ) ≤ θ − θ log θ + Σ_{n=1}^{N} ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n})
  + (π²/6) θ^{2N+3} / ((N+1)(2N+3)(2π)^{2N+2} (1 − (θ/2π)²))`. -/
theorem clausenTwo_le_horn_partial_add_pi_sq {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) (N : ℕ) :
    Clausen.clausenTwo θ ≤
      θ - θ * Real.log θ +
        ∑ n ∈ Finset.range (N + 1),
          zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) +
        π ^ 2 / 6 * θ ^ (2 * N + 3) /
          ((N + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) * (1 - (θ / (2 * π)) ^ 2)) := by
  refine (clausenTwo_le_horn_partial_add h0 h2 N).trans ?_
  have hq1 : (θ / (2 * π)) ^ 2 < 1 := by
    rw [sq_lt_one_iff_abs_lt_one, abs_of_pos (by positivity), div_lt_one (by positivity)]
    exact h2
  have hD : 0 < ((N : ℝ) + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) *
      (1 - (θ / (2 * π)) ^ 2) := by
    have : 0 < 1 - (θ / (2 * π)) ^ 2 := by linarith
    positivity
  gcongr
  rw [← zetaR_two]
  exact zetaR_le_of_le (by norm_num) (by omega)

/-! ### The Lobachevsky function -/

/-- **Lobachevsky horn series** (Lewin §7.1; Milnor, *Hyperbolic geometry: the first 150 years*). For `0 < t < π`, with
`Λ(t) = Cl₂(2t)/2` (`BlochWignerLobachevsky.Lob`),
`Λ(t) − t + t log(2t) = Σ_{n≥1} ζ(2n) t^{2n+1} / (n (2n+1) π^{2n})`. -/
theorem hasSum_Lob_horn {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * t ^ (2 * n + 1) / (n * (2 * n + 1) * π ^ (2 * n)))
      (BlochWignerLobachevsky.Lob t - t + t * Real.log (2 * t)) := by
  have H := (hasSum_Cl_2_horn (θ := 2 * t) (by positivity) (by linarith)).div_const 2
  convert H using 1
  · funext n
    rcases n with _ | n
    · simp
    · rw [mul_pow, mul_pow, pow_succ]
      push_cast
      field_simp
      ring
  · unfold BlochWignerLobachevsky.Lob
    ring

/-- **Lobachevsky horn series, closed form.** For `0 < t < π`,
`Λ(t) = t − t log(2t) + Σ_{n≥1} ζ(2n) t^{2n+1} / (n (2n+1) π^{2n})`. -/
theorem Lob_eq_horn {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    BlochWignerLobachevsky.Lob t = t - t * Real.log (2 * t) +
      ∑' n : ℕ, zetaR (2 * n) * t ^ (2 * n + 1) / (n * (2 * n + 1) * π ^ (2 * n)) := by
  rw [(hasSum_Lob_horn h0 h1).tsum_eq]
  ring

end QOU.Transcendental.Polylog.ClausenHorn
