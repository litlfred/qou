import QOU.Transcendental.MassTheory.OrthoschemeLambdaSum.DisjointWedgeAtWrap

/-!
# `OrthoschemeLambdaSum`, step 6 of 7: `hypVolume_chimney_union₃`

Split from `QOU.Transcendental.MassTheory.OrthoschemeLambdaSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeLambdaSum.lean`.

Archimedean step: T3 hypVolume_chimney_union₃
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The Λ-sum for three pairwise-disjoint wedges.**

Nothing here says the union is a triangle; the geometry lives entirely in the
disjointness hypotheses and in whatever supplies the three axes. -/
theorem hypVolume_chimney_union₃ {R θ₁ ψ₁ θ₂ ψ₂ θ₃ ψ₃ : ℝ} (hR : 0 < R)
    (h₁0 : 0 < ψ₁) (h₁ : ψ₁ < π / 2) (h₂0 : 0 < ψ₂) (h₂ : ψ₂ < π / 2)
    (h₃0 : 0 < ψ₃) (h₃ : ψ₃ < π / 2)
    (d₁₂ : Disjoint (wedgeAt R θ₁ ψ₁) (wedgeAt R θ₂ ψ₂))
    (d₁₃ : Disjoint (wedgeAt R θ₁ ψ₁) (wedgeAt R θ₃ ψ₃))
    (d₂₃ : Disjoint (wedgeAt R θ₂ ψ₂) (wedgeAt R θ₃ ψ₃)) :
    hypVolume (chimney (wedgeAt R θ₁ ψ₁ ∪ wedgeAt R θ₂ ψ₂ ∪ wedgeAt R θ₃ ψ₃) R)
      = ENNReal.ofReal (Lob ψ₁ + Lob ψ₂ + Lob ψ₃) := by
  have m₁ := measurableSet_wedgeAt R θ₁ ψ₁
  have m₂ := measurableSet_wedgeAt R θ₂ ψ₂
  have m₃ := measurableSet_wedgeAt R θ₃ ψ₃
  have hsub : ∀ w ∈ wedgeAt R θ₁ ψ₁ ∪ wedgeAt R θ₂ ψ₂ ∪ wedgeAt R θ₃ ψ₃,
      w.1 ^ 2 + w.2 ^ 2 < R ^ 2 := by
    rintro w ((hw | hw) | hw)
    · exact wedgeAt_subset_disk h₁0 h₁ w hw
    · exact wedgeAt_subset_disk h₂0 h₂ w hw
    · exact wedgeAt_subset_disk h₃0 h₃ w hw
  rw [hypVolume_chimney_of_subset_disk ((m₁.union m₂).union m₃) hsub,
    lintegral_union m₃ (Set.disjoint_union_left.mpr ⟨d₁₃, d₂₃⟩),
    lintegral_union m₂ d₁₂,
    lintegral_wedgeAt hR h₁0 h₁, lintegral_wedgeAt hR h₂0 h₂,
    lintegral_wedgeAt hR h₃0 h₃]
  have n₁ := Lob_nonneg_of_lt_pi_div_two h₁0 h₁
  have n₂ := Lob_nonneg_of_lt_pi_div_two h₂0 h₂
  have n₃ := Lob_nonneg_of_lt_pi_div_two h₃0 h₃
  rw [← ENNReal.ofReal_add n₁ n₂, ← ENNReal.ofReal_add (by linarith) n₃]

/-! ### 4. Milnor's configuration

The three wedges his circumcentre subdivision produces from a triangle
inscribed in the circle of radius `R` with inscribed angles `(α, β, γ)`.

The axes and half-angles are read off the inscribed-angle theorem: the side
opposite the vertex with inscribed angle `α` subtends the CENTRAL angle `2α`,
so the wedge on that side has half-angle `α` and its axis points at that
side's midpoint.  Starting the first vertex at `t`, the three wedges occupy
the consecutive angular ranges

    [t, t+2γ],  [t+2γ, t+2γ+2α],  [t+2γ+2α, t+2γ+2α+2β = t+2π],

which is why `α + β + γ = π` is what closes the circle. -/

end QOU.Archimedean.HyperbolicVolume
