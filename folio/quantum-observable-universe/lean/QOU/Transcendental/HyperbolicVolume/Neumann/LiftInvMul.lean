import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv

/-!
# A lift of a quotient

Archimedean step: T3 IsLift.inv_mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm
open QOU.Core.SlTwoEntries

/-- A lift of a quotient. -/
theorem IsLift.inv_mul {s s' β β' : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h : IsLift s p β) (h' : IsLift s' p β') :
    IsLift (fun q => (s' q)⁻¹ * s q) p fun q => (β' q)⁻¹ * β q := by
  refine ⟨fun i j => ?_, ?_⟩
  · have e : ∀ i j, ContDiffAt ℝ 2 (fun q => (β' q)⁻¹ i j) p := fun i j => by
      have h1 : ∀ q, (β' q)⁻¹ 0 0 = β' q 1 1 := fun q => (inv_entries (β' q)).1
      have h2 : ∀ q, (β' q)⁻¹ 0 1 = -β' q 0 1 := fun q => (inv_entries (β' q)).2.1
      have h3 : ∀ q, (β' q)⁻¹ 1 0 = -β' q 1 0 := fun q => (inv_entries (β' q)).2.2.1
      have h4 : ∀ q, (β' q)⁻¹ 1 1 = β' q 0 0 := fun q => (inv_entries (β' q)).2.2.2
      fin_cases i <;> fin_cases j
      exacts [(h'.contDiffAt 1 1).congr_of_eventuallyEq (Eventually.of_forall h1), (h'.contDiffAt 0 1).neg.congr_of_eventuallyEq
        (Eventually.of_forall h2), (h'.contDiffAt 1 0).neg.congr_of_eventuallyEq (Eventually.of_forall h3),
        (h'.contDiffAt 0 0).congr_of_eventuallyEq (Eventually.of_forall h4)]
    exact (((e i 0).mul (h.contDiffAt 0 j)).add ((e i 1).mul (h.contDiffAt 1 j))).congr_of_eventuallyEq
      (Eventually.of_forall fun q => mul_entry _ _ i j)
  · filter_upwards [h.same, h'.same] with q h1 h2
    have hn : ∀ g : SL2C, (-g)⁻¹ = -g⁻¹ := fun g => inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])
    rcases h1 with e1 | e1 <;> rcases h2 with e2 | e2 <;> rw [e1, e2]
    · exact .inl rfl
    · exact .inr (by rw [hn, neg_mul])
    · exact .inr (by rw [mul_neg])
    · exact .inl (by rw [hn, neg_mul_neg])

end QOU.HyperbolicVolume.Neumann
