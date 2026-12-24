import QOU.Transcendental.HyperbolicVolume.Approximation.TendstoVolTruncSimplex
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `tendsto_vol_truncSimplex_regular`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `tendsto_vol_truncSimplex_regular`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

/-- **The regular ideal tetrahedron is exhausted by finite simplices**: their volumes tend to
`v₃ = Cl₂(π/3)`. -/
theorem tendsto_vol_truncSimplex_regular :
    let v : Fin 4 → Option ℂ := ![none, some 0, some 1, some ωReg]
    ∃ hv : Function.Injective v,
      Tendsto (fun n : ℕ => H3.vol (geodSimplex (Sum.inl ∘
        truncPt hv (Nat.one_div_pos_of_nat (n := n))))) atTop
        (𝓝 (ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)))) := by
  intro v
  have h01 : (0 : ℂ) ≠ 1 := zero_ne_one
  have hω0 : ωReg ≠ 0 := fun h => by have := ω_im; rw [h, Complex.zero_im] at this; exact lt_irrefl _ this
  have hω1 : ωReg ≠ 1 := fun h => by have := ω_im; rw [h, Complex.one_im] at this; exact lt_irrefl _ this
  have hv : Function.Injective v := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [v, eq_comm]
  refine ⟨hv, ?_⟩
  have := tendsto_vol_truncSimplex hv
  rwa [show idealTet v = idealTet ![none, some 0, some 1, some (exp (((Real.pi / 3 : ℝ) : ℂ) * I))]
    from rfl, vol_regular_idealTet] at this

end QOU.HyperbolicVolume
