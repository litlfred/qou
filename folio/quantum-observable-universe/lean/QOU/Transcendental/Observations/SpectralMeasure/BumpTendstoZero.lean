import QOU.Transcendental.Observations.SpectralMeasure.CfcEigen

/-!
# SpectralMeasure: `bump_tendsto_zero`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 bump_tendsto_zero
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (hK : IsSelfAdjoint K)
include hK

theorem bump_tendsto_zero {t : ℝ} {y : V}
    (hy : y ∈ closure (range fun z => K z - t • z)) :
    Tendsto (fun n => cfc (bump t n) K y) atTop (𝓝 0) := by
  have hle : ∀ (n : ℕ) (w : V), ‖cfc (bump t n) K w‖ ≤ ‖w‖ := by
    intro n w
    obtain ⟨ρ, hρ⟩ := exists_isSpectral hK w
    haveI := hρ.finite
    refine le_of_sq_le_sq ?_ (norm_nonneg _)
    rw [norm_cfc_sq hρ (bump_continuous t n), ← mass hK hρ]
    calc ∫ s, bump t n s ^ 2 ∂ρ ≤ ∫ _, (1 : ℝ) ∂ρ :=
          integral_mono (hρ.integrable ((bump_continuous t n).pow 2)) (integrable_const _)
            fun s => pow_le_one₀ (bump_mem t n s).1 (bump_mem t n s).2
      _ = ρ.real univ := by simp
  have hrange : ∀ (n : ℕ) (z : V), ((n : ℝ) + 1) * ‖cfc (bump t (n + 1)) K (K z - t • z)‖ ≤ ‖z‖ := by
    intro n z
    obtain ⟨ρ, hρ⟩ := exists_isSpectral hK z
    haveI := hρ.finite
    have hl : Continuous fun s : ℝ => -t + 1 * s := by fun_prop
    have e : cfc (bump t (n + 1)) K (K z - t • z)
        = cfc (fun s => bump t (n + 1) s * (-t + 1 * s)) K z := by
      rw [← cfc_mul_apply (bump_continuous t _) hl, cfc_linear hK]; simp [sub_eq_add_neg, add_comm]
    refine le_of_sq_le_sq ?_ (norm_nonneg _)
    rw [mul_pow, e, norm_cfc_sq hρ ((bump_continuous t _).fun_mul hl), ← mass hK hρ,
      ← integral_const_mul]
    calc _ ≤ ∫ _, (1 : ℝ) ∂ρ := by
          refine integral_mono (hρ.integrable
            (continuous_const.mul (((bump_continuous t _).mul hl).pow 2))) (integrable_const _) fun s => ?_
          simp only
          rw [← mul_pow, ← sq_abs]
          refine pow_le_one₀ (abs_nonneg _) ?_
          rw [abs_mul, abs_mul, abs_of_nonneg (bump_mem t _ s).1, show -t + 1 * s = s - t by ring,
            abs_of_nonneg (by positivity : (0 : ℝ) ≤ n + 1)]
          rcases le_total ((n + 1 : ℝ) * |s - t|) 1 with h' | h'
          · calc _ = bump t (n + 1) s * ((n + 1 : ℝ) * |s - t|) := by ring
              _ ≤ 1 * 1 := mul_le_mul (bump_mem t _ s).2 h' (by positivity) zero_le_one
              _ = 1 := one_mul 1
          · have : bump t (n + 1) s = 0 := max_eq_left (by push_cast; linarith)
            rw [this]; simp
      _ = ρ.real univ := by simp
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨_, ⟨z, rfl⟩, hz⟩ := Metric.mem_closure_iff.1 hy (ε / 2) (by positivity)
  obtain ⟨N, hN⟩ := exists_nat_gt (‖z‖ / (ε / 2))
  refine ⟨N + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hm : (N : ℝ) ≤ m := by exact_mod_cast (by omega : N ≤ m)
  rw [dist_zero_right]
  have h1 : cfc (bump t (m + 1)) K y = cfc (bump t (m + 1)) K (y - (K z - t • z))
      + cfc (bump t (m + 1)) K (K z - t • z) := by rw [← map_add, sub_add_cancel]
  have h2 := hle (m + 1) (y - (K z - t • z))
  have h3 := hrange m z
  rw [dist_eq_norm] at hz
  have h4 : ‖cfc (bump t (m + 1)) K (K z - t • z)‖ < ε / 2 := by
    rw [div_lt_iff₀ (by positivity)] at hN
    by_contra hcon
    push_neg at hcon
    have : (m : ℝ) * (ε / 2) ≤ ((m : ℝ) + 1) * ‖cfc (bump t (m + 1)) K (K z - t • z)‖ :=
      mul_le_mul (by linarith) hcon (by positivity) (by positivity)
    have : (N : ℝ) * (ε / 2) ≤ m * (ε / 2) := by gcongr
    linarith
  rw [h1]
  exact (norm_add_le _ _).trans_lt (by linarith)

end QOU.Transcendental.Observations.SpectralMeasure
