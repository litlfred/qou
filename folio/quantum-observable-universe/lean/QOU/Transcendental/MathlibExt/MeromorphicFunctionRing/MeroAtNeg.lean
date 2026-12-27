/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroAtMul

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `neg`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `neg`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

namespace MeroAt

theorem neg {f : E → ℂ} {p : E} (hf : MeroAt f p) : MeroAt (-f) p := by
  obtain ⟨a, h, ha, hh, h1⟩ := hf
  exact ⟨_, h, ha.neg, hh, h1.mono fun x p q => by simp only [Pi.neg_apply]; rw [← p q]; ring⟩

end MeroAt

end MeroRing
