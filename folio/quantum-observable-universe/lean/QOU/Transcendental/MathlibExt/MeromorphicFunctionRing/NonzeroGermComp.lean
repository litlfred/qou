/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroAtGenericallyZero

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `NonzeroGerm.comp`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `NonzeroGerm.comp`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- `φ` is analytic at `p` and open there. -/
def GoodMap (φ : E → E') (p : E) : Prop := AnalyticAt ℂ φ p ∧ 𝓝 (φ p) ≤ map φ (𝓝 p)

theorem NonzeroGerm.comp {h : E' → ℂ} {φ : E → E'} {p : E} (hh : NonzeroGerm h (φ p)) (hφ : GoodMap φ p) : NonzeroGerm (h ∘ φ) p :=
  ⟨hh.1.comp hφ.1, fun h0 => hh.2 (hφ.2 h0)⟩

end MeroRing
