import Mathlib.Tactic

/-!
# Nucleon cell and strand size as contact balls (n − p EM term)

Issue #11082; beans `qou-tcl1`, `qou-tcl3`. Pre-registration and probe:
`computations/probes/np_em_cell_and_strand/`.

H-cell (`QOU.Nuclear.NucleonEMSharedCell.SharedCellCoulomb`) makes the nucleon the volume a
nucleon owns on the nucleus size law. On the FCC lattice of bond `d` that volume is `d³/√2`.
This file states the **contact hypothesis** — the nucleon is the ball of radius `d/2` touching
its neighbours, and its three strands are equal balls touching each other and the nucleon
sphere — as a class with **no instance**, and proves what follows from it.

Everything is over a generic commutative ring (§7c) in which `2`, `3` (and `5`) are units:
`√2`, `√3` and `π` enter as elements `s`, `w`, `p` with `s² = 2`, `w² = 3`, `p` a unit. No measured value enters.

**Proved (unconditional algebra):**
* `contact_ball_cube`: if the cell ball `(4p/3)·Rc³` has volume `d³/s` and `Rn = d/2`, then
  `Rn³ = (p·s/6)·Rc³` — the FCC packing fraction `π/(3√2)`.
* `three_in_one`: `(2w − 3)·(1 + 2/w) = 1`; three touching balls of radius `r` inside a sphere of
  radius `R` have `r = (2w − 3)·R`.
* `contact_strand_energy`: with `Δ(Σ_{a<b} Q_aQ_b) = Δ(ΣQ²) = −1/3`, uniform contact balls of
  radius `r` (pair integral `1/(2r)`, self integral `6/(5r)`) give `−(11/30)/r`.
-/

namespace QOU.Nuclear.NucleonContactGeometry

variable {R : Type*} [CommRing R]

local notation "inv" => Ring.inverse

omit [CommRing R] in
private lemma inv_inv_unit {R : Type*} [CommRing R] {a : R} (ha : IsUnit a) :
    Ring.inverse (Ring.inverse a) = a := by
  obtain ⟨v, rfl⟩ := ha; rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]

/-- FCC contact ball: a ball of radius `d/2` on a site whose cell volume is `d³/s` (`s = √2`)
fills `p·s/6 = π/(3√2)` of the volume-equivalent cell ball. Division is `Ring.inverse`; `2`, `3`
and `p` are units. -/
theorem contact_ball_cube (p s d Rc Rn : R) (hp : IsUnit p) (h2 : IsUnit (2 : R))
    (h3 : IsUnit (3 : R)) (hs : s ^ 2 = 2)
    (hvol : 4 * p * inv 3 * Rc ^ 3 = d ^ 3 * inv s) (hn : Rn = d * inv 2) :
    Rn ^ 3 = p * s * inv 6 * Rc ^ 3 := by
  have hsu : IsUnit s := (isUnit_pow_iff two_ne_zero).mp (hs ▸ h2)
  have h6 : IsUnit (6 : R) := by rw [show (6 : R) = 2 * 3 by norm_num]; exact h2.mul h3
  have ep := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e6 := Ring.mul_inverse_cancel _ h6
  have es := Ring.mul_inverse_cancel _ hsu
  have hpR : 4 * (p * Rc ^ 3) = 3 * d ^ 3 * inv s := by
    linear_combination 3 * hvol - 4 * p * Rc ^ 3 * e3
  subst hn
  linear_combination (-(s * inv 6 * inv 2 ^ 2)) * hpR + (-(inv 2 ^ 3 * d ^ 3)) * e6 +
    (3 * inv 6 * inv 2 ^ 2 * d ^ 3 + p * s * inv 6 * Rc ^ 3 * (2 * inv 2 + 1)) * e2 +
    (-(3 * inv 6 * inv 2 ^ 2 * d ^ 3)) * es

/-- The packing fraction is the same number written two ways: `p·s/6 = p/(3·s)`. -/
theorem packing_two_forms (p s : R) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (hs : s ^ 2 = 2) : p * s * inv 6 = p * inv (3 * s) := by
  have hsu : IsUnit s := (isUnit_pow_iff two_ne_zero).mp (hs ▸ h2)
  have h6 : IsUnit (6 : R) := by rw [show (6 : R) = 2 * 3 by norm_num]; exact h2.mul h3
  rw [Ring.mul_inverse_rev]
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e6 := Ring.mul_inverse_cancel _ h6
  have es := Ring.mul_inverse_cancel _ hsu
  · linear_combination (3*p*Ring.inverse 3*Ring.inverse 6*Ring.inverse s) * hs
      + (-p*(s*Ring.inverse 6
      + 6*Ring.inverse 3*Ring.inverse 6*Ring.inverse s - Ring.inverse 3*Ring.inverse s)) * e3
      + (3*p*Ring.inverse 3*(s^2*Ring.inverse 6*Ring.inverse s - s*Ring.inverse 6
      + Ring.inverse 3*Ring.inverse s)) * e6 + (-18*s*p*Ring.inverse 3*Ring.inverse 6^2) * es

/-- Three equal balls touching each other and a sphere: radius ratio `2√3 − 3`. -/
theorem three_in_one (w : R) (h3 : IsUnit (3 : R)) (hw : w ^ 2 = 3) :
    (2 * w - 3) * (1 + 2 * inv w) = 1 := by
  have hwu : IsUnit w := (isUnit_pow_iff two_ne_zero).mp (hw ▸ h3)
  have ew := Ring.mul_inverse_cancel _ hwu
  · linear_combination (2*Ring.inverse w) * hw + (-2*(w - 2)) * ew

/-- The geometric fact behind `three_in_one`: centres on a triangle of side `2r` have
circumradius `2r/w`, and touching the outer sphere means `R = r + 2r/w`. -/
theorem three_in_one_radius (w r Rn : R) (h3 : IsUnit (3 : R)) (hw : w ^ 2 = 3)
    (hR : Rn = r + 2 * r * inv w) :
    r = (2 * w - 3) * Rn := by
  rw [hR]
  linear_combination (-r) * three_in_one w h3 hw

/-- n − p EM energy of three uniform contact balls of radius `r`, in units `αħc`. -/
theorem contact_strand_energy (r : R) (hr : IsUnit r) (h2 : IsUnit (2 : R))
    (h3 : IsUnit (3 : R)) (h5 : IsUnit (5 : R)) :
    (-inv 3) * inv (2 * r) + (-inv 3) * (inv 2 * (6 * inv (5 * r))) = -(11 * inv 30) * inv r := by
  have h30 : IsUnit (30 : R) := by
    rw [show (30 : R) = 2 * 3 * 5 by norm_num]; exact (h2.mul h3).mul h5
  rw [Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  have er := Ring.mul_inverse_cancel _ hr
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e5 := Ring.mul_inverse_cancel _ h5
  have e30 := Ring.mul_inverse_cancel _ h30
  · linear_combination (Ring.inverse r*(6*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5
      + Ring.inverse 2*Ring.inverse 3 - 11*Ring.inverse 30)) * er
      + (-r*Ring.inverse r^2*(330*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5*Ring.inverse 30
      - 6*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5 - Ring.inverse 2*Ring.inverse 3
      + 11*Ring.inverse 30)) * e2
      + (-2*r*Ring.inverse r^2*Ring.inverse 2*(330*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5*
      Ring.inverse 30 - 6*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5
      - Ring.inverse 2*Ring.inverse 3 + 11*Ring.inverse 30)) * e3
      + (-6*r*Ring.inverse r^2*Ring.inverse 2*Ring.inverse 3*(180*Ring.inverse 2*Ring.inverse 3*
      Ring.inverse 5*Ring.inverse 30 - 6*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5
      - Ring.inverse 2*Ring.inverse 3 + 11*Ring.inverse 30)) * e5
      + (30*r*Ring.inverse r^2*Ring.inverse 2^2*Ring.inverse 3^2*Ring.inverse 5*(6*Ring.inverse 5
      + 1)) * e30

/-- The self:pair integral ratio of a uniform ball is `12/5`, at any radius. -/
theorem contact_self_pair_ratio (r : R) (hr : IsUnit r) (h2 : IsUnit (2 : R))
    (h5 : IsUnit (5 : R)) : (6 * inv (5 * r)) * inv (inv (2 * r)) = 12 * inv 5 := by
  rw [inv_inv_unit (h2.mul hr), Ring.mul_inverse_rev]
  have er := Ring.mul_inverse_cancel _ hr
  have e5 := Ring.mul_inverse_cancel _ h5
  · linear_combination (12*Ring.inverse 5) * er

/-- **Contact hypothesis** (conjecture; no instance). The nucleon charge sits on the FCC contact
ball of its site (`Rn = d/2`), the cell ball `Rc` has the site volume `d³/s`, and the three
strands are equal uniform balls of radius `rs` touching each other and the nucleon sphere.
Over a commutative ring in which `2`, `3` and `p` are units (division is `Ring.inverse`). -/
class NucleonContactBall (R : Type*) [CommRing R] where
  p : R
  s : R
  w : R
  d : R
  Rc : R
  Rn : R
  rs : R
  p_unit : IsUnit p
  two_unit : IsUnit (2 : R)
  three_unit : IsUnit (3 : R)
  s_sq : s ^ 2 = 2
  w_sq : w ^ 2 = 3
  cell_volume : 4 * p * Ring.inverse 3 * Rc ^ 3 = d ^ 3 * Ring.inverse s
  nucleon_contact : Rn = d * Ring.inverse 2
  strand_contact : Rn = rs + 2 * rs * Ring.inverse w

/-- Under the contact hypothesis the nucleon is `π/(3√2)` of its cell by volume, and the
strand radius is `2√3 − 3` of the nucleon radius. -/
theorem contact_consequences [h : NucleonContactBall R] :
    h.Rn ^ 3 = h.p * inv (3 * h.s) * h.Rc ^ 3 ∧ h.rs = (2 * h.w - 3) * h.Rn := by
  refine ⟨?_, three_in_one_radius h.w h.rs h.Rn h.three_unit h.w_sq h.strand_contact⟩
  rw [← packing_two_forms h.p h.s h.two_unit h.three_unit h.s_sq]
  exact contact_ball_cube h.p h.s h.d h.Rc h.Rn h.p_unit h.two_unit h.three_unit h.s_sq
    h.cell_volume h.nucleon_contact

end QOU.Nuclear.NucleonContactGeometry
