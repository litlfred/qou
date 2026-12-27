import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin

/-!
# The translate of a closed curve

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 ClosedCurve.torsion_translate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The conjugate group `g Γ g⁻¹`. -/
def conjGroup (g : SL2C) (Γ : Subgroup SL2C) : Subgroup SL2C := Γ.map (MulAut.conj g).toMonoidHom

theorem mem_conjGroup {g : SL2C} {k : SL2C} : k ∈ conjGroup g Γ ↔ ∃ γ ∈ Γ, g * γ * g⁻¹ = k := Iff.rfl

theorem pathDeriv_mul_left (g : SL2C) {c : ℝ → SL2C} (hc : ∀ i j, ContDiff ℝ (⊤ : ℕ∞) fun x => c x i j) (x : ℝ) (i j : Fin 2) :
    pathDeriv (fun x => g * c x) x i j = g i 0 * pathDeriv c x 0 j + g i 1 * pathDeriv c x 1 j := by
  have hd : ∀ i j, HasDerivAt (fun x => c x i j) (pathDeriv c x i j) x := fun i j =>
    ((hc i j).differentiable (by simp) x).hasDerivAt
  refine HasDerivAt.deriv ((((hd 0 j).const_mul (g i 0)).add ((hd 1 j).const_mul (g i 1))).congr_of_eventuallyEq (.of_forall fun x => ?_))
  exact mul_entry _ _ _ _

theorem form_mul_left (g k : SL2C) (k' : Fin 2 → Fin 2 → ℂ) :
    formH (g * k) (fun i j => g i 0 * k' 0 j + g i 1 * k' 1 j) = formH k k' ∧
    formE (g * k) (fun i j => g i 0 * k' 0 j + g i 1 * k' 1 j) = formE k k' ∧
    formF (g * k) (fun i j => g i 0 * k' 0 j + g i 1 * k' 1 j) = formF k k' := by
  have h := sl_det g
  simp only [formH, formE, formF, mul_entry]
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (k 1 1 * k' 0 0 - k 0 1 * k' 1 0) * h
  · linear_combination (k 1 1 * k' 0 1 - k 0 1 * k' 1 1) * h
  · linear_combination (k 0 0 * k' 1 0 - k 1 0 * k' 0 0) * h

theorem ClosedCurve.form_translate (K : ClosedCurve Γ) (g : SL2C) (x : ℝ) :
    formH (g * K.frame x) (pathDeriv (fun x => g * K.frame x) x) = formH (K.frame x) (pathDeriv K.frame x) ∧
    formE (g * K.frame x) (pathDeriv (fun x => g * K.frame x) x) = formE (K.frame x) (pathDeriv K.frame x) ∧
    formF (g * K.frame x) (pathDeriv (fun x => g * K.frame x) x) = formF (K.frame x) (pathDeriv K.frame x) := by
  rw [show pathDeriv (fun x => g * K.frame x) x = fun i j => g i 0 * pathDeriv K.frame x 0 j + g i 1 * pathDeriv K.frame x 1 j from
    funext fun i => funext fun j => pathDeriv_mul_left g K.smooth x i j]
  exact form_mul_left _ _ _

/-- **The translate of a closed curve** by `g`. -/
def ClosedCurve.translate (K : ClosedCurve Γ) (g : SL2C) : ClosedCurve (conjGroup g Γ) where
  frame x := g * K.frame x
  deck := g * K.deck * g⁻¹
  deck_mem := ⟨K.deck, K.deck_mem, rfl⟩
  smooth i j := by
    simp only [mul_entry]
    exact (contDiff_const.mul (K.smooth 0 j)).add (contDiff_const.mul (K.smooth 1 j))
  closed x := by
    have h := (K.closed x).mul_left g
    rwa [show g * (K.deck * K.frame x) = g * K.deck * g⁻¹ * (g * K.frame x) by group] at h
  tangent x := by
    obtain ⟨h1, h2, h3⟩ := K.form_translate g x
    rw [h1, h2, h3]; exact K.tangent x

theorem ClosedCurve.point_translate (K : ClosedCurve Γ) (g : SL2C) (x : ℝ) : (K.translate g).point x = g • K.point x := mul_smul _ _ _

/-- **The length plus `i` times the torsion of the translate** is the same. -/
theorem ClosedCurve.torsion_translate (K : ClosedCurve Γ) (g : SL2C) : (K.translate g).torsion = K.torsion :=
  congrArg (2 * ·) (intervalIntegral.integral_congr fun x _ => (K.form_translate g x).1)

end QOU.HyperbolicVolume.Neumann
