import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvTheta1

/-!
# Convergence of the theta constants: `Ev.exists_ne`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `Ev.exists_ne`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

/-- A nonzero series does not vanish on the whole punctured disc. -/
theorem Ev.exists_ne (hf : Ev f F) (h0 : f ≠ 0) : ∃ z : ℂ, z ≠ 0 ∧ ‖z‖ < 1 ∧ F z ≠ 0 := by
  by_contra hne
  push_neg at hne
  have hS : IsSer ⊤ F := ⟨fun n => ((coeff n f : ℤ) : ℂ), fun _ => trivial, hf⟩
  have hF0 : F 0 = 0 := by
    refine tendsto_nhds_unique (hS.continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (s := {0}ᶜ))) (tendsto_const_nhds.congr' ?_)
    filter_upwards [self_mem_nhdsWithin,
      nhdsWithin_le_nhds (Metric.ball_mem_nhds (0 : ℂ) one_pos)] with z h1 h2
    exact (hne z h1 (by simpa using h2)).symm
  have hz : ∀ z : ℂ, ‖z‖ < 1 → HasSum (fun n => (0 : ℕ → ℂ) n * z ^ n) (F z) := fun z hz => by
    have : F z = 0 := by
      by_cases h : z = 0
      · rw [h, hF0]
      · exact hne z h hz
    rw [this]; simpa using hasSum_zero
  have h := coeff_unique (a := fun n => ((coeff n f : ℤ) : ℂ)) hf hz
  exact h0 (PowerSeries.ext fun n => by
    have := congrFun h n
    simpa using this)

end

end MathlibExt.BringSchottkyZeros
