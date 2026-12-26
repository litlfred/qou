import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentBound
import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState

/-!
# The Coulomb dipole resolvent: `resC_bound`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resC_bound
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `resC` and its derivative decay exponentially and vanish at the origin, to orders two and one. -/
theorem resC_bound {β p κ : ℝ} (hp : 0 < p) (hκ0 : 0 < κ) (hβ : β < 2) :
    ∃ C m : ℝ, 0 ≤ C ∧ 0 < m ∧ ∀ r, 0 < r → |resC β p κ r| ≤ C * (r ^ 2 * exp (-(m * r))) ∧
      |deriv (resC β p κ) r| ≤ C * ((r + r ^ 2) * exp (-(m * r))) := by
  have ht : |tS p κ| < 1 := by
    have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
    exact abs_lt.2 h
  obtain ⟨C, m, hC, hm, hb⟩ := moment_bound (ν := 2) (β := β) hκ0 ht hβ 0
  obtain ⟨C', m', hC', hm', hb'⟩ := moment_bound (ν := 2) (β := β) hκ0 ht hβ 1
  set a := (1 - tS p κ) ^ 4 / (2 * κ) with ha
  set n := min m m' with hn
  have hE : ∀ r : ℝ, 0 < r → exp (-(m * r)) ≤ exp (-(n * r)) ∧ exp (-(m' * r)) ≤ exp (-(n * r)) := by
    intro r hr
    constructor <;> refine exp_le_exp.2 (neg_le_neg (mul_le_mul_of_nonneg_right ?_ hr.le))
    · exact min_le_left _ _
    · exact min_le_right _ _
  refine ⟨|a| * (2 * C + C'), n, by positivity, lt_min hm hm', fun r hr => ?_⟩
  have b0 : |moment 2 β κ (tS p κ) 0 r| ≤ C * exp (-(n * r)) :=
    (hb r hr).trans (mul_le_mul_of_nonneg_left (hE r hr).1 hC)
  have b1 : |moment 2 β κ (tS p κ) 1 r| ≤ C' * exp (-(n * r)) :=
    (hb' r hr).trans (mul_le_mul_of_nonneg_left (hE r hr).2 hC')
  have hX := (exp_pos (-(n * r))).le
  constructor
  · rw [resC, chi, rpow_two, abs_mul, abs_mul, abs_of_nonneg (sq_nonneg r)]
    calc |a| * (r ^ 2 * |moment 2 β κ (tS p κ) 0 r|) ≤ |a| * (r ^ 2 * (C * exp (-(n * r)))) := by gcongr
      _ ≤ |a| * (r ^ 2 * ((2 * C + C') * exp (-(n * r)))) := by gcongr; linarith
      _ = _ := by ring
  · have hd : HasDerivAt (resC β p κ) (a * (2 * r * moment 2 β κ (tS p κ) 0 r
        + r ^ 2 * -moment 2 β κ (tS p κ) (0 + 1) r)) r := by
      have h2 : HasDerivAt (fun x : ℝ => x ^ (2:ℝ)) (2 * r) r := by
        simp only [rpow_two]; simpa using hasDerivAt_pow 2 r
      have := (h2.mul (moment_hasDerivAt (κ := κ) ht hβ 0 r)).const_mul a
      rw [rpow_two] at this
      refine this.congr_of_eventuallyEq (Eventually.of_forall fun y => ?_)
      simp [resC, chi, ha]
    rw [hd.deriv, zero_add, abs_mul]
    have : |2 * r * moment 2 β κ (tS p κ) 0 r + r ^ 2 * -moment 2 β κ (tS p κ) 1 r|
        ≤ 2 * r * (C * exp (-(n * r))) + r ^ 2 * (C' * exp (-(n * r))) := by
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_mul (r ^ 2), abs_neg, abs_of_pos (by positivity : 0 < 2 * r),
        abs_of_pos (by positivity : 0 < r ^ 2)]
      gcongr
    calc _ ≤ |a| * (2 * r * (C * exp (-(n * r))) + r ^ 2 * (C' * exp (-(n * r)))) := by gcongr
      _ ≤ |a| * ((2 * C + C') * ((r + r ^ 2) * exp (-(n * r)))) := by
        refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg a)
        have h1 : 0 ≤ C * r ^ 2 * exp (-(n * r)) := by positivity
        have h2 : 0 ≤ C' * r * exp (-(n * r)) := by positivity
        linarith
      _ = _ := by ring

end QOU.Observations.CoulombDipoleResolvent
