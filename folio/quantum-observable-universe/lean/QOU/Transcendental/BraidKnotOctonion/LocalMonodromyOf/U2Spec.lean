import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.CseriesHcNeg
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Complex.RealDeriv

/-!
# Local monodromy for any residues: the two-point transport solves `U' = θ Ω₀₁ U`

Archimedean step: T2 U2_spec
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

variable [CompleteSpace A]

/-- `U` is the fundamental solution of `U' = θ Ω₀₁ U`, `U(0) = 1`. -/
lemma U2_spec : IsFundSol (fun _ : ℝ => θk κ • Ω 0 1) (U2 Ω κ) := by
  refine ⟨by simp [U2], fun s _ => ?_⟩
  have h := (hasDerivAt_exp_smul_const' (𝕂 := ℂ) (θk κ • Ω 0 1) (s : ℂ)).scomp s
    (hasDerivAt_id' s).ofReal_comp
  simp only [Complex.ofReal_one, one_smul] at h
  exact h.hasDerivWithinAt

end KZHolonomy.LocalMonodromyOf
