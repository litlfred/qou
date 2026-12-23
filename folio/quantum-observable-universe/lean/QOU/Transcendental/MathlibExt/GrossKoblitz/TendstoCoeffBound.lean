import QOU.Transcendental.MathlibExt.GrossKoblitz.NormFactorial

/-!
# Gross–Koblitz formula: `tendsto_coeffBound`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 tendsto_coeffBound
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- The size of the coefficients of `exp(X + X^p / p)`. -/
noncomputable def coeffBound (hp2 : p ≠ 2) (n : ℕ) : ℝ := ‖gammaDiff (p := p) hp2 (n % p) (n / p)‖

theorem tendsto_coeffBound (hp2 : p ≠ 2) : Tendsto (coeffBound (p := p) hp2) atTop (𝓝 0) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  have h : ∀ᶠ k in atTop, ∀ a ∈ range p, ‖gammaDiff (p := p) hp2 a k‖ < ε :=
    (eventually_all_finset _).mpr fun a _ =>
      (tendsto_zero_iff_norm_tendsto_zero.mp (tendsto_gammaDiff hp2 a)).eventually_lt_const hε
  obtain ⟨K, hK⟩ := eventually_atTop.mp h
  refine ⟨p * K, fun n hn => ?_⟩
  rw [dist_zero_right, coeffBound, norm_norm]
  exact hK _ ((Nat.le_div_iff_mul_le hp.out.pos).mpr (by rwa [mul_comm])) _
    (mem_range.mpr (Nat.mod_lt _ hp.out.pos))

end MoritaGamma
