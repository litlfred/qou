import QOU.MassTheory.FiveTwoUniversalClass
import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Turn

/-!
# The value of the extended class of `5₂` in `ℂ/π²ℤ`

`FiveTwoUniversalClass.ordered` is the extended class over every commutative ring `R` with an element `ε`,
`ε³ + ε² = 1`, and its logarithms are integers. The transcription to `ℂ` needs a homomorphism `φ : R → ℂ`
and one logarithm `ℓ` of `φ ε`. With `y = φ ε ^ 3` the value is `3 R(y; 3ℓ, 2ℓ) + π²/6`.

Archimedean step: T3 value_eq

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex ExtendedBloch QOU.Core.ExtendedBlochRing QOU.Archimedean.FiveTwoUniversalClass

variable {R : Type*} [CommRing R] {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (φ : R →+* ℂ)

/-- The complex point of `φ` and the logarithm `ℓ`. -/
noncomputable def complexPoint {ℓ : ℂ} (hℓ : exp ℓ = φ ε) :
    Hom (powLog (unitEps h) (signs R)) complexLog :=
  point h (show signs ℂ ≤ complexLog.sgn from le_refl (signs ℂ)) φ hℓ

/-- The flattening `[y; 3ℓ, 2ℓ]` of one tetrahedron at the complex point. -/
noncomputable def complexTile {ℓ : ℂ} (hℓ : exp ℓ = φ ε) : Flat complexLog :=
  tile h (show signs ℂ ≤ complexLog.sgn from le_refl (signs ℂ)) φ hℓ

/-- **The value of the class in `ℂ/π²ℤ`.** -/
theorem value_eq {ℓ : ℂ} (hℓ : exp ℓ = φ ε) (hy : (φ ε ^ 3).im ≠ 0) :
    ringRogers (map (complexPoint h φ hℓ) (ordered h)) =
      3 • flatRogers (complexTile h φ hℓ) +
        ExtendedBloch.cls ((Real.pi : ℂ) ^ 2 / 6) := by
  have e : ∀ t, ringRogers (ExtPre.of t) = flatRogers t := fun t => ExtPre.lift_of _ _ _
  have tz : (complexTile h φ hℓ).z = φ ε ^ 3 := tile_z h _ φ _
  have tf : (complexTile h φ hℓ).f = (2 : ℤ) • ℓ := rfl
  have m : map (complexPoint h φ hℓ) (ordered h) = 2 • ExtPre.of (complexTile h φ hℓ) +
      ExtPre.of ((complexTile h φ hℓ).turn neg_one_mem_signs) := map_ordered h _ φ _
  have hf : exp (complexTile h φ hℓ).f =
      1 - (complexTile h φ hℓ).z := by
    rw [tf, tz, ← map_eq h φ, two_zsmul, exp_add, hℓ, sq]
  rw [m, map_add, map_nsmul, e, e, flatRogers_turn (by rwa [tz]) hf]
  abel

end QOU.Archimedean.FiveTwoExtendedClass
