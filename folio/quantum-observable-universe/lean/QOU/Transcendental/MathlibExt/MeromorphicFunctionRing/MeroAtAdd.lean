/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroAtOfAnalytic

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `add`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `add`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

namespace MeroAt

theorem add {f g : E → ℂ} {p : E} (hf : MeroAt f p) (hg : MeroAt g p) : MeroAt (f + g) p := by
  obtain ⟨a, h, ha, hh, h1⟩ := hf; obtain ⟨b, k, hb, hk, h2⟩ := hg
  refine ⟨_, _, (ha.mul hk.1).add (hb.mul hh.1), hh.mul hk, ?_⟩
  filter_upwards [h1, h2] with x p q r
  have p := p (left_ne_zero_of_mul r); have q := q (right_ne_zero_of_mul r)
  simp only [Pi.add_apply, Pi.mul_apply]; rw [← p, ← q]; ring

end MeroAt

end MeroRing
