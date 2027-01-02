import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.TendstoIntegralXToCNhdsWithinOne

/-!
# `DilogPartBBranchPointSum`, step 3 of 13: `convexOn_neg_log_one_sub_mul_Icc`

Split from `QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointSum.lean`.

Archimedean step: T3 convexOn_neg_log_one_sub_mul_Icc
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-! ### V3 brick 3 — the going-up (`q > 1`) Riemann-sum ingredients

The `q > 1` positive-factor sum is a geometric Riemann sum on cells
`[qᵏ, qᵏ⁺¹] ⊆ [1, 1/x)` running up to the branch point.  The per-cell squeeze
needs the convexity/monotonicity of the integrand `h(u) = −log(1−xu)/u` on the
*wider* interval `[0, b]` with `x·b < 1` (Part A's versions are the special case
`b = 1`).  These generalise the Part-A bricks with `1 ≤ · ⇒ x·b < 1`. -/

/-- Convexity of `g(u) = −log(1 − x u)` on `[0, b]` whenever `x·b < 1` — the
    going-up generalisation of `convexOn_neg_log_one_sub_mul` (which is `b = 1`).
    `log` is concave on `(0,∞)`, `u ↦ 1 − x u` is affine mapping `[0,b]` into
    `(0,∞)` (since `x u ≤ x b < 1`), negation flips concave to convex. -/
theorem convexOn_neg_log_one_sub_mul_Icc {x b : ℝ} (hx0 : 0 < x) (hb : x * b < 1) :
    ConvexOn ℝ (Set.Icc (0 : ℝ) b) (fun u => -Real.log (1 - x * u)) := by
  set g : ℝ →ᵃ[ℝ] ℝ := AffineMap.const ℝ ℝ 1 - x • AffineMap.id ℝ ℝ with hg_def
  have hg_eval : ∀ u : ℝ, g u = 1 - x * u := by intro u; simp [hg_def]
  have hsub : Set.Icc (0 : ℝ) b ⊆ g ⁻¹' Set.Ioi 0 := by
    intro u hu
    rw [Set.mem_preimage, hg_eval, Set.mem_Ioi]
    obtain ⟨hu0, hub⟩ := hu
    nlinarith [mul_le_mul_of_nonneg_left hub hx0.le]
  have hconc : ConcaveOn ℝ (Set.Icc (0 : ℝ) b) (fun u => Real.log (1 - x * u)) := by
    have h1 := (strictConcaveOn_log_Ioi.concaveOn).comp_affineMap g
    have h2 := h1.subset hsub (convex_Icc 0 b)
    convert h2 using 1
    (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
  exact hconc.neg

end DilogPartBBranchPointSum
