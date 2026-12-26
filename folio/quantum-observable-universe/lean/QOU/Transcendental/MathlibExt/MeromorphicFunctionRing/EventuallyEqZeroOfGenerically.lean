/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GenericallyEventually

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `eventuallyEq_zero_of_generically`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `eventuallyEq_zero_of_generically`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- An analytic function that is generically zero is zero. -/
theorem eventuallyEq_zero_of_generically {g : E → ℂ} {p : E} (hg : AnalyticAt ℂ g p) (h : Generically p fun x => g x = 0) : g =ᶠ[𝓝 p] 0 := by
  by_contra hn
  obtain ⟨x, h1, h2⟩ := ((Generically.and h ⟨g, ⟨hg, hn⟩, Eventually.of_forall fun x hx => hx⟩).frequently).exists
  exact h2 h1

end MeroRing
