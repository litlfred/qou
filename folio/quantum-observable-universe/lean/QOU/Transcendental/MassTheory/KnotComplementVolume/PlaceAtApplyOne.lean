import QOU.Transcendental.MassTheory.KnotComplementVolume.OmegaSqAdd

/-!
# `KnotComplementVolume`, step 2 of 9: `placeAt_apply_one`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T2 placeAt_apply_one
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **Riley's holonomy of `4₁`**, a homomorphism from the knot group to `SL(2, ℂ)`: the
relation holds in `SL(2, ℂ)` (`figureEight_relation`, at `ω² + ω + 1 = 0`). -/
noncomputable def rileyHolonomy₄₁ : figureEightKnotGroup →* SL2C :=
  QOU.Core.RileyKnotGroups.rileyHolonomy₄₁Of omega_sq_add

/-- **Riley's group `Γ₄₁ ≤ SL(2, ℂ)`**, the image of the figure-eight knot group. -/
noncomputable def rileyGroup₄₁ : Subgroup SL2C := rileyHolonomy₄₁.range

instance : Countable rileyGroup₄₁ := by
  haveI := countable_presentedGroup ({figureEightRelator} : Set (FreeGroup (Fin 2)))
  have : Countable (Set.range rileyHolonomy₄₁) := (Set.countable_range _).to_subtype
  exact this

/-- The placement `z ↦ r z + m`, `r = 1/√3`, as `T(m) Δ(c, c⁻¹)` with `c² = r`. -/
noncomputable def placeAt (m : ℂ) : SL2C :=
  ⟨translation m * diagonal ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ) ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ)⁻¹,
    by
      have hc : ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ) ≠ 0 := by
        have : 0 < Real.sqrt (Real.sqrt 3) := Real.sqrt_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
        exact_mod_cast (inv_pos.mpr this).ne'
      rw [Matrix.det_mul, det_translation, det_diagonal (mul_inv_cancel₀ hc), one_mul]⟩

/-- The second coordinate of `placeAt m · q`: `Im m + q₁/√3`. -/
theorem placeAt_apply_one (m : ℂ) {q : Fin 3 → ℝ} (hq : q ∈ upperHalfSpace) :
    poincareExt (placeAt m : Matrix (Fin 2) (Fin 2) ℂ) q 1 = m.im + (Real.sqrt 3)⁻¹ * q 1 := by
  have hs : 0 < Real.sqrt (Real.sqrt 3) := Real.sqrt_pos.mpr (Real.sqrt_pos.mpr (by norm_num))
  have hc : ((Real.sqrt (Real.sqrt 3))⁻¹ : ℂ) ≠ 0 := by exact_mod_cast (inv_pos.mpr hs).ne'
  show poincareExt (translation m * QOU.Core.MobiusDivisionRing.diagonal _ _) q 1 = _
  rw [poincareExt_mul (det_translation m) (det_diagonal (mul_inv_cancel₀ hc)) hq, poincareExt_diagonal hc,
    poincareExt_translation]
  simp only [Pi.add_apply]
  rw [diagMap_apply]
  have h2 : (Real.sqrt (Real.sqrt 3))⁻¹ ^ 2 = (Real.sqrt 3)⁻¹ := by
    rw [inv_pow, Real.sq_sqrt (Real.sqrt_nonneg 3)]
  simp [QOU.Core.QuaternionPoincare.HorizontalEmbedding.horiz, ← Complex.ofReal_inv, h2]

end QOU.Archimedean.KnotComplementVolume
