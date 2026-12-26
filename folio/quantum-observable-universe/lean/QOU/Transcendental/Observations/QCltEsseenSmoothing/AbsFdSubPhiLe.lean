import QOU.Transcendental.Observations.QCltEsseenSmoothing.FsNonneg
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 27 of 28: `abs_Fd_sub_Phi_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_Fd_sub_Phi_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)
variable {Λ w}

/-- **The smoothing inequality for a finitely supported law.** Assume `w ≥ 0`, `Σ w = 1`,
`Σ w (λ/σ)² = 1`, and `|f_v − g| ≤ Δ` for the `𝒩(0, v)`-smoothed density. Then for
`0 < δ < L` and every `a`,
`|F(a) − Φ(a)| ≤ δ/2 + 2/(L−δ)² + 2v/δ² + 2LΔ`. -/
theorem abs_Fd_sub_Phi_le (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1)
    (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {v : ℝ≥0} (hv : v ≠ 0) {δ L Δ : ℝ} (hδ : 0 < δ)
    (hδL : δ < L) (hΔ : ∀ x, |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ Δ) (a : ℝ) :
    |Fd Λ w σ a - Phi a| ≤ δ / 2 + 2 / (L - δ) ^ 2 + 2 * (v / δ ^ 2) + 2 * L * Δ := by
  set q := (v : ℝ) / δ ^ 2 with hq
  set c := L - δ with hcdef
  have hc : 0 < c := by rw [hcdef]; linarith
  have hq0 : 0 ≤ q := by positivity
  have hΔ0 : 0 ≤ Δ := (abs_nonneg _).trans (hΔ 0)
  have hL : 0 < L := by linarith
  have hc2 : 1 / L ^ 2 ≤ 1 / c ^ 2 :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ hc.le (by linarith) 2)
  have hc0 : 0 ≤ 1 / c ^ 2 := by positivity
  have hPhi0 : ∀ x, 0 ≤ Phi x := fun x => measureReal_nonneg
  have hPhi1 : ∀ x, Phi x ≤ 1 := fun x => measureReal_le_one
  -- the smoothed functions are close on `[-L, L]`
  have hE : ∀ b, -L ≤ b → b ≤ L →
      |Fs Λ w σ v b - Phi b| ≤ 2 / c ^ 2 + q + 2 * L * Δ := fun b hb1 hb2 => by
    have hm := abs_Fs_sub_Phi_sub_le Λ w σ hv hΔ hb1
    have hup : Fs Λ w σ v (-L) ≤ 1 / c ^ 2 + q := by
      have := Fs_le σ hw h1 v (-L) hδ
      rw [show -L + δ = -c by rw [hcdef]; ring] at this
      linarith [Fd_neg_le σ hw h2 hc (mul_one_div_cancel (pow_ne_zero 2 hc.ne'))]
    have hlo := Fs_nonneg σ hw v (-L)
    have hP := Phi_neg_le (c := L) hL
    have hP0 := hPhi0 (-L)
    have hY : |Fs Λ w σ v (-L) - Phi (-L)| ≤ 2 / c ^ 2 + q := by
      have h21 : 2 / c ^ 2 = 2 * (1 / c ^ 2) := by ring
      rw [abs_le]; constructor <;> linarith
    have hX : Δ * (b - -L) ≤ 2 * L * Δ := by nlinarith
    calc |Fs Λ w σ v b - Phi b|
        = |((Fs Λ w σ v b - Phi b) - (Fs Λ w σ v (-L) - Phi (-L)))
            + (Fs Λ w σ v (-L) - Phi (-L))| := by ring_nf
      _ ≤ |(Fs Λ w σ v b - Phi b) - (Fs Λ w σ v (-L) - Phi (-L))|
            + |Fs Λ w σ v (-L) - Phi (-L)| := abs_add_le _ _
      _ ≤ 2 / c ^ 2 + q + 2 * L * Δ := by linarith
  have hfin : 1 / c ^ 2 ≤ δ / 2 + 2 / (L - δ) ^ 2 + 2 * (v / δ ^ 2) + 2 * L * Δ := by
    rw [← hcdef, ← hq]
    have : 0 ≤ 2 * L * Δ := by positivity
    have : 1 / c ^ 2 ≤ 2 / c ^ 2 := by
      rw [div_le_div_iff_of_pos_right (by positivity)]; norm_num
    linarith
  rcases lt_or_ge c a with hac | hac
  · -- right tail
    have h1' := one_sub_Phi_le hc
    have h2' := one_sub_Fd_le σ hw h1 h2 hc (mul_one_div_cancel (pow_ne_zero 2 hc.ne'))
    have hm1 := Phi_mono hac.le
    have hm2 := Fd_mono σ hw hac.le
    have hF1 := Fd_le_one σ hw h1 a
    refine (abs_le.2 ⟨?_, ?_⟩).trans hfin <;> linarith [hPhi1 a]
  rcases lt_or_ge a (-c) with hac' | hac'
  · -- left tail
    have h1' := Phi_neg_le hc
    have h2' := Fd_neg_le σ hw h2 hc (mul_one_div_cancel (pow_ne_zero 2 hc.ne'))
    have hm1 := Phi_mono hac'.le
    have hm2 := Fd_mono σ hw hac'.le
    have hF0 := Fd_nonneg σ hw a
    refine (abs_le.2 ⟨?_, ?_⟩).trans hfin <;> linarith [hPhi0 a]
  -- middle
  have hEp := hE (a + δ) (by rw [hcdef] at hac'; linarith) (by rw [hcdef] at hac; linarith)
  have hEm := hE (a - δ) (by rw [hcdef] at hac'; linarith) (by rw [hcdef] at hac; linarith)
  have hup := Fs_ge σ hw h1 v (a + δ) hδ
  rw [add_sub_cancel_right] at hup
  have hdn := Fs_le σ hw h1 v (a - δ) hδ
  rw [sub_add_cancel] at hdn
  have hP1 := Phi_sub_le (show a ≤ a + δ by linarith)
  have hP2 := Phi_sub_le (show a - δ ≤ a by linarith)
  rw [abs_le] at hEp hEm
  change |Fd Λ w σ a - Phi a| ≤ δ / 2 + 2 / c ^ 2 + 2 * q + 2 * L * Δ
  rw [abs_le]; constructor
  · have : Phi a - δ / 2 ≤ Phi (a - δ) := by
      simp only [Phi] at hP2 ⊢; linarith
    simp only [Phi] at *; linarith
  · simp only [Phi] at *; linarith

end Atomic

end QOU.Observations.QCltEsseenSmoothing
