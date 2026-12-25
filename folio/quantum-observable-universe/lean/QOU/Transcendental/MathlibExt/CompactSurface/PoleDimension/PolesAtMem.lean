import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension.OrderOfIsBigO

/-!
# `ℓ(nP)` in the function field: `polesAt_mem`

One step towards `ell_eq`; see `PoleDimension.lean`.

Archimedean step: T3 polesAt_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

/-- Functions with one pole are meromorphic. -/
theorem polesAt_mem {f : X.X → ℂ} (hf : f ∈ polesAt X P n) : f ∈ merFun X.X ∧
    ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ ordAt (chartAt ℂ P) f P := by
  have h1 : ∀ x, x ≠ P → ∀ᶠ y in 𝓝 x, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f y := fun x hx => by
    filter_upwards [isOpen_ne.mem_nhds hx] with y hy using hf.2.1 y hy
  have h2 := order_of_isBigO (n := n) (g := inChart f P) (z := chartAt ℂ P P) (by
    have hPt := mem_chart_target ℂ P
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds ((chartAt ℂ P).open_target.mem_nhds hPt)] with w hw hwt
    have h3 : (chartAt ℂ P).symm w ≠ P := fun h => hw
      ((chartAt ℂ P).right_inv hwt ▸ congrArg (chartAt ℂ P) h)
    have h4 := differentiableAt_coordinate (mdifferentiable_chart P)
      ((chartAt ℂ P).map_target hwt) (hf.2.1 _ h3)
    rwa [(chartAt ℂ P).right_inv hwt] at h4) (isBigO_coordinate.1 hf.2.2)
  refine ⟨fun x => ?_, h2.2⟩
  by_cases hx : x = P
  · rw [hx]; exact h2.1
  · exact (merAt_of_holomorphic (h1 x hx)).meromorphicAt

end CompactSurface
