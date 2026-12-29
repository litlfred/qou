import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldLift
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldComp
import QOU.Transcendental.HyperbolicVolume.Neumann.DivergenceQuotient

/-!
# The radial 2-form of an invariant map to the rotation group

Archimedean step: T3 exists_rotationField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The radial 2-form on the quotient.** -/
theorem exists_rotationField {Γ : Subgroup SL2C} {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ upperHalfSpace, ∃ β, IsLift u p β)
    (hu : ∀ p ∈ upperHalfSpace, IsUnitary (u p)) (hinv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, SameFrame (u (γ • p)) (u p))
    {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (hodd : ∀ t, ψ (-t) = -ψ t) :
    ∃ W : (Fin 3 → ℝ) → Fin 3 → ℂ, (∀ i, ContDiffOn ℝ 1 (fun q => W q i) upperHalfSpace) ∧ IsInvariantField Γ W ∧
      (∀ p ∈ upperHalfSpace, ∀ β, IsLift u p β → div W p =
        ((-(3 * quat (β p) 0 * ψ (quat (β p) 0) - (1 - quat (β p) 0 ^ 2) * deriv ψ (quat (β p) 0)) / 2 : ℝ) : ℂ) * density β p) ∧
      ∀ p ∈ upperHalfSpace, ∀ e, (∀ᶠ q in 𝓝 p, SameFrame (u q) e) → W p = 0 := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  obtain ⟨W, hW⟩ := exists_of_lift hlift (fun β p => sphereField ψ (fun q => quat (β q)) p) (sphereField_of_lift hodd)
  have hWe : ∀ p ∈ upperHalfSpace, ∀ β, IsLift u p β → ∀ᶠ q in 𝓝 p, W q = sphereField ψ (fun q => quat (β q)) q := fun p hp β hβ => by
    filter_upwards [hopen.mem_nhds hp, hβ.eventually] with q h1 h2 using hW q h1 β h2
  refine ⟨W, fun i p hp => ?_, fun γ hγ p hp i => ?_, fun p hp β hβ => ?_, fun p hp e he => ?_⟩
  · obtain ⟨β, hβ⟩ := hlift p hp
    exact ((IsLift.contDiffAt_sphereField hψ hβ i).congr_of_eventuallyEq
      ((hWe p hp β hβ).mono fun q hq => congrFun hq i)).contDiffWithinAt
  · obtain ⟨β, hβ, β', hβ', hββ⟩ : ∃ β, IsLift u p β ∧ ∃ β', IsLift u (γ • p) β' ∧ ∀ᶠ q in 𝓝 p, β' (γ • q) = β q := by
      obtain ⟨β, hβ⟩ := hlift p hp
      obtain ⟨β', hβ'⟩ := hlift _ ((mobiusSMul_mem_iff γ p).2 hp)
      rcases hβ.smul hp hβ' (by filter_upwards [hopen.mem_nhds hp] with q hq using hinv γ hγ q hq) with h | h
      exacts [⟨β, hβ, β', hβ', h⟩, ⟨_, hβ.neg, β', hβ', h⟩]
    obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ p hp
    have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
      filter_upwards [hopen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)
    have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((γ • p) 2 : ℂ) ^ 3 := by
      have : (γ • p) 2 = QOU.Core.QuaternionPoincare.poincareExt γ p 2 := congrFun (mobiusSMul_of_mem hp) 2
      rw [this]; exact_mod_cast hdet
    have key := sphereField_of_comp (ψ := ψ) (X := fun q => quat (β q)) (X' := fun q => quat (β' q)) hφ
      (fun i => (hβ'.contDiffAt_quat i).differentiableAt (by norm_num)) (hββ.mono fun q hq => congrArg quat hq) i
    rw [hW p hp β hβ, show W (γ • p) = sphereField ψ (fun q => quat (β' q)) (γ • p) from hW _ ((mobiusSMul_mem_iff γ p).2 hp) β' hβ', hφ.fderiv, ← hdet']
    linear_combination (p 2 : ℂ) ^ 3 * key
  · have h1 : ∀ᶠ q in 𝓝 p, IsUnitary (β q) := by
      filter_upwards [hopen.mem_nhds hp, hβ.same] with q h1 h2 using (hu q h1).of_sameFrame h2.symm
    have h2 : div W p = div (sphereField ψ fun q => quat (β q)) p := Finset.sum_congr rfl fun i _ => by
      have h3 : (fun q => W q i) =ᶠ[𝓝 p] fun q => sphereField ψ (fun q => quat (β q)) q i := (hWe p hp β hβ).mono fun q hq => congrFun hq i
      rw [h3.fderiv_eq]
    rw [h2, div_sphereField (hψ.differentiable one_ne_zero _) hβ.contDiffAt_quat (h1.mono fun q hq => hq.dot_quat),
      (density_eq_sig (fun i j => (hβ.contDiffAt i j).differentiableAt (by norm_num)) h1).2]
    push_cast; ring
  · rw [hW p hp _ (IsLift.const he)]
    have h0 : ∀ k, dX (fun _ => quat e) p k = 0 := fun k => funext fun i => by simp [dX]
    have h1 : ∀ k l, sphereCoeff ψ (fun _ => quat e) k l p = 0 := fun k l => by
      simp [sphereCoeff, h0, QOU.Core.SlTwoForm.tri, tail]
    funext i
    fin_cases i <;> simp [sphereField, h1]

end QOU.HyperbolicVolume.Neumann
