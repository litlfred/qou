import QOU.Transcendental.LayeredGluing.Whitehead.Critical
import QOU.Transcendental.HyperbolicVolume.Angled.CriticalStrictMax
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPiDivTwo

/-!
# LayeredGluing: the volume of the Whitehead link complement

* `whitehead_volume`: the hyperbolic volume is `8 Λ(π/4)`, that of the regular ideal octahedron, and only the angles of that octahedron reach it.
  (The `IsGreatest` conjunct is definitionally `FoldedVolume.IsFoldedVolume whitehead (8 * Lob (Real.pi / 4))`.)

Archimedean step: T3 `whitehead_volume`

-- Ref: [thurston1978] The geometry and topology of three-manifolds, chapter 3.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.AngledGluing QOU.HyperbolicVolume.Angled BlochWignerLobachevsky

/-- **The hyperbolic volume of the Whitehead link complement is that of the regular ideal octahedron**, and only these angles reach it. -/
theorem whitehead_volume : IsGreatest (volume '' {q | IsAngled (folded whitehead) Real.pi q}) (8 * Lob (Real.pi / 4)) ∧
    ∀ q, IsAngled (folded whitehead) Real.pi q → q ≠ octAngle (Real.pi / 4) → volume q < 8 * Lob (Real.pi / 4) := by
  have hv : volume (octAngle (Real.pi / 4)) = 8 * Lob (Real.pi / 4) := by
    have h2 : Real.pi / 4 + Real.pi / 4 = Real.pi / 2 := by ring
    rw [volume, Fintype.sum_prod_type]
    simp only [Fin.sum_univ_three, octAngle, Matrix.cons_val, h2, Lob_pi_div_two, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    ring
  have key := fun q hq hne => hv ▸ volume_lt_of_isCritical (q := q) whitehead_critical.1 whitehead_critical.2 hq hne
  refine ⟨⟨⟨_, whitehead_critical.1, hv⟩, ?_⟩, key⟩
  rintro _ ⟨q, hq, rfl⟩
  by_cases h : q = octAngle (Real.pi / 4)
  · rw [h, hv]
  · exact (key q hq h).le

end QOU.Core.LayeredGluing
