import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.CosSqSubCosSq

/-!
# `OrthoschemeBaseIntegral`, step 8 of 12: `log_orthoscheme_eq`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T3 log_orthoscheme_eq
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The three-log decomposition of the orthoscheme integrand**, valid pointwise
on the OPEN interval `0 ≤ φ < ψ < π/2`.

It fails at `φ = ψ` — there the left side is `log 0 = 0` by Lean's convention
while the right side is not — which is exactly why the integral identity below
needs an `a.e.` rewrite and why the integrability statement is about `Ioo`. -/
theorem log_orthoscheme_eq {ψ φ : ℝ} (hψ : ψ < π / 2) (hφ0 : 0 ≤ φ) (hφψ : φ < ψ) :
    Real.log ((Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2)
      = Real.log (Real.sin (ψ + φ)) + Real.log (Real.sin (ψ - φ))
        - 2 * Real.log (Real.cos φ) := by
  have hπ : 0 < π := Real.pi_pos
  have hcos : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hs1 : 0 < Real.sin (ψ + φ) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2 : 0 < Real.sin (ψ - φ) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  rw [cos_sq_sub_cos_sq ψ φ,
    Real.log_div (by positivity) (by positivity),
    Real.log_mul (ne_of_gt hs1) (ne_of_gt hs2),
    show Real.cos φ ^ 2 = Real.cos φ ^ (2 : ℕ) from rfl, Real.log_pow]
  push_cast
  ring

/-! The three translated integrands, and their integrability.  Each is a
translate or reflection of `log ∘ sin` or `log ∘ cos`, both of which Mathlib
integrates on any interval. -/

end QOU.Archimedean.HyperbolicVolume
