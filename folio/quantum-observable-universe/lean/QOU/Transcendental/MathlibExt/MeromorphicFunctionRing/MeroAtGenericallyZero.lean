/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroAtEventually

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `generically_zero`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `generically_zero`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

namespace MeroAt

/-- **Identity theorem.** A meromorphic function that is generically zero at points arbitrarily close to `p` is generically zero
at `p`. -/
theorem generically_zero {f : E → ℂ} {p : E} (hf : MeroAt f p) (h0 : ∃ᶠ q in 𝓝 p, Generically q fun x => f x = 0) : Generically p fun x => f x = 0 := by
  obtain ⟨a, h, ha, hh, h1⟩ := hf
  have a0 : a =ᶠ[𝓝 p] 0 := by
    by_contra hn
    obtain ⟨q, hq, hq2, hq3, hq4⟩ := (h0.and_eventually ((eventually_nonzeroGerm ⟨ha, hn⟩).and ((eventually_nonzeroGerm hh).and h1.eventually_nhds))).exists
    refine hq2.2 (eventuallyEq_zero_of_generically hq2.1 (((hq.and ⟨h, hq3, hq4⟩)).mono fun x hx => ?_))
    rw [← hx.2, hx.1, zero_mul]
  exact ⟨h, hh, by filter_upwards [h1, a0] with x p q r; exact (mul_eq_zero.1 ((p r).trans q)).resolve_right r⟩

end MeroAt

end MeroRing
