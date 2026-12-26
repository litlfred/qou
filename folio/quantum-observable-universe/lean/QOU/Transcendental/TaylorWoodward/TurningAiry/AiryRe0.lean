/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryResidual

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.re0`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

/-- a complex solution of Airy's equation `S'' = -x S`, with its Wronskian -/
structure Airy (S S' : ℝ → ℂ) (ω : ℂ) : Prop where
  d0 : ∀ x, HasDerivAt S (S' x) x
  d1 : ∀ x : ℝ, HasDerivAt S' (-x * S x) x
  w : ∀ x, S' x * conj (S x) - conj (S' x) * S x = ω
  hω : ω ≠ 0

variable {S S' : ℝ → ℂ} {ω : ℂ}

theorem Airy.re0 (A : Airy S S' ω) (x : ℝ) : HasDerivAt (fun x => (S x).re) (S' x).re x := by
  simpa using (reCLM.hasFDerivAt.comp_hasDerivAt x (A.d0 x))

end

end QOU.TaylorWoodward.TurningPoint
