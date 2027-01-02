import QOU.Transcendental.QCalculus.FiveTwoResurgence.QuotientSeries
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisNome
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnection
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnectionMinus

/-!
# The jumps on the imaginary axis as power series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 axis_jump
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
open QCalculus.FiveTwoStokesQSeries (stokesPlus stokesMinus selfPlus thirdPlus conjPlus selfMinus thirdMinus conjMinus
  jump_zero) in
/-- **The two jumps on the imaginary axis are power series in `x = e^{−2π/t}` with integer coefficients**, times the values
of the state integrals at the same point. -/
theorem axis_jump {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') : ∃ ρ > 0,
    (∀ P ∈ ({selfPlus ℤ, thirdPlus ℤ, conjPlus ℤ, selfMinus ℤ, thirdMinus ℤ, conjMinus ℤ} : Set (PowerSeries ℤ)),
      Summable fun n => ‖((PowerSeries.coeff n P : ℤ) : ℂ)‖ * ρ ^ n) ∧
    ∀ (t : ℝ) (b : ℂ), 0 < t → t < 1 → 0 < b.re → b ^ 2 = t * I → Real.exp (-(2 * Real.pi / t)) ≤ ρ →
      let V := fun (P : PowerSeries ℤ) (v : ℂ) =>
        HasSum (fun n => ((PowerSeries.coeff n P : ℤ) : ℂ) * (Real.exp (-(2 * Real.pi / t)) : ℂ) ^ n) v
      (∃ u v w, V (selfPlus ℤ) u ∧ V (thirdPlus ℤ) v ∧ V (conjPlus ℤ) w ∧
        (starRingEnd ℂ) (st G 0 b) - (3 * st G 0 b - st G 1 b) =
          u * (starRingEnd ℂ) (st G 0 b) + v * st G (-1) b + w * st G 0 b) ∧
      ∃ u v w, V (selfMinus ℤ) u ∧ V (thirdMinus ℤ) v ∧ V (conjMinus ℤ) w ∧
        (starRingEnd ℂ) (st G' 0 b) - -(st G' 0 b + st G' (-1) b) =
          u * (starRingEnd ℂ) (st G' 0 b) + v * st G' 1 b + w * st G' 0 b := by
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
      HasSum (fun n => ((PowerSeries.coeff n (A - 1) : ℤ) : ℂ) * κ ^ n) (a - 1) := fun {κ A a} h => by
    refine (h.sub (one κ)).congr_fun fun n => ?_
    rw [map_sub]; push_cast; ring
  have neg : ∀ {κ : ℂ} {A : PowerSeries ℤ} {a : ℂ}, HasSum (fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ ^ n) a →
      HasSum (fun n => ((PowerSeries.coeff n (-A) : ℤ) : ℂ) * κ ^ n) (-a) := fun {κ A a} h => by
    refine h.neg.congr_fun fun n => ?_
    rw [map_neg]; push_cast; ring
  obtain ⟨⟨v00, -⟩, ⟨v10, -⟩, v20, -⟩ := vp
  obtain ⟨⟨-, w01, -⟩, ⟨-, w11, -⟩, -, w21, -⟩ := vm
  obtain ⟨r1, p1, s1, q1⟩ := quotient_series c1 k0 v00.summable (sub v00).summable
  obtain ⟨r2, p2, s2, q2⟩ := quotient_series c1 k0 v00.summable v20.summable
  obtain ⟨r3, p3, s3, q3⟩ := quotient_series c1 k0 v00.summable (neg v10).summable
  obtain ⟨r4, p4, s4, q4⟩ := quotient_series c2 k0 w11.summable (sub w11).summable
  obtain ⟨r5, p5, s5, q5⟩ := quotient_series c2 k0 w11.summable w21.summable
  obtain ⟨r6, p6, s6, q6⟩ := quotient_series c2 k0 w11.summable (neg w01).summable
  clear v00 v10 v20 w01 w11 w21
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = min (min (min r1 r2) (min r3 r4)) (min r5 r6) := ⟨_, rfl⟩
  have ρ0 : 0 < ρ := by rw [hρ]; positivity
  have l1 : ρ ≤ r1 := by rw [hρ]; exact (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have l2 : ρ ≤ r2 := by rw [hρ]; exact (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have l3 : ρ ≤ r3 := by rw [hρ]; exact (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have l4 : ρ ≤ r4 := by rw [hρ]; exact (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  have l5 : ρ ≤ r5 := by rw [hρ]; exact (min_le_right _ _).trans (min_le_left _ _)
  have l6 : ρ ≤ r6 := by rw [hρ]; exact (min_le_right _ _).trans (min_le_right _ _)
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
  obtain ⟨⟨s, vs, st1, -⟩, s', vs', st2, -⟩ := axis_stokes hG hG' t0 t1 hr hb
  rw [hκ] at vs vs'
  have hn : ‖(Real.exp (-(2 * Real.pi / t)) : ℂ)‖ ≤ ρ := by
    rw [norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]; exact hx
  obtain ⟨⟨v00, -⟩, ⟨v10, -⟩, v20, -⟩ := vs
  obtain ⟨⟨-, w01, -⟩, ⟨-, w11, -⟩, -, w21, -⟩ := vs'
  obtain ⟨u, hu, e1⟩ := q1 _ (hn.trans l1) _ _ v00 (sub v00)
  obtain ⟨v, hv, e2⟩ := q2 _ (hn.trans l2) _ _ v00 v20
  obtain ⟨w, hw, e3⟩ := q3 _ (hn.trans l3) _ _ v00 (neg v10)
  obtain ⟨u', hu', e1'⟩ := q4 _ (hn.trans l4) _ _ w11 (sub w11)
  obtain ⟨v', hv', e2'⟩ := q5 _ (hn.trans l5) _ _ w11 w21
  obtain ⟨w', hw', e3'⟩ := q6 _ (hn.trans l6) _ _ w11 (neg w01)
  refine ⟨⟨u, v, w, hu, hv, hw, ?_⟩, u', v', w', hu', hv', hw', ?_⟩
  · linear_combination (1 - u) * st1 - (3 * st G 0 b - st G 1 b) * e1 - (1 - u) * st G 0 b * e3 - w * st G 0 b * e1 -
      (1 - u) * st G (-1) b * e2 - v * st G (-1) b * e1
  · linear_combination (1 - u') * st2 + (st G' 0 b + st G' (-1) b) * e1' - (1 - u') * st G' 0 b * e3' - w' * st G' 0 b * e1' -
      (1 - u') * st G' 1 b * e2' - v' * st G' 1 b * e1'

end QOU.QCalculus.FiveTwoResurgence
