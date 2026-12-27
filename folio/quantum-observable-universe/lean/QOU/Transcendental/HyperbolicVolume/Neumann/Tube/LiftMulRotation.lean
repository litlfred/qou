import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.RotationEntries

/-!
# A lift of a turned frame

Archimedean step: T3 IsLift.mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem SameFrame.mul_right {g g' : SL2C} (h : SameFrame g g') (k : SL2C) : SameFrame (g * k) (g' * k) :=
  h.imp (fun h => by rw [h]) fun h => by rw [h, neg_mul]

/-- **A lift of a turned frame.** -/
theorem IsLift.mul_rotation {s β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h : IsLift s p β) {v : (Fin 3 → ℝ) → Circle}
    (hv : ContDiffAt ℝ 2 (fun q => (v q : ℂ)) p) : IsLift (fun q => s q * rotation (v q)) p fun q => β q * rotation (v q) := by
  refine ⟨fun i j => ?_, h.same.mono fun q hq => hq.mul_right _⟩
  have hs : ContDiffAt ℝ 2 (fun q => star (v q : ℂ)) p := Complex.conjCLE.contDiff.contDiffAt.comp p hv
  have h1 : ∀ i, ContDiffAt ℝ 2 (fun q => β q i 0 * (v q : ℂ)) p := fun i => (h.contDiffAt i 0).mul hv
  have h2 : ∀ i, ContDiffAt ℝ 2 (fun q => β q i 1 * star (v q : ℂ)) p := fun i => (h.contDiffAt i 1).mul hs
  obtain rfl | rfl : j = 0 ∨ j = 1 := by fin_cases j <;> simp
  · refine (h1 i).congr_of_eventuallyEq (Eventually.of_forall fun q => ?_)
    obtain ⟨a, b, c, d⟩ := rotation_entries (v q)
    simp only [mul_entry, a, c, mul_zero, add_zero]
  · refine (h2 i).congr_of_eventuallyEq (Eventually.of_forall fun q => ?_)
    obtain ⟨a, b, c, d⟩ := rotation_entries (v q)
    simp only [mul_entry, b, d, mul_zero, zero_add]

end QOU.HyperbolicVolume.Neumann
