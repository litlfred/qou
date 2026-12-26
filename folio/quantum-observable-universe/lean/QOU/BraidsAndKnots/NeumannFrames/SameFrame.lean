import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import QOU.Transcendental.HyperbolicVolume.Neumann.LinkComplementDense
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.NotSameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg

/-!
# Two elements that give the same frame, and the complement of the link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem SameFrame.mul_left {g g' : SL2C} (h : SameFrame g g') (k : SL2C) : SameFrame (k * g) (k * g') :=
  h.imp (fun h => by rw [h]) fun h => by rw [h, mul_neg]

theorem SameFrame.symm {g g' : SL2C} (h : SameFrame g g') : SameFrame g' g :=
  h.imp (fun h => h.symm) fun h => by rw [h, neg_neg]

theorem SameFrame.trans {g g' g'' : SL2C} (h : SameFrame g g') (h' : SameFrame g' g'') : SameFrame g g'' := by
  rcases h with rfl | rfl <;> rcases h' with rfl | rfl
  exacts [.inl rfl, .inr rfl, .inr rfl, .inl (neg_neg _)]

/-- The complement of the link is invariant. -/
theorem FrameField.smul_mem (S : FrameField Γ) {γ : SL2C} (hγ : γ ∈ Γ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) :
    γ • p ∈ upperHalfSpace \ S.link := by
  refine ⟨(mobiusSMul_mem_iff γ p).2 hp.1, fun h => hp.2 ?_⟩
  obtain ⟨j, x, δ, hδ, e⟩ := (S.mem_link _).1 h
  exact (S.mem_link _).2 ⟨j, x, γ⁻¹ * δ, Γ.mul_mem (Γ.inv_mem hγ) hδ, by rw [mul_smul, ← e, inv_smul_smul]⟩

end QOU.HyperbolicVolume.Neumann
