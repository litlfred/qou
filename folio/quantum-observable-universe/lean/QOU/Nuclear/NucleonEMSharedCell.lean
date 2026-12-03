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
-/

namespace QOU.Nuclear.NucleonEMSharedCell

/-- **H-cell** (conjecture; no instance). The model's n − p EM term `emNP` and its
³He − ³H Coulomb split `dEC3` are pair-Coulomb energies on one shared cell: shape factor `f`,
coupling `k = α ħ c`, nucleon rms radius `r₁`, and `A = 3` radius `r₁ · s` with `s ³ = 3`. -/
class SharedCellCoulomb (R : Type*) [Field R] [CharZero R] where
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
  f_ne : f ≠ 0
  k_ne : k ≠ 0
  r_ne : r₁ ≠ 0
  /-- n − p: three strands, `Σ_{a≠b} Q_a Q_b` is `−2/3` (neutron) minus `0` (proton). -/
  em_eq : emNP = f * (-2 / 3) * k / r₁
  /-- ³He − ³H: one proton pair, `Z(Z−1)` is `2` minus `0`, on the `A = 3` radius. -/
  mirror_eq : dEC3 = f * 2 * k / (r₁ * s)

variable {R : Type*} [Field R] [CharZero R]

theorem s_ne_zero [h : SharedCellCoulomb R] : h.s ≠ 0 := by
  intro hs
  have h3 := h.s_cube
  rw [hs] at h3
  norm_num at h3

/-- The ratio of the n − p EM term to the ³He − ³H Coulomb split is `−s/3`. -/
theorem ratio_eq [h : SharedCellCoulomb R] : h.emNP / h.dEC3 = -(h.s / 3) := by
  have hs := s_ne_zero (R := R)
  rw [h.em_eq, h.mirror_eq]
  have hf := h.f_ne
  have hk := h.k_ne
  have hr := h.r_ne
  field_simp

/-- Its cube is `−1/9`: a statement free of `f`, `k`, the cell radius and cube roots. -/
theorem ratio_cube [h : SharedCellCoulomb R] : (h.emNP / h.dEC3) ^ 3 = -1 / 9 := by
  rw [ratio_eq, show (-(h.s / 3)) ^ 3 = -(h.s ^ 3) / 27 by ring, h.s_cube]
  norm_num

/-- Rescaling the cell radius by any `c ≠ 0` leaves the ratio unchanged: the open cell radius
cancels. -/
theorem ratio_cell_free (f k r₁ s c : R) (hf : f ≠ 0) (hk : k ≠ 0) (hr : r₁ ≠ 0)
    (hs : s ≠ 0) (hc : c ≠ 0) :
    (f * (-2 / 3) * k / (c * r₁)) / (f * 2 * k / (c * r₁ * s)) =
      (f * (-2 / 3) * k / r₁) / (f * 2 * k / (r₁ * s)) := by
  field_simp

end QOU.Nuclear.NucleonEMSharedCell
