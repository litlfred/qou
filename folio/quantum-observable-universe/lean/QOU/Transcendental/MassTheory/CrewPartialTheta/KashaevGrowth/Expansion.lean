import MathlibExt.TorusJones.ColourOne
import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevGrowth.FlipPower
import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevGrowth.TendstoRayRealZero
import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevGrowth.DualValue

/-!
# The expansion of the coloured Jones polynomials of a torus knot at `e^{2πi/n}`

A step of `KashaevGrowth`.

Archimedean step: T2 kashaev_expansion
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum
open Complex Filter Topology
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

/-- **The expansion of the Kashaev invariant of a torus knot.** There are numbers `R_n` with limit `1` such that, for every `n ≥ 1` and
`ζ = e^{2πi/n}`, `e^{2πi c/n} J_n(ζ) = R_n + √(2st) n^{3/2} e^{-3πi/4} F_n`, where `F_n` is the finite sum `flatSum s t n` and
`c = (st - s - t)²/(4st) - (s-1)(t-1)/2`.

Cited result: kashaev-tirkkonen2014 -/
theorem kashaev_expansion (h : Good s t) : ∃ R : ℕ → ℂ, Tendsto R atTop (𝓝 1) ∧ ∀ n : ℕ, 0 < n → ∀ z : ℂˣ,
    (z : ℂ) = exp (2 * π * I / n) → exp (2 * π * I / n * ((preExp s t 0 : ℚ) : ℂ)) * lev z (torusJones s t n) =
      R n + Real.sqrt (2 * s * t) * ((n : ℝ) ^ (3 / 2 : ℝ) : ℝ) * exp (-(3 * π / 4) * I) * flatSum s t n := by
  have hs0 := h.one_lt
  have ht0 := h.lt
  have hs : (0 : ℝ) < s := by exact_mod_cast (show 0 < s by omega)
  have ht : (0 : ℝ) < t := by exact_mod_cast (show 0 < t by omega)
  have hf : EvenPeriodic (2 * s * t) (halfChi s t) := evenPeriodic_ggen h.res₁_pos h.res_lt h.res₂_lt
  -- the limit at `0` is `1`
  have h0 : Tendsto (fun y : ℝ => partialTheta (halfChi s t) (I * y)) (𝓝[>] 0) (𝓝 1) := by
    have h1 := value_eq h 0 (z := 1) (by simp)
    simpa [h.torusJones_one] using h1
  have h1 := hf.tendsto_ray_real_zero h0
  set A : ℝ → ℂ := fun x => 2 / medConst (-3 / 2) * ray (theta (halfChi s t)) (-1 / 2) (-3 / 2) (π / 2) x with hA
  refine ⟨fun n => A (1 / (2 * (2 * s * t) * n)), h1.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩), fun n hn z hz => ?_⟩
  · have h2 : Tendsto (fun n : ℕ => 1 / (2 * (2 * s * t)) * (1 / (n : ℝ))) atTop (𝓝 (1 / (2 * (2 * s * t)) * 0)) :=
      tendsto_one_div_atTop_nhds_zero_nat.const_mul _
    rw [mul_zero] at h2
    exact h2.congr fun n => by rw [one_div_mul_one_div]
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := by exact_mod_cast hn
    exact Set.mem_Ioi.2 (by positivity)
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hnc : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  have hsc : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have htc : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have hden : (1 / (n : ℚ)).den = n := by rw [one_div, Rat.inv_natCast_den_of_pos hn]
  have h2 := value_eq h (1 / (n : ℚ)) (z := z) (by rw [hz]; push_cast; ring_nf)
  rw [hden] at h2
  set r : ℚ := 1 / (n : ℚ) / (4 * s * t : ℕ) with hr
  have hrr : (r : ℝ) = 1 / (2 * (2 * s * t) * n) := by rw [hr]; push_cast; field_simp; ring
  have hr0 : r ≠ 0 := by
    intro h3; rw [h3] at hrr
    have : (0 : ℝ) < 1 / (2 * (2 * s * t) * n) := by positivity
    rw [← hrr] at this; simp at this
  obtain ⟨T, hT, hST⟩ := hf.limit_formula hr0 h2
  have h3 := dual_value h n (r := flipRat (2 * s * t) r) (T := T) (by
      rw [flipRat, hr]; push_cast; field_simp; ring) ((hT 1 one_pos).comp (tendsto_vertical le_rfl))
  have h4 := flip_power (M := 2 * s * t) (n := n) (by positivity) hn'
  have hrc : ((1 / (2 * (2 * s * t) * n) : ℝ) : ℂ) = r := by rw [← hrr]; push_cast; rfl
  rw [hrc] at h4
  have h5 : (2 * π * I / n * ((preExp s t 0 : ℚ) : ℂ) : ℂ) = 2 * π * I * ((1 / (n : ℚ) : ℚ) : ℂ) * ((preExp s t 0 : ℚ) : ℂ) := by
    push_cast; ring
  rw [h5, hST, h3, hA]
  dsimp only
  rw [hrc]
  push_cast at h4 ⊢
  linear_combination flatSum s t n * h4

end QOU.MassTheory.CrewPartialTheta
