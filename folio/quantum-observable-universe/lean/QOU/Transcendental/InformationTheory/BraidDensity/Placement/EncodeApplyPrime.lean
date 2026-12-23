import QOU.Transcendental.InformationTheory.BraidDensity.Placement.EncodeApply

/-!
# encode apply'

One step of `Placement.lean`.

Archimedean step: T3 `encode_apply'`
-/

namespace QOU.InformationTheory

open Finset

variable {ι κ β Y R : Type*} [Fintype ι] [Fintype κ] [Fintype β] [Fintype Y] [Fintype R]

theorem encode_apply' {f : κ → ι} (hf : Function.Injective f) (v : EuclideanSpace ℂ κ) {i : ι}
    (hi : ∀ u, f u ≠ i) : encode hf v i = 0 :=
  Function.extend_apply' _ _ _ fun ⟨u, hu⟩ => hi u hu

end QOU.InformationTheory
