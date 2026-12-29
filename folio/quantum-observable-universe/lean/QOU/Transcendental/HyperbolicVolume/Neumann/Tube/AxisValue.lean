import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol

/-!
# The diagonal form of a frame along the first axis

Archimedean step: T1 diagForm_axis
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The diagonal form along the axis** is the form `h` of the path of frames. -/
theorem diagForm_axis {τ : (Fin 3 → ℝ) → SL2C} {E : ℝ → SL2C} {x : ℝ} (hτ : ∀ i j, ContDiffAt ℝ 2 (fun q => τ q i j) ![x, 0, 0])
    (hE : ∀ i j, ContinuousAt (fun x => E x i j) x) (h : ∀ᶠ z in 𝓝 x, SameFrame (E z) (τ ![z, 0, 0])) :
    diagForm τ ![x, 0, 0] 0 = formH (E x) (pathDeriv E x) := by
  have hj : HasDerivAt (fun z : ℝ => (![z, 0, 0] : Fin 3 → ℝ)) (Pi.single 0 1) x := by
    refine hasDerivAt_pi.2 fun i => ?_
    fin_cases i
    · simpa using hasDerivAt_id' x
    · simpa using hasDerivAt_const x (0 : ℝ)
    · simpa using hasDerivAt_const x (0 : ℝ)
  have hd : ∀ i j, HasDerivAt (fun z => τ ![z, 0, 0] i j) (partialDeriv τ ![x, 0, 0] 0 i j) x := fun i j =>
    HasFDerivAt.comp_hasDerivAt (l := fun q => τ q i j) (f := fun z : ℝ => (![z, 0, 0] : Fin 3 → ℝ)) x
      ((hτ i j).differentiableAt (by norm_num)).hasFDerivAt hj
  show formH _ _ = _
  rcases eventually_eq_or_neg hE (fun i j => (hd i j).continuousAt) h with e | e
  · have e1 : ∀ i j, pathDeriv E x i j = partialDeriv τ ![x, 0, 0] 0 i j := fun i j =>
      ((hd i j).congr_of_eventuallyEq (e.mono fun z hz => by simp only [hz])).deriv
    simp only [formH, e.self_of_nhds, e1]
  · have e1 : ∀ i j, pathDeriv E x i j = -partialDeriv τ ![x, 0, 0] 0 i j := fun i j =>
      ((hd i j).neg.congr_of_eventuallyEq (e.mono fun z hz => by simp only [hz]; rfl)).deriv
    have e2 : ∀ i j, E x i j = -(τ ![x, 0, 0] i j) := fun i j => by rw [e.self_of_nhds]; rfl
    simp only [formH, e1, e2, neg_mul_neg]

end QOU.HyperbolicVolume.Neumann
