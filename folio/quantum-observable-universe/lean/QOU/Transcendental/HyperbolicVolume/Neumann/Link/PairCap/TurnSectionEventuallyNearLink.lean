import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap.TurnSectionDiffSmul

/-!
# `TurnSection.eventually_near_link`

Near a point of a curve of `S` the difference is not close to `±k⁻¹`.

Archimedean step: T1 TurnSection.eventually_near_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}
variable (S S' : TurnSection Γ)
variable {S S'}

/-- Near a point of a curve of `S` the difference is not close to `±k⁻¹`. -/
theorem TurnSection.eventually_near_link [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hd : Disjoint S.link S'.link) (k : SL2C) {t : ℝ} {G : Fin S.r → ℝ → SL2C} (hG : ∀ j, S.IsPath S' j (G j))
    (ht : ∀ j x, ‖(k * G j x) 0 0‖ < t) {p : Fin 3 → ℝ} (hp : p ∈ S.link) :
    ∀ᶠ q in 𝓝 p, q ∉ S.link → |quat (k * ((S'.s q)⁻¹ * S.s q)) 0| < t := by
  obtain ⟨j, x, γ, hγ, rfl⟩ := (S.mem_link p).1 hp
  let c := S.E j x • origin
  have hc : c ∈ upperHalfSpace := TurnSection.point_mem _
  have hpU : γ • c ∈ upperHalfSpace := (mobiusSMul_mem_iff γ _).2 hc
  have h1 := S.eventually_quat_lt S' hd k j x (t := t) (by
    have h2 := ht j x
    rcases ((hG j).same x).mul_left k with e | e
    · rwa [e] at h2
    · rwa [e, show (-(k * ((S'.s (S.E j x • origin))⁻¹ * S.E j x))) 0 0 = -((k * ((S'.s (S.E j x • origin))⁻¹ * S.E j x)) 0 0) by simp,
        norm_neg] at h2)
  let γ' : Γ := (⟨γ, hγ⟩ : Γ)⁻¹
  have h2 : Tendsto (fun q => γ' • q) (𝓝 (γ • c)) (𝓝 c) := by
    have h3 := (contDiffAt_smul γ' hpU).continuousAt.tendsto
    have h4 : γ' • (γ • c) = c := inv_smul_smul γ c
    rwa [h4] at h3
  have hpL' : γ • c ∉ S'.link := fun h => Set.disjoint_left.1 hd hp h
  filter_upwards [h2.eventually h1, (S'.isOpen_compl_link h).mem_nhds ⟨hpU, hpL'⟩] with q h3 h4 h5
  have h6 := h3 fun h => h5 ((S.smul_mem_link γ' q).1 h)
  rwa [abs_quat_eq ((TurnSection.diff_smul (S := S) (S' := S') γ' h4.1 h5 h4.2).mul_left k)] at h6

end QOU.HyperbolicVolume.Neumann
