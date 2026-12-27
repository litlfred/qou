import QOU.Transcendental.QCalculus.ExtendedBloch.ZeroLiftBase

/-!
# The five-term relation over the upper half plane, and its lifts: `altSum_shift_zeroLift`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The change of the alternating sum under a covering transformation, at a base point. -/
theorem altSum_shift_zeroLift {x y : ℂ} (h : FTplus x y) (p q : Fin 5 → ℤ) :
    altSum (shift p q (zeroLift x y)) = cls (Real.pi * I / 2 *
      ((q 0 - q 2 + q 3 + p 4) * log x + (-q 1 + q 2 - q 3) * log y
        + (p 0 - q 3 + q 4) * log (1 - x) + (-p 1 + p 3 + q 3 - p 4 - q 4) * log (1 - y)
        + (p 2 - p 3 + p 4) * log (1 - y / x))) := by
  obtain ⟨hd, hs⟩ := zeroLift_base h
  have hz : ∀ i, five x y i ∈ rogersDomain := fun i => ⟨Or.inr (h.2 i).ne', Or.inl (h.2 i).ne'⟩
  have h1 : ∀ i, rog (shift p q (zeroLift x y) i) = rog (zeroLift x y i)
      + cls (Real.pi * I / 2 * (p i * log (1 - five x y i) + q i * log (five x y i))) :=
    fun i => by
      change rog (shiftPt (p i) (q i) (zeroPt (five x y i))) = rog (zeroPt (five x y i)) + _
      rw [rog_shift_zeroPt (hz i), rog_zeroPt (hz i), ← map_add]
      congr 1
      ring
  have e0 := congrFun hd 0
  have e1 := congrFun hd 1
  have e2 := congrFun hd 2
  have e3 := congrFun hd 3
  have e4 := congrFun hd 4
  change log (five x y 2) - (log y - log x) = 0 at e0
  change log (five x y 3) - (log y - log x + -log (1 - y) - -log (1 - x)) = 0 at e1
  change -log (1 - five x y 3) - (-log (1 - y / x) - -log (1 - y)) = 0 at e2
  change log (five x y 4) - (-log (1 - y) - -log (1 - x)) = 0 at e3
  change -log (1 - five x y 4) - (-log (1 - y / x) - -log (1 - y) - log x) = 0 at e4
  have h2 : altSum (shift p q (zeroLift x y)) = altSum (zeroLift x y) + cls (Real.pi * I / 2 *
      ((p 0 * log (1 - x) + q 0 * log x) - (p 1 * log (1 - y) + q 1 * log y)
        + (p 2 * log (1 - y / x) + q 2 * log (five x y 2))
        - (p 3 * log (1 - five x y 3) + q 3 * log (five x y 3))
        + (p 4 * log (1 - five x y 4) + q 4 * log (five x y 4)))) := by
    have hlin : ∀ k u₀ u₁ u₂ u₃ u₄ : ℂ, cls (k * (u₀ - u₁ + u₂ - u₃ + u₄))
        = cls (k * u₀) - cls (k * u₁) + cls (k * u₂) - cls (k * u₃) + cls (k * u₄) := by
      intro k u₀ u₁ u₂ u₃ u₄
      rw [← map_sub, ← map_add, ← map_sub, ← map_add]
      congr 1
      ring
    unfold altSum
    rw [h1, h1, h1, h1, h1, hlin]
    change _ = _ + (cls (Real.pi * I / 2 * (p 0 * log (1 - five x y 0) + q 0 * log (five x y 0)))
      - cls (Real.pi * I / 2 * (p 1 * log (1 - five x y 1) + q 1 * log (five x y 1)))
      + cls (Real.pi * I / 2 * (p 2 * log (1 - five x y 2) + q 2 * log (five x y 2))) - _ + _)
    abel
  rw [h2, hs, zero_add]
  congr 2
  linear_combination (q 2 : ℂ) * e0 - (q 3 : ℂ) * e1 + (p 3 : ℂ) * e2 + (q 4 : ℂ) * e3
    - (p 4 : ℂ) * e4

end ExtendedBloch
