/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.FigureEightCusp
import QOU.Core.NeumannGluingEquations

/-!
# The equations of the figure-eight knot complement in log-parameters

The two tetrahedra have the log-parameters `(a, -b, b - a + ϖ)`, where `ϖ` is a half turn. In terms
of the holonomy `u` of the meridian and a second parameter `φ` the edge equation says `a₀ = -u - φ`,
`b₁ = φ - u`, `b₀ + a₁ = -u`. The holonomy of the curve `cuspM`, with the meridian added, is
`2φ + 2 (b₀ - a₁) + 2ϖ`. This holds over a commutative ring. -/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Core.RileyIdealTriangulations

variable {R : Type*} [CommRing R] (ϖ : R) (a b : Fin 2 → R)

/-- The holonomy of the meridian. -/
theorem cuspL_eval : cuspL.eval (linkCochain (logTriple ϖ a b)) = (b 0 - a 0) - (b 1 - a 1) := by
  rw [Sides.Curve.eval, Sides.period, show cuspL.length = 2 from rfl]
  simp only [sum_range_succ, sum_range_zero]
  change (0 : R) + (1 : ℤ) • (b 0 - a 0 + ϖ) + (-1 : ℤ) • (b 1 - a 1 + ϖ) = _
  simp only [one_smul, neg_smul]
  ring

/-- The holonomy of the second curve of the cusp. -/
theorem cuspM_eval : cuspM.eval (linkCochain (logTriple ϖ a b)) =
    2 * b 1 - 3 * a 1 + b 0 + 2 * ϖ := by
  rw [Sides.Curve.eval, Sides.period, show cuspM.length = 8 from rfl]
  simp only [sum_range_succ, sum_range_zero]
  change (0 : R) + (1 : ℤ) • (b 1 - a 1 + ϖ) + (1 : ℤ) • a 0 + (-1 : ℤ) • a 1 +
    (1 : ℤ) • (b 0 - a 0 + ϖ) + (-1 : ℤ) • (-b 1) + (1 : ℤ) • a 0 + (-1 : ℤ) • a 1 +
    (-1 : ℤ) • a 0 = _
  simp only [one_smul, neg_smul]
  ring

/-- The equation of the first edge. -/
theorem edgeSum_fig : edgeSum figGluing (logTriple ϖ a b) (0, 0, 1) =
    2 * a 1 + 2 * b 0 - a 0 - b 1 + 2 * ϖ := by
  rw [edgeSum, cycleSum_eq_sum_range, minimalPeriod_figGluing (by decide)]
  simp only [sum_range_succ, sum_range_zero]
  change (0 : R) + a 0 + a 1 + (b 0 - a 0 + ϖ) + (-b 1) + (b 0 - a 0 + ϖ) + a 1 = _
  ring

/-- Up to order, the six edges in the cycle of a flag are those of one of two flags. -/
theorem exists_edgeKey_count : ∀ φ : Flag 2, φ.2.1 ≠ φ.2.2 →
    ∃ e ∈ ({(0, 0, 1), (0, 0, 2)} : Finset (Flag 2)), ∀ k : Fin 2 × Fin 3,
      ((range 6).filter fun m => edgeKey (figGluing.next^[m] φ) = k).card =
        ((range 6).filter fun m => edgeKey (figGluing.next^[m] e) = k).card := by
  decide +kernel

/-- **The edge equations** all follow from `2 a₁ + 2 b₀ = a₀ + b₁`. -/
theorem edgeSum_fig_eq (h : 2 * a 1 + 2 * b 0 = a 0 + b 1) {φ : Flag 2} (hφ : φ.2.1 ≠ φ.2.2) :
    edgeSum figGluing (logTriple ϖ a b) φ = 2 * ϖ := by
  have hs : ∀ ψ : Flag 2, ψ.2.1 ≠ ψ.2.2 → edgeSum figGluing (logTriple ϖ a b) ψ =
      ∑ k, ((range 6).filter fun m => edgeKey (figGluing.next^[m] ψ) = k).card •
        logTriple ϖ a b k := fun ψ hψ => by
    rw [edgeSum, cycleSum_eq_sum_range, minimalPeriod_figGluing hψ,
      ← sum_fiberwise (range 6) fun m => edgeKey (figGluing.next^[m] ψ)]
    refine sum_congr rfl fun k _ => ?_
    rw [← sum_const]
    exact sum_congr rfl fun m hm => by rw [(mem_filter.1 hm).2]
  obtain ⟨e, he, hk⟩ := exists_edgeKey_count φ hφ
  have he' : e.2.1 ≠ e.2.2 := by
    rcases mem_insert.1 he with rfl | he
    · decide
    · rw [mem_singleton.1 he]; decide
  rw [hs φ hφ, sum_congr rfl fun k _ => by rw [hk k], ← hs e he']
  rcases mem_insert.1 he with rfl | he
  · rw [edgeSum_fig]
    linear_combination h
  · rw [mem_singleton.1 he, edgeSum, cycleSum_eq_sum_range, minimalPeriod_figGluing (by decide)]
    simp only [sum_range_succ, sum_range_zero]
    change (0 : R) + (-b 0) + (b 1 - a 1 + ϖ) + a 0 + (b 1 - a 1 + ϖ) + (-b 0) + (-b 1) = _
    linear_combination -h

/-- **The parameters of a deformation.** With `u` the holonomy of the meridian and
`φ = -u - a₀`. -/
theorem deformation_params {u : R}
    (he : edgeSum figGluing (logTriple ϖ a b) (0, 0, 1) = 2 * ϖ)
    (hu : cuspL.eval (linkCochain (logTriple ϖ a b)) = u) :
    b 1 = (-u - a 0) - u ∧ b 0 + a 1 = -u ∧ cuspM.eval (linkCochain (logTriple ϖ a b)) + u =
      2 * (-u - a 0) + 2 * (b 0 - a 1) + 2 * ϖ := by
  rw [edgeSum_fig] at he
  rw [cuspL_eval] at hu
  have h1 : b 0 + a 1 = -u := by linear_combination he - hu
  have h3 : b 1 = (-u - a 0) - u := by linear_combination 2 * h1 - he
  refine ⟨h3, h1, ?_⟩
  rw [cuspM_eval]
  linear_combination 2 * h3 - h1

end QOU.Core.FigureEightComplement
