/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroAtInv

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `eventually`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `eventually`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

namespace MeroAt

theorem eventually {f : E → ℂ} {p : E} (hf : MeroAt f p) : ∀ᶠ q in 𝓝 p, MeroAt f q := by
  obtain ⟨a, h, ha, hh, h1⟩ := hf
  filter_upwards [ha.eventually_analyticAt, eventually_nonzeroGerm hh, h1.eventually_nhds] with q x y z using ⟨a, h, x, y, z⟩

end MeroAt

end MeroRing
