import QOU.Transcendental.MathlibExt.DilogPartAConvergence.IntegralZeroOneEqLiTwo

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `DilogPartAConvergence`, step 2 of 14: `convexOn_neg_log_one_sub_mul`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 convexOn_neg_log_one_sub_mul
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- Convexity of `g(u) = −log(1 - x u)` on `[0,1]` — `log` is concave on `(0,∞)`,
    `u ↦ 1 - x u` is affine mapping `[0,1]` into `(0,∞)` (since `x u ≤ x < 1`),
    and negation flips concave to convex. -/
theorem convexOn_neg_log_one_sub_mul {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    ConvexOn ℝ (Set.Icc (0 : ℝ) 1) (fun u => -Real.log (1 - x * u)) := by
  set g : ℝ →ᵃ[ℝ] ℝ := AffineMap.const ℝ ℝ 1 - x • AffineMap.id ℝ ℝ with hg_def
  have hg_eval : ∀ u : ℝ, g u = 1 - x * u := by
    intro u; simp [hg_def]
  have hsub : Set.Icc (0 : ℝ) 1 ⊆ g ⁻¹' Set.Ioi 0 := by
    intro u hu
    rw [Set.mem_preimage, hg_eval, Set.mem_Ioi]
    obtain ⟨hu0, hu1⟩ := hu
    nlinarith [mul_le_mul_of_nonneg_left hu1 hx0.le]
  have hconc : ConcaveOn ℝ (Set.Icc (0 : ℝ) 1) (fun u => Real.log (1 - x * u)) := by
    have h1 := (strictConcaveOn_log_Ioi.concaveOn).comp_affineMap g
    have h2 := h1.subset hsub (convex_Icc 0 1)
    convert h2 using 1
    funext u; simp only [Function.comp_apply, hg_eval]
  exact hconc.neg

end DilogPartAConvergence
