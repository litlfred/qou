import QOU.MassTheory.MTower.CableH4Certs

/-!
# The cut through a four-strand `(2,2)` cable, with kernel-checked units

Pure algebra over a commutative ring; no measured value; no division. Owner, 2026-12-11:
"go" (four-strand mixed shapes) and "Keep trying to close the gaps".

The quasi units of the `(2,2)` block of `H₄` (Jucys–Murphy construction, in the rescaled
crossings `G = q g`) are given as integer coefficient lists. Every identity the transfer cut
needs is checked by the kernel on those lists (`decide +kernel`) and carried to any ring by
`CableH4Certs.map_mul24L`. The result is `cut22`: on any braided Markov tower with an
Ocneanu expectation, a chain through `(2,2)` cables is a product of `2 × 2` transfer matrices
with explicit entries.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableH4Cert22

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableOctetCut QOU.MassTheory.MTower.CableH4Cut
  QOU.MassTheory.MTower.CableH4Certs Finset

/-- Base quasi-idempotent of shape `22`. -/
def E22L : V24 (List ℤ) :=
  ⟨⟨[0, 0, 0, 0, 0, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0, 1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1],
      [0, 0, 0, 0, -1], [0, 0, 0, 0, -1]⟩, ⟨[0, 0, 0, 0, 0, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0,
      1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1]⟩, ⟨[0, 0, 0, 0,
      -1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1], [1, 0, 1], [1, 0, 1]⟩, ⟨[0, 0, 0,
      0, -1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1], [0, 0, 0, 0, -1], [1, 0, 1], [1, 0, 1]⟩⟩

/-- Block scalar of shape `22`. -/
def kap22L : List ℤ := [0, 0, 1, 0, 4, 0, 7, 0, 7, 0, 4, 0, 1]

/-- Row unit 1 of shape `22`. -/
def R22L1 : V24 (List ℤ) :=
  ⟨⟨[], [], [0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, -1,
      0, -1, 0, -1], [0, 0, 0, 0, -1, 0, -1, 0, -1]⟩, ⟨[], [], [0, 0, 0, 0, -1, 0, -1, 0, -1], [0,
      0, 0, 0, -1, 0, -1, 0, -1], [0, 0, 1, 0, 1, 0, 1], [0, 0, 1, 0, 1, 0, 1]⟩, ⟨[0, 0, 0, 0, 0,
      0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, -1, 0, -1, 0, -1], [0, 0,
      0, 0, -1, 0, -1, 0, -1], [], []⟩, ⟨[0, 0, 0, 0, -1, 0, -1, 0, -1], [0, 0, 0, 0, -1, 0, -1,
      0, -1], [0, 0, 1, 0, 1, 0, 1], [0, 0, 1, 0, 1, 0, 1], [], []⟩⟩

/-- Column unit 1 of shape `22`. -/
def L22L1 : V24 (List ℤ) :=
  ⟨⟨[], [], [0, 0, 0, 0, 1], [0, 0, -1], [0, 0, 0, 0, 1], [0, 0, -1]⟩, ⟨[], [], [0, 0, 0, 0, 1],
      [0, 0, -1], [0, 0, 0, 0, 1], [0, 0, -1]⟩, ⟨[0, 0, -1], [1], [0, 0, -1], [1], [], []⟩, ⟨[0,
      0, -1], [1], [0, 0, -1], [1], [], []⟩⟩

/-- Block element of shape `22`. -/
def Z22L : V24 (List ℤ) :=
  ⟨⟨[0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 10, 0, 22, 0, 28, 0, 22, 0, 10, 0, 2], [0, 0, 0, 0, 0, 0, -1,
      0, -4, 0, -6, 0, -3, 0, 3, 0, 6, 0, 4, 0, 1], [0, 0, 0, 0, 0, 0, -1, 0, -4, 0, -6, 0, -3, 0,
      3, 0, 6, 0, 4, 0, 1], [0, 0, 0, 0, 0, 0, -1, 0, -5, 0, -11, 0, -14, 0, -11, 0, -5, 0, -1],
      [0, 0, 0, 0, 0, 0, -1, 0, -5, 0, -11, 0, -14, 0, -11, 0, -5, 0, -1], []⟩, ⟨[0, 0, 0, 0, 0,
      0, -1, 0, -4, 0, -6, 0, -3, 0, 3, 0, 6, 0, 4, 0, 1], [0, 0, 0, 0, 1, 0, 5, 0, 12, 0, 19, 0,
      22, 0, 19, 0, 12, 0, 5, 0, 1], [0, 0, 0, 0, 0, 0, -1, 0, -5, 0, -11, 0, -14, 0, -11, 0, -5,
      0, -1], [], [], [0, 0, 0, 0, -1, 0, -5, 0, -11, 0, -14, 0, -11, 0, -5, 0, -1]⟩, ⟨[0, 0, 0,
      0, 0, 0, -1, 0, -5, 0, -11, 0, -14, 0, -11, 0, -5, 0, -1], [], [], [0, 0, 0, 0, -1, 0, -5,
      0, -11, 0, -14, 0, -11, 0, -5, 0, -1], [0, 0, 1, 0, 5, 0, 12, 0, 19, 0, 22, 0, 19, 0, 12, 0,
      5, 0, 1], [0, 0, 1, 0, 4, 0, 6, 0, 3, 0, -3, 0, -6, 0, -4, 0, -1]⟩, ⟨[], [0, 0, 0, 0, -1, 0,
      -5, 0, -11, 0, -14, 0, -11, 0, -5, 0, -1], [0, 0, 0, 0, -1, 0, -5, 0, -11, 0, -14, 0, -11,
      0, -5, 0, -1], [0, 0, 1, 0, 4, 0, 6, 0, 3, 0, -3, 0, -6, 0, -4, 0, -1], [0, 0, 1, 0, 4, 0,
      6, 0, 3, 0, -3, 0, -6, 0, -4, 0, -1], [0, 0, 2, 0, 10, 0, 22, 0, 28, 0, 22, 0, 10, 0, 2]⟩⟩

/-- Rows of shape `22`. -/
def rows22 : Fin 2 → V24 (List ℤ) := ![E22L, R22L1]

/-- Columns of shape `22`. -/
def cols22 : Fin 2 → V24 (List ℤ) := ![E22L, L22L1]

/-- Minimality coefficients of shape `22` on the 24 words. -/
def mu22L : Fin 4 → Fin 6 → List ℤ :=
  ![![[0, 0, 1, 0, 4, 0, 7, 0, 7, 0, 4, 0, 1], [0, 0, 0, 0, 1, 0, 4, 0, 7, 0, 7, 0, 4, 0, 1], [0,
      0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0,
      0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1]],
    ![[0, 0, 0, 0, 1, 0, 4, 0, 7, 0, 7, 0, 4, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0, 4, 0, 7, 0, 7, 0, 4,
        0, 1], [0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4,
        0, -3, 0, -1], [0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, 0,
        0, -1, 0, -3, 0, -4, 0, -3, 0, -1]],
    ![[0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0,
        -1], [0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, -1, 0,
        -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 1, 0, 4, 0, 7, 0, 7, 0, 4, 0, 1], [0, 0, 0, 0, 0,
        0, 1, 0, 4, 0, 7, 0, 7, 0, 4, 0, 1]],
    ![[0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -3, 0,
        -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, -1, 0, -3, 0, -4, 0, -3, 0, -1], [0, 0, 0, 0, 0, 0, 1, 0, 4, 0, 7, 0, 7,
        0, 4, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 4, 0, 7, 0, 7, 0, 4, 0, 1]]]

theorem rl22_00 :
    eq24L (mul24L (rows22 0) (cols22 0)) (smul24L kap22L E22L) = true := by
  decide +kernel

theorem rl22_01 :
    eq24L (mul24L (rows22 0) (cols22 1)) (zero24L) = true := by
  decide +kernel

theorem rl22_10 :
    eq24L (mul24L (rows22 1) (cols22 0)) (zero24L) = true := by
  decide +kernel

theorem rl22_11 :
    eq24L (mul24L (rows22 1) (cols22 1)) (smul24L kap22L E22L) = true := by
  decide +kernel

theorem Er22_0 :
    eq24L (mul24L E22L (rows22 0)) (smul24L kap22L (rows22 0)) = true := by
  decide +kernel

theorem Er22_1 :
    eq24L (mul24L E22L (rows22 1)) (smul24L kap22L (rows22 1)) = true := by
  decide +kernel

theorem lE22_0 :
    eq24L (mul24L (cols22 0) E22L) (smul24L kap22L (cols22 0)) = true := by
  decide +kernel

theorem lE22_1 :
    eq24L (mul24L (cols22 1) E22L) (smul24L kap22L (cols22 1)) = true := by
  decide +kernel

theorem Zsum22 : eq24L (add24L (mul24L (cols22 0) (rows22 0)) (mul24L (cols22 1) (rows22 1))) Z22L = true := by
  decide +kernel

theorem Zcomm22_A : eq24L (mul24L gAL Z22L) (mul24L Z22L gAL) = true := by
  decide +kernel

theorem Zcomm22_B : eq24L (mul24L gBL Z22L) (mul24L Z22L gBL) = true := by
  decide +kernel

theorem Zcomm22_C : eq24L (mul24L gCL Z22L) (mul24L Z22L gCL) = true := by
  decide +kernel

theorem min22_00 :
    eq24L (mul24L (mul24L E22L (unitL 0 0)) E22L) (smul24L (mu22L 0 0) E22L) = true := by
  decide +kernel

theorem min22_01 :
    eq24L (mul24L (mul24L E22L (unitL 0 1)) E22L) (smul24L (mu22L 0 1) E22L) = true := by
  decide +kernel

theorem min22_02 :
    eq24L (mul24L (mul24L E22L (unitL 0 2)) E22L) (smul24L (mu22L 0 2) E22L) = true := by
  decide +kernel

theorem min22_03 :
    eq24L (mul24L (mul24L E22L (unitL 0 3)) E22L) (smul24L (mu22L 0 3) E22L) = true := by
  decide +kernel

theorem min22_04 :
    eq24L (mul24L (mul24L E22L (unitL 0 4)) E22L) (smul24L (mu22L 0 4) E22L) = true := by
  decide +kernel

theorem min22_05 :
    eq24L (mul24L (mul24L E22L (unitL 0 5)) E22L) (smul24L (mu22L 0 5) E22L) = true := by
  decide +kernel

theorem min22_10 :
    eq24L (mul24L (mul24L E22L (unitL 1 0)) E22L) (smul24L (mu22L 1 0) E22L) = true := by
  decide +kernel

theorem min22_11 :
    eq24L (mul24L (mul24L E22L (unitL 1 1)) E22L) (smul24L (mu22L 1 1) E22L) = true := by
  decide +kernel

theorem min22_12 :
    eq24L (mul24L (mul24L E22L (unitL 1 2)) E22L) (smul24L (mu22L 1 2) E22L) = true := by
  decide +kernel

theorem min22_13 :
    eq24L (mul24L (mul24L E22L (unitL 1 3)) E22L) (smul24L (mu22L 1 3) E22L) = true := by
  decide +kernel

theorem min22_14 :
    eq24L (mul24L (mul24L E22L (unitL 1 4)) E22L) (smul24L (mu22L 1 4) E22L) = true := by
  decide +kernel

theorem min22_15 :
    eq24L (mul24L (mul24L E22L (unitL 1 5)) E22L) (smul24L (mu22L 1 5) E22L) = true := by
  decide +kernel

theorem min22_20 :
    eq24L (mul24L (mul24L E22L (unitL 2 0)) E22L) (smul24L (mu22L 2 0) E22L) = true := by
  decide +kernel

theorem min22_21 :
    eq24L (mul24L (mul24L E22L (unitL 2 1)) E22L) (smul24L (mu22L 2 1) E22L) = true := by
  decide +kernel

theorem min22_22 :
    eq24L (mul24L (mul24L E22L (unitL 2 2)) E22L) (smul24L (mu22L 2 2) E22L) = true := by
  decide +kernel

theorem min22_23 :
    eq24L (mul24L (mul24L E22L (unitL 2 3)) E22L) (smul24L (mu22L 2 3) E22L) = true := by
  decide +kernel

theorem min22_24 :
    eq24L (mul24L (mul24L E22L (unitL 2 4)) E22L) (smul24L (mu22L 2 4) E22L) = true := by
  decide +kernel

theorem min22_25 :
    eq24L (mul24L (mul24L E22L (unitL 2 5)) E22L) (smul24L (mu22L 2 5) E22L) = true := by
  decide +kernel

theorem min22_30 :
    eq24L (mul24L (mul24L E22L (unitL 3 0)) E22L) (smul24L (mu22L 3 0) E22L) = true := by
  decide +kernel

theorem min22_31 :
    eq24L (mul24L (mul24L E22L (unitL 3 1)) E22L) (smul24L (mu22L 3 1) E22L) = true := by
  decide +kernel

theorem min22_32 :
    eq24L (mul24L (mul24L E22L (unitL 3 2)) E22L) (smul24L (mu22L 3 2) E22L) = true := by
  decide +kernel

theorem min22_33 :
    eq24L (mul24L (mul24L E22L (unitL 3 3)) E22L) (smul24L (mu22L 3 3) E22L) = true := by
  decide +kernel

theorem min22_34 :
    eq24L (mul24L (mul24L E22L (unitL 3 4)) E22L) (smul24L (mu22L 3 4) E22L) = true := by
  decide +kernel

theorem min22_35 :
    eq24L (mul24L (mul24L E22L (unitL 3 5)) E22L) (smul24L (mu22L 3 5) E22L) = true := by
  decide +kernel

end QOU.MassTheory.MTower.CableH4Cert22
