import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnForm
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol

/-!
# The lifts of a section that turns around a curve

Archimedean step: T1 exists_turnLift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The lifts.** The section `t` is the smooth frame `b`, turned by half the angle around the first axis. So every lift `β` of `t` is up to its
sign `b` times a smooth rotation, and its diagonal form is that of `b` plus half the form of the angle. -/
theorem exists_turnLift {O : Set (Fin 3 → ℝ)} (hO : IsOpen O) {b t : (Fin 3 → ℝ) → SL2C} (hb : ∀ i j, ContDiffOn ℝ 2 (fun q => b q i j) O)
    (ht : ∀ y ∈ O, axisSq y ≠ 0 → ∃ u : Circle, (u : ℂ) ^ 2 * ‖axisCoord y‖ = axisCoord y ∧ SameFrame (t y) (b y * rotation u)) {y : Fin 3 → ℝ}
    (hy : y ∈ O) (h : axisSq y ≠ 0) :
    ∃ ε : (Fin 3 → ℝ) → Circle, HasHalfAngle ε y (angleForm y) ∧ IsLift t y (fun q => b q * rotation (ε q)) ∧
      ∀ β, IsLift t y β → ∀ᶠ q in 𝓝 y, diagForm β q = fun k => diagForm b q k + Complex.I / 2 * angleForm q k := by
  have hb' : ∀ y ∈ O, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y := fun y hy i j => (hb i j).contDiffAt (hO.mem_nhds hy)
  have hax : IsOpen {y : Fin 3 → ℝ | axisSq y ≠ 0} := isOpen_ne_fun continuous_axisSq continuous_const
  obtain ⟨u, hu⟩ := exists_half (axisCoord y)
  obtain ⟨ε, -, hz⟩ := exists_halfAngle h hu
  have h1 : IsLift t y fun q => b q * rotation (ε q) := by
    refine ⟨fun i j => ?_, ?_⟩
    · have hc := hz.self_of_nhds.1
      have h2 : j = 0 ∨ j = 1 := by fin_cases j <;> simp
      rcases h2 with rfl | rfl
      · exact ((hb' y hy i 0).mul hc).congr_of_eventuallyEq (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).1)
      · exact ((hb' y hy i 1).mul (Complex.conjCLE.contDiff.contDiffAt.comp y hc)).congr_of_eventuallyEq
          (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).2)
    · filter_upwards [hz, (hO.inter hax).mem_nhds ⟨hy, h⟩] with q hq hq'
      obtain ⟨u, e1, e2⟩ := ht q hq'.1 hq'.2
      exact e2.trans (sameFrame_mul_rotation _ (axisCoord_ne hq'.2) e1 hq.2.1)
  refine ⟨ε, ⟨hz.self_of_nhds.1.differentiableAt (by norm_num), hz.self_of_nhds.2.2⟩, h1, fun β hβ => ?_⟩
  filter_upwards [hz, hO.mem_nhds hy, h1.eventually, hβ.eventually] with q q1 q2 q3 q4
  have e1 := eventually_eq_or_neg (fun i j => (q4.contDiffAt i j).continuousAt) (fun i j => (q3.contDiffAt i j).continuousAt) (by
    filter_upwards [q3.same, q4.same] with r a b using b.symm.trans a)
  funext k
  rw [diagForm, logDeriv_of_lift q _ _ e1, logDeriv_mul_rotation (fun i j => (hb' q q2 i j).differentiableAt (by norm_num))
    ⟨q1.1.differentiableAt (by norm_num), q1.2.2⟩ k]
  rfl

end QOU.HyperbolicVolume.Neumann
