import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually

/-!
# The 2-form near a curve is a function of the point

Archimedean step: T3 exists_turnForm
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem exists_half (w : ℂ) : ∃ u : Circle, (u : ℂ) ^ 2 * ‖w‖ = w := by
  refine ⟨Circle.exp (Complex.arg w / 2), ?_⟩
  rw [Circle.coe_exp, ← Complex.exp_nat_mul, mul_comm]
  refine Eq.trans ?_ (Complex.norm_mul_exp_arg_mul_I w)
  congr 2; push_cast; ring

/-- **The 2-form near a curve.** The section `t` is the smooth frame `b`, turned by half the angle around the first axis; `τ` is smooth. -/
theorem exists_turnForm {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (hodd : ∀ t, ψ (-t) = -ψ t) {k : SL2C} (hk : IsUnitary k) {O : Set (Fin 3 → ℝ)}
    (hO : IsOpen O) {b τ t : (Fin 3 → ℝ) → SL2C} (hb : ∀ i j, ContDiffOn ℝ 2 (fun q => b q i j) O)
    (hτ : ∀ i j, ContDiffOn ℝ 2 (fun q => τ q i j) O) (hu : ∀ y ∈ O, IsUnitary ((τ y)⁻¹ * b y))
    (ht : ∀ y ∈ O, axisSq y ≠ 0 → ∃ u : Circle, (u : ℂ) ^ 2 * ‖axisCoord y‖ = axisCoord y ∧ SameFrame (t y) (b y * rotation u)) :
    ∃ V : (Fin 3 → ℝ) → Fin 3 → ℂ,
      (∀ y ∈ O, axisSq y ≠ 0 → ∀ s, (∀ᶠ q in 𝓝 y, SameFrame (s q) (τ q)) → ∀ β σ, IsLift t y β → IsLift s y σ →
        ∀ᶠ q in 𝓝 y, V q = poleField ψ k β σ q) ∧
      (∀ y ∈ O, axisSq y ≠ 0 → ∃ β, IsLift t y β) ∧
      (∀ y ∈ O, axisSq y ≠ 0 → ∀ u : Circle, (u : ℂ) ^ 2 * ‖axisCoord y‖ = axisCoord y →
        V y = turnField ψ k b (fun q => (τ q)⁻¹ * b q) (angleForm y) u y) ∧
      ∀ y ∈ O, axisSq y ≠ 0 → ∃ ε : (Fin 3 → ℝ) → Circle, HasHalfAngle ε y (angleForm y) ∧ div V y = 2 * density τ y -
        2 * density (fun q => b q * rotation (ε q)) y + 2 * ((1 - radialFactor ψ (quat (k * ((τ y)⁻¹ * b y) * rotation (ε y)) 0) : ℝ) : ℂ) *
          density (fun q => (τ q)⁻¹ * b q * rotation (ε q)) y := by
  have hb' : ∀ y ∈ O, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y := fun y hy i j => (hb i j).contDiffAt (hO.mem_nhds hy)
  have hτ' : ∀ y ∈ O, ∀ i j, ContDiffAt ℝ 2 (fun q => τ q i j) y := fun y hy i j => (hτ i j).contDiffAt (hO.mem_nhds hy)
  have hax : IsOpen {y : Fin 3 → ℝ | axisSq y ≠ 0} := isOpen_ne_fun continuous_axisSq continuous_const
  have h1 : ∀ y : Fin 3 → ℝ, axisSq y ≠ 0 → ∃ ε : (Fin 3 → ℝ) → Circle, ∀ᶠ q in 𝓝 y, ContDiffAt ℝ 2 (fun y => (ε y : ℂ)) q ∧
      (ε q : ℂ) ^ 2 * ‖axisCoord q‖ = axisCoord q ∧ HasHalfAngle ε q (angleForm q) := fun y hy => by
    obtain ⟨u, hu⟩ := exists_half (axisCoord y)
    obtain ⟨ε, -, h⟩ := exists_halfAngle hy hu
    exact ⟨ε, h.mono fun q hq => ⟨hq.1, hq.2.1, hq.1.differentiableAt (by norm_num), hq.2.2⟩⟩
  choose! E hE using h1
  have hlift : ∀ y ∈ O, axisSq y ≠ 0 → ∀ z, (∀ᶠ q in 𝓝 y, ContDiffAt ℝ 2 (fun y => (E z y : ℂ)) q ∧
      (E z q : ℂ) ^ 2 * ‖axisCoord q‖ = axisCoord q ∧ HasHalfAngle (E z) q (angleForm q)) → IsLift t y fun q => b q * rotation (E z q) := fun y hy h z hz => by
    refine ⟨fun i j => ?_, ?_⟩
    · have hc := hz.self_of_nhds.1
      have h2 : j = 0 ∨ j = 1 := by fin_cases j <;> simp
      rcases h2 with rfl | rfl
      · exact ((hb' y hy i 0).mul hc).congr_of_eventuallyEq (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).1)
      · exact ((hb' y hy i 1).mul (Complex.conjCLE.contDiff.contDiffAt.comp y hc)).congr_of_eventuallyEq
          (Eventually.of_forall fun q => (mul_rotation_entry _ _ i).2)
    · filter_upwards [hz, (hO.inter hax).mem_nhds ⟨hy, h⟩] with q hq hq'
      obtain ⟨u, e1, e2⟩ := ht q hq'.1 hq'.2
      exact e2.trans (sameFrame_mul_rotation _ (axisCoord_ne hq'.2) e1 hq.2.1)
  have lτ : ∀ y ∈ O, IsLift τ y τ := fun y hy => ⟨hτ' y hy, Eventually.of_forall fun _ => Or.inl rfl⟩
  let V : (Fin 3 → ℝ) → Fin 3 → ℂ := fun y => poleField ψ k (fun q => b q * rotation (E y q)) τ y
  have hV : ∀ y ∈ O, axisSq y ≠ 0 → ∀ s, (∀ᶠ q in 𝓝 y, SameFrame (s q) (τ q)) → ∀ β σ, IsLift t y β → IsLift s y σ →
      V y = poleField ψ k β σ y := fun y hy h s hs β σ hβ hσ =>
    poleField_of_lift hodd k hβ (hlift y hy h y (hE y h)) hσ ⟨hτ' y hy, hs⟩
  have hVe : ∀ y ∈ O, axisSq y ≠ 0 → ∀ s, (∀ᶠ q in 𝓝 y, SameFrame (s q) (τ q)) → ∀ β σ, IsLift t y β → IsLift s y σ →
      ∀ᶠ q in 𝓝 y, V q = poleField ψ k β σ q := fun y hy h s hs β σ hβ hσ => by
    filter_upwards [(hO.inter hax).mem_nhds ⟨hy, h⟩, hs.eventually_nhds, hβ.eventually, hσ.eventually] with q h1 h2 h3 h4 using hV q h1.1 h1.2 s h2 β σ h3 h4
  refine ⟨V, hVe, fun y hy h => ⟨_, hlift y hy h y (hE y h)⟩, fun y hy h u hu' => ?_, fun y hy h => ⟨E y, (hE y h).self_of_nhds.2.2, ?_⟩⟩
  · have e1 := (hE y h).self_of_nhds
    refine (poleField_mul_rotation (hb' y hy) (hτ' y hy) e1.2.2).trans ?_
    rcases eq_or_neg_of_sq (axisCoord_ne h) hu' e1.2.1 with e | e
    · rw [e]
    · exact (turnField_neg hodd k b _ _ e y).symm
  · have e1 := hlift y hy h y (hE y h)
    have e2 : ∀ q, (τ q)⁻¹ * (b q * rotation (E y q)) = (τ q)⁻¹ * b q * rotation (E y q) := fun q => (mul_assoc _ _ _).symm
    have e3 := div_poleField hψ hk e1 (lτ y hy) (by
      filter_upwards [hO.mem_nhds hy] with q hq
      rw [e2]; exact (hu q hq).mul (isUnitary_rotation _))
    have e4 : div V y = div (poleField ψ k (fun q => b q * rotation (E y q)) τ) y := Finset.sum_congr rfl fun i _ => by
      rw [Filter.EventuallyEq.fderiv_eq (f₁ := fun q => V q i) (f := fun q => poleField ψ k (fun q => b q * rotation (E y q)) τ q i)
        ((hVe y hy h τ (Eventually.of_forall fun _ => Or.inl rfl) _ _ e1 (lτ y hy)).mono fun q hq => congrFun hq i)]
    rw [e4, e3, e2 y, ← mul_assoc k]
    simp only [e2]

end QOU.HyperbolicVolume.Neumann
