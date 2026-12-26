import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension.PolesAtMem

/-!
# `ℓ(nP)` in the function field: `mk_mem_poleSpace`

One step towards `ell_eq`; see `PoleDimension.lean`.

Archimedean step: T3 mk_mem_poleSpace
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

theorem mk_mem_poleSpace {f : X.X → ℂ} (hf : f ∈ polesAt X P n) :
    mk ⟨f, (polesAt_mem hf).1⟩ ∈ poleSpace P n := by
  by_cases h0 : mk (⟨f, (polesAt_mem hf).1⟩ : merFun X.X) = 0
  · rw [h0]; exact zero_mem _
  refine ⟨fun x hx => .inr ?_, .inr ?_⟩
  · have h1 := ordAt_nonneg_of_holomorphic (f := f) (x := x) (by
      filter_upwards [isOpen_ne.mem_nhds hx] with y hy using hf.2.1 y hy)
    rw [show ordAt (chartAt ℂ x) f x = _ from coe_ord h0 x] at h1
    exact_mod_cast h1
  · have h1 := (polesAt_mem hf).2
    rw [show ordAt (chartAt ℂ P) f P = _ from coe_ord h0 P] at h1
    exact_mod_cast h1

end CompactSurface
