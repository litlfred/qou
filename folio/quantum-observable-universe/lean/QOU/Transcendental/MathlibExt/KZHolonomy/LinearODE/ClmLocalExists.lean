import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ClmEqOnOfHasDerivWithinAt
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 3 of 11: `clm_local_exists`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clm_local_exists
-/


open Set NNReal

namespace KZHolonomy


section General

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]


/-- Local existence for a linear ODE from any initial value, on an interval of length
`≤ 1/(2C)`. -/
lemma clm_local_exists {B : ℝ → E →L[ℝ] E} (hB : ContinuousOn B (Icc 0 1)) {C : ℝ≥0}
    (hC : ∀ t ∈ Icc (0:ℝ) 1, ‖B t‖ ≤ C) {s s' : ℝ} (hs : 0 ≤ s) (hss' : s ≤ s')
    (hs' : s' ≤ 1) (hlen : 2 * (C:ℝ) * (s' - s) ≤ 1) (x₀ : E) :
    ∃ φ : ℝ → E, φ s = x₀ ∧
      ∀ t ∈ Icc s s', HasDerivWithinAt φ (B t (φ t)) (Icc s s') t := by
  have hsub : Icc s s' ⊆ Icc (0:ℝ) 1 := Icc_subset_Icc hs hs'
  have hPL : IsPicardLindelof (fun t x => B t x) (⟨s, left_mem_Icc.2 hss'⟩ : Icc s s') x₀
      (‖x₀‖₊ + 1) 0 (C * (2 * ‖x₀‖₊ + 1)) C := by
    refine ⟨fun t ht => ?_, fun x _ => ?_, fun t ht x hx => ?_, ?_⟩
    · refine (LipschitzWith.of_dist_le_mul fun x y => ?_).lipschitzOnWith
      rw [dist_eq_norm, dist_eq_norm, ← map_sub]
      refine ((B t).le_opNorm _).trans ?_
      gcongr
      exact hC t (hsub ht)
    · exact (hB.mono hsub).clm_apply continuousOn_const
    · have hx' : ‖x‖ ≤ 2 * ‖x₀‖ + 1 := by
        have h1 : ‖x - x₀‖ ≤ ‖x₀‖ + 1 := by
          simpa [Metric.mem_closedBall, dist_eq_norm] using hx
        have h2 := norm_le_insert' x x₀
        linarith
      have hBt := hC t (hsub ht)
      calc ‖B t x‖ ≤ ‖B t‖ * ‖x‖ := (B t).le_opNorm x
        _ ≤ C * (2 * ‖x₀‖ + 1) := by gcongr
        _ = _ := by push_cast; ring
    · simp only [NNReal.coe_mul, NNReal.coe_add, NNReal.coe_ofNat, NNReal.coe_one, coe_nnnorm,
        sub_self, NNReal.coe_zero, sub_zero]
      have hmax : max (s' - s) 0 = s' - s := max_eq_left (by linarith)
      rw [hmax]
      have hC0 : (0:ℝ) ≤ C := C.2
      have hn : 0 ≤ ‖x₀‖ := norm_nonneg _
      have hd : 0 ≤ s' - s := by linarith
      have : 0 ≤ (C:ℝ) * (s' - s) := mul_nonneg hC0 hd
      nlinarith
  obtain ⟨φ, hφ0, hφ⟩ := hPL.exists_eq_forall_mem_Icc_hasDerivWithinAt₀
  exact ⟨φ, hφ0, hφ⟩


end General
end KZHolonomy
