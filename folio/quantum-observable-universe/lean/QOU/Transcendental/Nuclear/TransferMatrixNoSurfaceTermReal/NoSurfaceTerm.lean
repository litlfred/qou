import QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal.LogSpectralSumSubTendsto
import QOU.Nuclear.TransferMatrixNoSurfaceTerm
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `TransferMatrixNoSurfaceTermReal`, step 3 of 5: `no_surface_term`

Split from `QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_surface_term
-/


namespace QOU.Nuclear.TransferMatrixNoSurfaceTerm

open Filter Topology Finset


/-- **An `o(1)`-affine sequence has no `A^{2/3}` term.** -/
theorem no_surface_term (f g a b c : ℝ) (ε η : ℕ → ℝ) (hε : Tendsto ε atTop (𝓝 0))
    (hη : Tendsto η atTop (𝓝 0))
    (h : ∀ᶠ A : ℕ in atTop, f * A + g + ε A = a * A - b * (A : ℝ) ^ ((2 : ℝ) / 3) + c + η A) :
    a = f ∧ b = 0 := by
  have hpow : Tendsto (fun A : ℕ => (A : ℝ) ^ (-(1 : ℝ) / 3)) atTop (𝓝 0) := by
    have := (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 3)).comp
      tendsto_natCast_atTop_atTop
    refine this.congr fun A => ?_
    simp [neg_div]
  have hinv : Tendsto (fun A : ℕ => (1 : ℝ) / A) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have hrest : Tendsto (fun A : ℕ => g - c + ε A - η A) atTop (𝓝 (g - c)) := by
    simpa using ((tendsto_const_nhds (x := g - c)).add hε).sub hη
  have hdiv : Tendsto (fun A : ℕ => b * (A : ℝ) ^ (-(1 : ℝ) / 3) + (g - c + ε A - η A) * (1 / A))
      atTop (𝓝 0) := by
    simpa using (hpow.const_mul b).add (hrest.mul hinv)
  have hid : ∀ᶠ A : ℕ in atTop,
      b * (A : ℝ) ^ (-(1 : ℝ) / 3) + (g - c + ε A - η A) * (1 / A) = a - f := by
    filter_upwards [h, eventually_gt_atTop 0] with A hA hA0
    have hA' : (0 : ℝ) < A := by exact_mod_cast hA0
    have hsplit : (A : ℝ) ^ ((2 : ℝ) / 3) = A * (A : ℝ) ^ (-(1 : ℝ) / 3) := by
      rw [show (2 : ℝ) / 3 = 1 + (-(1 : ℝ) / 3) by norm_num, Real.rpow_add hA', Real.rpow_one]
    rw [hsplit] at hA
    field_simp
    linarith
  have haf : a - f = 0 :=
    tendsto_nhds_unique (tendsto_const_nhds.congr' (hid.mono fun _ h => h.symm)) hdiv
  refine ⟨by linarith, ?_⟩
  by_contra hb
  have hgrow : Tendsto (fun A : ℕ => (A : ℝ) ^ ((2 : ℝ) / 3)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 2 / 3)).comp tendsto_natCast_atTop_atTop
  have heq : ∀ᶠ A : ℕ in atTop, -(g - c + ε A - η A) / b = (A : ℝ) ^ ((2 : ℝ) / 3) := by
    filter_upwards [h] with A hA
    rw [div_eq_iff hb]
    have : a = f := by linarith
    subst this
    linarith
  exact not_tendsto_nhds_of_tendsto_atTop hgrow _ ((hrest.neg.div_const b).congr' heq)


end QOU.Nuclear.TransferMatrixNoSurfaceTerm
