import QOU.Transcendental.QCalculus.FiveTwoResurgence.SeriesNearZero
import QCalculus.FiveTwoJumpSeries
import QOU.Transcendental.MathlibExt.ConvergentSeries.Unit
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMul

/-!
# Quotients of convergent integer power series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 quotient_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

open QCalculus.FiveTwoStokesQSeries (quot mul_quot) in
open ConvergentSeries in
/-- **A quotient of convergent integer power series converges near `0`**, to the quotient of the values. -/
theorem quotient_series {A E : PowerSeries ℤ} (h1 : PowerSeries.constantCoeff A = 1) {κ₀ : ℂ} (h0 : κ₀ ≠ 0)
    (sA : Summable fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ₀ ^ n)
    (sE : Summable fun n => ((PowerSeries.coeff n E : ℤ) : ℂ) * κ₀ ^ n) :
    ∃ ρ > 0, (Summable fun n => ‖((PowerSeries.coeff n (quot E A) : ℤ) : ℂ)‖ * ρ ^ n) ∧
      ∀ κ : ℂ, ‖κ‖ ≤ ρ → ∀ a x, HasSum (fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ ^ n) a →
        HasSum (fun n => ((PowerSeries.coeff n E : ℤ) : ℂ) * κ ^ n) x →
        ∃ q, HasSum (fun n => ((PowerSeries.coeff n (quot E A) : ℤ) : ℂ) * κ ^ n) q ∧ a * q = x := by
  obtain ⟨T, hT⟩ : ∃ T : PowerSeries ℤ →+* PowerSeries ℂ, T = PowerSeries.map (Int.castRingHom ℂ) := ⟨_, rfl⟩
  have co : ∀ n p, PowerSeries.coeff n (T p) = ((PowerSeries.coeff n p : ℤ) : ℂ) := fun n p => by
    rw [hT, PowerSeries.coeff_map, eq_intCast]
  obtain ⟨-, -, nA, -⟩ := series_near_zero h0 sA
  obtain ⟨-, -, nE, -⟩ := series_near_zero h0 sE
  have p0 : 0 < ‖κ₀‖ / 2 := half_pos (norm_pos_iff.2 h0)
  have d0 : PowerSeries.coeff 0 (T A) ≠ 0 := by
    rw [co, PowerSeries.coeff_zero_eq_constantCoeff_apply, h1]; simp
  obtain ⟨r, r0, rl, un⟩ := exists_isUnit p0 ⟨T A, by simp only [← co] at nA; exact nA⟩ d0
  obtain ⟨j, hj⟩ := un.exists_right_inv
  have hj' : T A * j.1 = 1 := congrArg Subtype.val hj
  have m := congrArg T (mul_quot h1 E)
  rw [map_mul] at m
  have e : T (quot E A) = T E * j.1 := by
    calc T (quot E A) = T (quot E A) * (T A * j.1) := by rw [hj', mul_one]
      _ = T A * T (quot E A) * j.1 := by ring
      _ = _ := by rw [m]
  have sm : ∀ {p : PowerSeries ℤ}, (Summable fun n => ‖((PowerSeries.coeff n p : ℤ) : ℂ)‖ * (‖κ₀‖ / 2) ^ n) →
      Summable fun n => ‖PowerSeries.coeff n (T p)‖ * r ^ n := fun {p} h2 => by
    simp only [co]
    exact h2.of_nonneg_of_le (fun n => by positivity) fun n =>
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ r0.le rl n) (norm_nonneg _)
  have ev : ∀ {p : PowerSeries ℂ}, (Summable fun n => ‖PowerSeries.coeff n p‖ * r ^ n) → ∀ κ : ℂ, ‖κ‖ ≤ r →
      Summable fun n => PowerSeries.coeff n p * κ ^ n := fun {p} h κ hκ => h.of_norm_bounded fun n => by
    rw [norm_mul, norm_pow]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hκ n) (norm_nonneg _)
  have sj : Summable fun n => ‖PowerSeries.coeff n j.1‖ * r ^ n := j.2
  have pr : ∀ κ : ℂ, ‖κ‖ ≤ r → ∃ y, (∃ M, Evals r κ (T (quot E A)) M ((∑' n, PowerSeries.coeff n (T E) * κ ^ n) * y)) ∧
      ∃ M, Evals r κ (T A * j.1) M ((∑' n, PowerSeries.coeff n (T A) * κ ^ n) * y) := fun κ hκ => by
    have E1 : Evals r κ (T E) _ _ := ⟨⟨_, le_rfl, (sm nE).hasSum⟩, (ev (sm nE) κ hκ).hasSum⟩
    have E2 : Evals r κ (T A) _ _ := ⟨⟨_, le_rfl, (sm nA).hasSum⟩, (ev (sm nA) κ hκ).hasSum⟩
    have E3 : Evals r κ j.1 _ _ := ⟨⟨_, le_rfl, sj.hasSum⟩, (ev sj κ hκ).hasSum⟩
    exact ⟨_, ⟨_, e ▸ evals_mul r0.le hκ E1 E3⟩, _, evals_mul r0.le hκ E2 E3⟩
  refine ⟨r, r0, ?_, fun κ hκ a x ha hx => ?_⟩
  · obtain ⟨_, ⟨_, ⟨_, _, h⟩, _⟩, _⟩ := pr 0 (by simpa using r0.le)
    simpa only [co] using h.summable
  · obtain ⟨y, ⟨_, _, h2⟩, _, _, h3⟩ := pr κ hκ
    simp only [co] at h2
    rw [hx.tsum_eq] at h2
    have o : HasSum (fun n => PowerSeries.coeff n (1 : PowerSeries ℂ) * κ ^ n) 1 := by
      convert hasSum_single (f := fun n => PowerSeries.coeff n (1 : PowerSeries ℂ) * κ ^ n) 0 (fun n hn => by
        simp [PowerSeries.coeff_one, hn]) using 1
      simp
    rw [hj'] at h3
    simp only [co] at h3
    rw [ha.tsum_eq] at h3
    exact ⟨_, h2, by linear_combination x * h3.unique o⟩

end QOU.QCalculus.FiveTwoResurgence
