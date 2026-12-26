import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Complex.Basic
import QOU.Core.SlTwoEntries

/-!
# Products and inverses of smooth maps to `SL(2, ℂ)`

Archimedean step: T1 contDiffAt_mul_entry
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter
open QOU.Core.QuaternionPoincare QOU.Core.SlTwoEntries

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {n : WithTop ℕ∞} {f g : V → SL2C} {p : V}

/-- **The product of two smooth maps is smooth.** -/
theorem contDiffAt_mul_entry (hf : ∀ i j, ContDiffAt ℝ n (fun q => f q i j) p) (hg : ∀ i j, ContDiffAt ℝ n (fun q => g q i j) p) (i j : Fin 2) :
    ContDiffAt ℝ n (fun q => (f q * g q) i j) p :=
  (((hf i 0).mul (hg 0 j)).add ((hf i 1).mul (hg 1 j))).congr_of_eventuallyEq (Eventually.of_forall fun q => mul_entry (f q) (g q) i j)

theorem contDiffAt_inv_entry (hf : ∀ i j, ContDiffAt ℝ n (fun q => f q i j) p) (i j : Fin 2) : ContDiffAt ℝ n (fun q => (f q)⁻¹ i j) p := by
  have e := fun x => inv_entries (f x)
  fin_cases i <;> fin_cases j
  · exact (hf 1 1).congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).1)
  · exact (hf 0 1).neg.congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).2.1)
  · exact (hf 1 0).neg.congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).2.2.1)
  · exact (hf 0 0).congr_of_eventuallyEq (Eventually.of_forall fun x => (e x).2.2.2)

end QOU.HyperbolicVolume.Neumann
