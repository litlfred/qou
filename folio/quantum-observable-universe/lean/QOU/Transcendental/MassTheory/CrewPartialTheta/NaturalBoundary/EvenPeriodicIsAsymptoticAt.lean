import QOU.Transcendental.MassTheory.CrewPartialTheta.NaturalBoundary.FourEqZeroImp

/-!
# Resurgence of partial theta series: the natural boundary: `EvenPeriodic.isAsymptoticAt`

A step of `NaturalBoundary`.

Archimedean step: T2 EvenPeriodic.isAsymptoticAt
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open QOU.MassTheory.McSpiritRolenModularResurgence (IsAsymptoticAt isAsymptoticAt_of_large
  ray_asymptotic)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The Taylor coefficients of the asymptotic series at `0`. -/
noncomputable def taylorSeries (g : ℤ → ℂ) : PowerSeries ℂ := PowerSeries.mk fun n =>
  2 / medConst (-3 / 2) * (bc (-3 / 2) n * moment (theta g) (-3 / 2) n)

theorem EvenPeriodic.isAsymptoticAt (h : EvenPeriodic N g) :
    IsAsymptoticAt (partialTheta g) 0 (taylorSeries g) := by
  have hπ := Real.pi_pos
  refine isAsymptoticAt_of_large 2 fun k hk => ?_
  have hp : |(-3 / 2 : ℝ)| ≤ k := by
    have : (2 : ℝ) ≤ k := by exact_mod_cast hk
    rw [abs_le]; constructor <;> linarith
  have t : ∀ β, 0 < β → β < π → Real.sin (π / 2 - β) ≠ 0 → _ := fun β h1 h2 h3 =>
    ray_asymptotic h.rayDecay hp h1 h2 h3
  have a1 := t (π / 4) (by linarith) (by linarith)
    (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)).ne'
  have a2 := t (3 * π / 4) (by linarith) (by linarith)
    (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)).ne
  rw [show (-3 / 2 + 1 : ℝ) = -1 / 2 by norm_num] at a1 a2
  refine ((a1.add a2).const_mul_left (medConst (-3 / 2))⁻¹).congr' ?_ EventuallyEq.rfl
  refine eventually_nhdsWithin_of_forall fun s hs => ?_
  have hs' : 0 < s := hs
  have him : 0 < (I * s : ℂ).im := by simpa using hs'
  have harg : (I * s : ℂ).arg = π / 2 := by
    rw [mul_comm, arg_real_mul _ hs', arg_I]
  beta_reduce
  rw [show ((0 : ℝ) : ℂ) + I * s = I * s by push_cast; ring,
    h.partialTheta_eq_rays him (b₁ := π / 4) (b₂ := 3 * π / 4) (by linarith)
    (by rw [harg]; linarith) (by rw [harg]; linarith) (by linarith)]
  have e : ∑ n ∈ Finset.range k, PowerSeries.coeff n (taylorSeries g) * (I * s) ^ n =
      2 / medConst (-3 / 2) * ∑ n ∈ Finset.range k, bc (-3 / 2) n * moment (theta g) (-3 / 2) n *
        (I * s) ^ n := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun n _ => by rw [taylorSeries, PowerSeries.coeff_mk]; ring
  rw [e]; ring

end MathlibExt.PartialTheta
