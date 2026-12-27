import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Complex.Basic
import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffEntries.ContDiffAtMulEntry

/-!
# Products and inverses of smooth maps to `SL(2, ℂ)`

Archimedean step: T1 contDiffAt_inv_entry
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter
open QOU.Core.QuaternionPoincare QOU.Core.SlTwoEntries

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {n : WithTop ℕ∞} {f g : V → SL2C} {p : V}

theorem contDiffAt_inv_entry (hf : ∀ i j, ContDiffAt ℝ n (fun q => f q i j) p) (i j : Fin 2) : ContDiffAt ℝ n (fun q => (f q)⁻¹ i j) p := by
  have e := fun x => inv_entries (f x)
  fin_cases i <;> fin_cases j
  · exact (hf 1 1).congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).1)
  · exact (hf 0 1).neg.congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).2.1)
  · exact (hf 1 0).neg.congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).2.2.1)
  · exact (hf 0 0).congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).2.2.2)

end QOU.HyperbolicVolume.Neumann
