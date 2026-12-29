import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue.PathDerivNeg

/-!
# `torusForm_neg`

Archimedean step: T1 torusForm_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem torusForm_neg {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) (a b a' b' u : ℂ) : torusForm ψ (-a) (-b) (-a') (-b') u = torusForm ψ a b a' b' u := by
  have h : ∀ c : Fin 4 → ℝ, tail (-c) = -tail c := fun c => by funext i; fin_cases i <;> rfl
  simp only [torusForm, neg_mul, mul_neg, pairVec_neg, Complex.neg_re, hodd, h]
  simp only [tri, Pi.neg_apply]; ring

end QOU.HyperbolicVolume.Neumann
