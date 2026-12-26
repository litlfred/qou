import QOU.Transcendental.MathlibExt.ConvergentSeries.Separate
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# A power series is determined by its sums

Archimedean step: T3 `eq_of_hasSum`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries Filter

/-- Two power series that converge everywhere to the same function have the same coefficients. -/
theorem eq_of_hasSum {u v : ℕ → ℂ} {g : ℂ → ℂ} (hu : ∀ κ, HasSum (fun n => κ ^ n * u n) (g κ)) (hv : ∀ κ, HasSum (fun n => κ ^ n * v n) (g κ)) : u = v := by
  have h : ∀ κ : ℂ, HasSum (fun n => (u n - v n) * κ ^ n) 0 := fun κ => by
    have h1 := (hu κ).sub (hv κ)
    rw [sub_self] at h1
    exact h1.congr_fun fun n => by ring
  let f : Conv 1 zero_le_one := ⟨mk fun n => u n - v n, by
    refine (summable_norm_iff.2 (h 1).summable).congr fun n => ?_
    rw [coeff_mk, norm_mul, norm_pow, norm_one]⟩
  have h0 : f = 0 := eq_zero_of_frequently one_pos f (Eventually.frequently (Eventually.of_forall fun κ hκ =>
    ev_eq hκ f ((h κ).congr_fun fun n => by rw [coeff_mk])))
  refine funext fun n => sub_eq_zero.1 ?_
  have := congrArg (fun f : Conv 1 zero_le_one => coeff n f.1) h0
  first | exact this | simpa [f, coeff_mk, Function.comp_def] using this | (convert this using 2 <;> simp [f, coeff_mk, Function.comp_def])

end ConvergentSeries
