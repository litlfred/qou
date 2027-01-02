import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.VolCoordPt
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SignedIntegral

/-!
# The integral over a straight simplex in the hyperbolic volume

Archimedean step: T3 vol_integral_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint QOU.HyperbolicVolume MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume QOU.FluidDynamics

/-- **An integral against the hyperbolic volume in real coordinates**, and the vectors of the hyperboloid model. With them the integral of the
pulled back density over a straight simplex is minus the signed integral over hyperbolic space. -/
theorem vol_integral_straightPt : (∀ y : H3, hermVec (coordPt y) = liftH y) ∧
    (∀ F : (Fin 3 → ℝ) → ℂ, (Integrable (fun y => F (coordPt y) * (coordPt y 2 : ℂ) ^ 3) H3.vol ↔ IntegrableOn F upperHalfSpace) ∧
      ∫ y, F (coordPt y) * (coordPt y 2 : ℂ) ^ 3 ∂H3.vol = ∫ p in upperHalfSpace, F p) ∧
    ∀ {u : (Fin 3 → ℝ) → SL2C} {v : Fin 4 → Fin 3 → ℝ} {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} {κ : (Fin 3 → ℝ) → ℂ},
      (∀ q ∈ corner ℝ 3 \ {0}, 0 < rad v q) → IsSheet u U β → (∀ q ∈ corner ℝ 3 \ {0}, straightPt v q ∈ U) →
      (∀ q ∈ corner ℝ 3 \ {0}, κ (straightPt v q) = density β (straightPt v q)) →
      ∫ q in corner ℝ 3, density (fun q => β (straightPt v q)) q =
        -∫ y, (deg Hyperbolic.volForm (hermVec ∘ v) (liftH y) : ℂ) * (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol := by
  have h1 : ∀ y : H3, hermVec (coordPt y) = liftH y := fun y => by
    refine Prod.ext ?_ rfl
    show y.z.re ^ 2 + y.z.im ^ 2 + y.t ^ 2 = ‖y.z‖ ^ 2 + y.t ^ 2
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; ring
  have hUm : MeasurableSet upperHalfSpace := (isOpen_lt continuous_const (continuous_apply 2)).measurableSet
  obtain ⟨hemb, hmap⟩ := map_coordPt_vol
  have hd : Measurable hypDensity := by unfold hypDensity; fun_prop
  have hfin : ∀ᵐ p ∂volume.restrict upperHalfSpace, hypDensity p < ⊤ := Filter.Eventually.of_forall fun p => ENNReal.ofReal_lt_top
  have hm : hypVolume.restrict upperHalfSpace = (volume.restrict upperHalfSpace).withDensity hypDensity := by rw [hypVolume, restrict_withDensity hUm]
  have hc : ∀ (F : (Fin 3 → ℝ) → ℂ), ∀ p ∈ upperHalfSpace, (hypDensity p).toReal • (F p * (p 2 : ℂ) ^ 3) = F p := fun F p hp => by
    have h0 : 0 < p 2 := hp
    have h2 : ((p 2 : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 h0.ne'
    rw [hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    push_cast
    rw [mul_comm, mul_assoc, mul_one_div_cancel (pow_ne_zero 3 h2), mul_one]
  have h2 : ∀ F : (Fin 3 → ℝ) → ℂ, (Integrable (fun y => F (coordPt y) * (coordPt y 2 : ℂ) ^ 3) H3.vol ↔ IntegrableOn F upperHalfSpace) ∧
      ∫ y, F (coordPt y) * (coordPt y 2 : ℂ) ^ 3 ∂H3.vol = ∫ p in upperHalfSpace, F p := fun F => by
    have e1 := hemb.integrable_map_iff (μ := H3.vol) (g := fun p : Fin 3 → ℝ => F p * (p 2 : ℂ) ^ 3)
    have e2 := hemb.integral_map (μ := H3.vol) (fun p : Fin 3 → ℝ => F p * (p 2 : ℂ) ^ 3)
    rw [hmap, hm] at e1 e2
    rw [integrable_withDensity_iff_integrable_smul' hd hfin] at e1
    rw [integral_withDensity_eq_integral_toReal_smul hd hfin, setIntegral_congr_fun hUm (hc F)] at e2
    exact ⟨e1.symm.trans (integrableOn_congr_fun (hc F) hUm), e2.symm⟩
  refine ⟨h1, h2, fun {u v β U κ} hr h hU hκ => ?_⟩
  rw [integral_straightPt hr h hU hκ, ← (h2 fun p => (deg Hyperbolic.volForm (hermVec ∘ v) (hermVec p) : ℂ) * κ p).2]
  simp only [h1, mul_assoc]

end QOU.HyperbolicVolume.Neumann
