/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.EventuallyEqZeroOfGenerically

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `of_analytic`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `of_analytic`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

namespace MeroAt

theorem of_analytic {f : E → ℂ} {p : E} (hf : AnalyticAt ℂ f p) : MeroAt f p :=
  ⟨f, _, hf, nonzeroGerm_one p, Eventually.of_forall fun _ _ => mul_one _⟩

end MeroAt

end MeroRing
