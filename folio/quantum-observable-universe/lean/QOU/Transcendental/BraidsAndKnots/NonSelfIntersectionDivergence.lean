import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Data.Real.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Order.Filter.AtTopBot.Monoid

/-!
# `non_self_intersection` — the analytic statement

The content block's `lean.ref` names `non_self_intersection_of_uniform_contact`, which derives the
divergence of the closest-pair integral from a bound on the separation that is uniform along the
approach.  It lives behind the transcendental boundary because its statement is a limit over `ℝ`;
the algebraic context form stays in `QOU/BraidsAndKnots/non_self_intersection.lean`.

Archimedean step: T3 non_self_intersection (the categorical mass diverges as the closest separation decreases to `|ℏ_q|`)
-/

namespace QOU.BraidsAndKnots

/-- Reduction step with the divergence of the closest-pair integral as a hypothesis.

    Real `q > 0`, `q ≠ 1`, exclusion radius `h = |ℏ_q| = |1 − q⁻¹| > 0`.
    Along an approach of two non-adjacent arcs, `mass d` is the categorical
    mass `𝔪(ϱ)` at closest separation `d`, split as `mass d = pair d + rest d`:
    the two-point integral over a neighbourhood of the closest pair, and the
    remainder.  Hypotheses:

    * `hpair` — the closest-pair integral diverges as `d ↓ h`.  This is the
      consequence of (K) that the narrative proof derives: by (K) the
      integrand is `[2]_q / (r² − h²) > 0`, and its integral over a disc
      behaves like `log (1/(d − h))`.  `closest_pair_integral_tendsto_atTop` below proves it
      from a uniform bound on the separation;
    * **(B)** `hB` — the remainder stays bounded below during the approach.

    Conclusion: `𝔪(ϱ) → ∞` as `d ↓ |ℏ_q|`. -/
-- Ref: [leitner2026] climax-volume-mass/non-self-intersection
theorem non_self_intersection {q : ℝ} (_hq0 : 0 < q) (_hq1 : q ≠ 1)
    (mass pair rest : ℝ → ℝ)
    (hsplit : ∀ d, mass d = pair d + rest d)
    (hpair : Filter.Tendsto pair (nhdsWithin |1 - q⁻¹| (Set.Ioi |1 - q⁻¹|)) Filter.atTop)
    (hB : ∃ b : ℝ, ∀ d, b ≤ rest d) :
    Filter.Tendsto mass (nhdsWithin |1 - q⁻¹| (Set.Ioi |1 - q⁻¹|)) Filter.atTop := by
  obtain ⟨b, hb⟩ := hB
  have h : mass = fun d => pair d + rest d := funext hsplit
  rw [h]
  exact Filter.tendsto_atTop_add_right_of_le _ b hpair (fun d => hb d)

open MeasureTheory Set Filter

/-- The comparison integral: over the square `[0, ρ]²`, the integral of
`k / (ε + C (s² + t²))` is at least `(k / 4C) · log ((ε + 2Cρ²) / ε)`. -/
theorem log_le_square_integral {k C ρ ε : ℝ} (hk : 0 < k) (hC : 0 < C)
    (hρ : 0 < ρ) (hε : 0 < ε) :
    k / (4 * C) * Real.log ((ε + 2 * C * ρ ^ 2) / ε) ≤
      ∫ p in Icc 0 ρ ×ˢ Icc 0 ρ, k / (ε + C * (p.1 ^ 2 + p.2 ^ 2)) := by
  have hpos : ∀ s t : ℝ, 0 < ε + C * (s ^ 2 + t ^ 2) := fun s t => by positivity
  have hcont : Continuous fun p : ℝ × ℝ => k / (ε + C * (p.1 ^ 2 + p.2 ^ 2)) :=
    continuous_const.div (by fun_prop) fun p => (hpos _ _).ne'
  have hint : IntegrableOn (fun p : ℝ × ℝ => k / (ε + C * (p.1 ^ 2 + p.2 ^ 2)))
      (Icc 0 ρ ×ˢ Icc 0 ρ) (volume.prod volume) :=
    hcont.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
  rw [Measure.volume_eq_prod, setIntegral_prod _ hint]
  have hden : ∀ s : ℝ, 0 < ε + 2 * C * s ^ 2 := fun s => by positivity
  have hcs : Continuous fun s : ℝ => k * s / (ε + 2 * C * s ^ 2) :=
    (by fun_prop : Continuous fun s : ℝ => k * s).div (by fun_prop) fun s => (hden s).ne'
  -- the outer integral, evaluated
  have houter : ∫ s in Icc 0 ρ, k * s / (ε + 2 * C * s ^ 2) =
      k / (4 * C) * Real.log ((ε + 2 * C * ρ ^ 2) / ε) := by
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hρ.le]
    have hd : ∀ s ∈ uIcc 0 ρ,
        HasDerivAt (fun s : ℝ => k / (4 * C) * Real.log (ε + 2 * C * s ^ 2))
          (k * s / (ε + 2 * C * s ^ 2)) s := fun s _ => by
      have h1 : HasDerivAt (fun s : ℝ => ε + 2 * C * s ^ 2) (2 * C * (2 * s)) s := by
        simpa using ((hasDerivAt_pow 2 s).const_mul (2 * C)).const_add ε
      convert (h1.log (hden s).ne').const_mul (k / (4 * C)) using 1
      have := (hden s).ne'
      field_simp
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (hcs.intervalIntegrable _ _),
      Real.log_div (hden ρ).ne' hε.ne']
    simp [mul_sub]
  rw [← houter]
  have hint' := hint
  rw [IntegrableOn, ← Measure.prod_restrict] at hint'
  refine setIntegral_mono_on (hcs.continuousOn.integrableOn_compact isCompact_Icc)
    (Integrable.integral_prod_left hint') measurableSet_Icc fun s hs => ?_
  -- the inner integral, bounded below on `[0, s]`
  have hci : Continuous fun t : ℝ => k / (ε + C * (s ^ 2 + t ^ 2)) :=
    continuous_const.div (by fun_prop) fun t => (hpos _ _).ne'
  calc k * s / (ε + 2 * C * s ^ 2) = ∫ _ in Icc 0 s, k / (ε + 2 * C * s ^ 2) := by
        simp [hs.1]; ring
    _ ≤ ∫ t in Icc 0 s, k / (ε + C * (s ^ 2 + t ^ 2)) := by
        refine setIntegral_mono_on (by simp) (hci.continuousOn.integrableOn_compact isCompact_Icc)
          measurableSet_Icc fun t ht => ?_
        have : t ^ 2 ≤ s ^ 2 := pow_le_pow_left₀ ht.1 ht.2 2
        exact div_le_div_of_nonneg_left hk.le (hpos _ _) (by nlinarith)
    _ ≤ ∫ t in Icc 0 ρ, k / (ε + C * (s ^ 2 + t ^ 2)) :=
        setIntegral_mono_set (hci.continuousOn.integrableOn_compact isCompact_Icc)
          (Eventually.of_forall fun t => (div_pos hk (hpos _ _)).le)
          (Icc_subset_Icc_right hs.2).eventuallyLE

/-- The closest-pair integral diverges as the closest separation `d` decreases to `h`.
`r2 d s t` is the squared separation of the two arcs at parameters `(s, t)`
measured from the closest pair; hypothesis (C) is `hC2`. -/
theorem closest_pair_integral_tendsto_atTop {k C ρ h : ℝ} (hk : 0 < k) (hC : 0 < C)
    (hρ : 0 < ρ) (hh : 0 < h) (r2 : ℝ → ℝ × ℝ → ℝ)
    (hcont : ∀ d, h < d → ContinuousOn (r2 d) (Icc 0 ρ ×ˢ Icc 0 ρ))
    (hlow : ∀ d, h < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ, d ^ 2 ≤ r2 d p)
    (hupp : ∀ d, h < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ,
      r2 d p ≤ d ^ 2 + C * (p.1 ^ 2 + p.2 ^ 2)) :
    Tendsto (fun d => ∫ p in Icc 0 ρ ×ˢ Icc 0 ρ, k / (r2 d p - h ^ 2))
      (nhdsWithin h (Ioi h)) atTop := by
  have hε : Tendsto (fun d : ℝ => d ^ 2 - h ^ 2) (nhdsWithin h (Ioi h))
      (nhdsWithin 0 (Ioi 0)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun d : ℝ => d ^ 2 - h ^ 2 := by fun_prop
      simpa using (this.tendsto h).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with d hd
      have : h < d := hd
      exact mem_Ioi.2 (by nlinarith)
  have hlog : Tendsto (fun ε : ℝ => k / (4 * C) * Real.log ((ε + 2 * C * ρ ^ 2) / ε))
      (nhdsWithin 0 (Ioi 0)) atTop := by
    refine Tendsto.const_mul_atTop (by positivity) (Real.tendsto_log_atTop.comp ?_)
    refine tendsto_atTop_mono' _ (f₁ := fun ε : ℝ => 2 * C * ρ ^ 2 * ε⁻¹) ?_
      (tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity))
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have : (0 : ℝ) < ε := hε
    rw [← div_eq_mul_inv]
    gcongr
    linarith
  refine tendsto_atTop_mono' _ ?_ (hlog.comp hε)
  filter_upwards [self_mem_nhdsWithin] with d hd
  have hd : h < d := hd
  have hε : 0 < d ^ 2 - h ^ 2 := by nlinarith
  have hcpt : IsCompact (Icc 0 ρ ×ˢ Icc 0 ρ : Set (ℝ × ℝ)) := isCompact_Icc.prod isCompact_Icc
  refine (log_le_square_integral hk hC hρ hε).trans ?_
  refine setIntegral_mono_on ?_ ?_ (measurableSet_Icc.prod measurableSet_Icc) fun p hp => ?_
  · refine (Continuous.continuousOn ?_).integrableOn_compact hcpt
    exact continuous_const.div (by fun_prop) fun p =>
      (by positivity : 0 < d ^ 2 - h ^ 2 + C * (p.1 ^ 2 + p.2 ^ 2)).ne'
  · refine ContinuousOn.integrableOn_compact hcpt ?_
    exact continuousOn_const.div ((hcont d hd).sub continuousOn_const) fun p hp =>
      (by linarith [hlow d hd p hp] : 0 < r2 d p - h ^ 2).ne'
  · exact div_le_div_of_nonneg_left hk.le (by linarith [hlow d hd p hp])
      (by linarith [hupp d hd p hp])

/-- **Corollary (`cor:non-self-intersection`).**

Real `q > 0`, `q ≠ 1`, exclusion radius `h = |1 - q⁻¹|`. Along an approach of two
non-adjacent arcs, `mass d` is the categorical mass at closest separation `d`.

* (K), `hK`: `mass d` is the integral of the kernel `[2]_q / (r² - ħ_q²)` over a parameter
  square at the closest pair, plus the remainder `rest d` of the two-point integral.
* (B), `hB`: the remainder is bounded below.
* (C), `hlow` and `hupp`: on that square `d² ≤ r² ≤ d² + C (s² + t²)`, with `C` and the
  side `ρ` of the square independent of `d`.

Then `mass d → ∞` as `d` decreases to `h`. -/
-- Ref: [leitner2026] climax-volume-mass/non-self-intersection
theorem non_self_intersection_of_uniform_contact {q C ρ : ℝ} (hq0 : 0 < q) (hq1 : q ≠ 1)
    (hC : 0 < C) (hρ : 0 < ρ) (mass rest : ℝ → ℝ) (r2 : ℝ → ℝ × ℝ → ℝ)
    (hK : ∀ d, |1 - q⁻¹| < d → mass d =
      (∫ p in Icc 0 ρ ×ˢ Icc 0 ρ, (q + q⁻¹) / (r2 d p - (1 - q⁻¹) ^ 2)) + rest d)
    (hB : ∃ b : ℝ, ∀ d, |1 - q⁻¹| < d → b ≤ rest d)
    (hcont : ∀ d, |1 - q⁻¹| < d → ContinuousOn (r2 d) (Icc 0 ρ ×ˢ Icc 0 ρ))
    (hlow : ∀ d, |1 - q⁻¹| < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ, d ^ 2 ≤ r2 d p)
    (hupp : ∀ d, |1 - q⁻¹| < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ,
      r2 d p ≤ d ^ 2 + C * (p.1 ^ 2 + p.2 ^ 2)) :
    Tendsto mass (nhdsWithin |1 - q⁻¹| (Ioi |1 - q⁻¹|)) atTop := by
  obtain ⟨b, hb⟩ := hB
  have hh : 0 < |1 - q⁻¹| := abs_pos.2 (sub_ne_zero.2 fun h => hq1 (inv_eq_one.1 h.symm))
  have hpair := closest_pair_integral_tendsto_atTop (by positivity : 0 < q + q⁻¹) hC hρ hh
    r2 hcont hlow hupp
  refine tendsto_atTop_mono' _ ?_ (tendsto_atTop_add_const_right _ b hpair)
  filter_upwards [self_mem_nhdsWithin] with d hd
  rw [hK d hd, sq_abs]
  gcongr
  exact hb d hd

end QOU.BraidsAndKnots
