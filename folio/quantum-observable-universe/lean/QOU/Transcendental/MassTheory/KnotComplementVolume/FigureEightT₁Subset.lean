import QOU.Transcendental.MassTheory.KnotComplementVolume.PlaceAtApplyOne

/-!
# `KnotComplementVolume`, step 3 of 9: `figureEightT₁_subset`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T2 figureEightT₁_subset
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **`T₁ = (∞, −ω, 0, 1)`**: the regular ideal tetrahedron over the triangle `0, 1, −ω`
(circumcentre `1/2 − (√3/6) i`, circumradius `1/√3`, first vertex at angle `π/6`). -/
noncomputable def figureEightT₁ : Set (Fin 3 → ℝ) :=
  placedIdealTet (placeAt ⟨1 / 2, -(Real.sqrt 3 / 6)⟩) (Real.pi / 6)
    (Real.pi / 3) (Real.pi / 3) (Real.pi / 3)

/-- **`T₁` lies below the real axis**: `cos(π/3) = 1/2` bounds the chord. -/
theorem figureEightT₁_subset : figureEightT₁ ⊆ {p | p 1 < 0} := by
  have sqrt_three_div_six : (Real.sqrt 3)⁻¹ * (1 / 2) = Real.sqrt 3 / 6 := by
    have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have hp : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
    field_simp
    nlinarith [h3]
  have mem_chordHalfplane_pi_div_two : ∀ {w : ℝ × ℝ},
      w ∈ chordHalfplane 1 (Real.pi / 2) (Real.pi / 3) → w.2 < 1 / 2 := fun hw => by
    simpa [chordHalfplane, Real.cos_pi_div_three] using hw
  rintro _ ⟨q, hq, rfl⟩
  have hqH := chimney_subset_upperHalfSpace _ _ hq
  have hb : (q 0, q 1) ∈ chordHalfplane 1 (Real.pi / 2) (Real.pi / 3) := by
    have := hq.1.1.1
    rwa [show Real.pi / 6 + Real.pi / 3 = Real.pi / 2 by ring] at this
  have h := mem_chordHalfplane_pi_div_two hb
  show poincareExt _ q 1 < 0
  rw [placeAt_apply_one _ hqH]
  have hp : 0 < (Real.sqrt 3)⁻¹ := inv_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
  have := mul_lt_mul_of_pos_left h hp
  rw [sqrt_three_div_six] at this
  simp only at this ⊢
  linarith

end QOU.Archimedean.KnotComplementVolume
