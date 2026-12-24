/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.UpperContinuation.BasePoints

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `upperIntegral_ana`

Continuation of the state integral to all parameters, for `τ` in the upper half plane.

Archimedean step: T3 `upperIntegral_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

instance : DecidableEq (LinForm ι) := inferInstanceAs (DecidableEq (({q : ι × ι // q.1 < q.2} ⊕ Bool) ⊕ (ι × ι)))

instance : DecidableEq (PlaneIdx ι) := fun k k' =>
  decidable_of_iff (planeForm k = planeForm k' ∧ planeM k = planeM k' ∧ planeN k = planeN k') ⟨fun h => planeMap_ext h.1 h.2.1 h.2.2, fun h => by rw [h]; exact ⟨rfl, rfl, rfl⟩⟩

/-- the state integral, continued to all parameters over the upper half plane -/
noncomputable def upperIntegral (p : StateParam ι) : ℂ := limExt residueSum (planeUnion planeMap planeConst) p

theorem upperIntegral_ana [Nonempty ι] {p : StateParam ι} (hp : p ∈ UpperPart ι) (h : ∀ k, planeMap k p = planeConst k → ¬ TruePole k) : MultiAnalytic upperIntegral p :=
  (limExt_ana arr (fun _ => residueSum_ana) (fun k hk x hx _ _ => base_points k hk x hx) planeMap_ne).1 p hp h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
