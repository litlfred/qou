import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.LintegralReflYOrthoBase

/-!
# `OrthoschemeWedgePair`, step 10 of 13: `Lob_nonneg_of_lt_pi_div_two`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T3 Lob_nonneg_of_lt_pi_div_two
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 4. `Λ` is non-negative below `π/2`

Needed to add two `ENNReal.ofReal`s: `ofReal` is only additive on non-negative
reals.  It is not a fact about `Λ` pulled from outside — it falls out of the
orthoscheme integral already proved, whose integrand is non-negative on the
whole closed interval (`log u ≤ 0` for `u ∈ [0,1]`, and `u = 0` at the
endpoint, where Lean's `log 0 = 0` makes the bound hold rather than fail). -/

/-- **`0 ≤ Λ(ψ)` for `ψ ∈ (0, π/2)`** — read off `integral_orthoscheme`. -/
theorem Lob_nonneg_of_lt_pi_div_two {ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    0 ≤ Lob ψ := by
  have hπ : 0 < π := Real.pi_pos
  have hnn : ∀ φ ∈ Set.Icc (0:ℝ) ψ, 0 ≤ (-(1/4 : ℝ)) *
      Real.log ((Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2) := by
    intro φ hφ
    obtain ⟨hφ0, hφψ⟩ := hφ
    have hcosφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have hcosle : Real.cos ψ ≤ Real.cos φ :=
      Real.cos_le_cos_of_nonneg_of_le_pi hφ0 (by linarith) hφψ
    have hcosψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
    have hu0 : 0 ≤ (Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2 :=
      div_nonneg (by nlinarith) (by positivity)
    have hu1 : (Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2 ≤ 1 := by
      rw [div_le_one (by positivity)]
      nlinarith
    have hlog := Real.log_nonpos hu0 hu1
    nlinarith
  have h := intervalIntegral.integral_nonneg (μ := volume) hψ0.le hnn
  rw [integral_orthoscheme hψ0 hψ] at h
  linarith

end QOU.Archimedean.HyperbolicVolume
