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

Everything is over a generic field: `√2`, `√3` and `π` enter as elements `s`, `w`, `p` with
`s² = 2`, `w² = 3`, `p ≠ 0`. No measured value enters.

**Proved (unconditional algebra):**
* `contact_ball_cube`: if the cell ball `(4p/3)·Rc³` has volume `d³/s` and `Rn = d/2`, then
  `Rn³ = (p·s/6)·Rc³` — the FCC packing fraction `π/(3√2)`.
* `three_in_one`: `(2w − 3)·(1 + 2/w) = 1`; three touching balls of radius `r` inside a sphere of
  radius `R` have `r = (2w − 3)·R`.
* `contact_strand_energy`: with `Δ(Σ_{a<b} Q_aQ_b) = Δ(ΣQ²) = −1/3`, uniform contact balls of
  radius `r` (pair integral `1/(2r)`, self integral `6/(5r)`) give `−(11/30)/r`.
-/

namespace QOU.Nuclear.NucleonContactGeometry

variable {R : Type*} [Field R] [CharZero R]

/-- FCC contact ball: a ball of radius `d/2` on a site whose cell volume is `d³/s` (`s = √2`)
fills `p·s/6 = π/(3√2)` of the volume-equivalent cell ball. -/
theorem contact_ball_cube (p s d Rc Rn : R) (hp : p ≠ 0) (hs : s ^ 2 = 2)
    (hvol : 4 * p / 3 * Rc ^ 3 = d ^ 3 / s) (hn : Rn = d / 2) :
    Rn ^ 3 = p * s / 6 * Rc ^ 3 := by
  have hs0 : s ≠ 0 := by
    rintro rfl; norm_num at hs
  have hRc : Rc ^ 3 = 3 * d ^ 3 / (4 * p * s) := by
    field_simp at hvol ⊢; linear_combination hvol
  rw [hn, hRc]
  field_simp
  ring

/-- The packing fraction is the same number written two ways: `p·s/6 = p/(3·s)`. -/
theorem packing_two_forms (p s : R) (hs : s ^ 2 = 2) : p * s / 6 = p / (3 * s) := by
  have hs0 : s ≠ 0 := by
    rintro rfl; norm_num at hs
  field_simp
  linear_combination (3 * p) * hs

/-- Three equal balls touching each other and a sphere: radius ratio `2√3 − 3`. -/
theorem three_in_one (w : R) (hw : w ^ 2 = 3) : (2 * w - 3) * (1 + 2 / w) = 1 := by
  have hw0 : w ≠ 0 := by
    rintro rfl; norm_num at hw
  field_simp
  linear_combination 2 * hw

/-- The geometric fact behind `three_in_one`: centres on a triangle of side `2r` have
circumradius `2r/w`, and touching the outer sphere means `R = r + 2r/w`. -/
theorem three_in_one_radius (w r Rn : R) (hw : w ^ 2 = 3) (hR : Rn = r + 2 * r / w) :
    r = (2 * w - 3) * Rn := by
  rw [hR]
  have := three_in_one w hw
  calc r = r * ((2 * w - 3) * (1 + 2 / w)) := by rw [this, mul_one]
    _ = (2 * w - 3) * (r + 2 * r / w) := by ring

/-- n − p EM energy of three uniform contact balls of radius `r`, in units `αħc`. -/
theorem contact_strand_energy (r : R) (hr : r ≠ 0) :
    (-1 / 3 : R) * (1 / (2 * r)) + (-1 / 3) * ((1 / 2) * (6 / (5 * r))) = -(11 / 30) / r := by
  field_simp
  ring

/-- The self:pair integral ratio of a uniform ball is `12/5`, at any radius. -/
theorem contact_self_pair_ratio (r : R) (hr : r ≠ 0) : (6 / (5 * r)) / (1 / (2 * r)) = 12 / 5 := by
  field_simp
  ring

/-- **Contact hypothesis** (conjecture; no instance). The nucleon charge sits on the FCC contact
ball of its site (`Rn = d/2`), the cell ball `Rc` has the site volume `d³/s`, and the three
strands are equal uniform balls of radius `rs` touching each other and the nucleon sphere. -/
class NucleonContactBall (R : Type*) [Field R] [CharZero R] where
  p : R
  s : R
  w : R
  d : R
  Rc : R
  Rn : R
  rs : R
  p_ne : p ≠ 0
  s_sq : s ^ 2 = 2
  w_sq : w ^ 2 = 3
  cell_volume : 4 * p / 3 * Rc ^ 3 = d ^ 3 / s
  nucleon_contact : Rn = d / 2
  strand_contact : Rn = rs + 2 * rs / w

/-- Under the contact hypothesis the nucleon is `π/(3√2)` of its cell by volume, and the
strand radius is `2√3 − 3` of the nucleon radius. -/
theorem contact_consequences [h : NucleonContactBall R] :
    h.Rn ^ 3 = h.p / (3 * h.s) * h.Rc ^ 3 ∧ h.rs = (2 * h.w - 3) * h.Rn := by
  refine ⟨?_, three_in_one_radius h.w h.rs h.Rn h.w_sq h.strand_contact⟩
  rw [← packing_two_forms h.p h.s h.s_sq]
  exact contact_ball_cube h.p h.s h.d h.Rc h.Rn h.p_ne h.s_sq h.cell_volume h.nucleon_contact

end QOU.Nuclear.NucleonContactGeometry
