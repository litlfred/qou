import QOU.Transcendental.MassTheory.BlochRigidity.Instance.CDConj

/-!
# `Instance`, step 5 of 7: `blochD_conj`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Instance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Instance.lean`.

Archimedean step: T1 blochD_conj
-/

open Complex
namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

/-- **Conjugation.** `D(z̄) = −D(z)`: the sum `D(z̄) + D(z)` has zero derivative on the connected
set `ℂ ∖ {0,1}` and vanishes on the real axis. -/
theorem blochD_conj (z : ℂ) : blochD ((starRingEnd ℂ) z) = -blochD z := by
  set ψ : ℂ → ℝ := fun w => blochD ((starRingEnd ℂ) w) + blochD w with hψ
  have hmem : ∀ {w : ℂ}, w ∈ ({0, 1}ᶜ : Set ℂ) ↔ w ≠ 0 ∧ w ≠ 1 := by simp
  have hd : ∀ w ∈ ({0, 1}ᶜ : Set ℂ), HasFDerivAt ψ (0 : ℂ →L[ℝ] ℝ) w := by
    intro w hw
    obtain ⟨h0, h1⟩ := hmem.1 hw
    have c0 : (starRingEnd ℂ) w ≠ 0 := (map_ne_zero _).2 h0
    have c1 : (starRingEnd ℂ) w ≠ 1 := by
      intro h; apply h1; rw [← (starRingEnd ℂ).injective.eq_iff, h, map_one]
    have hc := (hasFDerivAt_blochD c0 c1).comp w conjCLE.toContinuousLinearMap.hasFDerivAt
    have h := hc.add (hasFDerivAt_blochD h0 h1)
    convert h using 1
    all_goals try (funext w; rfl)
    ext v
    simp only [ContinuousLinearMap.zero_apply, ContinuousLinearMap.add_apply,
      ContinuousLinearMap.coe_comp', Function.comp_apply, DLin_apply]
    rw [show (conjCLE.toContinuousLinearMap : ℂ →L[ℝ] ℂ) v = (starRingEnd ℂ) v from rfl,
      cD_conj, ← map_mul, conj_im]
    ring
  have hrank : 1 < Module.rank ℝ ℂ := by rw [Complex.rank_real_complex]; norm_num
  have hpc : IsPathConnected ({0, 1}ᶜ : Set ℂ) :=
    (Set.toFinite _).countable.isPathConnected_compl_of_one_lt_rank hrank
  have hopen : IsOpen ({0, 1}ᶜ : Set ℂ) := (Set.toFinite _).isClosed.isOpen_compl
  have h2 : (2 : ℂ) ∈ ({0, 1}ᶜ : Set ℂ) := hmem.2 ⟨by norm_num, by norm_num⟩
  have hψ2 : ψ 2 = 0 := by
    simp only [hψ]
    rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num, conj_ofReal, blochD_ofReal]; ring
  have hz : ψ z = 0 := by
    by_cases hU : z ∈ ({0, 1}ᶜ : Set ℂ)
    · rw [hopen.is_const_of_fderiv_eq_zero (𝕜 := ℝ) hpc.isConnected.isPreconnected
        (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
        (fun w hw => (hd w hw).fderiv) hU h2, hψ2]
    · have : z = 0 ∨ z = 1 := by
        by_contra hc; push_neg at hc; exact hU (hmem.2 hc)
      rcases this with rfl | rfl
      · simp only [hψ, map_zero]
        rw [show (0 : ℂ) = ((0 : ℝ) : ℂ) by norm_num, blochD_ofReal]; ring
      · simp only [hψ, map_one]
        rw [show (1 : ℂ) = ((1 : ℝ) : ℂ) by norm_num, blochD_ofReal]; ring
  simp only [hψ] at hz
  linarith

end QOU.Archimedean.FiveTermProof
