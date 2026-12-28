import QOU.MassTheory.YoungTL6

/-!
# Kernels for the `B10` deuteron characters

The matrix products behind `QOU.Nuclear.BondWordB10Characters`, on the 0-defect Temperley–Lieb
module of six strands (the block `(3,3)` of `H₆(q)`, whose restriction to five strands is `(3,2)`).

* `e0`, …, `e4` are the Temperley–Lieb generators with loop value `d`, and `e*_sq`, `e*_comm`,
  `e010`, … are the Temperley–Lieb relations.
* `aV i` is `q² σ_i σ_{i+1}⁻¹`. Scaling each vertex by `q²` clears `q⁻¹`, so every entry is a
  polynomial in `q` with integer coefficients and every product is checked by `ring`.
* `atrB`, `atrC` (`(3,3)`, six strands) and `btrB`, `btrC` (`(3,2)`, five strands) are the traces of
  the scaled words, for `B10` and its reverse.

Everything holds over any commutative ring, with no hypothesis on `q`. Nothing numerical enters.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.Nuclear.BondWordB10Kernels

open QOU.KernelOperator
variable {R : Type*} [CommRing R]

local macro "tl_ring" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_
             fin_cases i <;> fin_cases j <;>
               simp [ent_mul, ent_smul, ent_kop, Fin.sum_univ_succ, $ls,*]))

local macro "kernel_ring" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_
             fin_cases i <;> fin_cases j <;>
               simp [ent_mul, ent_kop, Fin.sum_univ_succ, $ls,*] <;> ring))

/-! ### Temperley–Lieb generators and relations -/

/-- `E_0` with loop value `d` on the 0-defect module. -/
def e0 (d : R) : Fin 5 → Fin 5 → R := ![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 1, 0, d, 0], ![1, 0, 1, 0, d]]

/-- `E_1` with loop value `d` on the 0-defect module. -/
def e1 (d : R) : Fin 5 → Fin 5 → R := ![![0, 0, 0, 0, 0], ![1, d, 0, 1, 0], ![0, 0, d, 0, 1], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]

/-- `E_2` with loop value `d` on the 0-defect module. -/
def e2 (d : R) : Fin 5 → Fin 5 → R := ![![d, 1, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 1, 1, d]]

/-- `E_3` with loop value `d` on the 0-defect module. -/
def e3 (d : R) : Fin 5 → Fin 5 → R := ![![0, 0, 0, 0, 0], ![1, d, 1, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, d, 1], ![0, 0, 0, 0, 0]]

/-- `E_4` with loop value `d` on the 0-defect module. -/
def e4 (d : R) : Fin 5 → Fin 5 → R := ![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 1, d, 0, 0], ![0, 0, 0, 0, 0], ![1, 0, 0, 1, d]]

theorem e0_sq (d : R) : kop (e0 d) * kop (e0 d) = d • kop (e0 d) := by
  tl_ring [e0]

theorem e01 (d : R) : kop (e0 d) * kop (e1 d) = kop (![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![1, d, 0, 1, 0], ![0, 0, d, 0, 1]]) := by
  tl_ring [e0, e1]

theorem e010 (d : R) : kop (e0 d) * kop (e1 d) * kop (e0 d) = kop (e0 d) := by
  rw [e01]; tl_ring [e0]

theorem e1_sq (d : R) : kop (e1 d) * kop (e1 d) = d • kop (e1 d) := by
  tl_ring [e1]

theorem e10 (d : R) : kop (e1 d) * kop (e0 d) = kop (![![0, 0, 0, 0, 0], ![0, 1, 0, d, 0], ![1, 0, 1, 0, d], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [e1, e0]

theorem e101 (d : R) : kop (e1 d) * kop (e0 d) * kop (e1 d) = kop (e1 d) := by
  rw [e10]; tl_ring [e1]

theorem e12 (d : R) : kop (e1 d) * kop (e2 d) = kop (![![0, 0, 0, 0, 0], ![d, 1, 0, 0, 0], ![0, 0, 1, 1, d], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]) := by
  tl_ring [e1, e2]

theorem e121 (d : R) : kop (e1 d) * kop (e2 d) * kop (e1 d) = kop (e1 d) := by
  rw [e12]; tl_ring [e1]

theorem e2_sq (d : R) : kop (e2 d) * kop (e2 d) = d • kop (e2 d) := by
  tl_ring [e2]

theorem e20_comm (d : R) : kop (e2 d) * kop (e0 d) = kop (e0 d) * kop (e2 d) := by
  tl_ring [e2, e0]

theorem e21 (d : R) : kop (e2 d) * kop (e1 d) = kop (![![1, d, 0, 1, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, d, 0, 1]]) := by
  tl_ring [e2, e1]

theorem e212 (d : R) : kop (e2 d) * kop (e1 d) * kop (e2 d) = kop (e2 d) := by
  rw [e21]; tl_ring [e2]

theorem e23 (d : R) : kop (e2 d) * kop (e3 d) = kop (![![1, d, 1, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, d, 1]]) := by
  tl_ring [e2, e3]

theorem e232 (d : R) : kop (e2 d) * kop (e3 d) * kop (e2 d) = kop (e2 d) := by
  rw [e23]; tl_ring [e2]

theorem e3_sq (d : R) : kop (e3 d) * kop (e3 d) = d • kop (e3 d) := by
  tl_ring [e3]

theorem e30_comm (d : R) : kop (e3 d) * kop (e0 d) = kop (e0 d) * kop (e3 d) := by
  tl_ring [e3, e0]

theorem e31_comm (d : R) : kop (e3 d) * kop (e1 d) = kop (e1 d) * kop (e3 d) := by
  tl_ring [e3, e1]

theorem e32 (d : R) : kop (e3 d) * kop (e2 d) = kop (![![0, 0, 0, 0, 0], ![d, 1, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 1, 1, d], ![0, 0, 0, 0, 0]]) := by
  tl_ring [e3, e2]

theorem e323 (d : R) : kop (e3 d) * kop (e2 d) * kop (e3 d) = kop (e3 d) := by
  rw [e32]; tl_ring [e3]

theorem e34 (d : R) : kop (e3 d) * kop (e4 d) = kop (![![0, 0, 0, 0, 0], ![0, 1, d, 0, 0], ![0, 0, 0, 0, 0], ![1, 0, 0, 1, d], ![0, 0, 0, 0, 0]]) := by
  tl_ring [e3, e4]

theorem e343 (d : R) : kop (e3 d) * kop (e4 d) * kop (e3 d) = kop (e3 d) := by
  rw [e34]; tl_ring [e3]

theorem e4_sq (d : R) : kop (e4 d) * kop (e4 d) = d • kop (e4 d) := by
  tl_ring [e4]

theorem e40_comm (d : R) : kop (e4 d) * kop (e0 d) = kop (e0 d) * kop (e4 d) := by
  tl_ring [e4, e0]

theorem e41_comm (d : R) : kop (e4 d) * kop (e1 d) = kop (e1 d) * kop (e4 d) := by
  tl_ring [e4, e1]

theorem e42_comm (d : R) : kop (e4 d) * kop (e2 d) = kop (e2 d) * kop (e4 d) := by
  tl_ring [e4, e2]

theorem e43 (d : R) : kop (e4 d) * kop (e3 d) = kop (![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![1, d, 1, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, d, 1]]) := by
  tl_ring [e4, e3]

theorem e434 (d : R) : kop (e4 d) * kop (e3 d) * kop (e4 d) = kop (e4 d) := by
  rw [e43]; tl_ring [e4]

/-! ### The words, scaled by `q²` per vertex -/

set_option maxHeartbeats 4000000

/-- `q² σ_0 σ_1⁻¹` on `(3,3)`. -/
def aV0 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![-q ^ 3, -q ^ 4, 0, -q ^ 3, 0],
    ![0, 0, -q ^ 4, 0, -q ^ 3],
    ![q ^ 2, q ^ 3, 0, q ^ 2 - 1, 0],
    ![-q, 0, q ^ 3, 0, q ^ 2 - 1]]

/-- `q² σ_1 σ_2⁻¹` on `(3,3)`. -/
def aV1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 4, -q ^ 3, 0, 0, 0],
    ![q ^ 3, q ^ 2 - 1, 0, -q, 0],
    ![0, 0, q ^ 2 - 1, q ^ 2, q ^ 3],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, -q ^ 3, -q ^ 3, -q ^ 4]]

/-- `q² σ_2 σ_3⁻¹` on `(3,3)`. -/
def aV2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2 - 1, q ^ 3, q ^ 2, 0, 0],
    ![-q ^ 3, -q ^ 4, -q ^ 3, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, 0, -q ^ 4, -q ^ 3],
    ![0, 0, -q, q ^ 3, q ^ 2 - 1]]

/-- `q² σ_3 σ_4⁻¹` on `(3,3)`. -/
def aV3 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![-q, q ^ 2 - 1, q ^ 3, 0, 0],
    ![0, -q ^ 3, -q ^ 4, 0, 0],
    ![q ^ 2, 0, 0, q ^ 2 - 1, q ^ 3],
    ![-q ^ 3, 0, 0, -q ^ 3, -q ^ 4]]

/-- The square of `aV0`. -/
def aV0s (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 4, 0, 0, 0, 0],
    ![q ^ 7 - 2 * q ^ 5, q ^ 8 - q ^ 6, 0, q ^ 7 - q ^ 5 + q ^ 3, 0],
    ![q ^ 4, 0, q ^ 8 - q ^ 6, 0, q ^ 7 - q ^ 5 + q ^ 3],
    ![-q ^ 6 + 2 * q ^ 4 - q ^ 2, -q ^ 7 + q ^ 5 - q ^ 3, 0, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, 0],
    ![-2 * q ^ 3 + q, 0, -q ^ 7 + q ^ 5 - q ^ 3, 0, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1]]

/-- The cube of `aV0`. -/
def aV0c (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 6, 0, 0, 0, 0],
    ![-q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6, 0, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, 0],
    ![-q ^ 8 + 2 * q ^ 6 - q ^ 4, 0, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6, 0, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3],
    ![q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + q ^ 2, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, 0, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, 0],
    ![q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, 0, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, 0, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1]]

/-- The square of `aV3`. -/
def aV3s (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 4, 0, 0, 0, 0],
    ![-2 * q ^ 3 + q, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3, 0, 0],
    ![q ^ 4, q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6, 0, 0],
    ![-q ^ 6 + 2 * q ^ 4 - q ^ 2, 0, 0, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3],
    ![q ^ 7 - 2 * q ^ 5, 0, 0, q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6]]

/-- The cube of `aV3`. -/
def aV3c (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 6, 0, 0, 0, 0],
    ![q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, 0, 0],
    ![-q ^ 8 + 2 * q ^ 6 - q ^ 4, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6, 0, 0],
    ![q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + q ^ 2, 0, 0, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3],
    ![-q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5, 0, 0, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6]]

/-- The square of `aV2`. -/
def aV2s (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 7 + q ^ 5 - q ^ 3, -q ^ 6 + 2 * q ^ 4 - q ^ 2, 0, 0],
    ![q ^ 7 - q ^ 5 + q ^ 3, q ^ 8 - q ^ 6, q ^ 7 - 2 * q ^ 5, 0, 0],
    ![0, 0, q ^ 4, 0, 0],
    ![0, 0, q ^ 4, q ^ 8 - q ^ 6, q ^ 7 - q ^ 5 + q ^ 3],
    ![0, 0, -2 * q ^ 3 + q, -q ^ 7 + q ^ 5 - q ^ 3, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1]]

/-- The free word. -/
def aF (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 12, 0, 0, 0, 0],
    ![-q ^ 21 + 4 * q ^ 19 - 8 * q ^ 17 + 12 * q ^ 15 - 14 * q ^ 13 + 12 * q ^ 11 - 8 * q ^ 9 + 4 * q ^ 7 - q ^ 5, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 + 12 * q ^ 16 - 14 * q ^ 14 + 13 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6, -q ^ 23 + 4 * q ^ 21 - 7 * q ^ 19 + 9 * q ^ 17 - 9 * q ^ 15 + 6 * q ^ 13 - 3 * q ^ 11 + q ^ 9, -q ^ 21 + 4 * q ^ 19 - 9 * q ^ 17 + 15 * q ^ 15 - 20 * q ^ 13 + 21 * q ^ 11 - 17 * q ^ 9 + 11 * q ^ 7 - 5 * q ^ 5 + q ^ 3, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 + 12 * q ^ 16 - 14 * q ^ 14 + 12 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6],
    ![q ^ 22 - 4 * q ^ 20 + 7 * q ^ 18 - 9 * q ^ 16 + 9 * q ^ 14 - 6 * q ^ 12 + 3 * q ^ 10 - q ^ 8, q ^ 23 - 4 * q ^ 21 + 7 * q ^ 19 - 9 * q ^ 17 + 9 * q ^ 15 - 6 * q ^ 13 + 3 * q ^ 11 - q ^ 9, q ^ 24 - 4 * q ^ 22 + 6 * q ^ 20 - 6 * q ^ 18 + 5 * q ^ 16 - 2 * q ^ 14 + q ^ 12, q ^ 22 - 4 * q ^ 20 + 8 * q ^ 18 - 12 * q ^ 16 + 14 * q ^ 14 - 12 * q ^ 12 + 8 * q ^ 10 - 4 * q ^ 8 + q ^ 6, q ^ 23 - 4 * q ^ 21 + 7 * q ^ 19 - 9 * q ^ 17 + 9 * q ^ 15 - 6 * q ^ 13 + 3 * q ^ 11 - q ^ 9],
    ![q ^ 20 - 4 * q ^ 18 + 9 * q ^ 16 - 15 * q ^ 14 + 20 * q ^ 12 - 21 * q ^ 10 + 17 * q ^ 8 - 11 * q ^ 6 + 5 * q ^ 4 - q ^ 2, q ^ 21 - 4 * q ^ 19 + 9 * q ^ 17 - 15 * q ^ 15 + 20 * q ^ 13 - 21 * q ^ 11 + 17 * q ^ 9 - 11 * q ^ 7 + 5 * q ^ 5 - q ^ 3, q ^ 22 - 4 * q ^ 20 + 8 * q ^ 18 - 12 * q ^ 16 + 14 * q ^ 14 - 12 * q ^ 12 + 8 * q ^ 10 - 4 * q ^ 8 + q ^ 6, q ^ 20 - 4 * q ^ 18 + 10 * q ^ 16 - 18 * q ^ 14 + 27 * q ^ 12 - 32 * q ^ 10 + 31 * q ^ 8 - 24 * q ^ 6 + 15 * q ^ 4 - 6 * q ^ 2 + 1, q ^ 21 - 4 * q ^ 19 + 9 * q ^ 17 - 15 * q ^ 15 + 20 * q ^ 13 - 21 * q ^ 11 + 17 * q ^ 9 - 11 * q ^ 7 + 5 * q ^ 5 - q ^ 3],
    ![-q ^ 21 + 4 * q ^ 19 - 8 * q ^ 17 + 12 * q ^ 15 - 14 * q ^ 13 + 12 * q ^ 11 - 8 * q ^ 9 + 4 * q ^ 7 - q ^ 5, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 + 12 * q ^ 16 - 14 * q ^ 14 + 12 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6, -q ^ 23 + 4 * q ^ 21 - 7 * q ^ 19 + 9 * q ^ 17 - 9 * q ^ 15 + 6 * q ^ 13 - 3 * q ^ 11 + q ^ 9, -q ^ 21 + 4 * q ^ 19 - 9 * q ^ 17 + 15 * q ^ 15 - 20 * q ^ 13 + 21 * q ^ 11 - 17 * q ^ 9 + 11 * q ^ 7 - 5 * q ^ 5 + q ^ 3, -q ^ 22 + 4 * q ^ 20 - 8 * q ^ 18 + 12 * q ^ 16 - 14 * q ^ 14 + 13 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6]]

/-- Half of the bond word. -/
def aB (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 6 - q ^ 4, q ^ 7, q ^ 6, 0, 0],
    ![-q ^ 7, -q ^ 8, -q ^ 7, -q ^ 9 + q ^ 7, -q ^ 8 + q ^ 6 - q ^ 4],
    ![0, 0, 0, -q ^ 6, -q ^ 5 + q ^ 3],
    ![0, 0, q ^ 6, q ^ 10 - q ^ 8, q ^ 9 - q ^ 7 + q ^ 5],
    ![0, 0, -q ^ 5, q ^ 7, q ^ 6 - q ^ 4]]

/-- The bond word. -/
def aBs (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 14 + q ^ 12 - 2 * q ^ 10 + q ^ 8, -q ^ 15 + q ^ 13 - q ^ 11, -q ^ 14 + q ^ 12 - q ^ 10, -q ^ 16 + q ^ 14 - q ^ 12, -q ^ 15 + q ^ 13 - 2 * q ^ 11 + q ^ 9],
    ![q ^ 15 - q ^ 13 + q ^ 11, q ^ 16 - q ^ 14, q ^ 13 - q ^ 11 + q ^ 9, -q ^ 19 + 3 * q ^ 17 - 3 * q ^ 15 + 2 * q ^ 13 - q ^ 11, -q ^ 18 + 3 * q ^ 16 - 4 * q ^ 14 + 5 * q ^ 12 - 3 * q ^ 10 + q ^ 8],
    ![0, 0, -q ^ 12 + q ^ 10 - q ^ 8, -q ^ 16 + q ^ 14 - q ^ 12 + q ^ 10, -q ^ 15 + q ^ 13 - 2 * q ^ 11 + 2 * q ^ 9 - q ^ 7],
    ![0, 0, q ^ 16 - 2 * q ^ 14 + q ^ 12 - q ^ 10, q ^ 20 - 2 * q ^ 18 + 2 * q ^ 16 - q ^ 14, q ^ 19 - 2 * q ^ 17 + 3 * q ^ 15 - 3 * q ^ 13 + q ^ 11],
    ![0, 0, q ^ 13 - q ^ 11 + q ^ 9, q ^ 17 - q ^ 15 + q ^ 13, q ^ 16 - q ^ 14 + 2 * q ^ 12 - q ^ 10]]

/-- Half of the bond word. -/
def aC (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 6 - q ^ 4, q ^ 7, -q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + q ^ 2, q ^ 6, -q ^ 9 + 2 * q ^ 7 - q ^ 5],
    ![-q ^ 7, -q ^ 8, q ^ 9 - 3 * q ^ 7 + 2 * q ^ 5, -q ^ 7, q ^ 10 - 2 * q ^ 8],
    ![0, 0, q ^ 6 - q ^ 4, q ^ 6, q ^ 7],
    ![0, 0, -q ^ 10 + q ^ 8 - q ^ 4, 0, -q ^ 11 + q ^ 9],
    ![0, 0, q ^ 9 - q ^ 7 + 2 * q ^ 3 - q, -q ^ 5, q ^ 10 - q ^ 8]]

/-- The bond word. -/
def aCs (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 14 + q ^ 12 - 2 * q ^ 10 + q ^ 8, -q ^ 15 + q ^ 13 - q ^ 11, -q ^ 18 + 3 * q ^ 16 - 7 * q ^ 14 + 9 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6, -q ^ 14 + 2 * q ^ 12 - 3 * q ^ 10 + q ^ 8, -q ^ 19 + 3 * q ^ 17 - 6 * q ^ 15 + 7 * q ^ 13 - 6 * q ^ 11 + 2 * q ^ 9],
    ![q ^ 15 - q ^ 13 + q ^ 11, q ^ 16 - q ^ 14, q ^ 19 - 3 * q ^ 17 + 6 * q ^ 15 - 7 * q ^ 13 + 4 * q ^ 11 - q ^ 9, q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11, q ^ 20 - 3 * q ^ 18 + 5 * q ^ 16 - 5 * q ^ 14 + 3 * q ^ 12],
    ![0, 0, q ^ 12 - q ^ 10, -q ^ 10, q ^ 13 - q ^ 11],
    ![0, 0, -q ^ 20 + 2 * q ^ 18 - 2 * q ^ 16 + 2 * q ^ 12 - 2 * q ^ 10 + q ^ 8, -q ^ 10, -q ^ 21 + 2 * q ^ 19 - 2 * q ^ 17 + q ^ 15 - q ^ 11],
    ![0, 0, q ^ 19 - 2 * q ^ 17 + 3 * q ^ 15 - q ^ 13 - 2 * q ^ 11 + 4 * q ^ 9 - 3 * q ^ 7 + q ^ 5, 2 * q ^ 9 - q ^ 7, q ^ 20 - 2 * q ^ 18 + 3 * q ^ 16 - 2 * q ^ 14 + 2 * q ^ 10 - q ^ 8]]

/-- The square of `aV1`. -/
def bV0s (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 8 - q ^ 6, q ^ 7 - q ^ 5 + q ^ 3, 0, q ^ 4, 0],
    ![-q ^ 7 + q ^ 5 - q ^ 3, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, 0, -2 * q ^ 3 + q, 0],
    ![0, 0, -q ^ 6 + q ^ 4 - 2 * q ^ 2 + 1, -q ^ 6 + 2 * q ^ 4 - q ^ 2, -q ^ 7 + q ^ 5 - q ^ 3],
    ![0, 0, 0, q ^ 4, 0],
    ![0, 0, q ^ 7 - q ^ 5 + q ^ 3, q ^ 7 - 2 * q ^ 5, q ^ 8 - q ^ 6]]

/-- The cube of `aV1`. -/
def bV0c (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, 0, -q ^ 8 + 2 * q ^ 6 - q ^ 4, 0],
    ![q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, 0, q ^ 7 - 3 * q ^ 5 + 3 * q ^ 3 - q, 0],
    ![0, 0, q ^ 10 - 2 * q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1, q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + q ^ 2, q ^ 11 - 2 * q ^ 9 + 2 * q ^ 7 - 2 * q ^ 5 + q ^ 3],
    ![0, 0, 0, q ^ 6, 0],
    ![0, 0, -q ^ 11 + 2 * q ^ 9 - 2 * q ^ 7 + 2 * q ^ 5 - q ^ 3, -q ^ 11 + 3 * q ^ 9 - 3 * q ^ 7 + q ^ 5, -q ^ 12 + 2 * q ^ 10 - q ^ 8 + q ^ 6]]

/-- `(q² + 1) q⁶ E(V₃³)` on `(3,2)`, `E` the expectation onto `H₅`. -/
def bK (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 12 + 3 * q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6, 0, 0, 0, 0],
    ![0, -q ^ 12 + 3 * q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6, 0, 0, 0],
    ![0, q ^ 11 - 3 * q ^ 9 + 4 * q ^ 7 - 4 * q ^ 5 + 3 * q ^ 3 - q, q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4 + 2 * q ^ 2 - 1, 0, 0],
    ![0, 0, 0, -q ^ 12 + 3 * q ^ 10 - 2 * q ^ 8 + 2 * q ^ 6, 0],
    ![q ^ 11 - 3 * q ^ 9 + 4 * q ^ 7 - 4 * q ^ 5 + 3 * q ^ 3 - q, 0, 0, q ^ 11 - 3 * q ^ 9 + 4 * q ^ 7 - 4 * q ^ 5 + 3 * q ^ 3 - q, q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4 + 2 * q ^ 2 - 1]]

/-- The free word. -/
def bF (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 24 - 5 * q ^ 22 + 9 * q ^ 20 - 10 * q ^ 18 + 9 * q ^ 16 - 4 * q ^ 14 + 2 * q ^ 12, q ^ 23 - 5 * q ^ 21 + 10 * q ^ 19 - 14 * q ^ 17 + 15 * q ^ 15 - 11 * q ^ 13 + 6 * q ^ 11 - 2 * q ^ 9, 0, q ^ 20 - 5 * q ^ 18 + 9 * q ^ 16 - 9 * q ^ 14 + 6 * q ^ 12 - 2 * q ^ 10, 0],
    ![-q ^ 23 + 5 * q ^ 21 - 10 * q ^ 19 + 14 * q ^ 17 - 15 * q ^ 15 + 11 * q ^ 13 - 6 * q ^ 11 + 2 * q ^ 9, -q ^ 22 + 5 * q ^ 20 - 11 * q ^ 18 + 18 * q ^ 16 - 22 * q ^ 14 + 22 * q ^ 12 - 15 * q ^ 10 + 8 * q ^ 8 - 2 * q ^ 6, 0, -q ^ 19 + 6 * q ^ 17 - 14 * q ^ 15 + 18 * q ^ 13 - 15 * q ^ 11 + 8 * q ^ 9 - 2 * q ^ 7, 0],
    ![q ^ 22 - 5 * q ^ 20 + 12 * q ^ 18 - 20 * q ^ 16 + 26 * q ^ 14 - 26 * q ^ 12 + 20 * q ^ 10 - 12 * q ^ 8 + 5 * q ^ 6 - q ^ 4, q ^ 21 - 5 * q ^ 19 + 13 * q ^ 17 - 24 * q ^ 15 + 35 * q ^ 13 - 41 * q ^ 11 + 38 * q ^ 9 - 28 * q ^ 7 + 16 * q ^ 5 - 6 * q ^ 3 + q, q ^ 20 - 3 * q ^ 18 + 7 * q ^ 16 - 11 * q ^ 14 + 16 * q ^ 12 - 18 * q ^ 10 + 18 * q ^ 8 - 14 * q ^ 6 + 10 * q ^ 4 - 5 * q ^ 2 + 1, q ^ 20 - 3 * q ^ 18 + 3 * q ^ 16 + 2 * q ^ 14 - 9 * q ^ 12 + 12 * q ^ 10 - 10 * q ^ 8 + 5 * q ^ 6 - q ^ 4, q ^ 21 - 3 * q ^ 19 + 6 * q ^ 17 - 9 * q ^ 15 + 11 * q ^ 13 - 12 * q ^ 11 + 10 * q ^ 9 - 7 * q ^ 7 + 4 * q ^ 5 - q ^ 3],
    ![0, 0, 0, -q ^ 18 + 3 * q ^ 16 - 2 * q ^ 14 + 2 * q ^ 12, 0],
    ![-q ^ 23 + 5 * q ^ 21 - 11 * q ^ 19 + 16 * q ^ 17 - 18 * q ^ 15 + 15 * q ^ 13 - 9 * q ^ 11 + 4 * q ^ 9 - q ^ 7, -q ^ 22 + 5 * q ^ 20 - 12 * q ^ 18 + 20 * q ^ 16 - 26 * q ^ 14 + 26 * q ^ 12 - 20 * q ^ 10 + 12 * q ^ 8 - 5 * q ^ 6 + q ^ 4, -q ^ 21 + 3 * q ^ 19 - 6 * q ^ 17 + 9 * q ^ 15 - 11 * q ^ 13 + 12 * q ^ 11 - 10 * q ^ 9 + 7 * q ^ 7 - 4 * q ^ 5 + q ^ 3, -q ^ 21 + 3 * q ^ 19 - 2 * q ^ 17 - 3 * q ^ 15 + 7 * q ^ 13 - 7 * q ^ 11 + 4 * q ^ 9 - q ^ 7, -q ^ 22 + 3 * q ^ 20 - 5 * q ^ 18 + 7 * q ^ 16 - 7 * q ^ 14 + 8 * q ^ 12 - 5 * q ^ 10 + 3 * q ^ 8 - q ^ 6]]

/-- Half of the bond word. -/
def bB (q : R) : Fin 5 → Fin 5 → R :=
  ![![0, -q ^ 5 + q ^ 3, -q ^ 6, 0, 0],
    ![-q ^ 5, q ^ 6 - q ^ 4, q ^ 7, 0, 0],
    ![q ^ 6, q ^ 9 - q ^ 7 + q ^ 5, q ^ 10 - q ^ 8, 0, 0],
    ![q ^ 6, 0, 0, q ^ 6 - q ^ 4, q ^ 7],
    ![-q ^ 7, -q ^ 8 + q ^ 6 - q ^ 4, -q ^ 9 + q ^ 7, -q ^ 7, -q ^ 8]]

/-- The bond word. -/
def bBs (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 12 + q ^ 10 - q ^ 8, -q ^ 15 + q ^ 13 - 2 * q ^ 11 + 2 * q ^ 9 - q ^ 7, -q ^ 16 + q ^ 14 - q ^ 12 + q ^ 10, 0, 0],
    ![q ^ 13 - q ^ 11 + q ^ 9, q ^ 16 - q ^ 14 + 2 * q ^ 12 - q ^ 10, q ^ 17 - q ^ 15 + q ^ 13, 0, 0],
    ![q ^ 16 - 2 * q ^ 14 + q ^ 12 - q ^ 10, q ^ 19 - 2 * q ^ 17 + 3 * q ^ 15 - 3 * q ^ 13 + q ^ 11, q ^ 20 - 2 * q ^ 18 + 2 * q ^ 16 - q ^ 14, 0, 0],
    ![-q ^ 14 + q ^ 12 - q ^ 10, -q ^ 15 + q ^ 13 - 2 * q ^ 11 + q ^ 9, -q ^ 16 + q ^ 14 - q ^ 12, -q ^ 14 + q ^ 12 - 2 * q ^ 10 + q ^ 8, -q ^ 15 + q ^ 13 - q ^ 11],
    ![q ^ 13 - q ^ 11 + q ^ 9, -q ^ 18 + 3 * q ^ 16 - 4 * q ^ 14 + 5 * q ^ 12 - 3 * q ^ 10 + q ^ 8, -q ^ 19 + 3 * q ^ 17 - 3 * q ^ 15 + 2 * q ^ 13 - q ^ 11, q ^ 15 - q ^ 13 + q ^ 11, q ^ 16 - q ^ 14]]

/-- Half of the bond word. -/
def bC (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 6 - q ^ 4, q ^ 7, q ^ 6, 0, 0],
    ![q ^ 9 - q ^ 7 + 2 * q ^ 3 - q, q ^ 10 - q ^ 8, -q ^ 5, 0, 0],
    ![-q ^ 10 + q ^ 8 - q ^ 4, -q ^ 11 + q ^ 9, 0, 0, 0],
    ![-q ^ 8 + 3 * q ^ 6 - 3 * q ^ 4 + q ^ 2, -q ^ 9 + 2 * q ^ 7 - q ^ 5, q ^ 6, q ^ 6 - q ^ 4, q ^ 7],
    ![q ^ 9 - 3 * q ^ 7 + 2 * q ^ 5, q ^ 10 - 2 * q ^ 8, -q ^ 7, -q ^ 7, -q ^ 8]]

/-- The bond word. -/
def bCs (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 12 - q ^ 10, q ^ 13 - q ^ 11, -q ^ 10, 0, 0],
    ![q ^ 19 - 2 * q ^ 17 + 3 * q ^ 15 - q ^ 13 - 2 * q ^ 11 + 4 * q ^ 9 - 3 * q ^ 7 + q ^ 5, q ^ 20 - 2 * q ^ 18 + 3 * q ^ 16 - 2 * q ^ 14 + 2 * q ^ 10 - q ^ 8, 2 * q ^ 9 - q ^ 7, 0, 0],
    ![-q ^ 20 + 2 * q ^ 18 - 2 * q ^ 16 + 2 * q ^ 12 - 2 * q ^ 10 + q ^ 8, -q ^ 21 + 2 * q ^ 19 - 2 * q ^ 17 + q ^ 15 - q ^ 11, -q ^ 10, 0, 0],
    ![-q ^ 18 + 3 * q ^ 16 - 7 * q ^ 14 + 9 * q ^ 12 - 8 * q ^ 10 + 4 * q ^ 8 - q ^ 6, -q ^ 19 + 3 * q ^ 17 - 6 * q ^ 15 + 7 * q ^ 13 - 6 * q ^ 11 + 2 * q ^ 9, -q ^ 14 + 2 * q ^ 12 - 3 * q ^ 10 + q ^ 8, -q ^ 14 + q ^ 12 - 2 * q ^ 10 + q ^ 8, -q ^ 15 + q ^ 13 - q ^ 11],
    ![q ^ 19 - 3 * q ^ 17 + 6 * q ^ 15 - 7 * q ^ 13 + 4 * q ^ 11 - q ^ 9, q ^ 20 - 3 * q ^ 18 + 5 * q ^ 16 - 5 * q ^ 14 + 3 * q ^ 12, q ^ 15 - 2 * q ^ 13 + 2 * q ^ 11, q ^ 15 - q ^ 13 + q ^ 11, q ^ 16 - q ^ 14]]

/-- `q σ_0`. -/
def sK0 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, -q, 0, -1, 0],
    ![-q, 0, -q, 0, -1]]

/-- `q σ_1⁻¹`. -/
def tK1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 0, 0, 0, 0],
    ![-q, -q ^ 2, 0, -q, 0],
    ![0, 0, -q ^ 2, 0, -q],
    ![0, 0, 0, 1, 0],
    ![0, 0, 0, 0, 1]]

theorem sK0_mul (q : R) : kop (sK0 q) * kop (tK1 q) = kop (aV0 q) := by
  kernel_ring [sK0, tK1, aV0]

/-- `q σ_1`. -/
def sK1 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![-q, -1, 0, -q, 0],
    ![0, 0, -1, 0, -q],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, 0, 0, q ^ 2]]

/-- `q σ_2⁻¹`. -/
def tK2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![-q ^ 2, -q, 0, 0, 0],
    ![0, 1, 0, 0, 0],
    ![0, 0, 1, 0, 0],
    ![0, 0, 0, 1, 0],
    ![0, 0, -q, -q, -q ^ 2]]

theorem sK1_mul (q : R) : kop (sK1 q) * kop (tK2 q) = kop (aV1 q) := by
  kernel_ring [sK1, tK2, aV1]

/-- `q σ_2`. -/
def sK2 (q : R) : Fin 5 → Fin 5 → R :=
  ![![-1, -q, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![0, 0, -q, -q, -1]]

/-- `q σ_3⁻¹`. -/
def tK3 (q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 0, 0, 0, 0],
    ![-q, -q ^ 2, -q, 0, 0],
    ![0, 0, 1, 0, 0],
    ![0, 0, 0, -q ^ 2, -q],
    ![0, 0, 0, 0, 1]]

theorem sK2_mul (q : R) : kop (sK2 q) * kop (tK3 q) = kop (aV2 q) := by
  kernel_ring [sK2, tK3, aV2]

/-- `q σ_3`. -/
def sK3 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![-q, -1, -q, 0, 0],
    ![0, 0, q ^ 2, 0, 0],
    ![0, 0, 0, -1, -q],
    ![0, 0, 0, 0, q ^ 2]]

/-- `q σ_4⁻¹`. -/
def tK4 (q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 0, 0, 0, 0],
    ![0, 1, 0, 0, 0],
    ![0, -q, -q ^ 2, 0, 0],
    ![0, 0, 0, 1, 0],
    ![-q, 0, 0, -q, -q ^ 2]]

theorem sK3_mul (q : R) : kop (sK3 q) * kop (tK4 q) = kop (aV3 q) := by
  kernel_ring [sK3, tK4, aV3]

/-- `q σ_4`. -/
def sK4 (q : R) : Fin 5 → Fin 5 → R :=
  ![![q ^ 2, 0, 0, 0, 0],
    ![0, q ^ 2, 0, 0, 0],
    ![0, -q, -1, 0, 0],
    ![0, 0, 0, q ^ 2, 0],
    ![-q, 0, 0, -q, -1]]

theorem aV0_sq (q : R) : kop (aV0 q) * kop (aV0 q) = kop (aV0s q) := by
  kernel_ring [aV0, aV0s]

theorem aV0_cu (q : R) : kop (aV0s q) * kop (aV0 q) = kop (aV0c q) := by
  kernel_ring [aV0, aV0c, aV0s]

theorem aV3_sq (q : R) : kop (aV3 q) * kop (aV3 q) = kop (aV3s q) := by
  kernel_ring [aV3, aV3s]

theorem aV3_cu (q : R) : kop (aV3s q) * kop (aV3 q) = kop (aV3c q) := by
  kernel_ring [aV3, aV3c, aV3s]

theorem aV2_sq (q : R) : kop (aV2 q) * kop (aV2 q) = kop (aV2s q) := by
  kernel_ring [aV2, aV2s]

theorem aF_eq (q : R) : kop (aV0c q) * kop (aV3c q) = kop (aF q) := by
  kernel_ring [aF, aV0c, aV3c]

theorem aB_eq (q : R) : kop (aV1 q) * kop (aV2s q) = kop (aB q) := by
  kernel_ring [aB, aV1, aV2s]

theorem aB_sq (q : R) : kop (aB q) * kop (aB q) = kop (aBs q) := by
  kernel_ring [aB, aBs]

theorem atrB (q : R) : LinearMap.trace R _ (kop (aF q) * kop (aBs q)) =
    2 * q ^ 32 - 6 * q ^ 30 + 12 * q ^ 28 - 16 * q ^ 26 + 15 * q ^ 24 - 12 * q ^ 22 + 6 * q ^ 20 - 2 * q ^ 18 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, aF, aBs]
  ring

theorem aC_eq (q : R) : kop (aV2s q) * kop (aV1 q) = kop (aC q) := by
  kernel_ring [aC, aV1, aV2s]

theorem aC_sq (q : R) : kop (aC q) * kop (aC q) = kop (aCs q) := by
  kernel_ring [aC, aCs]

theorem atrC (q : R) : LinearMap.trace R _ (kop (aF q) * kop (aCs q)) =
    -q ^ 38 + 7 * q ^ 36 - 27 * q ^ 34 + 72 * q ^ 32 - 141 * q ^ 30 + 221 * q ^ 28 - 283 * q ^ 26 + 301 * q ^ 24 - 271 * q ^ 22 + 203 * q ^ 20 - 127 * q ^ 18 + 64 * q ^ 16 - 25 * q ^ 14 + 7 * q ^ 12 - q ^ 10 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, aF, aCs]
  ring

theorem bV0_sq (q : R) : kop (aV1 q) * kop (aV1 q) = kop (bV0s q) := by
  kernel_ring [aV1, bV0s]

theorem bV0_cu (q : R) : kop (bV0s q) * kop (aV1 q) = kop (bV0c q) := by
  kernel_ring [aV1, bV0c, bV0s]

theorem bF_eq (q : R) : kop (bV0c q) * kop (bK q) = kop (bF q) := by
  kernel_ring [bF, bK, bV0c]

theorem bB_eq (q : R) : kop (aV2 q) * kop (aV3s q) = kop (bB q) := by
  kernel_ring [bB, aV2, aV3s]

theorem bB_sq (q : R) : kop (bB q) * kop (bB q) = kop (bBs q) := by
  kernel_ring [bB, bBs]

theorem btrB (q : R) : LinearMap.trace R _ (kop (bF q) * kop (bBs q)) =
    q ^ 36 - 2 * q ^ 34 + 4 * q ^ 32 - 4 * q ^ 30 + q ^ 28 + 6 * q ^ 26 - 15 * q ^ 24 + 15 * q ^ 22 - 11 * q ^ 20 + 4 * q ^ 18 - q ^ 16 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, bF, bBs]
  ring

theorem bC_eq (q : R) : kop (aV3s q) * kop (aV2 q) = kop (bC q) := by
  kernel_ring [bC, aV2, aV3s]

theorem bC_sq (q : R) : kop (bC q) * kop (bC q) = kop (bCs q) := by
  kernel_ring [bC, bCs]

theorem btrC (q : R) : LinearMap.trace R _ (kop (bF q) * kop (bCs q)) =
    -2 * q ^ 38 + 12 * q ^ 36 - 36 * q ^ 34 + 74 * q ^ 32 - 102 * q ^ 30 + 93 * q ^ 28 - 33 * q ^ 26 - 61 * q ^ 24 + 138 * q ^ 22 - 170 * q ^ 20 + 150 * q ^ 18 - 104 * q ^ 16 + 57 * q ^ 14 - 24 * q ^ 12 + 7 * q ^ 10 - q ^ 8 := by
  rw [trace_eq_sum]
  simp [ent_mul, ent_kop, Fin.sum_univ_succ, bF, bCs]
  ring

end QOU.Nuclear.BondWordB10Kernels
