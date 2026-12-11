import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `zeta_sub_bound_of_one_lt`

One link of `QOU.Transcendental.Zeta.ZetaGrowth`:
Growth of `ζ(−s)/Γ(1+s)`: the Carlson type bound, proved.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 zeta_sub_bound_of_one_lt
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

end QOU.Transcendental.Zeta.ZetaGrowth
