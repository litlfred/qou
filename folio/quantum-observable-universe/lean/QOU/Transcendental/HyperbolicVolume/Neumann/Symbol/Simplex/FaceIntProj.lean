import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ProjTriangle
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.Face
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# The integral of `h ∧ dl` over a triangle, for a projective change of the parameters

Archimedean step: T3 faceInt_proj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The integral does not change** when the parameters change by a projective map. -/
theorem faceInt_proj {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i) {B : (Fin 2 → ℝ) → SL2C} {l : (Fin 2 → ℝ) → ℂ}
    (hB : ∀ r ∈ corner ℝ 2 \ {0}, (∀ i j, DifferentiableAt ℝ (fun q => B q i j) r) ∧ DifferentiableAt ℝ l r) :
    faceInt (fun r => B (proj w r)) (fun r => l (proj w r)) = faceInt B l := by
  have hm : MeasurableSet (corner ℝ 2) := (isCompact_corner 2).isClosed.measurableSet
  have hc : ∀ r ∈ corner ℝ 2, 0 ≤ r 0 ∧ 0 ≤ r 1 ∧ 0 ≤ 1 - r 0 - r 1 := fun r h => ⟨h.1 0, h.1 1, by
    have := h.2; rw [Fin.sum_univ_two] at this; linarith⟩
  have hD : ∀ {v : Fin 3 → ℝ}, (∀ i, 0 < v i) → ∀ r ∈ corner ℝ 2, 0 < projDen v r := fun {v} hv r hr => by
    obtain ⟨h0, h1, h2⟩ := hc r hr
    have a0 := mul_nonneg (hv 0).le h2
    have a1 := mul_nonneg (hv 1).le h0
    have a2 := mul_nonneg (hv 2).le h1
    rcases h2.lt_or_eq with h | h
    · have := mul_pos (hv 0) h; unfold projDen; linarith
    · rcases h0.lt_or_eq with h' | h'
      · have := mul_pos (hv 1) h'; unfold projDen; linarith
      · have := mul_pos (hv 2) (show 0 < r 1 by linarith); unfold projDen; linarith
  have hmaps : ∀ {v : Fin 3 → ℝ}, (∀ i, 0 < v i) → ∀ r ∈ corner ℝ 2, proj v r ∈ corner ℝ 2 := fun {v} hv r hr => by
    have h := hD hv r hr
    obtain ⟨h0, h1, h2⟩ := hc r hr
    refine ⟨fun j => ?_, ?_⟩
    · fin_cases j
      exacts [div_nonneg (mul_nonneg (hv 1).le h0) h.le, div_nonneg (mul_nonneg (hv 2).le h1) h.le]
    · rw [Fin.sum_univ_two]
      show v 1 * r 0 / projDen v r + v 2 * r 1 / projDen v r ≤ 1
      rw [← add_div, div_le_one h]
      have := mul_nonneg (hv 0).le h2
      unfold projDen; linarith
  let w' : Fin 3 → ℝ := fun i => (w i)⁻¹
  have hw' : ∀ i, 0 < w' i := fun i => inv_pos.2 (hw i)
  have hinv : ∀ {v u : Fin 3 → ℝ}, (∀ i, 0 < v i) → (∀ i, u i * v i = 1) → ∀ r ∈ corner ℝ 2, proj u (proj v r) = r := fun {v u} hv huv r hr => by
    have h := (hD hv r hr).ne'
    have e : projDen u (proj v r) = 1 / projDen v r := by
      rw [eq_div_iff h]
      show (u 0 * (1 - v 1 * r 0 / projDen v r - v 2 * r 1 / projDen v r) + u 1 * (v 1 * r 0 / projDen v r) + u 2 * (v 2 * r 1 / projDen v r)) *
        projDen v r = 1
      field_simp
      unfold projDen
      linear_combination (1 - r 0 - r 1) * huv 0 + r 0 * huv 1 + r 1 * huv 2
    funext j
    fin_cases j
    · show u 1 * (v 1 * r 0 / projDen v r) / projDen u (proj v r) = r 0
      rw [e]; field_simp; linear_combination r 0 * huv 1
    · show u 2 * (v 2 * r 1 / projDen v r) / projDen u (proj v r) = r 1
      rw [e]; field_simp; linear_combination r 1 * huv 2
  have himg : proj w '' corner ℝ 2 = corner ℝ 2 := by
    refine Subset.antisymm (image_subset_iff.2 (hmaps hw)) fun r hr => ⟨proj w' r, hmaps hw' r hr, ?_⟩
    exact hinv hw' (fun i => mul_inv_cancel₀ (hw i).ne') r hr
  have hinj : InjOn (proj w) (corner ℝ 2) := fun r hr s hs e => by
    rw [← hinv hw (fun i => inv_mul_cancel₀ (hw i).ne') r hr, ← hinv hw (fun i => inv_mul_cancel₀ (hw i).ne') s hs, e]
  have hex := fun r : corner ℝ 2 => exists_hasFDerivAt_proj w (hD hw r r.2).ne'
  choose L hL using hex
  let L' : (Fin 2 → ℝ) → (Fin 2 → ℝ) →L[ℝ] Fin 2 → ℝ := fun r => fderiv ℝ (proj w) r
  have hL' : ∀ r ∈ corner ℝ 2, HasFDerivAt (proj w) (L' r) r ∧ 0 < (L' r).det ∧
      (L' r).det = L' r (Pi.single 0 1) 0 * L' r (Pi.single 1 1) 1 - L' r (Pi.single 1 1) 0 * L' r (Pi.single 0 1) 1 := fun r hr => by
    obtain ⟨a, b, c, d⟩ := hL ⟨r, hr⟩
    have e : L' r = L ⟨r, hr⟩ := a.fderiv
    have h := hD hw r hr
    rw [e, d, b, c]
    refine ⟨a, div_pos (mul_pos (mul_pos (hw 0) (hw 1)) (hw 2)) (pow_pos h 3), ?_⟩
    have := h.ne'
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    field_simp
    unfold projDen; ring
  let G : (Fin 2 → ℝ) → ℂ := fun r => diagAt B r (Pi.single 0 1) * fderiv ℝ l r (Pi.single 1 1) - diagAt B r (Pi.single 1 1) * fderiv ℝ l r (Pi.single 0 1)
  have key := integral_image_eq_integral_abs_det_fderiv_smul volume hm (fun r hr => (hL' r hr).1.hasFDerivWithinAt) hinj G
  rw [himg] at key
  refine Eq.trans (integral_congr_ae ?_) key.symm
  have h0 : ∀ᵐ r ∂(volume.restrict (corner ℝ 2)), r ≠ 0 := ae_restrict_of_ae (compl_mem_ae_iff.2 (measure_singleton _))
  filter_upwards [ae_restrict_mem hm, h0] with r hr hr0
  obtain ⟨a, b, c⟩ := hL' r hr
  have hne : proj w r ≠ 0 := fun e => hr0 (by
    rw [← hinv hw (fun i => inv_mul_cancel₀ (hw i).ne') r hr, e]
    funext j; fin_cases j <;> simp [proj])
  obtain ⟨hB1, hl1⟩ := hB _ ⟨hmaps hw r hr, hne⟩
  have hv : ∀ v : Fin 2 → ℝ, v = v 0 • (Pi.single 0 1 : Fin 2 → ℝ) + v 1 • (Pi.single 1 1 : Fin 2 → ℝ) := fun v => by funext j; fin_cases j <;> simp
  have hdl : ∀ v, fderiv ℝ (fun r => l (proj w r)) r v = fderiv ℝ l (proj w r) (L' r v) := fun v =>
    congrArg (fun T : (Fin 2 → ℝ) →L[ℝ] ℂ => T v) (hl1.hasFDerivAt.comp r a).fderiv
  have hdA : ∀ s v : Fin 2 → ℝ, diagAt B s v = v 0 * diagAt B s (Pi.single 0 1) + v 1 * diagAt B s (Pi.single 1 1) := fun s v => by
    conv_lhs => rw [hv v]
    simp only [diagAt, formH, map_add, map_smul, Complex.real_smul]; ring
  have hlA : ∀ s v : Fin 2 → ℝ, fderiv ℝ l s v = v 0 * fderiv ℝ l s (Pi.single 0 1) + v 1 * fderiv ℝ l s (Pi.single 1 1) := fun s v => by
    conv_lhs => rw [hv v]
    simp only [map_add, map_smul, Complex.real_smul]
  show diagAt (fun r => B (proj w r)) r (Pi.single 0 1) * _ - diagAt (fun r => B (proj w r)) r (Pi.single 1 1) * _ = |(L' r).det| • G (proj w r)
  rw [abs_of_pos b, c, diagAt_comp a hB1, diagAt_comp a hB1, hdl, hdl, hdA _ (L' r (Pi.single 0 1)), hdA _ (L' r (Pi.single 1 1)),
    hlA _ (L' r (Pi.single 0 1)), hlA _ (L' r (Pi.single 1 1)), Complex.real_smul]
  simp only [G]; push_cast; ring

end QOU.HyperbolicVolume.Neumann
