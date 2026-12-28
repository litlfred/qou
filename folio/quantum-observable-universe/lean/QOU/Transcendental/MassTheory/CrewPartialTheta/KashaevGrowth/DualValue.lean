import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitFormula
import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevSeries

/-!
# The dual partial theta series of a torus knot at `-n/(4st)`

A step of `KashaevGrowth`.

Archimedean step: T2 dual_value
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum
open Complex Filter Topology
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

/-- The finite sum over the flat connections: `∑_{0 ≤ k < 2st} (-1)^k sin(πk/s) sin(πk/t) B₂(k/2st) e^{-πi n k²/(2st)}`,
with `B₂(x) = x² - x + 1/6`. -/
noncomputable def flatSum (s t n : ℕ) : ℂ := ∑ k ∈ range (2 * s * t), (-1) ^ k * sin (π * k / s) * sin (π * k / t) *
  ((k / (2 * s * t)) ^ 2 - k / (2 * s * t) + 1 / 6) * exp (-(π * I * n * k ^ 2 / (2 * s * t)))

/-- **The value of the dual series at `-n/(4st)`** is a finite sum. -/
theorem dual_value (h : Good s t) (n : ℕ) {T : ℂ} {r : ℚ} (hr : (r : ℂ) = -n / (4 * s * t))
    (hT : Tendsto (fun y : ℝ => partialTheta (four (2 * s * t) (halfChi s t)) (r + I * y)) (𝓝[>] 0) (𝓝 T)) :
    T = -(2 * s * t) * flatSum s t n := by
  have hs0 := h.one_lt
  have ht0 := h.lt
  have hs : (s : ℂ) ≠ 0 := by exact_mod_cast (show s ≠ 0 by omega)
  have ht : (t : ℂ) ≠ 0 := by exact_mod_cast (show t ≠ 0 by omega)
  have hf0 : EvenPeriodic (2 * s * t) (halfChi s t) := evenPeriodic_ggen h.res₁_pos h.res_lt h.res₂_lt
  have hf := hf0.four
  have hmul : ∀ (M : ℕ) (g : ℤ → ℂ), (∀ l, g (l + M) = g l) → ∀ L : ℕ, ∑ m ∈ range (M * L), g m = L * ∑ m ∈ range M, g m := by
    intro M g hg L
    induction L with
    | zero => simp
    | succ L ih =>
      rw [mul_add, mul_one, sum_range_add, ih, Nat.cast_succ, add_mul, one_mul]
      refine congr_arg _ (sum_congr rfl fun m _ => ?_)
      have hp : Function.Periodic g (M : ℤ) := hg
      rw [← hp.int_mul L m]; congr 1; push_cast; ring
  set G := twist (four (2 * s * t) (halfChi s t)) r with hG
  have hper : ∀ l : ℤ, G (l + (2 * s * t : ℕ)) = G l := fun l => by
    rw [hG, twist, twist, hf.per]
    congr 1
    refine exp_eq_exp_iff_exists_int.2 ⟨-(n * (l + s * t)), ?_⟩
    rw [hr]; push_cast; field_simp; ring
  have hmean : ∑ m ∈ range (2 * s * t), G m = 0 := by
    have h1 := hf.mean_of_limit r hT
    rw [← hG] at h1
    rw [hmul _ G hper] at h1
    exact (mul_eq_zero.1 h1).resolve_left (by exact_mod_cast r.den_ne_zero)
  have hE : EvenPeriodic (2 * s * t) G := ⟨hf0.pos, hper, twist_even hf.even r, twist_zero hf r, hmean⟩
  have h3 : Tendsto (fun y : ℝ => partialTheta (four (2 * s * t) (halfChi s t)) (r + I * y)) (𝓝[>] 0)
      (𝓝 (∑' l, medCoeff (2 * s * t) G l)) :=
    ((hE.tendsto_partialTheta one_pos le_rfl).comp (tendsto_vertical le_rfl)).congr'
      (eventually_nhdsWithin_of_forall fun y hy => (hf.partialTheta_add r (by simpa using hy)).symm)
  have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h5 : ∑' l, medCoeff (2 * s * t) G l = -((2 * s * t : ℕ) / 2) * bernSum (2 * s * t) G 2 := by
    have h6 := (hasSum_four one_ne_zero (2 * s * t) G).mul_left (-((2 * s * t : ℕ) / (2 * π ^ 2) : ℂ))
    refine (h6.congr_fun fun l => ?_).tsum_eq.trans ?_
    · rw [medCoeff, mul_one]
      rcases Nat.eq_zero_or_pos l with rfl | hl
      · simp
      · have : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
        field_simp
    · norm_num [Nat.factorial]; field_simp
  rw [tendsto_nhds_unique hT h3, h5, bernSum, flatSum, mul_sum, mul_sum]
  refine sum_congr rfl fun k _ => ?_
  have h7 : ((Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli 2)).eval ((k : ℝ) / (2 * s * t : ℕ))) =
      ((k : ℝ) / (2 * s * t : ℕ)) ^ 2 - (k : ℝ) / (2 * s * t : ℕ) + 1 / 6 := by
    generalize (k : ℝ) / (2 * s * t : ℕ) = y
    simp [Polynomial.bernoulli_def, sum_range_succ, bernoulli_one, bernoulli_eq_bernoulli'_of_ne_one, bernoulli'_two, Nat.choose]
    ring
  have h8 : four (2 * s * t) (halfChi s t) k = 2 * ((-1) ^ k * sin (π * k / t) * sin (π * k / s)) := by
    have h9 := four_ggen (c := (-1 / 2 : ℝ)) h.res₁_pos h.res_lt h.res₂_lt k
    have e1 : (res₁ s t : ℂ) = s * t - s - t := by exact_mod_cast h.res₁_cast
    have e2 : (res₂ s t : ℂ) = s * t + s - t := by exact_mod_cast h.res₂_cast
    push_cast at h9
    rw [halfChi, h9, ftilde, e1, e2]
    push_cast
    rw [show ((s * t + s - t - (s * t - s - t)) * k * π / (2 * s * t) : ℂ) = π * k / t by field_simp; ring,
      show ((2 * s * t - (s * t - s - t) - (s * t + s - t)) * k * π / (2 * s * t) : ℂ) = π * k / s by field_simp; ring, zpow_natCast]
    ring
  rw [h7, hG, twist, h8, show (2 * π * I * (k : ℤ) ^ 2 * r : ℂ) = -(π * I * n * k ^ 2 / (2 * s * t)) by
    rw [hr]; push_cast; field_simp; ring]
  push_cast; ring

end QOU.MassTheory.CrewPartialTheta
