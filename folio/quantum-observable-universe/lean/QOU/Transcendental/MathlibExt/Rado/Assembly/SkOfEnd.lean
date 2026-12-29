/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.SkOneEnd
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne

/-!
# From a cell structure to a triangulation: `sk_of_end`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `sk_of_end`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- At an end the weights are those of a single vertex. -/
theorem sk_of_end (σ : C.S) {t : ℝ} (ht : t = 0 ∨ t = 1) (x : X) :
    C.sk σ t x = if x = C.π σ t then 1 else 0 := by
  rcases ht with rfl | rfl
  · by_cases h : x = C.π σ 0
    · subst h; simp [sk, C.π_zero_ne_one σ]
    · by_cases h' : x = C.π σ 1 <;> simp [sk, h, h']
  · by_cases h : x = C.π σ 1
    · subst h; simp [sk, (C.π_zero_ne_one σ).symm]
    · by_cases h' : x = C.π σ 0 <;> simp [sk, h, h']

end CellStructure

end MathlibExt.Rado
