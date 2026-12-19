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

Archimedean step: T1 zeta_sub_bound_of_one_lt (the marker formerly named `QOU.Transcendental.Zeta.ZetaGrowth.zetaCarlson_hasType`, now in the chain) (proved; growth input to Carlson index continuation)
(the Abel-summation integral for `ζ` on `Re w ≥ 1` and the functional equation; proved,
unconditional).

Sorry-free, axiom-free (`#print axioms zeta_neg_eq_of_interpolation'`: `propext`,
`Classical.choice`, `Quot.sound`).

The other archimedean statements of this file are one per module in the `ZetaGrowth/` chain; import `QOU.Transcendental.Zeta.ZetaGrowth.ZetaNegEqOfInterpolationPrime` for all of them.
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
    beta_reduce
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

end QOU.Transcendental.Zeta.ZetaGrowth
