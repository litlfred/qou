import QOU.Transcendental.Observations.SpectralMeasure.BumpContinuous

/-!
# SpectralMeasure: `tendsto_atom`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 tendsto_atom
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

omit hK in
theorem tendsto_atom (h : IsSpectral K x ν) (t : ℝ) :
    Tendsto (fun n => ∫ s, bump t n s ∂ν) atTop (𝓝 (ν.real {t})) := by
  haveI := h.finite
  have : ν.real {t} = ∫ s, indicator {t} (fun _ => (1 : ℝ)) s ∂ν := by
    rw [integral_indicator (measurableSet_singleton t)]; simp [Measure.real]
  rw [this]
  refine tendsto_integral_of_dominated_convergence (fun _ => 1)
    (fun n => (bump_continuous t n).aestronglyMeasurable) (integrable_const _)
    (fun n => Eventually.of_forall fun s => ?_) (Eventually.of_forall fun s => ?_)
  · rw [Real.norm_of_nonneg (bump_mem t n s).1]; exact (bump_mem t n s).2
  · by_cases hs : s = t
    · subst hs; simp [bump]
    · rw [indicator_of_notMem (by simpa using hs)]
      have hp : 0 < |s - t| := abs_pos.2 (sub_ne_zero.2 hs)
      obtain ⟨N, hN⟩ := exists_nat_gt (1 / |s - t|)
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop N] with n hn
      have : 1 ≤ (n : ℝ) * |s - t| := by
        rw [← div_le_iff₀ hp]; exact hN.le.trans (by exact_mod_cast hn)
      exact (max_eq_left (by linarith)).symm

end QOU.Transcendental.Observations.SpectralMeasure
