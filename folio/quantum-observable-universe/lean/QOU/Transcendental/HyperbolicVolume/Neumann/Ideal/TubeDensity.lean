import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DensityLiftSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.DivInvariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubeForm
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityOfLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction

/-!
# The corrected density is continuous and invariant

Archimedean step: T1 TurnSection.TubeFrame.Form.exists_density
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The corrected density**: the density of the section corrected by a divergence near the singular curves. It is continuous and invariant. -/
theorem TurnSection.TubeFrame.Form.exists_density {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    {S : TurnSection Γ} {F : S.TubeFrame} (E : F.Form) :
    ∃ κ : (Fin 3 → ℝ) → ℂ, (∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p) ∧
      (∀ p ∈ F.T, ∀ β, IsLift F.b p β → κ p = density β p + div E.V p) ∧ ContinuousOn κ upperHalfSpace ∧
      ∀ γ : Γ, ∀ p ∈ upperHalfSpace, κ (γ • p) * ((γ • p) 2 : ℂ) ^ 3 = κ p * (p 2 : ℂ) ^ 3 := by
  have hlo := S.isOpen_compl_link h
  have hsu : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff (γ : SL2C) p).2 hp
  obtain ⟨κs, ks⟩ := exists_of_lift S.lift density density_of_lift
  obtain ⟨κb, kb⟩ := exists_of_lift F.lift density density_of_lift
  have hex : ∀ p, ∃ z : ℂ, (p ∈ F.T → z = κb p + div E.V p) ∧ (p ∉ F.T → z = κs p - div E.W p) := fun p => by
    by_cases hp : p ∈ F.T
    exacts [⟨_, fun _ => rfl, fun h => absurd hp h⟩, ⟨_, fun h => absurd h hp, fun _ => rfl⟩]
  choose κ k1 k2 using hex
  have hs : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p := fun p hp β hβ => by
    by_cases hT : p ∈ F.T
    · obtain ⟨β', hβ'⟩ := F.lift p hT
      rw [k1 p hT, kb p hT β' hβ', E.density_eq p hT hp.2 β' β hβ' hβ]
    · rw [k2 p hT, ks p hp β hβ]
  have hb : ∀ p ∈ F.T, ∀ β, IsLift F.b p β → κ p = density β p + div E.V p := fun p hp β hβ => by rw [k1 p hp, kb p hp β hβ]
  have hdiv : ∀ {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {p : Fin 3 → ℝ}, (∀ i, ContDiffAt ℝ 1 (fun q => W q i) p) → ContinuousAt (div W) p := fun {W p} hW => by
    show ContinuousAt (fun p => ∑ i, fderiv ℝ (fun q => W q i) p (Pi.single i 1)) p
    exact tendsto_finset_sum _ fun i _ => (((hW i).fderiv_right (m := 0) (by norm_num)).clm_apply contDiffAt_const).continuousAt
  have hnear : ∀ {u β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}, IsLift u p β → ∀ᶠ q in 𝓝 p, IsLift u q β := fun {u β p} hβ => hβ.eventually
  refine ⟨κ, hs, hb, fun p hp => ?_, fun γ p hp => ?_⟩
  · refine ContinuousAt.continuousWithinAt ?_
    by_cases hT : p ∈ F.T
    · obtain ⟨β, hβ⟩ := F.lift p hT
      refine ((continuousAt_density hβ.contDiffAt).add (hdiv (E.V_smooth p hT))).congr ?_
      filter_upwards [hnear hβ, F.isOpen.mem_nhds hT] with q h1 h2 using (hb q h2 β h1).symm
    · have hl : p ∈ upperHalfSpace \ S.link := ⟨hp, fun h => hT (F.link_subset h)⟩
      obtain ⟨β, hβ⟩ := S.lift p hl
      refine ((continuousAt_density hβ.contDiffAt).sub (hdiv (E.W_smooth p hl))).congr ?_
      filter_upwards [hnear hβ, hlo.mem_nhds hl] with q h1 h2 using (hs q h2 β h1).symm
  · by_cases hT : p ∈ F.T
    · have hT' := F.smul_mem γ p hT
      obtain ⟨β, hβ⟩ := F.lift p hT
      obtain ⟨β', hβ'⟩ := F.lift _ hT'
      rw [hb p hT β hβ, hb _ hT' β' hβ', add_mul, add_mul,
        ← density_smul_of_equivariant hp hβ hβ' (by filter_upwards [F.isOpen.mem_nhds hT] with q hq using F.equivariant γ q hq)]
      have := (div_of_invariant (W := E.V) (γ : SL2C) hp (fun i => E.V_smooth _ hT' i) (by
        filter_upwards [F.isOpen.mem_nhds hT] with q hq using E.V_inv γ q hq)).2
      linear_combination this
    · have hl : p ∈ upperHalfSpace \ S.link := ⟨hp, fun h => hT (F.link_subset h)⟩
      have hl' : γ • p ∈ upperHalfSpace \ S.link := ⟨hsu γ p hp, fun h => hl.2 ((S.smul_mem_link γ p).1 h)⟩
      obtain ⟨β, hβ⟩ := S.lift p hl
      obtain ⟨β', hβ'⟩ := S.lift _ hl'
      rw [hs p hl β hβ, hs _ hl' β' hβ', sub_mul, sub_mul,
        ← density_smul_of_equivariant hp hβ hβ' (by filter_upwards [hlo.mem_nhds hl] with q hq using S.equivariant γ γ.2 q hq)]
      have := (div_of_invariant (W := E.W) (γ : SL2C) hp (fun i => E.W_smooth _ hl' i) (by
        filter_upwards [hlo.mem_nhds hl] with q hq using E.W_inv γ q hq)).2
      linear_combination -this

end QOU.HyperbolicVolume.Neumann
