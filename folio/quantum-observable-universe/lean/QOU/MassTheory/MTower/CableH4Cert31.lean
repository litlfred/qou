import QOU.MassTheory.MTower.CableH4Certs

/-!
# The cut through a four-strand `(3,1)` cable, with kernel-checked units

Pure algebra over a commutative ring; no measured value; no division. Owner, 2026-12-11:
"go" (four-strand mixed shapes) and "Keep trying to close the gaps".

The quasi units of the `(3,1)` block of `H₄` (Jucys–Murphy construction, in the rescaled
crossings `G = q g`) are given as integer coefficient lists. Every identity the transfer cut
needs is checked by the kernel on those lists (`decide +kernel`) and carried to any ring by
`CableH4Certs.map_mul24L`. The result is `cut31`: on any braided Markov tower with an
Ocneanu expectation, a chain through `(3,1)` cables is a product of `3 × 3` transfer matrices
with explicit entries.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableH4Cert31

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableOctetCut QOU.MassTheory.MTower.CableH4Cut
  QOU.MassTheory.MTower.CableH4Certs Finset

/-- Base quasi-idempotent of shape `31`. -/
def E31L : V24 (List ℤ) :=
  ⟨⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0,
      0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1]⟩, ⟨[0, 0, 0, 0,
      0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0,
      -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1]⟩, ⟨[0, 0, 0, 0, 0, 0, 0, -1], [0,
      0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0,
      0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1]⟩, ⟨[0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0,
      -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, -1], [0, 0,
      0, 0, 0, 0, 0, -1]⟩⟩

/-- Block scalar of shape `31`. -/
def kap31L : List ℤ := [0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 5, 0, 6, 0, 5, 0, 3, 0, 1]

/-- Row unit 1 of shape `31`. -/
def R31L1 : V24 (List ℤ) :=
  ⟨⟨[], [], [], [], [], []⟩, ⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1], [0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1,
      0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1]⟩, ⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0,
      0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0,
      0, 0, -1]⟩, ⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0,
      0, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1]⟩⟩

/-- Column unit 1 of shape `31`. -/
def L31L1 : V24 (List ℤ) :=
  ⟨⟨[], [], [], [], [], []⟩, ⟨[0, 0, 1, 0, 1], [0, 0, 1, 0, 1], [-1], [-1], [-1], [-1]⟩, ⟨[0, 0,
      1, 0, 1], [0, 0, 1, 0, 1], [-1], [-1], [-1], [-1]⟩, ⟨[0, 0, 1, 0, 1], [0, 0, 1, 0, 1], [-1],
      [-1], [-1], [-1]⟩⟩

/-- Row unit 2 of shape `31`. -/
def R31L2 : V24 (List ℤ) :=
  ⟨⟨[], [], [], [], [], []⟩, ⟨[], [], [], [], [], []⟩, ⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1,
      0, -1, 0, -2, 0, -1, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, -2, 0, -1,
      0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, -2, 0, -1, 0, -1], [0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, -2, 0, -1, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, -1, 0, -1, 0, -2, 0, -1, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, -2,
      0, -1, 0, -1]⟩, ⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 2, 0, 1, 0, 1], [0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 1, 0, 1, 0, 2, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 2, 0,
      1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 2, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 1, 0, 1, 0, 2, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 2, 0, 1, 0,
      1]⟩⟩

/-- Column unit 2 of shape `31`. -/
def L31L2 : V24 (List ℤ) :=
  ⟨⟨[], [], [], [], [], []⟩, ⟨[], [], [0, 0, -1], [1], [0, 0, -1], [1]⟩, ⟨[], [], [0, 0, -1], [1],
      [0, 0, -1], [1]⟩, ⟨[], [], [0, 0, -1], [1], [0, 0, -1], [1]⟩⟩

/-- Block element of shape `31`. -/
def Z31L : V24 (List ℤ) :=
  ⟨⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 12, 0, 27, 0, 42, 0, 48, 0, 42, 0, 27,
      0, 12, 0, 3], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -1, 0, 4, 0, 12, 0,
      18, 0, 19, 0, 14, 0, 7, 0, 2], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -1,
      0, 4, 0, 12, 0, 18, 0, 19, 0, 14, 0, 7, 0, 2], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      -1, 0, -3, 0, -5, 0, -5, 0, -2, 0, 2, 0, 5, 0, 5, 0, 3, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, -1, 0, -3, 0, -5, 0, -5, 0, -2, 0, 2, 0, 5, 0, 5, 0, 3, 0, 1], [0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 4, 0, 9, 0, 14, 0, 16, 0, 14, 0, 9, 0, 4, 0, 1]⟩,
      ⟨[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -1, 0, 4, 0, 12, 0, 18, 0, 19, 0,
      14, 0, 7, 0, 2], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -2, 0, -7, 0, -14, 0, -19, 0,
      -18, 0, -12, 0, -4, 0, 1, 0, 2, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -3,
      0, -5, 0, -5, 0, -2, 0, 2, 0, 5, 0, 5, 0, 3, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, -1, 0, -4, 0, -9, 0, -14, 0, -16, 0, -14, 0, -9, 0, -4, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, -1, 0, -4, 0, -9, 0, -14, 0, -16, 0, -14, 0, -9, 0, -4, 0, -1], []⟩, ⟨[0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -5, 0, -5, 0, -2, 0, 2, 0, 5, 0, 5, 0,
      3, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -4, 0, -9, 0, -14, 0, -16, 0,
      -14, 0, -9, 0, -4, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 4, 0, 9,
      0, 14, 0, 16, 0, 14, 0, 9, 0, 4, 0, 1], [], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -4,
      0, -9, 0, -14, 0, -16, 0, -14, 0, -9, 0, -4, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      -1, 0, -4, 0, -9, 0, -14, 0, -16, 0, -14, 0, -9, 0, -4, 0, -1]⟩, ⟨[0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, -1, 0, -4, 0, -9, 0, -14, 0, -16, 0, -14, 0, -9, 0, -4, 0, -1], [], [],
      [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 4, 0, 9, 0, 14, 0, 16, 0, 14, 0, 9, 0, 4,
      0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -4, 0, -9, 0, -14, 0, -16, 0, -14, 0, -9,
      0, -4, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -4, 0, -9, 0, -14, 0, -16, 0,
      -14, 0, -9, 0, -4, 0, -1]⟩⟩

/-- Rows of shape `31`. -/
def rows31 : Fin 3 → V24 (List ℤ) := ![E31L, R31L1, R31L2]

/-- Columns of shape `31`. -/
def cols31 : Fin 3 → V24 (List ℤ) := ![E31L, L31L1, L31L2]

/-- Minimality coefficients of shape `31` on the 24 words. -/
def mu31L : Fin 4 → Fin 6 → List ℤ :=
  ![![[0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 5, 0, 6, 0, 5, 0, 3, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
      0, 3, 0, 5, 0, 6, 0, 5, 0, 3, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 5, 0, 6, 0, 5,
      0, 3, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 5, 0, 6, 0, 5, 0, 3, 0, 1], [0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 5, 0, 6, 0, 5, 0, 3, 0, 1], [0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 5, 0, 6, 0, 5, 0, 3, 0, 1]],
    ![[0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0,
        -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2,
        0, -2, 0, -2, 0, -1]],
    ![[0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0,
        -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1]],
    ![[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        -1, 0, -2, 0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2,
        0, -2, 0, -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0,
        -2, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -2, 0, -2, 0, -2,
        0, -1]]]

theorem rl31_00 :
    eq24L (mul24L (rows31 0) (cols31 0)) (smul24L kap31L E31L) = true := by
  decide +kernel

theorem rl31_01 :
    eq24L (mul24L (rows31 0) (cols31 1)) (zero24L) = true := by
  decide +kernel

theorem rl31_02 :
    eq24L (mul24L (rows31 0) (cols31 2)) (zero24L) = true := by
  decide +kernel

theorem rl31_10 :
    eq24L (mul24L (rows31 1) (cols31 0)) (zero24L) = true := by
  decide +kernel

theorem rl31_11 :
    eq24L (mul24L (rows31 1) (cols31 1)) (smul24L kap31L E31L) = true := by
  decide +kernel

theorem rl31_12 :
    eq24L (mul24L (rows31 1) (cols31 2)) (zero24L) = true := by
  decide +kernel

theorem rl31_20 :
    eq24L (mul24L (rows31 2) (cols31 0)) (zero24L) = true := by
  decide +kernel

theorem rl31_21 :
    eq24L (mul24L (rows31 2) (cols31 1)) (zero24L) = true := by
  decide +kernel

theorem rl31_22 :
    eq24L (mul24L (rows31 2) (cols31 2)) (smul24L kap31L E31L) = true := by
  decide +kernel

theorem Er31_0 :
    eq24L (mul24L E31L (rows31 0)) (smul24L kap31L (rows31 0)) = true := by
  decide +kernel

theorem Er31_1 :
    eq24L (mul24L E31L (rows31 1)) (smul24L kap31L (rows31 1)) = true := by
  decide +kernel

theorem Er31_2 :
    eq24L (mul24L E31L (rows31 2)) (smul24L kap31L (rows31 2)) = true := by
  decide +kernel

theorem lE31_0 :
    eq24L (mul24L (cols31 0) E31L) (smul24L kap31L (cols31 0)) = true := by
  decide +kernel

theorem lE31_1 :
    eq24L (mul24L (cols31 1) E31L) (smul24L kap31L (cols31 1)) = true := by
  decide +kernel

theorem lE31_2 :
    eq24L (mul24L (cols31 2) E31L) (smul24L kap31L (cols31 2)) = true := by
  decide +kernel

theorem Zsum31 : eq24L (add24L (add24L (mul24L (cols31 0) (rows31 0)) (mul24L (cols31 1) (rows31 1))) (mul24L (cols31 2) (rows31 2))) Z31L = true := by
  decide +kernel

theorem Zcomm31_A : eq24L (mul24L gAL Z31L) (mul24L Z31L gAL) = true := by
  decide +kernel

theorem Zcomm31_B : eq24L (mul24L gBL Z31L) (mul24L Z31L gBL) = true := by
  decide +kernel

theorem Zcomm31_C : eq24L (mul24L gCL Z31L) (mul24L Z31L gCL) = true := by
  decide +kernel

theorem min31_00 :
    eq24L (mul24L (mul24L E31L (unitL 0 0)) E31L) (smul24L (mu31L 0 0) E31L) = true := by
  decide +kernel

theorem min31_01 :
    eq24L (mul24L (mul24L E31L (unitL 0 1)) E31L) (smul24L (mu31L 0 1) E31L) = true := by
  decide +kernel

theorem min31_02 :
    eq24L (mul24L (mul24L E31L (unitL 0 2)) E31L) (smul24L (mu31L 0 2) E31L) = true := by
  decide +kernel

theorem min31_03 :
    eq24L (mul24L (mul24L E31L (unitL 0 3)) E31L) (smul24L (mu31L 0 3) E31L) = true := by
  decide +kernel

theorem min31_04 :
    eq24L (mul24L (mul24L E31L (unitL 0 4)) E31L) (smul24L (mu31L 0 4) E31L) = true := by
  decide +kernel

theorem min31_05 :
    eq24L (mul24L (mul24L E31L (unitL 0 5)) E31L) (smul24L (mu31L 0 5) E31L) = true := by
  decide +kernel

theorem min31_10 :
    eq24L (mul24L (mul24L E31L (unitL 1 0)) E31L) (smul24L (mu31L 1 0) E31L) = true := by
  decide +kernel

theorem min31_11 :
    eq24L (mul24L (mul24L E31L (unitL 1 1)) E31L) (smul24L (mu31L 1 1) E31L) = true := by
  decide +kernel

theorem min31_12 :
    eq24L (mul24L (mul24L E31L (unitL 1 2)) E31L) (smul24L (mu31L 1 2) E31L) = true := by
  decide +kernel

theorem min31_13 :
    eq24L (mul24L (mul24L E31L (unitL 1 3)) E31L) (smul24L (mu31L 1 3) E31L) = true := by
  decide +kernel

theorem min31_14 :
    eq24L (mul24L (mul24L E31L (unitL 1 4)) E31L) (smul24L (mu31L 1 4) E31L) = true := by
  decide +kernel

theorem min31_15 :
    eq24L (mul24L (mul24L E31L (unitL 1 5)) E31L) (smul24L (mu31L 1 5) E31L) = true := by
  decide +kernel

theorem min31_20 :
    eq24L (mul24L (mul24L E31L (unitL 2 0)) E31L) (smul24L (mu31L 2 0) E31L) = true := by
  decide +kernel

theorem min31_21 :
    eq24L (mul24L (mul24L E31L (unitL 2 1)) E31L) (smul24L (mu31L 2 1) E31L) = true := by
  decide +kernel

theorem min31_22 :
    eq24L (mul24L (mul24L E31L (unitL 2 2)) E31L) (smul24L (mu31L 2 2) E31L) = true := by
  decide +kernel

theorem min31_23 :
    eq24L (mul24L (mul24L E31L (unitL 2 3)) E31L) (smul24L (mu31L 2 3) E31L) = true := by
  decide +kernel

theorem min31_24 :
    eq24L (mul24L (mul24L E31L (unitL 2 4)) E31L) (smul24L (mu31L 2 4) E31L) = true := by
  decide +kernel

theorem min31_25 :
    eq24L (mul24L (mul24L E31L (unitL 2 5)) E31L) (smul24L (mu31L 2 5) E31L) = true := by
  decide +kernel

theorem min31_30 :
    eq24L (mul24L (mul24L E31L (unitL 3 0)) E31L) (smul24L (mu31L 3 0) E31L) = true := by
  decide +kernel

theorem min31_31 :
    eq24L (mul24L (mul24L E31L (unitL 3 1)) E31L) (smul24L (mu31L 3 1) E31L) = true := by
  decide +kernel

theorem min31_32 :
    eq24L (mul24L (mul24L E31L (unitL 3 2)) E31L) (smul24L (mu31L 3 2) E31L) = true := by
  decide +kernel

theorem min31_33 :
    eq24L (mul24L (mul24L E31L (unitL 3 3)) E31L) (smul24L (mu31L 3 3) E31L) = true := by
  decide +kernel

theorem min31_34 :
    eq24L (mul24L (mul24L E31L (unitL 3 4)) E31L) (smul24L (mu31L 3 4) E31L) = true := by
  decide +kernel

theorem min31_35 :
    eq24L (mul24L (mul24L E31L (unitL 3 5)) E31L) (smul24L (mu31L 3 5) E31L) = true := by
  decide +kernel

end QOU.MassTheory.MTower.CableH4Cert31
