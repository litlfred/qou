import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmulDet
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.WedgeField.DiagFormSmul

/-!
# The 2-form of two frames

Archimedean step: T3 exists_wedgeField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **The 2-form `h' ∧ h` of two invariant frames** on an invariant open set. -/
theorem exists_wedgeField {O : Set (Fin 3 → ℝ)} (hO : IsOpen O) (hOu : O ⊆ upperHalfSpace) (hΓ : ∀ γ : Γ, ∀ p ∈ O, γ • p ∈ O)
    {u u' : (Fin 3 → ℝ) → SL2C} (hu : ∀ p ∈ O, ∃ β, IsLift u p β) (hu' : ∀ p ∈ O, ∃ β, IsLift u' p β)
    (he : ∀ γ : Γ, ∀ p ∈ O, SameFrame (u (γ • p)) (γ * u p)) (he' : ∀ γ : Γ, ∀ p ∈ O, SameFrame (u' (γ • p)) (γ * u' p)) :
    ∃ W : (Fin 3 → ℝ) → Fin 3 → ℂ,
      (∀ p ∈ O, ∀ β β', IsLift u p β → IsLift u' p β' → ∀ᶠ q in 𝓝 p, W q = wedge (diagForm β' q) (diagForm β q)) ∧
      (∀ p ∈ O, ∀ i, ContDiffAt ℝ 1 (fun q => W q i) p) ∧
      ∀ γ : Γ, ∀ p ∈ O, ∀ i, ((γ • p) 2 : ℂ) ^ 3 * W (γ • p) i = (p 2 : ℂ) ^ 3 * ∑ j, (fderiv ℝ (fun q => γ • q) p (Pi.single j 1) i : ℂ) * W p j := by
  have hf : ∀ {u β β' : (Fin 3 → ℝ) → SL2C} {q}, IsLift u q β → IsLift u q β' → diagForm β q = diagForm β' q := fun h h' =>
    funext fun k => diagAt_congr (h'.eq_or_neg h) _
  have hex : ∀ q : Fin 3 → ℝ, ∃ y : Fin 3 → ℂ, ∀ β β', IsLift u q β → IsLift u' q β' → y = wedge (diagForm β' q) (diagForm β q) := fun q => by
    by_cases h : (∃ β, IsLift u q β) ∧ ∃ β, IsLift u' q β
    · obtain ⟨⟨β, h1⟩, β', h2⟩ := h
      exact ⟨_, fun γ γ' h3 h4 => by rw [hf h3 h1, hf h4 h2]⟩
    · exact ⟨0, fun β β' h1 h2 => (h ⟨⟨β, h1⟩, β', h2⟩).elim⟩
  choose W hW using hex
  have h1 : ∀ p ∈ O, ∀ β β', IsLift u p β → IsLift u' p β' → ∀ᶠ q in 𝓝 p, W q = wedge (diagForm β' q) (diagForm β q) := fun p _ β β' h h' => by
    filter_upwards [h.eventually, h'.eventually] with q h1 h2 using hW q β β' h1 h2
  refine ⟨W, h1, fun p hp i => ?_, fun γ p hp i => ?_⟩
  · obtain ⟨β, h⟩ := hu p hp
    obtain ⟨β', h'⟩ := hu' p hp
    have a := fun k => h.contDiffAt_logDeriv k 0
    have b := fun k => h'.contDiffAt_logDeriv k 0
    have h2 : ContDiffAt ℝ 1 (fun q => wedge (diagForm β' q) (diagForm β q) i) p := by
      fin_cases i
      exacts [((b 1).mul (a 2)).sub ((b 2).mul (a 1)), ((b 2).mul (a 0)).sub ((b 0).mul (a 2)), ((b 0).mul (a 1)).sub ((b 1).mul (a 0))]
    exact h2.congr_of_eventuallyEq ((h1 p hp β β' h h').mono fun q hq => congrFun hq i)
  · obtain ⟨β, h⟩ := hu p hp
    obtain ⟨β', h'⟩ := hu' p hp
    obtain ⟨β₂, h₂⟩ := hu _ (hΓ γ p hp)
    obtain ⟨β₂', h₂'⟩ := hu' _ (hΓ γ p hp)
    obtain ⟨-, hd, -⟩ := jacobian_smul (γ : SL2C) (hOu hp)
    have hd' : ((γ • p) 2 : ℂ) ^ 3 = (p 2 : ℂ) ^ 3 * ((fderiv ℝ (fun q : Fin 3 → ℝ => (γ : SL2C) • q) p).det : ℂ) := by
      have h3 : ((γ • p) 2) ^ 3 = (fderiv ℝ (fun q : Fin 3 → ℝ => (γ : SL2C) • q) p).det * p 2 ^ 3 := hd.symm
      rw [← Complex.ofReal_pow, h3]; push_cast; ring
    rw [hd', mul_assoc, hW _ β₂ β₂' h₂ h₂', hW _ β β' h h']
    exact congrArg ((p 2 : ℂ) ^ 3 * ·) (wedge_map _
      (diagForm_smul (hOu hp) h' h₂' ((hO.eventually_mem hp).mono fun q hq => he' γ q hq))
      (diagForm_smul (hOu hp) h h₂ ((hO.eventually_mem hp).mono fun q hq => he γ q hq)) i)

end QOU.HyperbolicVolume.Neumann
