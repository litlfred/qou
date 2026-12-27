/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroAtNeg

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `inv`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `inv`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

namespace MeroAt

/-- The pointwise inverse of a meromorphic function is meromorphic. -/
theorem inv {f : E → ℂ} {p : E} (hf : MeroAt f p) : MeroAt (fun x => (f x)⁻¹) p := by
  obtain ⟨a, h, ha, hh, h1⟩ := hf
  by_cases h0 : a =ᶠ[𝓝 p] 0
  · refine ⟨_, h, analyticAt_const (v := 0), hh, ?_⟩
    filter_upwards [h1, h0] with x p q r
    rw [(mul_eq_zero.1 ((p r).trans q)).resolve_right r]; simp
  · refine ⟨_, _, hh.1.mul hh.1, hh.mul ⟨ha, h0⟩, ?_⟩
    filter_upwards [h1] with x p r
    have hx := left_ne_zero_of_mul r
    have p := p hx
    have hf0 : f x ≠ 0 := fun h => right_ne_zero_of_mul r (by rw [← p, h, zero_mul])
    simp only [Pi.mul_apply]; rw [← p]; field_simp

end MeroAt

end MeroRing
