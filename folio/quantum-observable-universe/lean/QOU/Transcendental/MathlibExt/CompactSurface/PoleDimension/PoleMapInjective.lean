import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension.MkMemPoleSpace

/-!
# `ℓ(nP)` in the function field: `poleMap_injective`

One step towards `ell_eq`; see `PoleDimension.lean`.

Archimedean step: T3 poleMap_injective
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

/-- The class of a function with one pole. -/
noncomputable def poleMap (P : X.X) (n : ℕ) : polesAt X P n →ₗ[ℂ] poleSpace P n where
  toFun f := ⟨mk ⟨f.1, (polesAt_mem f.2).1⟩, mk_mem_poleSpace f.2⟩
  map_add' f g := Subtype.ext (map_add mk (⟨f.1, (polesAt_mem f.2).1⟩ : merFun X.X)
    ⟨g.1, (polesAt_mem g.2).1⟩)
  map_smul' c f := Subtype.ext (map_smul mk c (⟨f.1, (polesAt_mem f.2).1⟩ : merFun X.X))

theorem poleMap_injective : Function.Injective (poleMap P n) := by
  refine (injective_iff_map_eq_zero _).2 fun f hf => Subtype.ext (funext fun x => ?_)
  by_cases hx : x = P
  · rw [hx]; exact f.2.1
  have h1 := mk_eq_zero.1 (congrArg Subtype.val hf) x
  haveI := neBot_punctured x
  have h2 := (f.2.2.1 x hx).continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {x}ᶜ))
  exact tendsto_nhds_unique (h2.congr' h1) tendsto_const_nhds

end CompactSurface
