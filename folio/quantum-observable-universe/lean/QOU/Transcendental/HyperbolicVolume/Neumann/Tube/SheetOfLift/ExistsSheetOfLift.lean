import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift

/-!
# A smooth choice of the sign on an open set from local lifts: `exists_sheet_of_lift`

Archimedean step: T1 exists_sheet_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **Local lifts give sheets.** -/
theorem exists_sheet_of_lift {u : (Fin 3 → ℝ) → SL2C} {W : Set (Fin 3 → ℝ)} (hW : IsOpen W) (h : ∀ p ∈ W, ∃ β, IsLift u p β) :
    ∀ p ∈ W, ∃ U β, p ∈ U ∧ U ⊆ W ∧ IsSheet u U β := fun p hp => by
  obtain ⟨β, hβ⟩ := h p hp
  have h1 : ∀ᶠ q in 𝓝 p, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) q) ∧ SameFrame (u q) (β q) ∧ q ∈ W :=
    (eventually_all.2 fun i => eventually_all.2 fun j => (hβ.contDiffAt i j).eventually (by simp)).and (hβ.same.and (hW.eventually_mem hp))
  obtain ⟨U, hU, hUo, hpU⟩ := eventually_nhds_iff.1 h1
  exact ⟨U, β, hpU, fun q hq => (hU q hq).2.2, hUo, fun i j q hq => ((hU q hq).1 i j).contDiffWithinAt, fun q hq => (hU q hq).2.1⟩

end QOU.HyperbolicVolume.Neumann
