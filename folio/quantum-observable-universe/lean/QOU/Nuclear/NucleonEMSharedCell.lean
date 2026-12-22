import Mathlib.Tactic

/-!
# The n − p electromagnetic term on the nucleus's own cell length

Beans `qou-tcl1`, `qou-tcl3`; issue #10960. Pre-registration:
`computations/probes/np_em_shared_cell/PREREGISTRATION.md`.

**Identification H-cell (a conjecture, carried as a class with no instance).** The nucleon is
the `A = 1` cell of the nucleus size law. Its three charged strands and the three nucleons of
the `A = 3` mirror pair carry the same `0s` Coulomb shape factor `f` and the same cell length.
The `A = 3` radius is the cell radius times `s`, with `s ^ 3 = 3` (homogeneity and additive
volume, `QOU/Nuclear/CoulombBlockSize.lean`).

Energies are `f · S · k / r`, where `S = Σ_{a≠b} Q_a Q_b` (both orders, the `Z(Z−1)`
convention), `k = α ħ c` and `r` is the rms radius. For n − p, `S = −2/3`. For ³He − ³H,
`S = 2`.

**Result.** Under H-cell the ratio of the two terms is `−s/3`, so its cube is `−1/9`. It does
not depend on `f`, `k` or the cell radius. In particular it does not depend on the open cell
radius `c` (owner ruling 2026-11-28). Generic field of characteristic zero; no numerals from
measurement.
**Label (owner, 2026-12-11).** `emNP` is a scheme-dependent split of `m_n − m_p`, not a term
to add to the scored R2 cell. Under R2 that cell is the whole difference. Charge sums of a nucleon
depend only on its sector (`QOU.Nuclear.NucleonChargeSumsSectorOnly`), and `α` is a function of
`q`, so the strong/EM split needs a scheme. Audit
`docs/audits/2026-12-11-np-em-accounting-sector-only.md`.
-/

namespace QOU.Nuclear.NucleonEMSharedCell

/-- **H-cell** (conjecture; no instance). The model's n − p EM term `emNP` and its
³He − ³H Coulomb split `dEC3` are pair-Coulomb energies on one shared cell: shape factor `f`,
coupling `k = α ħ c`, nucleon rms radius `r₁`, and `A = 3` radius `r₁ · s` with `s ³ = 3`. -/
class SharedCellCoulomb (R : Type*) [CommRing R] where
  /-- `0s` Coulomb shape factor, shared by both bodies. -/
  f : R
  /-- `α_EM · ħ c`. -/
  k : R
  /-- rms radius of the nucleon cell (the `A = 1` cell). -/
  r₁ : R
  /-- radius ratio `R_3 / R_1`. -/
  s : R
  /-- the n − p EM term. -/
  emNP : R
  /-- the ³He − ³H Coulomb split. -/
  dEC3 : R
  s_cube : s ^ 3 = 3
  f_ne : IsUnit f
  k_ne : IsUnit k
  r_ne : IsUnit r₁
  /-- n − p: three strands, `Σ_{a≠b} Q_a Q_b` is `−2/3` (neutron) minus `0` (proton).
  Division is by units (`Ring.inverse`). -/
  em_eq : emNP = f * (-2 * Ring.inverse 3) * k * Ring.inverse r₁
  /-- ³He − ³H: one proton pair, `Z(Z−1)` is `2` minus `0`, on the `A = 3` radius. -/
  mirror_eq : dEC3 = f * 2 * k * Ring.inverse (r₁ * s)

variable {R : Type*} [CommRing R]

local notation "inv" => Ring.inverse

/-- `s` is a unit once `3` is (`s · (s² / 3) = 1`). -/
theorem s_isUnit [h : SharedCellCoulomb R] (h3 : IsUnit (3 : R)) : IsUnit h.s := by
  refine isUnit_of_mul_eq_one _ (h.s ^ 2 * inv 3) ?_
  have e3 := Ring.mul_inverse_cancel _ h3
  linear_combination inv 3 * h.s_cube + e3

theorem s_ne_zero [Nontrivial R] [h : SharedCellCoulomb R] (h3 : IsUnit (3 : R)) : h.s ≠ 0 :=
  (s_isUnit h3).ne_zero

/-- The ratio of the n − p EM term to the ³He − ³H Coulomb split is `−s/3`. -/
theorem ratio_eq [h : SharedCellCoulomb R] (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    h.emNP * inv h.dEC3 = -(h.s * inv 3) := by
  have hs := s_isUnit (R := R) h3
  have hRS : IsUnit (h.r₁ * h.s) := h.r_ne.mul hs
  have hD : IsUnit h.dEC3 := by
    rw [h.mirror_eq]; exact ((h.f_ne.mul h2).mul h.k_ne).mul hRS.ringInverse
  have eD := Ring.inverse_mul_cancel _ hD
  have e3 := Ring.mul_inverse_cancel _ h3
  have eR := Ring.inverse_mul_cancel _ h.r_ne
  have eRS := Ring.inverse_mul_cancel _ hRS
  have hE := h.em_eq
  have hD' := h.mirror_eq
  linear_combination (-inv 3 * h.s) * eD +
    (inv h.dEC3 * inv 3 * h.s * h.dEC3 * (inv h.r₁ * h.r₁ - 1)) * e3 +
    (-3 * inv h.dEC3 * inv 3 ^ 2 * h.s * h.dEC3) * eR +
    (2 * inv h.dEC3 * inv 3 * inv h.r₁ * h.f * h.k) * eRS + (inv h.dEC3) * hE +
    (inv h.dEC3 * inv 3 * inv h.r₁ * h.s * h.r₁) * hD'

/-- Its cube is `−1/9`: a statement free of `f`, `k`, the cell radius and cube roots. -/
theorem ratio_cube [h : SharedCellCoulomb R] (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    (h.emNP * inv h.dEC3) ^ 3 = -inv 9 := by
  have h9 : IsUnit (9 : R) := by simpa [show (9 : R) = 3 * 3 by norm_num] using h3.mul h3
  have e3 := Ring.mul_inverse_cancel _ h3
  have e9 := Ring.mul_inverse_cancel _ h9
  rw [ratio_eq h2 h3]
  have hs3 := h.s_cube
  linear_combination (-9 * inv 3 ^ 3 * inv 9) * hs3 +
    (-(9 * inv 3 ^ 2 + 3 * inv 3 + 1) * (9 * inv 3 ^ 3 * inv 9 * h.s ^ 3 - inv 3 ^ 3 * h.s ^ 3 +
      inv 9)) * e3 + (27 * inv 3 ^ 6 * h.s ^ 3) * e9

/-- Rescaling the cell radius by any unit `c` leaves the ratio unchanged: the open cell radius
cancels. -/
theorem ratio_cell_free (f k r₁ s c : R) (hf : IsUnit f) (hk : IsUnit k) (hr : IsUnit r₁)
    (hs : IsUnit s) (hc : IsUnit c) (h2 : IsUnit (2 : R)) :
    (f * (-2 * inv 3) * k * inv (c * r₁)) * inv (f * 2 * k * inv (c * r₁ * s)) =
      (f * (-2 * inv 3) * k * inv r₁) * inv (f * 2 * k * inv (r₁ * s)) := by
  set X := f * 2 * k * inv (c * r₁ * s) with hX
  set Y := f * 2 * k * inv (r₁ * s) with hY
  have hcr : IsUnit (c * r₁) := hc.mul hr
  have hcrs : IsUnit (c * r₁ * s) := hcr.mul hs
  have hrs : IsUnit (r₁ * s) := hr.mul hs
  have eX := Ring.inverse_mul_cancel _ (show IsUnit X from ((hf.mul h2).mul hk).mul hcrs.ringInverse)
  have eY := Ring.inverse_mul_cancel _ (show IsUnit Y from ((hf.mul h2).mul hk).mul hrs.ringInverse)
  have e1 := Ring.inverse_mul_cancel _ hcr
  have e2 := Ring.inverse_mul_cancel _ hr
  have e3 := Ring.inverse_mul_cancel _ hcrs
  have e4 := Ring.inverse_mul_cancel _ hrs
  linear_combination (-2*inv 3*f*k*(inv (c * r₁)*inv X*inv r₁*inv Y*r₁*Y - inv (c * r₁)*inv X + inv r₁*inv Y)) * eX + (2*inv 3*inv X*f*k*X*(inv (c * r₁)*inv X + inv (c * r₁)*inv r₁*inv Y*c*r₁ - inv r₁*inv Y)) * eY + (2*inv 3*inv (c * r₁)*inv X*inv r₁*inv Y*f*c*r₁*k) * hX + (-2*inv 3*inv (c * r₁)*inv X*inv r₁*inv Y*f*r₁*k) * hY + (-2*inv 3*inv X*inv Y*f*k*X*Y*(inv (c * r₁)*inv X*inv r₁*r₁ - inv (c * r₁)*inv X + inv r₁*inv Y)) * e1 + (2*inv 3*inv (c * r₁)^2*inv X^2*inv Y*f*c*r₁*k*X*Y) * e2 + (4*inv 3*inv (c * r₁)*inv X*inv r₁*inv Y*f^2*r₁*k^2*(inv (r₁ * s)*inv (c * r₁ * s)*c*r₁*s + inv (r₁ * s) - inv (c * r₁ * s)*c)) * e3 + (-4*inv 3*inv (c * r₁)*inv X*inv r₁*inv Y*inv (c * r₁ * s)^2*f^2*c^2*r₁^2*s*k^2) * e4

end QOU.Nuclear.NucleonEMSharedCell
