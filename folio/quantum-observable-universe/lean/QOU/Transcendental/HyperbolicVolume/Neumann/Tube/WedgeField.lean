import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmulDet
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul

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

/-- The connection form does not depend on a constant left factor. -/
theorem diagAt_mul_left {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (g : SL2C) {B : E → SL2C} {r : E}
    (hB : ∀ i j, DifferentiableAt ℝ (fun q => B q i j) r) (v : E) : diagAt (fun q => g * B q) r v = diagAt B r v := by
  have h : ∀ i j, fderiv ℝ (fun q => (g * B q) i j) r v = g i 0 * fderiv ℝ (fun q => B q 0 j) r v + g i 1 * fderiv ℝ (fun q => B q 1 j) r v := fun i j => by
    have e : (fun q => (g * B q) i j) = fun q => g i 0 * B q 0 j + g i 1 * B q 1 j := funext fun q => mul_entry _ _ _ _
    rw [e, fderiv_fun_add ((hB 0 j).const_mul _) ((hB 1 j).const_mul _), fderiv_const_mul (hB 0 j), fderiv_const_mul (hB 1 j)]; rfl
  have hd := sl_det g
  simp only [diagAt, formH]
  rw [h, h]
  simp only [mul_entry]
  linear_combination (B r 1 1 * fderiv ℝ (fun q => B q 0 0) r v - B r 0 1 * fderiv ℝ (fun q => B q 1 0) r v) * hd

theorem diagAt_congr {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {B B' : E → SL2C} {r : E}
    (h : (∀ᶠ q in 𝓝 r, B q = B' q) ∨ ∀ᶠ q in 𝓝 r, B q = -B' q) (v : E) : diagAt B r v = diagAt B' r v := by
  rcases h with h | h
  · have : ∀ i j, fderiv ℝ (fun q => B q i j) r = fderiv ℝ (fun q => B' q i j) r := fun i j =>
      EventuallyEq.fderiv_eq (h.mono fun q hq => by show (B q) i j = _; rw [hq])
    simp only [diagAt, this, formH, h.self_of_nhds]
  · have : ∀ i j, fderiv ℝ (fun q => B q i j) r = -fderiv ℝ (fun q => B' q i j) r := fun i j => by
      rw [← fderiv_fun_neg]
      exact EventuallyEq.fderiv_eq (h.mono fun q hq => by show (B q) i j = _; rw [hq]; rfl)
    simp only [diagAt, this, formH, h.self_of_nhds, ContinuousLinearMap.neg_apply, Matrix.SpecialLinearGroup.coe_neg, Matrix.neg_apply]
    ring

/-- The connection form of an invariant frame is invariant. -/
theorem diagForm_smul {u : (Fin 3 → ℝ) → SL2C} {γ : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) {β β' : (Fin 3 → ℝ) → SL2C}
    (h : IsLift u p β) (h' : IsLift u (γ • p) β') (hu : ∀ᶠ q in 𝓝 p, SameFrame (u (γ • q)) (γ * u q)) (j : Fin 3) :
    diagForm β p j = ∑ i, diagForm β' (γ • p) i * (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) p (Pi.single j 1) i : ℂ) := by
  have hd : ∀ {u β : (Fin 3 → ℝ) → SL2C} {p}, IsLift u p β → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun h i j =>
    (h.contDiffAt i j).differentiableAt (by norm_num)
  have h1 := diagAt_congr (IsLift.smul hp (h.mul_left γ) h' hu) (Pi.single j 1)
  rw [diagAt_mul_left γ (hd h), diagAt_comp (B := β') (φ := fun q => γ • q) (det_fderiv_smul γ hp).1 (hd h')] at h1
  have h2 : ∀ w : Fin 3 → ℝ, diagAt β' (γ • p) w = ∑ i, diagForm β' (γ • p) i * (w i : ℂ) := fun w => by
    have h3 : w = ∑ i, w i • (Pi.single i (1 : ℝ) : Fin 3 → ℝ) := by
      funext k; simp [Finset.sum_apply, Pi.single_apply]
    have h4 : ∀ i, diagForm β' (γ • p) i = diagAt β' (γ • p) (Pi.single i 1) := fun _ => rfl
    simp only [h4]
    conv_lhs => rw [h3]
    simp only [diagAt, formH, Fin.sum_univ_three, map_add, map_smul, Complex.real_smul]
    ring
  exact h1.symm.trans (h2 _)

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
    obtain ⟨-, hd, -⟩ := det_fderiv_smul (γ : SL2C) (hOu hp)
    have hd' : ((γ • p) 2 : ℂ) ^ 3 = (p 2 : ℂ) ^ 3 * ((fderiv ℝ (fun q : Fin 3 → ℝ => (γ : SL2C) • q) p).det : ℂ) := by
      have h3 : ((γ • p) 2) ^ 3 = (fderiv ℝ (fun q : Fin 3 → ℝ => (γ : SL2C) • q) p).det * p 2 ^ 3 := hd.symm
      rw [← Complex.ofReal_pow, h3]; push_cast; ring
    rw [hd', mul_assoc, hW _ β₂ β₂' h₂ h₂', hW _ β β' h h']
    exact congrArg ((p 2 : ℂ) ^ 3 * ·) (wedge_map _
      (diagForm_smul (hOu hp) h' h₂' ((hO.eventually_mem hp).mono fun q hq => he' γ q hq))
      (diagForm_smul (hOu hp) h h₂ ((hO.eventually_mem hp).mono fun q hq => he γ q hq)) i)

end QOU.HyperbolicVolume.Neumann
