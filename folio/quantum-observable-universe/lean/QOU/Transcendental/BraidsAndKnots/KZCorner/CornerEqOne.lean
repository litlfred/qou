import QOU.Transcendental.BraidsAndKnots.KZCorner.GaugeConst
import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 9 of 9: `corner_eq_one`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_eq_one
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **Asymptotic uniqueness at a normal-crossing corner.** If two normalised germs
`F₁, F₂` (holomorphic in each variable at the corner, `F(0,0) = 1`) satisfy
`F₁(α,β) α^X β^Y = F₂(α,β) α^X β^Y K` on a real quadrant `(0, δ)²`, then `K = 1`. -/
theorem corner_eq_one {X Y : R}
    (hX : ∀ k : ℕ, 0 < k → Function.Injective (indicial X k))
    (hY : ∀ k : ℕ, 0 < k → Function.Injective (indicial Y k))
    {F₁ F₂ : ℂ → ℂ → R} {δ : ℝ} (hδ : 0 < δ)
    (h₁a : ∀ β : ℝ, 0 < β → β < δ → AnalyticAt ℂ (fun a => F₁ a β) 0)
    (h₂a : ∀ β : ℝ, 0 < β → β < δ → AnalyticAt ℂ (fun a => F₂ a β) 0)
    (h₁b : AnalyticAt ℂ (fun b => F₁ 0 b) 0) (h₂b : AnalyticAt ℂ (fun b => F₂ 0 b) 0)
    (h₁0 : F₁ 0 0 = 1) (h₂0 : F₂ 0 0 = 1) {K : R}
    (heq : ∀ α β : ℝ, 0 < α → α < δ → 0 < β → β < δ →
      F₁ α β * (cpowA X α * cpowA Y β) = F₂ α β * (cpowA X α * cpowA Y β) * K) :
    K = 1 := by
  have hunit_b : ∀ᶠ b in 𝓝 (0 : ℂ), IsUnit (F₂ 0 b) :=
    h₂b.continuousAt.preimage_mem_nhds (t := {x : R | IsUnit x}) (by rw [h₂0]; exact Units.isOpen.mem_nhds isUnit_one)
  obtain ⟨εb, hεb, hballb⟩ := Metric.mem_nhds_iff.mp hunit_b
  have hβ : ∀ β : ℝ, 0 < β → β < min δ εb →
      Ring.inverse (F₂ 0 β) * F₁ 0 β = cpowA Y β * K * cpowA (-Y) β := by
    intro β hβ hβ2
    have hβδ : β < δ := hβ2.trans_le (min_le_left _ _)
    have hu0 : IsUnit (F₂ 0 β) := hballb (ofReal_mem_ball hβ (hβ2.trans_le (min_le_right _ _)))
    have hunit_a : ∀ᶠ a in 𝓝 (0 : ℂ), IsUnit (F₂ a β) :=
      (h₂a β hβ hβδ).continuousAt.preimage_mem_nhds (t := {x : R | IsUnit x}) (Units.isOpen.mem_nhds hu0)
    obtain ⟨εa, hεa, hballa⟩ := Metric.mem_nhds_iff.mp hunit_a
    have hU := analyticAt_inverse_mul (h₂a β hβ hβδ) (h₁a β hβ hβδ) hu0
    have hg := gauge_const hX hU (lt_min hδ hεa) (C := cpowA Y β * K * cpowA (-Y) β) (by
      intro t ht htd
      have hut : IsUnit (F₂ t β) := hballa (ofReal_mem_ball ht (htd.trans_le (min_le_right _ _)))
      have e := heq t β ht (htd.trans_le (min_le_left _ _)) hβ hβδ
      have hPQ : cpowA X t * cpowA Y β * (cpowA (-Y) β * cpowA (-X) t) = 1 := by
        rw [mul_assoc, ← mul_assoc (cpowA Y β), cpowA_mul_cpowA_neg Y, one_mul,
          cpowA_mul_cpowA_neg X]
      show Ring.inverse (F₂ t β) * F₁ t β = _
      calc Ring.inverse (F₂ t β) * F₁ t β
          = Ring.inverse (F₂ t β) * (F₁ t β * (cpowA X t * cpowA Y β) *
              (cpowA (-Y) β * cpowA (-X) t)) := by rw [mul_assoc (F₁ t β), hPQ, mul_one]
        _ = Ring.inverse (F₂ t β) * (F₂ t β * (cpowA X t * cpowA Y β) * K *
              (cpowA (-Y) β * cpowA (-X) t)) := by rw [e]
        _ = (Ring.inverse (F₂ t β) * F₂ t β) *
              (cpowA X t * (cpowA Y β * K * cpowA (-Y) β) * cpowA (-X) t) := by
              simp only [mul_assoc]
        _ = cpowA X t * (cpowA Y β * K * cpowA (-Y) β) * cpowA (-X) t := by
              rw [Ring.inverse_mul_cancel _ hut, one_mul])
    exact hg.1.symm
  have hV := analyticAt_inverse_mul h₂b h₁b (by rw [h₂0]; exact isUnit_one)
  have hK := (gauge_const hY hV (lt_min hδ hεb) hβ).1
  simpa [h₁0, h₂0] using hK

end QOU.KZ.KZCorner
