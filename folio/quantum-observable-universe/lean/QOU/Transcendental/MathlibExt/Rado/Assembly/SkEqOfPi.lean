/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiEqOfSk
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne

/-!
# From a cell structure to a triangulation: `sk_eq_of_π`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `sk_eq_of_π`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- **Claim C.** The same point gives equal weights. -/
theorem sk_eq_of_π {σ σ' : C.S} {t t' : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (ht' : t' ∈ Icc (0 : ℝ) 1)
    (h : C.π σ t = C.π σ' t') (x : X) : C.sk σ t x = C.sk σ' t' x := by
  rcases C.meet σ σ' t t' ht ht' h with ⟨rfl, rfl⟩ | ⟨he, he'⟩
  · rfl
  · rw [C.sk_of_end σ he, C.sk_of_end σ' he', h]

end CellStructure

end MathlibExt.Rado
