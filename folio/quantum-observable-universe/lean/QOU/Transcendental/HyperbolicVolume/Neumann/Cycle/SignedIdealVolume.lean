import QOU.Transcendental.HyperbolicVolume.FourVertex.VolIdealTetInfty
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileInt
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DevelopedGluing

/-!
# The signed volume of an ideal simplex of any shape

Archimedean step: T3 wint_eq_blochD
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set QOU.Core.VectorAction QOU.Core.StraightPoint MathlibExt.StraightDegree
open QOU.Archimedean.FiveTermProof QOU.Archimedean.Cl2PentagonFromBlochWigner QOU.Archimedean.HyperbolicManifoldVolume
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

/-- **The signed volume of an ideal simplex** is the Bloch–Wigner function of the cross ratio of its vertices. The cross ratio can be real, or can lie
in the lower half plane. The density `κ` is the one of the hyperbolic volume. -/
theorem wint_eq_blochD {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ y, relDensity κ y = 1) {U : Fin 4 → Fin 2 → ℂ} (h0 : ∀ a b, a ≠ b → br (U a) (U b) ≠ 0) :
    wint κ (lift ∘ fun a => .inr (idealOf (U a))) = (blochD (crossRatio U) : ℂ) := by
  have hU : ∀ a, U a ≠ 0 := fun a h1 => by
    obtain ⟨b, hb⟩ := exists_ne a
    exact h0 a b hb.symm (by rw [h1]; simp [br])
  -- the integral is the signed volume
  set b : Fin 4 → Option ℂ := fun a => idealOf (U a) with hb
  have h1 : wint κ (lift ∘ fun a => .inr (idealOf (U a))) = (iVol b : ℂ) := by
    have hdeg : ∀ y, (MathlibExt.OrderedConeCocycle.deg Hyperbolic.volForm (liftB ∘ b) (liftH y) : ℂ) * relDensity κ y =
        (((SignType.sign (det4 (liftB ∘ b)) : SignType) : ℝ) : ℂ) * (idealTet b).indicator 1 y := fun y => by
      have hc : liftH y ∈ MathlibExt.OrderedConeCocycle.cone (K := ℝ) (liftB ∘ b) ↔ y ∈ idealTet b := by
        constructor
        · rintro ⟨r, hr, c, hc, e⟩
          refine ⟨fun i => r⁻¹ * c i, fun i => mul_nonneg (inv_nonneg.2 hr.le) (hc i), ?_⟩
          rw [show liftH y = r⁻¹ • r • liftH y by rw [smul_smul, inv_mul_cancel₀ hr.ne', one_smul]]
          refine (congrArg _ e).trans ?_
          rw [Finset.smul_sum]
          exact Finset.sum_congr rfl fun i _ => smul_smul _ _ _
        · rintro ⟨c, hc, e⟩
          exact ⟨1, one_pos, c, hc, (one_smul ℝ _).trans e⟩
      by_cases hy : y ∈ idealTet b
      · rw [indicator_of_mem hy, MathlibExt.OrderedConeCocycle.deg_of_mem (hc.2 hy), hκ]
        show (((SignType.sign (det4 (liftB ∘ b)) : SignType) : ℤ) : ℂ) * 1 = _
        rcases SignType.sign (det4 (liftB ∘ b)) with _ | _ | _ <;> simp
      · rw [indicator_of_notMem hy, MathlibExt.OrderedConeCocycle.deg_of_notMem fun e => hy (hc.1 e), Int.cast_zero, zero_mul, mul_zero]
    show ∫ y, (MathlibExt.OrderedConeCocycle.deg Hyperbolic.volForm (liftB ∘ b) (liftH y) : ℂ) * relDensity κ y ∂H3.vol = _
    simp only [hdeg]
    rw [integral_const_mul, integral_indicator (TruncatedTetrahedron.measurableSet_idealTet _), iVol, ofReal_mul]
    simp [Measure.real]
  rw [h1]
  congr 1
  -- the first vertex goes to infinity
  obtain ⟨p, q, hpq⟩ : ∃ p q : ℂ, p * U 0 0 + q * U 0 1 = 1 := by
    by_cases h2 : U 0 0 = 0
    · have h3 : U 0 1 ≠ 0 := fun e => hU 0 (by funext i; fin_cases i <;> assumption)
      exact ⟨0, (U 0 1)⁻¹, by rw [zero_mul, zero_add, inv_mul_cancel₀ h3]⟩
    · exact ⟨(U 0 0)⁻¹, 0, by rw [zero_mul, add_zero, inv_mul_cancel₀ h2]⟩
  let g : SL2 := ⟨⟨p, q, -U 0 1, U 0 0⟩, by
    show p * U 0 0 - q * -U 0 1 = 1
    linear_combination hpq⟩
  set W : Fin 4 → Fin 2 → ℂ := fun a => act (toSL2C g) (U a) with hW
  have hbr : ∀ a b, br (W a) (W b) = br (U a) (U b) := fun a b => br_act _ _ _
  have w0 : W 0 0 = 1 ∧ W 0 1 = 0 := ⟨hpq, by show -U 0 1 * U 0 0 + U 0 0 * U 0 1 = 0; ring⟩
  have w1 : ∀ a, a ≠ 0 → W a 1 ≠ 0 := fun a ha e => by
    have := h0 0 a ha.symm
    rw [← hbr, br, w0.1, w0.2, e] at this
    simp at this
  let c : Fin 4 → ℂ := fun a => W a 0 / W a 1
  have hc : ∀ a a', a ≠ 0 → a' ≠ 0 → br (U a) (U a') = W a 1 * W a' 1 * (c a - c a') := fun a a' h2 h3 => by
    have k1 : c a * W a 1 = W a 0 := div_mul_cancel₀ _ (w1 a h2)
    have k2 : c a' * W a' 1 = W a' 0 := div_mul_cancel₀ _ (w1 a' h3)
    rw [← hbr, br, ← k1, ← k2]; ring
  have hc0 : ∀ a, br (U 0) (U a) = W a 1 := fun a => by rw [← hbr, br, w0.1, w0.2]; ring
  have hv : smulB g ∘ b = ![none, some (c 1), some (c 2), some (c 3)] := by
    have e : ∀ a, a ≠ 0 → smulB g (b a) = some (c a) := fun a ha => (smulB_idealOf g (hU a)).trans (if_neg (w1 a ha))
    funext a
    fin_cases a
    · exact (smulB_idealOf g (hU 0)).trans (if_pos w0.2)
    · exact e 1 (by decide)
    · exact e 2 (by decide)
    · exact e 3 (by decide)
  have n12 : c 1 ≠ c 2 := fun e => h0 1 2 (by decide) (by rw [hc 1 2 (by decide) (by decide), e, sub_self, mul_zero])
  have hz : crossRatio U = (c 3 - c 1) / (c 2 - c 1) := by
    have k1 := w1 1 (by decide)
    have k2 := w1 2 (by decide)
    have k3 := w1 3 (by decide)
    have k4 : c 1 - c 2 ≠ 0 := sub_ne_zero.2 n12
    have k5 : c 2 - c 1 ≠ 0 := sub_ne_zero.2 n12.symm
    rw [crossRatio, hc 1 3 (by decide) (by decide), hc 1 2 (by decide) (by decide), hc0, hc0]
    field_simp
    ring
  rw [← (iVol_symmetry b).2.1 g, hv, iVol, vol_idealTet_infty n12, ← hz, ENNReal.toReal_ofReal (abs_nonneg _)]
  have him := im_div_eq_cross (c 2 - c 1) (c 3 - c 1)
  have hn : 0 < Complex.normSq (c 2 - c 1) := normSq_pos.2 (sub_ne_zero.2 n12.symm)
  have hdet : det4 (liftB ∘ ![none, some (c 1), some (c 2), some (c 3)]) = (crossRatio U).im * Complex.normSq (c 2 - c 1) := by
    rw [hz, him, div_mul_cancel₀ _ hn.ne', det4_infty, cross_eq]
    simp only [sub_re, sub_im]
  rw [hdet]
  rcases lt_trichotomy (crossRatio U).im 0 with h | h | h
  · rw [sign_neg (mul_neg_of_neg_of_pos h hn), abs_of_neg (blochD_neg_of_im_neg h)]; simp
  · have h2 : crossRatio U = ((crossRatio U).re : ℂ) := Complex.ext rfl h
    have h3 : blochD (crossRatio U) = 0 := by
      have := blochD_conj ((crossRatio U).re : ℂ)
      rw [conj_ofReal, ← h2] at this
      linarith
    rw [h, h3, abs_zero, mul_zero]
  · rw [sign_pos (mul_pos h hn), abs_of_pos (blochD_pos' h)]; simp

end QOU.HyperbolicVolume.Neumann
