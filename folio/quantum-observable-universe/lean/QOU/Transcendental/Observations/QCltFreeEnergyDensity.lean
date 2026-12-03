import QOU.Transcendental.Observations.QCltCumulantSeries
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Observations.QCltMarkovTreeGraph
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# From affine truncated cumulants to the log of `τ_n(e^{tS_n})`, and its density in `n`

Bean `qou-4r7y`: *"truncated cumulant sums are affine (`kap_affine_sharp`); the passage to
the full log of the transfer-matrix sum is open."* This file closes that passage for a real
Markov tower `T : MarkovTower δ ε` and `S_n = Σ_i (e_i − ε)`, on the explicit disc
`|t| < ρ(δ, ε) := 1/(24 e A)`, `A = AB δ ε` (the tree-graph constant). The radius does not
depend on `n`.

The analytic identity on the disc is not new here: it is `QCltEsseenCharFun.complexMGF_eq_exp_ser`
(read on the real axis in `QCltCumulantSeries.hasSum_cc_cgf`). What this file adds is the
specialisation to `lawS` and the limit in `n`.

## Results

* `hasSum_kap_cgf_lawS`: under the spectral hypotheses `hann`, `hpos` of
  `QCltMarkovSpectralMeasure` at level `n`, for `|t| < ρ`
  `Σ_r κ_r(S_n) t^r / r! = log ∫ e^{tx} d(lawS_n)`, the log of `τ_n(e^{tS_n})`
  (`lawS_n` has moments `τ_n(S_n^k)`). Every cumulant is a Markov-trace cumulant `kap`.
* `tendsto_density_series`: **no law needed.** For `|t| < ρ`,
  `(1/n) Σ_r κ_r(S_n) t^r / r!  →  Σ_r c_r t^r / r!`  as `n → ∞`,
  where `c_r` is the slope of the affine law `κ_r(S_n) = n c_r + d_r` (`kap_affine`).
  The proof is Tannery's theorem (dominated convergence for series): each `κ_r(S_n)/n`
  is eventually `c_r + d_r/n`, and the tree-graph bound `|κ_r(S_n)|/n ≤ r^{r−2} 24^{r−1} A^r`
  dominates uniformly in `n` by a geometric series.
* `tendsto_cgf_div_lawS`: if the spectral hypotheses hold at every level, then
  `(1/n) log τ_n(e^{tS_n}) → Σ_r c_r t^r / r!` for `|t| < ρ`: the log of the trace of
  `e^{tS_n}` has a density in `n`, and that density is the slope series. With `t = −β` this
  is the free-energy density of `exp(−β S_n)`.

## What is NOT proved

* Nothing about `|t| ≥ ρ`. The radius `1/(24 e A)` is what the tree-graph bound gives; it
  is not claimed to be sharp, and no phase transition or its absence is claimed beyond it.
* No closed form of the slope series `Σ c_r t^r / r!` (the top-window slopes are the
  tangent-number conjecture C1 of bean `qou-qc3e`, part (D) open).
* `hann`/`hpos` at every level are hypotheses here, exactly as in `QCltMarkovSpectralMeasure`;
  `QCltMarkovJonesFaithful` discharges them for `δ = q + q⁻¹ ≥ 2`, `ε = 1/δ`, but that
  specialisation is not wired in this file.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Observations.QCltFreeEnergyDensity

open MeasureTheory ProbabilityTheory Real Filter Topology Polynomial
open scoped Nat
open QOU.Transcendental.Observations.QCltCumulantSeries QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltBerryEsseenCited
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeGraph

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- The `n`-independent radius `1/(24 e A)`, `A = AB δ ε`. -/
noncomputable def rho (δ ε : ℝ) : ℝ := rad 12 (AB δ ε)

theorem AB_pos : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB

/-! ## 1. The cumulant series of `lawS` sums to its log-mgf -/

/-- **`Σ_r κ_r(S_n) t^r / r! = log τ_n(e^{tS_n})` on `|t| < ρ`**, under the spectral
hypotheses at level `n`. -/
theorem hasSum_kap_cgf_lawS {n : ℕ} {Λ : Finset ℝ}
    (hann : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ wS T n Λ l) {t : ℝ} (ht : |t| < rho δ ε) :
    HasSum (fun r : ℕ => kap (mom T n) r * t ^ r / (r ! : ℝ)) (cgf id (lawS T n Λ) t) := by
  haveI := lawS_isProb hann hpos
  have h := hasSum_cc_cgf (μ := lawS T n Λ) (fun t => specMeasure_exp _ t) (by norm_num)
    AB_pos (lawS_uniformCumulantBound hann hpos (treeGraphBound T)) ht
  convert h using 1
  funext r
  rw [cc, lawS_cumulant hann hpos]
  ring

/-! ## 2. The density in `n`, without any law -/

/-- The slope `c_r` of `κ_r(S_n) = n c_r + d_r` (eventually in `n`). -/
noncomputable def slope (r : ℕ) : ℝ := (kap_affine T r).choose

/-- The offset `d_r`. -/
noncomputable def offset (r : ℕ) : ℝ := (kap_affine T r).choose_spec.choose

theorem kap_eq_slope (r n : ℕ) (hn : r ≤ n + 1) :
    kap (mom T n) r = n * slope T r + offset T r :=
  (kap_affine T r).choose_spec.choose_spec n hn

/-- The elementary estimate `r^{r−2} (2D)^{r−1} A^r s^r / r! ≤ (2eDAs)^r / (2D)`, `r ≥ 2`
(from `r^r / r! ≤ e^r`). -/
theorem term_le (D A s : ℝ) (hD : 0 < D) (hA : 0 < A) (hs : 0 ≤ s) (r : ℕ) (hr : 2 ≤ r) :
    (r : ℝ) ^ (r - 2) * (2 * D) ^ (r - 1) * A ^ r * s ^ r / (r ! : ℝ)
      ≤ (2 * exp 1 * D * A * s) ^ r / (2 * D) := by
  have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast (by omega : 1 ≤ r)
  have hfac : (0 : ℝ) < r ! := by exact_mod_cast Nat.factorial_pos r
  have h2D : 0 < 2 * D := by positivity
  have hpow : (r : ℝ) ^ (r - 2) ≤ (r : ℝ) ^ r :=
    pow_le_pow_right₀ hr1 (Nat.sub_le r 2)
  have hD1 : (2 * D) ^ (r - 1) * (2 * D) = (2 * D) ^ r := by
    rw [← pow_succ]; congr 1; omega
  have hexpr : (r : ℝ) ^ r / (r ! : ℝ) ≤ exp 1 ^ r := by
    have := Real.pow_div_factorial_le_exp (x := (r : ℝ)) (by positivity) r
    rwa [← Real.exp_one_pow] at this
  have hrhs : (2 * exp 1 * D * A * s) ^ r / (2 * D)
      = exp 1 ^ r * ((2 * D) ^ r * A ^ r * s ^ r) / (2 * D) := by
    rw [show 2 * exp 1 * D * A * s = exp 1 * (2 * D) * A * s by ring, mul_pow, mul_pow,
      mul_pow]
    ring
  rw [hrhs, le_div_iff₀ h2D, div_mul_eq_mul_div, div_le_iff₀ hfac]
  have hX : 0 ≤ (2 * D) ^ r * A ^ r * s ^ r := by positivity
  calc (r : ℝ) ^ (r - 2) * (2 * D) ^ (r - 1) * A ^ r * s ^ r * (2 * D)
      = (r : ℝ) ^ (r - 2) * ((2 * D) ^ (r - 1) * (2 * D)) * A ^ r * s ^ r := by ring
    _ = (r : ℝ) ^ (r - 2) * ((2 * D) ^ r * A ^ r * s ^ r) := by rw [hD1]; ring
    _ ≤ (r : ℝ) ^ r * ((2 * D) ^ r * A ^ r * s ^ r) :=
        mul_le_mul_of_nonneg_right hpow hX
    _ = ((r : ℝ) ^ r / (r ! : ℝ)) * ((2 * D) ^ r * A ^ r * s ^ r) * (r ! : ℝ) := by
        field_simp
    _ ≤ exp 1 ^ r * ((2 * D) ^ r * A ^ r * s ^ r) * (r ! : ℝ) := by
        gcongr

/-- The dominating sequence `r^{r−2} 24^{r−1} A^r |t|^r / r!` (zero for `r < 2`). -/
noncomputable def dom (δ ε t : ℝ) (r : ℕ) : ℝ :=
  if 2 ≤ r then (r : ℝ) ^ (r - 2) * (2 * 12) ^ (r - 1) * AB δ ε ^ r * |t| ^ r / (r ! : ℝ)
  else 0

theorem summable_dom {t : ℝ} (ht : |t| < rho δ ε) : Summable (dom δ ε t) := by
  set x := 2 * exp 1 * 12 * AB δ ε * |t| with hx
  have hK : 0 < 2 * exp 1 * 12 * AB δ ε := by have := AB_pos (δ := δ) (ε := ε); positivity
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x < 1 := by
    rw [rho, rad, lt_div_iff₀ hK] at ht; rw [hx]; linarith
  refine Summable.of_nonneg_of_le (fun r => ?_) (fun r => ?_)
    ((summable_geometric_of_lt_one hx0 hx1).div_const (2 * 12))
  · unfold dom; split_ifs
    · have := AB_pos (δ := δ) (ε := ε); positivity
    · exact le_refl 0
  · unfold dom; split_ifs with hr
    · exact term_le 12 (AB δ ε) |t| (by norm_num) AB_pos (abs_nonneg t) r hr
    · have : 0 ≤ x ^ r / (2 * 12) := by positivity
      exact this

theorem abs_term_le (n : ℕ) (hn : 1 ≤ n) (t : ℝ) (r : ℕ) :
    |kap (mom T n) r * t ^ r / (r ! : ℝ) / n| ≤ dom δ ε t r := by
  have hfac : (0 : ℝ) < r ! := by exact_mod_cast Nat.factorial_pos r
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold dom
  split_ifs with hr
  · rw [abs_div, abs_div, abs_mul, abs_pow, abs_of_pos hfac, abs_of_pos hn',
      div_div, div_le_div_iff₀ (by positivity) hfac]
    have hb := abs_kap_mom_le_fmn T n r hr
    have hb' : |kap (mom T n) r| * |t| ^ r ≤
        n * (r : ℝ) ^ (r - 2) * (2 * 12) ^ (r - 1) * AB δ ε ^ r * |t| ^ r :=
      mul_le_mul_of_nonneg_right hb (by positivity)
    nlinarith [hb', hfac]
  · have hr' : r = 0 ∨ r = 1 := by omega
    rcases hr' with rfl | rfl
    · simp [kap_zero]
    · simp [kap_one, mom_one]

/-- **Density of the cumulant series.** For `|t| < ρ`,
`(1/n) Σ_r κ_r(S_n) t^r / r! → Σ_r c_r t^r / r!`. -/
theorem tendsto_density_series {t : ℝ} (ht : |t| < rho δ ε) :
    Tendsto (fun n : ℕ => ∑' r : ℕ, kap (mom T n) r * t ^ r / (r ! : ℝ) / n) atTop
      (𝓝 (∑' r : ℕ, slope T r * t ^ r / (r ! : ℝ))) := by
  refine tendsto_tsum_of_dominated_convergence (summable_dom ht) (fun r => ?_) ?_
  · -- eventually `κ_r(S_n)/n = c_r + d_r / n`
    have hlim : Tendsto (fun n : ℕ => (slope T r + offset T r / n) * t ^ r / (r ! : ℝ))
        atTop (𝓝 (slope T r * t ^ r / (r ! : ℝ))) := by
      have h0 : Tendsto (fun n : ℕ => offset T r / (n : ℝ)) atTop (𝓝 0) :=
        tendsto_const_div_atTop_nhds_zero_nat _
      have := ((tendsto_const_nhds (x := slope T r)).add h0).mul_const (t ^ r)
      simpa using this.div_const (r ! : ℝ)
    refine hlim.congr' ?_
    filter_upwards [eventually_ge_atTop (r + 1)] with n hn
    have hn0 : (n : ℝ) ≠ 0 := by
      have : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
      linarith
    rw [kap_eq_slope T r n (by omega)]
    field_simp
  · filter_upwards [eventually_ge_atTop 1] with n hn r
    rw [Real.norm_eq_abs]
    exact abs_term_le T n hn t r

/-- **The log of `τ_n(e^{tS_n})` has a density in `n`, equal to the slope series.** If the
spectral hypotheses hold at every level, then for `|t| < ρ`
`(1/n) log ∫ e^{tx} d(lawS_n) → Σ_r c_r t^r / r!`. -/
theorem tendsto_cgf_div_lawS (Λ : ℕ → Finset ℝ)
    (hann : ∀ n, aeval (S (δ := δ) ε n) (Lagrange.nodal (Λ n) id) = 0)
    (hpos : ∀ n, ∀ l ∈ Λ n, 0 ≤ wS T n (Λ n) l) {t : ℝ} (ht : |t| < rho δ ε) :
    Tendsto (fun n : ℕ => cgf id (lawS T n (Λ n)) t / n) atTop
      (𝓝 (∑' r : ℕ, slope T r * t ^ r / (r ! : ℝ))) := by
  refine (tendsto_density_series T ht).congr fun n => ?_
  exact ((hasSum_kap_cgf_lawS T (hann n) (hpos n) ht).div_const (n : ℝ)).tsum_eq

end QOU.Transcendental.Observations.QCltFreeEnergyDensity
