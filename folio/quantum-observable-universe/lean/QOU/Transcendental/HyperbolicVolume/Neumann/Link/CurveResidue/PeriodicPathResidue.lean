import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CurveResidue.ContinuousPathResidue

/-!
# `periodic_pathResidue`

The residue is periodic.

Archimedean step: T1 periodic_pathResidue
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The residue is periodic. -/
theorem periodic_pathResidue {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) {E G : ℝ → SL2C} (hE : ∀ i j, ContDiff ℝ 2 fun x => E x i j)
    (hG : ∀ i j, ContDiff ℝ 2 fun x => G x i j) {γ : SL2C} (h : ∀ x, SameFrame (E (x + 1)) (γ * E x)) (h' : ∀ x, SameFrame (G (x + 1)) (G x)) :
    Function.Periodic (pathResidue ψ E G) 1 := fun x => by
  have hs : ∀ {F : ℝ → SL2C}, pathDeriv (fun x => F (x + 1)) x = pathDeriv F (x + 1) := fun {F} => by
    funext i j; exact deriv_comp_add_const (fun x => F x i j) 1 x
  have h1 : pathResidue ψ E G (x + 1) = pathResidue ψ (fun x => E (x + 1)) (fun x => G (x + 1)) x := by simp only [pathResidue, hs]
  have ha : Continuous fun x : ℝ => x + 1 := continuous_id.add continuous_const
  have hγ : ∀ i j, Continuous fun x => (γ * E x) i j := fun i j => by
    simp only [mul_entry]
    exact (continuous_const.mul (hE 0 j).continuous).add (continuous_const.mul (hE 1 j).continuous)
  rw [h1, pathResidue_congr hodd (fun i j => ((hE i j).continuous.comp ha).continuousAt) (fun i j => (hγ i j).continuousAt)
    (Eventually.of_forall h) (fun i j => ((hG i j).continuous.comp ha).continuousAt) (fun i j => (hG i j).continuous.continuousAt)
      (Eventually.of_forall h')]
  simp only [pathResidue, formH_mul_left γ hE]

end QOU.HyperbolicVolume.Neumann
