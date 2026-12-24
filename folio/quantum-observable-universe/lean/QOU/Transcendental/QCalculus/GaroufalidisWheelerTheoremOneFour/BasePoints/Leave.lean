/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BasePoints.LinFormNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `leave`

Base points on which the state integral and the residue series agree.

Archimedean step: T3 `leave`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- moving a little in a suitable direction one leaves the hyperplanes -/
theorem leave {p : StateParam ι} (hp : p ∈ UpperPart ι) (hne : Nonempty ι) {v : LineParam ι} (hv : ∀ k : PlaneIdx ι, planeMap k p = planeConst k → linForm (planeForm k) v ≠ 0) :
    ∀ᶠ t : ℂ in 𝓝[≠] 0, ((p.1 + t • v, p.2) : StateParam ι) ∉ planeUnion planeMap planeConst := by
  have h0 : ContinuousAt (fun t : ℂ => ((p.1 + t • v, p.2) : StateParam ι)) 0 := by fun_prop
  have h1 := h0.tendsto
  simp only [zero_smul, add_zero] at h1
  filter_upwards [(h1.eventually (arr.loc p hp)).filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with t ht ht0
  rintro ⟨k, hk⟩
  have h2 := ht k hk
  rw [planeMap_eq_iff] at hk
  simp only [map_add, map_smul, smul_eq_mul] at hk
  rw [(planeMap_eq_iff k p).1 h2, add_eq_left] at hk
  exact mul_ne_zero ht0 (hv k h2) hk

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
