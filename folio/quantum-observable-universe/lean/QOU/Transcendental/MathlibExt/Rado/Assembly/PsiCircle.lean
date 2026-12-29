/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.EqCisOfArg

/-!
# From a cell structure to a triangulation: `ψ_circle`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `ψ_circle`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem ψ_circle {m : ℕ} (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ = 1) {i : Fin m} {s : ℝ} (h0 : 0 ≤ s)
    (h1 : s ≤ 1) (harg : (Complex.arg z : Real.Angle) = ((((i : ℕ) + s) * Fan.α m : ℝ) :
      Real.Angle)) (o : Option (Fin m)) :
    Fan.ψ m z o = (1 - s) * vertexVec (some i) o +
      s * vertexVec (some (Fan.succ (by omega) i)) o := by
  cases o with
  | none => simp [Fan.ψ_none, hz, vertexVec_apply]
  | some v =>
    rw [Fan.ψ_some hm h0 h1 harg, hz, one_mul, vertexVec_apply, vertexVec_apply]
    simp only [Option.some.injEq]
    split_ifs <;> ring

end CellStructure

end MathlibExt.Rado
