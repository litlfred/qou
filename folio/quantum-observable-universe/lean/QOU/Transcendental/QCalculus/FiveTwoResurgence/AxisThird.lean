import QOU.Transcendental.QCalculus.FiveTwoResurgence.CombSeries
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisNome
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnection
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnectionMinus

/-!
# The jumps of the third function on the imaginary axis as power series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 axis_third
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
open QCalculus.FiveTwoStokesQSeries (stokesPlus stokesMinus quot realSelf realOne realTwo realSelf' realOne' realTwo' jump_zero) in
/-- **The two jumps of the third function on the imaginary axis are power series in `x = e^{−2π/t}` with integer
coefficients**, times the values of the state integrals at the same point. -/
theorem axis_third {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') : ∃ ρ > 0,
    (∀ P ∈ ({realSelf ℤ, realOne ℤ, realTwo ℤ, realSelf' ℤ, realOne' ℤ, realTwo' ℤ} : Set (PowerSeries ℤ)),
      Summable fun n => ‖((PowerSeries.coeff n P : ℤ) : ℂ)‖ * ρ ^ n) ∧
    ∀ (t : ℝ) (b : ℂ), 0 < t → t < 1 → 0 < b.re → b ^ 2 = t * I → Real.exp (-(2 * Real.pi / t)) ≤ ρ →
      let V := fun (P : PowerSeries ℤ) (v : ℂ) =>
        HasSum (fun n => ((PowerSeries.coeff n P : ℤ) : ℂ) * (Real.exp (-(2 * Real.pi / t)) : ℂ) ^ n) v
      (∃ u v w, V (realSelf ℤ) u ∧ V (realOne ℤ) v ∧ V (realTwo ℤ) w ∧
        (starRingEnd ℂ) (st G' 1 b) + st G' 1 b = u * st G' 1 b + v * (starRingEnd ℂ) (st G' 0 b) + w * st G' 0 b) ∧
      ∃ u v w, V (realSelf' ℤ) u ∧ V (realOne' ℤ) v ∧ V (realTwo' ℤ) w ∧
        (starRingEnd ℂ) (st G (-1) b) + st G (-1) b = u * st G (-1) b + v * (starRingEnd ℂ) (st G 0 b) + w * st G 0 b := by
  obtain ⟨κ₀, hκ₀⟩ : ∃ κ₀, κ₀ = e (-1 / ((1 + I : ℂ)) ^ 2) := ⟨_, rfl⟩
  have k0 : κ₀ ≠ 0 := hκ₀ ▸ exp_ne_zero _
  obtain ⟨sp, vp, -⟩ := residue_connection (b := 1 + I) (by simp) (by simp)
  obtain ⟨sm, vm, -⟩ := residue_connection_minus (b := 1 + I) (by simp) (by simp)
  rw [← hκ₀] at vp vm
  obtain ⟨⟨c1, c2⟩, -⟩ := jump_zero ℤ
  have one : ∀ κ : ℂ, HasSum (fun n => ((PowerSeries.coeff n (1 : PowerSeries ℤ) : ℤ) : ℂ) * κ ^ n) 1 := fun κ => by
    convert hasSum_single (f := fun n => ((PowerSeries.coeff n (1 : PowerSeries ℤ) : ℤ) : ℂ) * κ ^ n) 0 (fun n hn => by
      simp [PowerSeries.coeff_one, hn]) using 1
    simp
  have sub : ∀ {κ : ℂ} {A : PowerSeries ℤ} {a : ℂ}, HasSum (fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ ^ n) a →
      HasSum (fun n => ((PowerSeries.coeff n (1 - A) : ℤ) : ℂ) * κ ^ n) (1 - a) := fun {κ A a} h => by
    refine ((one κ).sub h).congr_fun fun n => ?_
    rw [map_sub]; push_cast; ring
  have neg : ∀ {κ : ℂ} {A : PowerSeries ℤ} {a : ℂ}, HasSum (fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ ^ n) a →
      HasSum (fun n => ((PowerSeries.coeff n (-A) : ℤ) : ℂ) * κ ^ n) (-a) := fun {κ A a} h => by
    refine h.neg.congr_fun fun n => ?_
    rw [map_neg]; push_cast; ring
  have t1 : realTwo ℤ = quot ((stokesMinus ℤ).a02 * (stokesMinus ℤ).a11 + -(stokesMinus ℤ).a12 * (stokesMinus ℤ).a01)
      (stokesMinus ℤ).a11 := by rw [realTwo, neg_mul, sub_eq_add_neg]
  have t2 : realTwo' ℤ = quot ((stokesPlus ℤ).a12 * (stokesPlus ℤ).a00 + -(stokesPlus ℤ).a02 * (stokesPlus ℤ).a10)
      (stokesPlus ℤ).a00 := by rw [realTwo', neg_mul, sub_eq_add_neg]
  obtain ⟨⟨v00, -, v02⟩, ⟨v10, -, v12⟩, v20, -, v22⟩ := vp
  obtain ⟨⟨-, w01, w02⟩, ⟨-, w11, w12⟩, -, w21, w22⟩ := vm
  obtain ⟨r1, p1, s1, q1⟩ := comb_series c2 k0 w11.summable w11.summable (sub w22).summable w12.summable w21.summable
  obtain ⟨r2, p2, s2, q2⟩ := quotient_series c2 k0 w11.summable (neg w12).summable
  obtain ⟨r3, p3, s3, q3⟩ := comb_series c2 k0 w11.summable w02.summable w11.summable (neg w12).summable w01.summable
  obtain ⟨r4, p4, s4, q4⟩ := comb_series c1 k0 v00.summable v00.summable (sub v22).summable v02.summable v20.summable
  obtain ⟨r5, p5, s5, q5⟩ := quotient_series c1 k0 v00.summable (neg v02).summable
  obtain ⟨r6, p6, s6, q6⟩ := comb_series c1 k0 v00.summable v12.summable v00.summable (neg v02).summable v10.summable
  -- the diagonal entries are not zero
  obtain ⟨r7, p7, -, q7⟩ := quotient_series c2 k0 w11.summable (one κ₀).summable
  obtain ⟨r8, p8, -, q8⟩ := quotient_series c1 k0 v00.summable (one κ₀).summable
  clear v00 v10 v20 v02 v12 v22 w01 w11 w21 w02 w12 w22
  rw [← t1] at s3 q3
  rw [← t2] at s6 q6
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = min (min (min r1 r2) (min r3 r4)) (min (min r5 r6) (min r7 r8)) := ⟨_, rfl⟩
  have ρ0 : 0 < ρ := by rw [hρ]; positivity
  obtain ⟨⟨⟨l1, l2⟩, l3, l4⟩, ⟨l5, l6⟩, l7, l8⟩ : ((ρ ≤ r1 ∧ ρ ≤ r2) ∧ ρ ≤ r3 ∧ ρ ≤ r4) ∧ (ρ ≤ r5 ∧ ρ ≤ r6) ∧ ρ ≤ r7 ∧ ρ ≤ r8 := by
    have := hρ.le
    simpa only [le_min_iff] using this
  clear hρ
  have sm : ∀ {P : PowerSeries ℤ} {r : ℝ}, ρ ≤ r → (Summable fun n => ‖((PowerSeries.coeff n P : ℤ) : ℂ)‖ * r ^ n) →
      Summable fun n => ‖((PowerSeries.coeff n P : ℤ) : ℂ)‖ * ρ ^ n := fun h1 h2 =>
    h2.of_nonneg_of_le (fun n => by positivity) fun n =>
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ρ0.le h1 n) (norm_nonneg _)
  refine ⟨ρ, ρ0, ?_, fun t b t0 t1 hr hb hx => ?_⟩
  · rintro P (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [sm l1 s1, sm l2 s2, sm l3 s3, sm l4 s4, sm l5 s5, sm l6 s6]
  have hκ : e (-1 / b ^ 2) = (Real.exp (-(2 * Real.pi / t)) : ℂ) := by
    have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
    rw [e, hb, ofReal_exp]; congr 1; push_cast
    field_simp
  obtain ⟨⟨s, vs, st1, st1'⟩, s', vs', st2, st2'⟩ := axis_stokes hG hG' t0 t1 hr hb
  rw [hκ] at vs vs'
  have hn : ‖(Real.exp (-(2 * Real.pi / t)) : ℂ)‖ ≤ ρ := by
    rw [norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]; exact hx
  obtain ⟨⟨v00, -, v02⟩, ⟨v10, -, v12⟩, v20, -, v22⟩ := vs
  obtain ⟨⟨-, w01, w02⟩, ⟨-, w11, w12⟩, -, w21, w22⟩ := vs'
  obtain ⟨u, hu, e1⟩ := q1 _ (hn.trans l1) _ _ _ _ _ w11 w11 (sub w22) w12 w21
  obtain ⟨v, hv, e2⟩ := q2 _ (hn.trans l2) _ _ w11 (neg w12)
  obtain ⟨w, hw, e3⟩ := q3 _ (hn.trans l3) _ _ _ _ _ w11 w02 w11 (neg w12) w01
  obtain ⟨u', hu', e1'⟩ := q4 _ (hn.trans l4) _ _ _ _ _ v00 v00 (sub v22) v02 v20
  obtain ⟨v', hv', e2'⟩ := q5 _ (hn.trans l5) _ _ v00 (neg v02)
  obtain ⟨w', hw', e3'⟩ := q6 _ (hn.trans l6) _ _ _ _ _ v00 v12 v00 (neg v02) v10
  obtain ⟨_, _, i1⟩ := q7 _ (hn.trans l7) _ _ w11 (one _)
  obtain ⟨_, _, i2⟩ := q8 _ (hn.trans l8) _ _ v00 (one _)
  have n1 := left_ne_zero_of_mul_eq_one i1
  have n2 := left_ne_zero_of_mul_eq_one i2
  refine ⟨⟨u, v, w, hu, hv, hw, mul_left_cancel₀ n1 ?_⟩, u', v', w', hu', hv', hw', mul_left_cancel₀ n2 ?_⟩
  · linear_combination s'.a11 * st2' + s'.a12 * st2 - st G' 1 b * e1 - (starRingEnd ℂ) (st G' 0 b) * e2 - st G' 0 b * e3
  · linear_combination s.a00 * st1' + s.a02 * st1 - st G (-1) b * e1' - (starRingEnd ℂ) (st G 0 b) * e2' - st G 0 b * e3'

end QOU.QCalculus.FiveTwoResurgence
