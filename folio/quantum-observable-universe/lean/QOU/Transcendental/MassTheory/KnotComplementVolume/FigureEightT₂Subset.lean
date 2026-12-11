import QOU.Transcendental.MassTheory.KnotComplementVolume.FigureEightT₁Subset

/-!
# `KnotComplementVolume`, step 4 of 9: `figureEightT₂_subset`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T2 figureEightT₂_subset
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **`T₂ = (∞, −1, 0, ω)`**: the regular ideal tetrahedron over the triangle `−1, 0, ω`
(circumcentre `−1/2 + (√3/6) i`, first vertex at angle `π/2`). -/
noncomputable def figureEightT₂ : Set (Fin 3 → ℝ) :=
  placedIdealTet (placeAt ⟨-(1 / 2), Real.sqrt 3 / 6⟩) (Real.pi / 2)
    (Real.pi / 3) (Real.pi / 3) (Real.pi / 3)

/-- **`T₂` lies above the real axis.** -/
theorem figureEightT₂_subset : figureEightT₂ ⊆ {p | 0 < p 1} := by
  have sqrt_three_div_six : (Real.sqrt 3)⁻¹ * (1 / 2) = Real.sqrt 3 / 6 := by
    have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have hp : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
    field_simp
    nlinarith [h3]
  have mem_chordHalfplane_three_pi_div_two : ∀ {w : ℝ × ℝ},
      w ∈ chordHalfplane 1 (Real.pi / 2 + Real.pi) (Real.pi / 3) → -(1 / 2) < w.2 := fun hw => by
    simp [chordHalfplane, Real.cos_pi_div_three, Real.cos_add_pi, Real.sin_add_pi] at hw
    linarith
  rintro _ ⟨q, hq, rfl⟩
  have hqH := chimney_subset_upperHalfSpace _ _ hq
  have hb : (q 0, q 1) ∈ chordHalfplane 1 (Real.pi / 2 + Real.pi) (Real.pi / 3) := by
    have := hq.1.1.2
    rwa [show Real.pi / 2 + 2 * (Real.pi / 3) + Real.pi / 3 = Real.pi / 2 + Real.pi by ring]
      at this
  have h := mem_chordHalfplane_three_pi_div_two hb
  show 0 < poincareExt _ q 1
  rw [placeAt_apply_one _ hqH]
  have hp : 0 < (Real.sqrt 3)⁻¹ := inv_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
  have := mul_lt_mul_of_pos_left h hp
  rw [mul_neg, sqrt_three_div_six] at this
  simp only at this ⊢
  linarith

end QOU.Archimedean.KnotComplementVolume
