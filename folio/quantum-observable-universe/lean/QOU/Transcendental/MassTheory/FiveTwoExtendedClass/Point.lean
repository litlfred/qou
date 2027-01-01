import QOU.MassTheory.FiveTwoUniversalClass
import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Mirror

/-!
# The extended class of `5₂` at a complex point

`FiveTwoUniversalClass.flatSol` gives a flattening of `5₂` over every commutative ring `R` with an element
`ε`, `ε³ + ε² = 1`, and its logarithms are integers. A homomorphism `φ : R → ℂ` and one complex number `ℓ`
with `exp ℓ = φ ε` carry it to the complex numbers (`point`). So the transcription to `ℂ` needs one
logarithm.

* `value_eq`: the value of the class in `ℂ/π²ℤ` is `3 R(y; 3ℓ, 2ℓ) + π²/6`, with `y = φ ε ^ 3`.
* `mirror_ordered`: **the mirror image of the class at `(φ, ℓ)` is the same class over `R`, with the sign
  `−1`, at the conjugate point.**

Archimedean step: T2 point

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex ExtendedBloch QOU.Core.ExtendedBlochRing QOU.Archimedean.FiveTwoUniversalClass
  QOU.Archimedean.UniversalGluingRing ComplexConjugate

noncomputable section

variable {R : Type*} [CommRing R] {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0)

/-- The units with square one. -/
def signs (R : Type*) [CommRing R] : Subgroup Rˣ := (powMonoidHom 2 : Rˣ →* Rˣ).ker

theorem neg_one_mem : (-1 : Rˣ) ∈ signs R := by
  refine MonoidHom.mem_ker.2 ?_
  change (-1 : Rˣ) ^ 2 = 1
  exact neg_one_sq

/-- **The extended class of `5₂` over `R`**, with integer logarithms in units of `log ε` and with the
labels of SnapPy. -/
def ordered : ExtPre (powLog (unitEps h) (signs R)) := orderedClass neg_one_mem (flatSol h (signs R))

theorem ordered_mem : ordered h ∈ ExtBloch (powLog (unitEps h) (signs R)) := orderedClass_mem _ _

/-- **A complex point**: a homomorphism `φ : R → ℂ` and a logarithm of `φ ε`. -/
def point (φ : R →+* ℂ) {ℓ : ℂ} (hℓ : exp ℓ = φ ε) : Hom (powLog (unitEps h) (signs R)) complexLog where
  ring := φ
  log := zmultiplesHom ℂ ℓ
  ex_log n := by
    have e : Units.map (φ : R →* ℂ) (unitEps h) = Units.mk0 (exp ℓ) (exp_ne_zero ℓ) :=
      Units.ext hℓ.symm
    refine ⟨1, one_mem _, ?_⟩
    rw [one_mul, zmultiplesHom_apply, map_zsmul, toMul_zsmul, powLog, zmultiplesHom_apply, toMul_zsmul,
      toMul_ofMul]
    change ((Units.mk0 (exp ℓ) (exp_ne_zero ℓ) ^ n : ℂˣ) : ℂ) =
      ((Units.map (φ : R →* ℂ) (unitEps h ^ n) : ℂˣ) : ℂ)
    rw [map_zpow, e]
  sgn_le s hs := by
    refine MonoidHom.mem_ker.2 ?_
    change (Units.map _ s) ^ 2 = 1
    rw [← map_pow, show s ^ 2 = 1 from MonoidHom.mem_ker.1 hs, map_one]

variable (φ : R →+* ℂ) {ℓ : ℂ} (hℓ : exp ℓ = φ ε)

/-- The flattening of one tetrahedron at a point: `[y; 3ℓ, 2ℓ]`. -/
def tile : Flat complexLog := (point h φ hℓ).flat ((flatSol h (signs R)).flat 0)

theorem tile_z : (tile h φ hℓ).z = φ ε ^ 3 := by
  change φ ((unitEps h ^ 3 : Rˣ) : R) = _
  rw [unitEps_pow, map_pow]

theorem tile_e : (tile h φ hℓ).e = 3 * ℓ := by
  change zmultiplesHom ℂ ℓ 3 = _
  rw [zmultiplesHom_apply, zsmul_eq_mul]; norm_num

theorem tile_f : (tile h φ hℓ).f = 2 * ℓ := by
  change zmultiplesHom ℂ ℓ 2 = _
  rw [zmultiplesHom_apply, zsmul_eq_mul]; norm_num

theorem exp_tile_f : exp (tile h φ hℓ).f = 1 - (tile h φ hℓ).z := by
  rw [tile_f, tile_z, two_mul, exp_add, hℓ]
  have h1 := congrArg φ h
  simp only [map_sub, map_add, map_pow, map_one, map_zero] at h1
  linear_combination h1

/-- The class at a point. -/
theorem map_ordered : map (point h φ hℓ) (ordered h) =
    ExtPre.of (tile h φ hℓ) + ExtPre.of (tile h φ hℓ) +
      ExtPre.of ((tile h φ hℓ).turn neg_one_mem_sgn) := by
  have e : ordered h = ExtPre.of ((flatSol h (signs R)).flat 0) +
      ExtPre.of ((flatSol h (signs R)).flat 2) +
      ExtPre.of (((flatSol h (signs R)).flat 1).turn neg_one_mem) := rfl
  rw [e, map_add, map_add, map_of, map_of, map_of]
  refine congrArg (_ + ExtPre.of ·) (Flat.ext ?_ ?_ ?_)
  · change φ (Ring.inverse (1 - ((unitEps h ^ 3 : Rˣ) : R))) =
      Ring.inverse (1 - φ ((unitEps h ^ 3 : Rˣ) : R))
    have hu : IsUnit (1 - ((unitEps h ^ 3 : Rˣ) : R)) := ((flatSol h (signs R)).flat 1).hf.isUnit
    rw [QOU.Core.ExtendedBlochRing.map_ringInverse φ hu, map_sub, map_one]
  · exact map_neg (zmultiplesHom ℂ ℓ) _
  · exact map_sub (zmultiplesHom ℂ ℓ) _ _

/-- **The value of the class in `ℂ/π²ℤ`.** -/
theorem value_eq (hy : (φ ε ^ 3).im ≠ 0) : ringRogers (map (point h φ hℓ) (ordered h)) =
    3 • flatRogers (tile h φ hℓ) + ExtendedBloch.cls ((Real.pi : ℂ) ^ 2 / 6) := by
  have e : ∀ t, ringRogers (ExtPre.of t) = flatRogers t := fun t => ExtPre.lift_of _ _ _
  rw [map_ordered, map_add, map_add, e, e,
    flatRogers_turn (by rwa [tile_z]) (exp_tile_f h φ hℓ)]
  abel

include hℓ in
/-- The conjugate point. -/
theorem exp_conj_point : exp (conj ℓ) = ((starRingEnd ℂ).comp φ) ε := by
  rw [exp_conj, hℓ]; rfl

/-- **The mirror image is the same class over `R`, with the opposite sign, at the conjugate point.** -/
theorem mirror_ordered : mirror (map (point h φ hℓ) (ordered h)) =
    -map (point h ((starRingEnd ℂ).comp φ) (exp_conj_point φ hℓ)) (ordered h) := by
  have e : conjHom.comp (point h φ hℓ) = point h ((starRingEnd ℂ).comp φ) (exp_conj_point φ hℓ) := by
    have h1 : (starRingEnd ℂ).toAddMonoidHom.comp (zmultiplesHom ℂ ℓ) = zmultiplesHom ℂ (conj ℓ) := by
      ext; simp
    unfold Hom.comp point conjHom
    simp only [h1]
  rw [mirror, AddMonoidHom.neg_apply, ← e, map_comp]
  rfl

end

end QOU.Archimedean.FiveTwoExtendedClass
