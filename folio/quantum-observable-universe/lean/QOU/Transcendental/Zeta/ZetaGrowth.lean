import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Growth of `ζ(−s)/Γ(1+s)`: the Carlson type bound, proved

This file discharges `ZetaCarlsonType`, the one growth hypothesis left in
`QOU.Transcendental.Zeta.CarlsonReduction`, and so makes the Carlson route unconditional.

* `zeta_sub_bound_of_one_lt`: for `Re w > 1`, `‖ζ(w) − w/(w−1)‖ ≤ ‖w‖/Re w`. Abel summation of
  the Dirichlet series (Mathlib `LSeries_eq_mul_integral'`) writes
  `ζ(w) − w/(w−1) = w ∫₁^∞ (⌊t⌋ − t) t^{−w−1} dt`, and `|⌊t⌋ − t| ≤ 1`.
* `zeta_sub_bound`: the same bound on `Re w ≥ 1`, `w ≠ 1`, by continuity of `ζ` off its pole.
* `norm_zeta_one_add_le`: `‖ζ(1+s)‖ ≤ 2(1 + ‖s‖)` for `Re s ≥ 0`, `‖s‖ ≥ 1`.
* `zetaCarlson_eq`: the functional equation (Mathlib `riemannZeta_one_sub`) gives
  `ζ(−s)/Γ(1+s) = 2 (2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)` for `Re s ≥ 0`, `s ≠ 0`.
* `zetaCarlson_hasType`: with `‖cos z‖ ≤ e^{|Im z|}` and `1 + x ≤ eˣ`,
  `‖ζ(−s)/Γ(1+s)‖ ≤ 4 e^{(π/2+1)‖s‖}` for `‖s‖ ≥ 1`; the disc `‖s‖ ≤ 1` (which contains the pole
  of `ζ(1+s)` at `s = 0`, where `ζ(−s)/Γ(1+s)` is continuous) is handled by compactness.
  The type is `π/2 + 1 < π`.
* `zetaCarlsonType : ZetaCarlsonType`, and `zeta_neg_eq_of_interpolation'`, the Carlson
  reduction with no hypothesis on `ζ`: for any `G` holomorphic on `Re s > 0`, continuous on
  `Re s ≥ 0`, of type `< π`, with `G(n) = (−1)ⁿ B_{n+1}/((n+1)·n!)`, `ζ(−s) = Γ(1+s)·G(s)` on
  `Re s ≥ 0`.

The bound is crude (polynomial growth of `ζ(1+s)` on `Re s ≥ 0`), but Carlson only needs a type
below `π`, and the functional-equation factor already contributes `π/2`. No measured value enters.

Archimedean step: T1 QOU.Transcendental.Zeta.ZetaGrowth.zetaCarlson_hasType (proved; growth input to Carlson index continuation)
(the Abel-summation integral for `ζ` on `Re w ≥ 1` and the functional equation; proved,
unconditional).

Sorry-free, axiom-free (`#print axioms zeta_neg_eq_of_interpolation'`: `propext`,
`Classical.choice`, `Quot.sound`).
-/

open Complex Filter Topology MeasureTheory Set

namespace QOU.Transcendental.Zeta.ZetaGrowth

open QOU.Transcendental.Zeta.CarlsonReduction

/-- **Abel-summation bound for `ζ` right of `Re w = 1`.** -/
theorem zeta_sub_bound_of_one_lt {w : ℂ} (hw : 1 < w.re) :
    ‖riemannZeta w - w / (w - 1)‖ ≤ ‖w‖ / w.re := by
  have hw0 : 0 < w.re := by linarith
  have hO : (fun n : ℕ ↦ ∑ k ∈ Finset.Icc 1 n, ‖(fun _ : ℕ => (1 : ℂ)) k‖) =O[atTop]
      fun n : ℕ ↦ (n : ℝ) ^ (1 : ℝ) := by
    simp only [norm_one, Finset.sum_const, Nat.card_Icc, add_tsub_cancel_right, nsmul_eq_mul,
      mul_one, Real.rpow_one]
    exact Asymptotics.isBigO_refl _ _
  have hL := LSeries_eq_mul_integral' (fun _ : ℕ => (1 : ℂ)) zero_le_one hw hO
  have hz : LSeries (fun _ : ℕ => (1 : ℂ)) w = riemannZeta w := LSeries_one_eq_riemannZeta hw
  rw [hz] at hL
  simp only [Finset.sum_const, Nat.card_Icc, add_tsub_cancel_right, nsmul_eq_mul, mul_one] at hL
  -- the integral of t · t^{-(w+1)} = t^{-w}
  have hre : (-w).re < -1 := by simp; linarith
  have hI1 : ∫ t in Ioi (1 : ℝ), (t : ℂ) ^ (-w) = 1 / (w - 1) := by
    rw [integral_Ioi_cpow_of_lt hre zero_lt_one]
    simp only [ofReal_one, one_cpow]
    have : (-w + 1) ≠ 0 := by
      intro h; have := congrArg re h; simp at this; linarith
    have h' : w - 1 ≠ 0 := by
      intro h; apply this; linear_combination -h
    rw [div_eq_div_iff this h']; ring
  have hcongr : ∫ t in Ioi (1 : ℝ), (t : ℂ) * (t : ℂ) ^ (-(w + 1)) =
      ∫ t in Ioi (1 : ℝ), (t : ℂ) ^ (-w) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    have ht0 : (t : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by have : (1:ℝ) < t := ht; linarith)
    rw [show -w = -(w + 1) + 1 by ring, cpow_add _ _ ht0, cpow_one, mul_comm]
  have hint1 : IntegrableOn (fun t : ℝ => (t : ℂ) ^ (-w)) (Ioi 1) :=
    integrableOn_Ioi_cpow_of_lt hre zero_lt_one
  have hint1' : IntegrableOn (fun t : ℝ => (t : ℂ) * (t : ℂ) ^ (-(w + 1))) (Ioi 1) := by
    refine hint1.congr_fun (fun t ht => ?_) measurableSet_Ioi
    have ht0 : (t : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by have : (1:ℝ) < t := ht; linarith)
    rw [show -w = -(w + 1) + 1 by ring, cpow_add _ _ ht0, cpow_one, mul_comm]
  -- the difference integrand
  set g : ℝ → ℂ := fun t => (((⌊t⌋₊ : ℕ) : ℂ) - t) * (t : ℂ) ^ (-(w + 1)) with hg
  have hmeas : AEStronglyMeasurable g (volume.restrict (Ioi 1)) := by
    refine (Measurable.aestronglyMeasurable ?_)
    refine Measurable.mul ?_ ?_
    · exact ((measurable_from_nat (f := fun n : ℕ => (n : ℂ))).comp Nat.measurable_floor).sub
        measurable_ofReal
    · exact measurable_ofReal.pow_const _
  have hbound : ∀ t ∈ Ioi (1 : ℝ), ‖g t‖ ≤ t ^ (-(w.re + 1)) := by
    intro t ht
    have ht1 : (1 : ℝ) < t := ht
    have ht0 : (0 : ℝ) < t := by linarith
    simp only [hg, norm_mul]
    rw [norm_cpow_eq_rpow_re_of_pos ht0]
    have hfl : ‖((⌊t⌋₊ : ℕ) : ℂ) - (t : ℂ)‖ ≤ 1 := by
      rw [show ((⌊t⌋₊ : ℕ) : ℂ) - (t : ℂ) = (((⌊t⌋₊ : ℝ) - t : ℝ) : ℂ) by push_cast; ring,
        norm_real, Real.norm_eq_abs, abs_le]
      constructor
      · linarith [Nat.lt_floor_add_one t]
      · linarith [Nat.floor_le ht0.le]
    have hp : (0 : ℝ) ≤ t ^ ((-(w + 1)).re) := Real.rpow_nonneg ht0.le _
    calc ‖((⌊t⌋₊ : ℕ) : ℂ) - (t : ℂ)‖ * t ^ ((-(w + 1)).re) ≤ 1 * t ^ ((-(w + 1)).re) :=
          mul_le_mul_of_nonneg_right hfl hp
      _ = t ^ (-(w.re + 1)) := by simp
  have hre2 : -(w.re + 1) < -1 := by linarith
  have hintb : IntegrableOn (fun t : ℝ => t ^ (-(w.re + 1))) (Ioi 1) :=
    integrableOn_Ioi_rpow_of_lt hre2 zero_lt_one
  have hintg : IntegrableOn g (Ioi 1) :=
    Integrable.mono' hintb hmeas ((ae_restrict_iff' measurableSet_Ioi).mpr
      (Eventually.of_forall hbound))
  have hfloor_int :
      IntegrableOn (fun t : ℝ => ((⌊t⌋₊ : ℕ) : ℂ) * (t : ℂ) ^ (-(w + 1))) (Ioi 1) := by
    have hsum : IntegrableOn (g + fun t : ℝ => (t : ℂ) * (t : ℂ) ^ (-(w + 1))) (Ioi 1) :=
      hintg.add hint1'
    refine IntegrableOn.congr_fun hsum (fun t _ => ?_) measurableSet_Ioi
    simp only [hg, Pi.add_apply]; ring
  have hdiff : riemannZeta w - w / (w - 1) = w * ∫ t in Ioi (1 : ℝ), g t := by
    rw [hL, show w / (w - 1) = w * (1 / (w - 1)) by ring, ← hI1, ← hcongr, ← mul_sub,
      ← integral_sub hfloor_int hint1']
    congr 1
    refine setIntegral_congr_fun measurableSet_Ioi fun t _ => ?_
    simp only [hg]; ring
  rw [hdiff, norm_mul]
  have hnorm : ‖∫ t in Ioi (1 : ℝ), g t‖ ≤ ∫ t in Ioi (1 : ℝ), t ^ (-(w.re + 1)) :=
    norm_integral_le_of_norm_le hintb ((ae_restrict_iff' measurableSet_Ioi).mpr
      (Eventually.of_forall hbound))
  have hval : ∫ t in Ioi (1 : ℝ), t ^ (-(w.re + 1)) = 1 / w.re := by
    rw [integral_Ioi_rpow_of_lt hre2 zero_lt_one]
    simp only [Real.one_rpow]
    have : -(w.re + 1) + 1 = -w.re := by ring
    rw [this]; field_simp
  rw [hval] at hnorm
  calc ‖w‖ * ‖∫ t in Ioi (1 : ℝ), g t‖ ≤ ‖w‖ * (1 / w.re) :=
        mul_le_mul_of_nonneg_left hnorm (norm_nonneg _)
    _ = ‖w‖ / w.re := by ring

/-- The bound of `zeta_sub_bound_of_one_lt` extends to the closed half-plane `Re w ≥ 1`, `w ≠ 1`,
by continuity of `ζ` away from its pole. -/
theorem zeta_sub_bound {w : ℂ} (hw : 1 ≤ w.re) (hw1 : w ≠ 1) :
    ‖riemannZeta w - w / (w - 1)‖ ≤ ‖w‖ / w.re := by
  rcases hw.lt_or_eq with h | h
  · exact zeta_sub_bound_of_one_lt h
  have h1 : Continuous (fun ε : ℝ => w + (ε : ℂ)) := continuous_const.add continuous_ofReal
  have hz : ContinuousAt riemannZeta w := (differentiableAt_riemannZeta hw1).continuousAt
  have hf : ContinuousAt (fun ε : ℝ => ‖riemannZeta (w + ε) - (w + ε) / (w + ε - 1)‖) 0 := by
    refine ((hz.comp_of_eq h1.continuousAt (by simp)).sub
      (h1.continuousAt.div (h1.continuousAt.sub continuousAt_const) ?_)).norm
    simpa [sub_eq_zero] using hw1
  have hg : ContinuousAt (fun ε : ℝ => ‖w + ε‖ / (w + (ε : ℂ)).re) 0 :=
    ContinuousAt.div h1.norm.continuousAt (continuous_re.comp h1).continuousAt
      (by simp; linarith)
  have key := le_of_tendsto_of_tendsto (hf.tendsto.mono_left nhdsWithin_le_nhds)
    (hg.tendsto.mono_left nhdsWithin_le_nhds)
    (eventually_nhdsWithin_of_forall (s := Ioi (0 : ℝ)) fun ε (hε : 0 < ε) =>
      zeta_sub_bound_of_one_lt (w := w + ε) (by simp; linarith))
  simpa using key

/-- `‖cos z‖ ≤ exp |Im z|`. -/
theorem norm_cos_le_exp_abs_im (z : ℂ) : ‖cos z‖ ≤ Real.exp |z.im| := by
  have h2 : cos z = (exp (z * I) + exp (-z * I)) / 2 := by
    rw [← two_cos]; ring
  rw [h2, norm_div, Complex.norm_two]
  have ha : ‖exp (z * I)‖ ≤ Real.exp |z.im| := by
    rw [norm_exp]; exact Real.exp_le_exp.mpr (by simp; exact neg_le_abs _)
  have hb : ‖exp (-z * I)‖ ≤ Real.exp |z.im| := by
    rw [norm_exp]; exact Real.exp_le_exp.mpr (by simp; exact le_abs_self _)
  have := norm_add_le (exp (z * I)) (exp (-z * I))
  linarith

/-- `‖ζ(1+s)‖ ≤ 2(1 + ‖s‖)` on `Re s ≥ 0`, `‖s‖ ≥ 1`. -/
theorem norm_zeta_one_add_le {s : ℂ} (hs : 0 ≤ s.re) (h1 : 1 ≤ ‖s‖) :
    ‖riemannZeta (1 + s)‖ ≤ 2 * (1 + ‖s‖) := by
  have hs0 : s ≠ 0 := by rintro rfl; simp at h1; linarith
  have hw : 1 ≤ (1 + s).re := by simp; linarith
  have hb := zeta_sub_bound hw (by simpa using hs0)
  have hsimp : (1 + s) / (1 + s - 1) = (1 + s) / s := by ring_nf
  rw [hsimp] at hb
  have hn : ‖1 + s‖ ≤ 1 + ‖s‖ := by simpa using norm_add_le (1 : ℂ) s
  have hp : 0 < ‖s‖ := norm_pos_iff.mpr hs0
  have hq : ‖(1 + s) / s‖ ≤ 1 + ‖s‖ := by
    rw [norm_div, div_le_iff₀ hp]; nlinarith [norm_nonneg (1 + s)]
  have hr : ‖1 + s‖ / (1 + s).re ≤ 1 + ‖s‖ := by
    rw [div_le_iff₀ (by linarith)]; nlinarith [norm_nonneg (1 + s)]
  calc ‖riemannZeta (1 + s)‖
      = ‖(riemannZeta (1 + s) - (1 + s) / s) + (1 + s) / s‖ := by ring_nf
    _ ≤ ‖riemannZeta (1 + s) - (1 + s) / s‖ + ‖(1 + s) / s‖ := norm_add_le _ _
    _ ≤ 2 * (1 + ‖s‖) := by linarith

/-- The functional equation in the form used here: for `Re s ≥ 0`, `s ≠ 0`,
`ζ(−s)/Γ(1+s) = 2 (2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)`. -/
theorem zetaCarlson_eq {s : ℂ} (hs : 0 ≤ s.re) (hs0 : s ≠ 0) :
    zetaCarlson s = 2 * (2 * (Real.pi : ℂ)) ^ (-(1 + s)) * cos ((Real.pi : ℂ) * (1 + s) / 2) *
      riemannZeta (1 + s) := by
  have hn : ∀ n : ℕ, 1 + s ≠ -n := by
    intro n h
    have := congrArg re h
    simp at this
    have : (0 : ℝ) ≤ n := n.cast_nonneg
    linarith
  have hfe := riemannZeta_one_sub hn (by simpa using hs0)
  rw [show 1 - (1 + s) = -s by ring] at hfe
  have hG : Gamma (1 + s) ≠ 0 := Gamma_ne_zero hn
  rw [zetaCarlson, hfe]
  field_simp

/-- **The exponential-type bound for `ζ(−s)/Γ(1+s)`** on `Re s ≥ 0`, with type `π/2 + 1 < π`.
Away from the unit disc it follows from the functional equation, `‖cos z‖ ≤ e^{|Im z|}` and the
Abel-summation bound on `ζ(1+s)`; on the compact part `‖s‖ ≤ 1` from continuity. -/
theorem zetaCarlson_hasType : HasTypeOnRight zetaCarlson (Real.pi / 2 + 1) := by
  set K : Set ℂ := Metric.closedBall 0 1 ∩ {z | 0 ≤ z.re}
  have hK : IsCompact K :=
    (isCompact_closedBall 0 1).inter_right (isClosed_le continuous_const continuous_re)
  obtain ⟨B, hB⟩ := hK.exists_bound_of_continuousOn
    (continuousOn_zetaCarlson.mono Set.inter_subset_right)
  refine ⟨max B 4, fun s hs => ?_⟩
  have hE : 1 ≤ Real.exp ((Real.pi / 2 + 1) * ‖s‖) :=
    Real.one_le_exp (by positivity)
  rcases le_or_gt ‖s‖ 1 with h | h
  · have := hB s ⟨by simpa using h, hs⟩
    calc ‖zetaCarlson s‖ ≤ max B 4 := this.trans (le_max_left _ _)
      _ = max B 4 * 1 := (mul_one _).symm
      _ ≤ max B 4 * Real.exp ((Real.pi / 2 + 1) * ‖s‖) :=
        mul_le_mul_of_nonneg_left hE (by positivity)
  · have hs0 : s ≠ 0 := by rintro rfl; norm_num at h
    rw [zetaCarlson_eq hs hs0]
    have hpi : (2 * (Real.pi : ℂ)) = ((2 * Real.pi : ℝ) : ℂ) := by push_cast; ring
    have h2p : ‖(2 * (Real.pi : ℂ)) ^ (-(1 + s))‖ ≤ 1 := by
      rw [hpi, norm_cpow_eq_rpow_re_of_pos (by positivity)]
      apply Real.rpow_le_one_of_one_le_of_nonpos
      · linarith [Real.pi_gt_three]
      · simp; linarith
    have hc : ‖cos ((Real.pi : ℂ) * (1 + s) / 2)‖ ≤ Real.exp (Real.pi / 2 * ‖s‖) := by
      refine (norm_cos_le_exp_abs_im _).trans (Real.exp_le_exp.mpr ?_)
      have him : ((Real.pi : ℂ) * (1 + s) / 2 : ℂ).im = Real.pi / 2 * s.im := by simp; ring
      rw [him, abs_mul, abs_of_pos (by positivity)]
      exact mul_le_mul_of_nonneg_left (abs_im_le_norm s) (by positivity)
    have hz := norm_zeta_one_add_le hs h.le
    have hx : 1 + ‖s‖ ≤ Real.exp ‖s‖ := by linarith [Real.add_one_le_exp ‖s‖]
    have hsplit : Real.exp ((Real.pi / 2 + 1) * ‖s‖) =
        Real.exp (Real.pi / 2 * ‖s‖) * Real.exp ‖s‖ := by
      rw [← Real.exp_add]; ring_nf
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_two, hsplit]
    calc 2 * ‖(2 * (Real.pi : ℂ)) ^ (-(1 + s))‖ * ‖cos ((Real.pi : ℂ) * (1 + s) / 2)‖ *
          ‖riemannZeta (1 + s)‖
        ≤ 2 * 1 * Real.exp (Real.pi / 2 * ‖s‖) * (2 * Real.exp ‖s‖) := by
          gcongr
          linarith
      _ = 4 * (Real.exp (Real.pi / 2 * ‖s‖) * Real.exp ‖s‖) := by ring
      _ ≤ max B 4 * (Real.exp (Real.pi / 2 * ‖s‖) * Real.exp ‖s‖) :=
          mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)

/-- **`ZetaCarlsonType` holds**: `ζ(−s)/Γ(1+s)` has exponential type `π/2 + 1 < π` on
`Re s ≥ 0`. -/
theorem zetaCarlsonType : ZetaCarlsonType :=
  ⟨Real.pi / 2 + 1, by linarith [Real.pi_gt_three], zetaCarlson_hasType⟩

/-- **`ζ` at the non-positive reals from its values at the negative integers, unconditionally.**
If `G` is holomorphic on `Re s > 0`, continuous on `Re s ≥ 0`, of exponential type `< π` there,
and takes the rational values `(-1)^n B_{n+1} / ((n+1) n!)` at `n ∈ ℕ`, then
`ζ(−s) = Γ(1+s) G(s)` on `Re s ≥ 0`. -/
theorem zeta_neg_eq_of_interpolation' {G : ℂ → ℂ} {σ : ℝ} (hσ : σ < Real.pi)
    (hGd : DifferentiableOn ℂ G {z | 0 < z.re}) (hGc : ContinuousOn G {z | 0 ≤ z.re})
    (hG : HasTypeOnRight G σ)
    (hval : ∀ n : ℕ, G n = ((-1 : ℚ) ^ n * bernoulli (n + 1) / ((n + 1) * n.factorial) : ℚ)) :
    ∀ s : ℂ, 0 ≤ s.re → riemannZeta (-s) = Gamma (1 + s) * G s :=
  zeta_neg_eq_of_interpolation zetaCarlsonType hσ hGd hGc hG hval

end QOU.Transcendental.Zeta.ZetaGrowth
