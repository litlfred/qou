import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap

/-!
# The comparison form of two sections on the quotient

Archimedean step: T3 TurnSection.exists_pairField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The translate of a lift. -/
theorem TurnSection.lift_smul [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S : TurnSection Γ) (γ : Γ)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) {β : (Fin 3 → ℝ) → SL2C} (hβ : IsLift S.s p β) :
    IsLift S.s (γ • p) fun q => (γ : SL2C) * β (γ⁻¹ • q) := by
  have hpU : γ • p ∈ upperHalfSpace := (smul_mem_upperHalfSpace γ).2 hp.1
  have h0 : γ⁻¹ • (γ • p) = p := inv_smul_smul γ p
  have hc := contDiffAt_smul γ⁻¹ hpU
  have h1 : ∀ a b, ContDiffAt ℝ 2 (fun q => β (γ⁻¹ • q) a b) (γ • p) := fun a b =>
    ContDiffAt.comp (g := fun q => β q a b) (γ • p) (by rw [h0]; exact hβ.contDiffAt a b) hc
  have h2 : Tendsto (fun q => γ⁻¹ • q) (𝓝 (γ • p)) (𝓝 p) := by have := hc.continuousAt.tendsto; rwa [h0] at this
  refine ⟨fun a b => ?_, ?_⟩
  · simp only [mul_entry]
    exact (contDiffAt_const.mul (h1 0 b)).add (contDiffAt_const.mul (h1 1 b))
  · filter_upwards [h2.eventually hβ.same, h2.eventually ((S.isOpen_compl_link h).mem_nhds hp)] with q h3 h4
    have h5 := S.equivariant γ γ.2 _ h4
    rw [show (γ : SL2C) • (γ⁻¹ • q) = q from smul_inv_smul γ q] at h5
    exact h5.trans (h3.mul_left _)

/-- The density of a section is invariant. -/
theorem TurnSection.density_smul [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S : TurnSection Γ) (γ : Γ)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) {β β' : (Fin 3 → ℝ) → SL2C} (hβ : IsLift S.s p β) (hβ' : IsLift S.s (γ • p) β') :
    ((γ • p) 2 : ℂ) ^ 3 * density β' (γ • p) = (p 2 : ℂ) ^ 3 * density β p := by
  rw [← density_mul_left (γ : SL2C) hβ]
  refine density_smul_of_lift hp.1 (hβ.mul_left γ) hβ' ?_
  filter_upwards [(S.isOpen_compl_link h).mem_nhds hp] with q hq using S.equivariant γ γ.2 q hq

/-- **The comparison form.** -/
theorem TurnSection.exists_pairField [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S S' : TurnSection Γ)
    {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (hodd : ∀ t, ψ (-t) = -ψ t) (k : SL2C) : ∃ W : (Fin 3 → ℝ) → Fin 3 → ℂ,
      (∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), ∀ β σ, IsLift S.s p β → IsLift S'.s p σ → ∀ᶠ q in 𝓝 p, W q = poleField ψ k β σ q) ∧
      (∀ i, ContDiffOn ℝ 1 (fun q => W q i) (upperHalfSpace \ (S.link ∪ S'.link))) ∧
      (∀ γ : Γ, ∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), ∀ i, ((γ • p) 2 : ℂ) ^ 3 * W (γ • p) i =
        (p 2 : ℂ) ^ 3 * ∑ j, (fderiv ℝ (fun q => γ • q) p (Pi.single j 1) i : ℂ) * W p j) ∧
      ∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), ∀ e, (∀ᶠ q in 𝓝 p, SameFrame ((S'.s q)⁻¹ * S.s q) e) → W p = 0 := by
  let Ω := upperHalfSpace \ (S.link ∪ S'.link)
  have hΩ1 : ∀ p ∈ Ω, p ∈ upperHalfSpace \ S.link ∧ p ∈ upperHalfSpace \ S'.link := fun p hp =>
    ⟨⟨hp.1, fun h => hp.2 (Or.inl h)⟩, hp.1, fun h => hp.2 (Or.inr h)⟩
  have hΩ : IsOpen Ω := by
    have hΩe : Ω = (upperHalfSpace \ S.link) ∩ (upperHalfSpace \ S'.link) := by
      ext p; simp only [Ω, mem_diff, mem_union, mem_inter_iff]; tauto
    rw [hΩe]; exact (S.isOpen_compl_link h).inter (S'.isOpen_compl_link h)
  choose! b hb using fun p (hp : p ∈ Ω) => S.lift p (hΩ1 p hp).1
  choose! b' hb' using fun p (hp : p ∈ Ω) => S'.lift p (hΩ1 p hp).2
  let W : (Fin 3 → ℝ) → Fin 3 → ℂ := fun p => poleField ψ k (b p) (b' p) p
  have hW : ∀ p ∈ Ω, ∀ β σ, IsLift S.s p β → IsLift S'.s p σ → W p = poleField ψ k β σ p := fun p hp β σ hβ hσ =>
    poleField_of_lift hodd k hβ (hb p hp) hσ (hb' p hp)
  have hWe : ∀ p ∈ Ω, ∀ β σ, IsLift S.s p β → IsLift S'.s p σ → ∀ᶠ q in 𝓝 p, W q = poleField ψ k β σ q := fun p hp β σ hβ hσ => by
    filter_upwards [hΩ.mem_nhds hp, hβ.eventually, hσ.eventually] with q h1 h2 h3 using hW q h1 β σ h2 h3
  refine ⟨W, hWe, fun i p hp => ?_, fun γ p hp i => ?_, fun p hp e he => ?_⟩
  · exact ((contDiffAt_poleField hψ k (hb p hp) (hb' p hp) i).congr_of_eventuallyEq
      ((hWe p hp _ _ (hb p hp) (hb' p hp)).mono fun q hq => congrFun hq i)).contDiffWithinAt
  · have hγΩ : γ • p ∈ Ω := ⟨(smul_mem_upperHalfSpace γ).2 hp.1, fun h5 => hp.2 (h5.imp (S.smul_mem_link γ p).1 (S'.smul_mem_link γ p).1)⟩
    have l1 := S.lift_smul h γ (hΩ1 p hp).1 (hb p hp)
    have l2 := S'.lift_smul h γ (hΩ1 p hp).2 (hb' p hp)
    obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt γ p hp.1
    have hφ : HasFDerivAt (fun q => γ • q) L p := hL.congr_of_eventuallyEq (by
      filter_upwards [isOpen_upperHalfSpace.mem_nhds hp.1] with q hq using mobiusSMul_of_mem hq)
    have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((γ • p) 2 : ℂ) ^ 3 := by
      have : (γ • p) 2 = QOU.Core.QuaternionPoincare.poincareExt γ p 2 := congrFun (mobiusSMul_of_mem hp.1) 2
      rw [this]; exact_mod_cast hdet
    have key := poleField_of_comp (ψ := ψ) k γ hφ l1 l2 (hb p hp) (hb' p hp) (Eventually.of_forall fun q => by rw [inv_smul_smul])
      (Eventually.of_forall fun q => by rw [inv_smul_smul]) i
    rw [hφ.fderiv, ← hdet', hW _ hγΩ _ _ l1 l2]
    linear_combination (p 2 : ℂ) ^ 3 * key
  · have h1 : IsLift S'.s p fun q => b p q * e⁻¹ := by
      refine ⟨fun a c => ?_, ?_⟩
      · simp only [mul_entry]
        exact (((hb p hp).contDiffAt a 0).mul contDiffAt_const).add (((hb p hp).contDiffAt a 1).mul contDiffAt_const)
      · filter_upwards [he, (hb p hp).same] with q h2 h3
        have h4 : S'.s q = S.s q * ((S'.s q)⁻¹ * S.s q)⁻¹ := by group
        rw [h4]
        rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3 <;> rw [h2, h3]
        · exact Or.inl rfl
        · exact Or.inr (neg_mul _ _)
        · exact Or.inr (by rw [sl_inv_neg, mul_neg])
        · exact Or.inl (by rw [sl_inv_neg, neg_mul_neg])
    rw [hW p hp _ _ (hb p hp) h1]
    have h2 : (fun q => (b p q * e⁻¹)⁻¹ * b p q) = fun _ => e := funext fun q => by group
    funext i
    simp only [poleField, h2]
    rw [show (fun q => quat (k * ((b p q * e⁻¹)⁻¹ * b p q))) = fun _ => quat (k * e) from funext fun q => by rw [congrFun h2 q]]
    fin_cases i <;> simp [mixedField, mixed, logDeriv_const, tr, sphereField, sphereCoeff, dX, tri, tail]

end QOU.HyperbolicVolume.Neumann
