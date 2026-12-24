/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.StripShift

/-!
# The separated integral does not depend on the offset of the line

Archimedean step: T3 `separatedIntegral_shift`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace Complex.SeparatedContour

/-- **Independence of the offset.** Between two parallel lines the function has finitely many singularities, all in
`L`, and it decays along the lines. -/
theorem separatedIntegral_shift {f : ℂ → ℂ} {L : Set ℂ} {m D : ℂ} {x y K T : ℝ} (hD : D ≠ 0) (hy : 0 < y)
    (hfin : {p | p ∈ L ∧ side m D p < y}.Finite) (h0 : ∀ p ∈ L, side m D p ≠ 0) (h1 : ∀ p ∈ L, side m D p ≠ y)
    (hm : ∀ p ∈ L, MeromorphicAt f p)
    (ha : ∀ u, 0 ≤ side m D u → side m D u ≤ y → u ∉ L → AnalyticAt ℂ f u)
    (hb : ∀ u, 0 ≤ side m D u → side m D u ≤ y → T ≤ |((u - m) / D).re| → ‖f u‖ ≤ K / ((u - m) / D).re ^ 2) :
    separatedIntegral f L (m + (x + y * I) * D) D = separatedIntegral f L m D := by
  classical
  -- a real multiple of `D` only reparametrises the line
  have hx : ∀ m' : ℂ, lineIntegral f (m' + x * D) D = lineIntegral f m' D := fun m' => by
    have := integral_add_right_eq_self (μ := volume) (fun s : ℝ => f (m' + s * D) * D) x
    rw [lineIntegral, lineIntegral, ← this]
    refine integral_congr_ae (Eventually.of_forall fun s => ?_)
    simp only [ofReal_add]; congr 2; ring
  have hside : ∀ p, side (m + (x + y * I) * D) D p = side m D p - y := fun p => by
    rw [side, side, show (p - (m + (x + y * I) * D)) / D = (p - m) / D - (x + y * I) by field_simp; ring]
    simp
  set S : Set ℂ := {p | p ∈ L ∧ 0 < side m D p ∧ side m D p < y} with hS
  have hSf : S.Finite := hfin.subset fun p hp => ⟨hp.1, hp.2.2⟩
  have hsplit : {p | p ∈ L ∧ side (m + (x + y * I) * D) D p < 0} = {p | p ∈ L ∧ side m D p < 0} ∪ S := by
    ext p
    simp only [hside, mem_setOf_eq, mem_union, hS]
    constructor
    · rintro ⟨hp, h⟩
      rcases lt_or_gt_of_ne (h0 p hp) with h' | h'
      · exact Or.inl ⟨hp, h'⟩
      · exact Or.inr ⟨hp, h', by linarith⟩
    · rintro (⟨hp, h⟩ | ⟨hp, -, h⟩) <;> exact ⟨hp, by linarith⟩
  have hdisj : Disjoint {p | p ∈ L ∧ side m D p < 0} S := by
    rw [Set.disjoint_left]
    rintro p ⟨-, h⟩ ⟨-, h', -⟩
    exact lt_asymm h h'
  have key := lineIntegral_sub (S := hSf.toFinset) hD hy (fun p hp => (hSf.mem_toFinset.1 hp).2)
    (fun p hp => hm p (hSf.mem_toFinset.1 hp).1) (fun u hu0 hu1 hu => ha u hu0 hu1 fun hL => hu (hSf.mem_toFinset.2
      ⟨hL, lt_of_le_of_ne hu0 (h0 u hL).symm, lt_of_le_of_ne hu1 (h1 u hL)⟩)) hb
  rw [separatedIntegral, separatedIntegral, hsplit,
    finsum_mem_union hdisj (hfin.subset fun p hp => ⟨hp.1, hp.2.trans hy⟩) hSf, finsum_mem_eq_finite_toFinset_sum _ hSf,
    show m + (x + y * I) * D = m + y * I * D + x * D by ring, hx]
  linear_combination -key

end Complex.SeparatedContour
