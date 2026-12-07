import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.B4Pos

/-!
# `A4InterfaceMagnitude`, step 3 of 9: `b4_strictMono_on`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 b4_strictMono_on
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- **`b₄` is strictly INCREASING on the physical region** (the gate is exactly one
scalar; the required `m` is unique). -/
theorem b4_strictMono_on (m₁ m₂ : ℝ) (h1 : 0 < m₁) (h12 : m₁ < m₂)
    (hceil : 5 * m₂ ^ 2 < 1) : b4 m₁ < b4 m₂ := by
  obtain ⟨hdec, hpos2⟩ := detG_strictAnti m₁ m₂ h1 h12 hceil
  have hpos1 : 0 < detG m₁ := lt_trans hpos2 hdec
  have hlog : Real.log (detG m₂) < Real.log (detG m₁) := Real.log_lt_log hpos2 hdec
  unfold b4; linarith

/-! ### Surjectivity: the derived form reaches EVERY positive magnitude (⇒ not scope-(b)) -/

end QOU.MassTheory.A4InterfaceMagnitude
