import QOU.BraidsAndKnots.NeumannFrames.Quat
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The unitary matrix with a given direction of the first column

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_unitary_of_vector
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- The first column of a matrix. -/
def firstCol (g : SL2C) : Fin 2 → ℂ := fun i => g i 0

/-- **The unitary matrix with a given direction of the first column** depends smoothly on the direction. -/
theorem exists_unitary_of_vector : ∃ su : (Fin 2 → ℂ) → SL2C, (∀ v, v ≠ 0 → ∃ c : ℝ, 0 < c ∧ v = (c : ℂ) • firstCol (su v) ∧ IsUnitary (su v)) ∧
    (∀ (c : ℝ) (B : SL2C), 0 < c → IsUnitary B → su ((c : ℂ) • firstCol B) = B) ∧
    ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun v => su v i j) {v | v ≠ 0} := by
  let n : (Fin 2 → ℂ) → ℝ := fun v => ((v 0).re ^ 2 + (v 0).im ^ 2) + ((v 1).re ^ 2 + (v 1).im ^ 2)
  have hn : ∀ v, v ≠ 0 → 0 < n v := fun v hv => by
    by_contra h0
    have h0 : n v ≤ 0 := not_lt.1 h0
    have h1 := sq_nonneg (v 0).re; have h2 := sq_nonneg (v 0).im; have h3 := sq_nonneg (v 1).re; have h4 := sq_nonneg (v 1).im
    simp only [n] at h0
    refine hv (funext fun i => ?_)
    fin_cases i <;> refine Complex.ext ?_ ?_ <;> refine pow_eq_zero_iff two_ne_zero |>.1 ?_ <;> simp <;> nlinarith
  have hdet : ∀ v, v ≠ 0 → v 0 * ((Real.sqrt (n v))⁻¹ : ℝ) * (star (v 0) * ((Real.sqrt (n v))⁻¹ : ℝ)) -
      -star (v 1) * ((Real.sqrt (n v))⁻¹ : ℝ) * (v 1 * ((Real.sqrt (n v))⁻¹ : ℝ)) = 1 := fun v hv => by
    have h1 : ((Real.sqrt (n v))⁻¹ : ℝ) * (Real.sqrt (n v))⁻¹ * n v = 1 := by
      rw [← mul_inv, Real.mul_self_sqrt (hn v hv).le, inv_mul_cancel₀ (hn v hv).ne']
    have h2 : (((Real.sqrt (n v))⁻¹ : ℝ) : ℂ) * ((Real.sqrt (n v))⁻¹ : ℝ) * (n v : ℝ) = 1 := by exact_mod_cast h1
    have h3 : v 0 * star (v 0) + v 1 * star (v 1) = (n v : ℝ) := by
      show v 0 * (starRingEnd ℂ) (v 0) + v 1 * (starRingEnd ℂ) (v 1) = _
      rw [Complex.mul_conj, Complex.mul_conj, Complex.normSq_apply, Complex.normSq_apply]
      simp only [n]; push_cast; ring
    linear_combination (((Real.sqrt (n v))⁻¹ : ℝ) : ℂ) * ((Real.sqrt (n v))⁻¹ : ℝ) * h3 + h2
  have hex : ∀ v, ∃ g : SL2C, v ≠ 0 → g 0 0 = v 0 * ((Real.sqrt (n v))⁻¹ : ℝ) ∧ g 0 1 = -star (v 1) * ((Real.sqrt (n v))⁻¹ : ℝ) ∧
      g 1 0 = v 1 * ((Real.sqrt (n v))⁻¹ : ℝ) ∧ g 1 1 = star (v 0) * ((Real.sqrt (n v))⁻¹ : ℝ) := fun v => by
    by_cases hv : v = 0
    · exact ⟨1, fun h => (h hv).elim⟩
    · exact ⟨slMk _ _ _ _ (hdet v hv), fun _ => slMk_entries _ _ _ _ _⟩
  choose su hsu using hex
  have hun : ∀ v, v ≠ 0 → IsUnitary (su v) := fun v hv => by
    obtain ⟨h0, h1, h2, h3⟩ := hsu v hv
    have hr : ∀ r : ℝ, star (r : ℂ) = r := Complex.conj_ofReal
    refine ⟨?_, ?_⟩
    · rw [h1, h2, star_mul', star_neg, star_star, hr]; ring
    · rw [h0, h3, star_mul', hr]
  refine ⟨su, fun v hv => ⟨Real.sqrt (n v), Real.sqrt_pos.2 (hn v hv), ?_, hun v hv⟩, fun c B hc hB => ?_, fun i j => ?_⟩
  · obtain ⟨h0, h1, h2, h3⟩ := hsu v hv
    have h4 : (Real.sqrt (n v) : ℂ) * (((Real.sqrt (n v))⁻¹ : ℝ) : ℂ) = 1 := by
      exact_mod_cast mul_inv_cancel₀ (Real.sqrt_pos.2 (hn v hv)).ne'
    funext i
    fin_cases i
    · show v 0 = _ * su v 0 0
      rw [h0]; linear_combination (-v 0) * h4
    · show v 1 = _ * su v 1 0
      rw [h2]; linear_combination (-v 1) * h4
  · have hd := sl_det B
    rw [hB.1, hB.2] at hd
    have hB1 : ((B 0 0).re ^ 2 + (B 0 0).im ^ 2) + ((B 1 0).re ^ 2 + (B 1 0).im ^ 2) = 1 := by
      have h1 : star (B 1 0) = -B 0 1 := by rw [hB.1, star_neg, star_star]
      have h2 : B 0 0 * star (B 0 0) + B 1 0 * star (B 1 0) = 1 := by rw [h1, hB.1]; linear_combination hd
      have h3 := congrArg Complex.re h2
      simp only [Complex.add_re, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.one_re] at h3
      linear_combination h3
    have h1 : n ((c : ℂ) • firstCol B) = c ^ 2 := by
      simp only [n, firstCol, Pi.smul_apply, smul_eq_mul, Complex.re_ofReal_mul, Complex.im_ofReal_mul]
      linear_combination c ^ 2 * hB1
    have h2 : (c : ℂ) • firstCol B ≠ 0 := fun h => by
      rw [h] at h1
      have : n 0 = 0 := by simp [n]
      rw [this] at h1
      exact (pow_pos hc 2).ne h1
    have h3 : Real.sqrt (n ((c : ℂ) • firstCol B)) = c := by rw [h1, Real.sqrt_sq hc.le]
    obtain ⟨k0, k1, k2, k3⟩ := hsu _ h2
    rw [h3] at k0 k1 k2 k3
    have h4 : (c : ℂ) * ((c⁻¹ : ℝ) : ℂ) = 1 := by exact_mod_cast mul_inv_cancel₀ hc.ne'
    have h5 : su ((c : ℂ) • firstCol B) 0 0 = B 0 0 := by
      rw [k0]; show (c : ℂ) * B 0 0 * _ = _; linear_combination B 0 0 * h4
    have h6 : su ((c : ℂ) • firstCol B) 1 0 = B 1 0 := by
      rw [k2]; show (c : ℂ) * B 1 0 * _ = _; linear_combination B 1 0 * h4
    have hu := hun _ h2
    refine sl_ext fun i j => ?_
    have h7 : ∀ {g : SL2C}, IsUnitary g → g 0 1 = -star (g 1 0) := fun {g} hg => by rw [hg.1, star_neg, star_star, neg_neg]
    fin_cases i <;> fin_cases j
    · exact h5
    · exact (h7 hu).trans (by rw [h6, ← h7 hB]; rfl)
    · exact h6
    · exact hu.2.trans (by rw [h5, ← hB.2]; rfl)
  · have hc : ∀ k : Fin 2, ContDiff ℝ (⊤ : ℕ∞) fun v : Fin 2 → ℂ => v k := fun k => contDiff_apply ℝ (fun _ => ℂ) k
    have hc' : ∀ k : Fin 2, ContDiff ℝ (⊤ : ℕ∞) fun v : Fin 2 → ℂ => star (v k) := fun k => Complex.conjCLE.contDiff.comp (hc k)
    have hnd : ContDiff ℝ (⊤ : ℕ∞) n :=
      (((Complex.reCLM.contDiff.comp (hc 0)).pow 2).add ((Complex.imCLM.contDiff.comp (hc 0)).pow 2)).add
        (((Complex.reCLM.contDiff.comp (hc 1)).pow 2).add ((Complex.imCLM.contDiff.comp (hc 1)).pow 2))
    have hr : ContDiffOn ℝ (⊤ : ℕ∞) (fun v => (((Real.sqrt (n v))⁻¹ : ℝ) : ℂ)) {v | v ≠ 0} :=
      Complex.ofRealCLM.contDiff.comp_contDiffOn ((hnd.contDiffOn.sqrt fun v hv => (hn v hv).ne').inv fun v hv => (Real.sqrt_pos.2 (hn v hv)).ne')
    fin_cases i <;> fin_cases j
    · exact ((hc 0).contDiffOn.mul hr).congr fun v hv => (hsu v hv).1
    · exact ((hc' 1).neg.contDiffOn.mul hr).congr fun v hv => (hsu v hv).2.1
    · exact ((hc 1).contDiffOn.mul hr).congr fun v hv => (hsu v hv).2.2.1
    · exact ((hc' 0).contDiffOn.mul hr).congr fun v hv => (hsu v hv).2.2.2

end QOU.HyperbolicVolume.Neumann
