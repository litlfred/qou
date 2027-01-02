import QOU.MassTheory.BondCubicTL6
import QOU.Core.HeckeBlockHoefsmitOrth42
import QOU.MassTheory.HeckeTransport

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Temperley–Lieb module `S6D0` is the Hecke block `(3,3)`

`QOU.Mass.BondCubicTL6` works on a Temperley–Lieb standard module of `TL_6` through
`σᵢ ↦ q − Eᵢ`. This file identifies it with the `H_6(q)` irreducible `(3,3)` as the corpus
computes it (`computations/hoefsmit_mpmath.py`).

`young k q` is Hoefsmit's seminormal `σ_{k+1}` in Young's rational normalisation, on the corpus's
standard tableaux, written `(dY q)⁻¹ • youngP_k`. `tlIso` is a polynomial intertwiner from the TL
module (`intertwine_k`), invertible up to the scalar `dT q ≠ 0` (`tlIso_mul_adj`, `tlIso_adj_mul`).
`orth k q` is Hoefsmit's orthogonal form, with `hA`, `hA'`, `hB` from `QOU.Mass.HoefsmitOrth42`, and
`hoefsmitD` conjugates Young's form to it (`orth_intertwine_k`). The consequences are
`orth_word_trace` (every braid word has the same trace on the TL module and in `orth`) and
`orth_bondCubic`.

The matrices come from `computations/probes/tl_hecke_block_lean_gen.py`; the proofs are written here. Nothing numerical
enters.
-/

namespace QOU.Mass.TLHecke33

open QOU.Mass.BondCubicTL6 QOU.Mass.HeckeTransport QOU.Mass.BondRecurrence QOU.KernelOperator
open QOU.Mass.HoefsmitOrth42 (
  hA hA' hB hA_m3 hA'_m3 hA_m2 hA'_m2 hA_m1 hA_p1 hB_m3_sq hB_m3_pos hB_m2_sq hB_m2_pos cyclo_pos
  kop_diag_inv kop_diag_intertwine isUnit_qsq_add_one isUnit_cyclo3_neg isUnit_cyclo3_pos
  isUnit_hB_m3 isUnit_hB_m2 ring_inverse_mul_eq_of_eq_mul ring_inverse_mul_eq_mul_ring_inverse)

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K]

/-- The common denominator of the seminormal matrices. -/
def dY {R : Type*} [CommRing R] (q : R) : R := q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2

/-- The scalar `tlIso · tlIsoAdj`. -/
def dT {R : Type*} [CommRing R] (q : R) : R := -(q ^ 2 + 1) ^ 4*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2

variable {R : Type*} [CommRing R]

set_option maxHeartbeats 8000000 in
/-- `dY · σ_1` in the seminormal model, a polynomial matrix. -/
def youngP_1 (q : R) : Module.End R (Fin 5 → R) :=
  kop ![![q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0, 0, 0], ![0, q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0, 0], ![0, 0, q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0], ![0, 0, 0, -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0], ![0, 0, 0, 0, -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2]]

set_option maxHeartbeats 8000000 in
/-- `dY · σ_2` in the seminormal model, a polynomial matrix. -/
def youngP_2 (q : R) : Module.End R (Fin 5 → R) :=
  kop ![![q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0, 0, 0], ![0, -(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0], ![0, 0, -(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2], ![0, q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3, 0, q ^ 4*(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0], ![0, 0, q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3, 0, q ^ 4*(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2]]

set_option maxHeartbeats 8000000 in
/-- `dY · σ_3` in the seminormal model, a polynomial matrix. -/
def youngP_3 (q : R) : Module.End R (Fin 5 → R) :=
  kop ![![-(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0, 0], ![q*(q ^ 2 + 1) ^ 4*(q ^ 4 + 1), q ^ 6*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, 0, 0], ![0, 0, q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0], ![0, 0, 0, q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0], ![0, 0, 0, 0, -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2]]

set_option maxHeartbeats 8000000 in
/-- `dY · σ_4` in the seminormal model, a polynomial matrix. -/
def youngP_4 (q : R) : Module.End R (Fin 5 → R) :=
  kop ![![q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0, 0, 0], ![0, -(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0], ![0, q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3, q ^ 4*(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0], ![0, 0, 0, -(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2], ![0, 0, 0, q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3, q ^ 4*(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2]]

set_option maxHeartbeats 8000000 in
/-- `dY · σ_5` in the seminormal model, a polynomial matrix. -/
def youngP_5 (q : R) : Module.End R (Fin 5 → R) :=
  kop ![![q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0, 0, 0], ![0, q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0, 0], ![0, 0, -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0, 0], ![0, 0, 0, q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2, 0], ![0, 0, 0, 0, -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2]]

set_option maxHeartbeats 8000000 in
/-- The intertwiner from the TL module to the seminormal block. -/
def tlIso (q : R) : Module.End R (Fin 5 → R) :=
  kop ![![-(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, 0, 0, 0], ![q*(q ^ 2 + 1) ^ 3, (q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, 0, 0], ![0, -q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, 0], ![0, -q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0], ![q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), q ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), (q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)]]

set_option maxHeartbeats 8000000 in
/-- The adjugate of `tlIso` divided by the gcd of its entries. -/
def tlIsoAdj (q : R) : Module.End R (Fin 5 → R) :=
  kop ![![(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, 0, 0, 0], ![-q*(q ^ 2 + 1) ^ 3, -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, 0, 0], ![q ^ 2*(q ^ 2 + 1) ^ 2, q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), (q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, 0], ![q ^ 2*(q ^ 2 + 1) ^ 2, q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0, (q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), 0], ![-q*(q ^ 2 + 1) ^ 3, -q ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), -q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), -q*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1), -(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)]]

set_option maxHeartbeats 8000000 in
theorem intertwineP_1 (q qi : R) (hq : q * qi = 1) :
    tlIso q * (dY q • (q • 1 - kop (tlE1S6D0 q qi))) = youngP_1 q * tlIso q := by
  simp only [tlIso, youngP_1, dY]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_mul, ent_smul, ent_sub, ent_one, ent_kop, tlE1S6D0, Fin.sum_univ_succ] <;>
    first | ring1 | grind

set_option maxHeartbeats 8000000 in
theorem intertwineP_2 (q qi : R) (hq : q * qi = 1) :
    tlIso q * (dY q • (q • 1 - kop (tlE2S6D0 q qi))) = youngP_2 q * tlIso q := by
  simp only [tlIso, youngP_2, dY]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_mul, ent_smul, ent_sub, ent_one, ent_kop, tlE2S6D0, Fin.sum_univ_succ] <;>
    first | ring1 | grind

set_option maxHeartbeats 8000000 in
theorem intertwineP_3 (q qi : R) (hq : q * qi = 1) :
    tlIso q * (dY q • (q • 1 - kop (tlE3S6D0 q qi))) = youngP_3 q * tlIso q := by
  simp only [tlIso, youngP_3, dY]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_mul, ent_smul, ent_sub, ent_one, ent_kop, tlE3S6D0, Fin.sum_univ_succ] <;>
    first | ring1 | grind

set_option maxHeartbeats 8000000 in
theorem intertwineP_4 (q qi : R) (hq : q * qi = 1) :
    tlIso q * (dY q • (q • 1 - kop (tlE4S6D0 q qi))) = youngP_4 q * tlIso q := by
  simp only [tlIso, youngP_4, dY]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_mul, ent_smul, ent_sub, ent_one, ent_kop, tlE4S6D0, Fin.sum_univ_succ] <;>
    first | ring1 | grind

set_option maxHeartbeats 8000000 in
theorem intertwineP_5 (q qi : R) (hq : q * qi = 1) :
    tlIso q * (dY q • (q • 1 - kop (tlE5S6D0 q qi))) = youngP_5 q * tlIso q := by
  simp only [tlIso, youngP_5, dY]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_mul, ent_smul, ent_sub, ent_one, ent_kop, tlE5S6D0, Fin.sum_univ_succ] <;>
    first | ring1 | grind

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem tlIso_mul_adj (q : R) : tlIso q * tlIsoAdj q = dT q • (1 : Module.End R (Fin 5 → R)) := by
  simp only [tlIso, tlIsoAdj, dT]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_mul, ent_smul, ent_one, ent_kop, Fin.sum_univ_succ] <;> ring

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem tlIso_adj_mul (q : R) : tlIsoAdj q * tlIso q = dT q • (1 : Module.End R (Fin 5 → R)) := by
  simp only [tlIso, tlIsoAdj, dT]
  refine ext_ent fun a b => ?_
  fin_cases a <;> fin_cases b <;>
    simp [ent_mul, ent_smul, ent_one, ent_kop, Fin.sum_univ_succ] <;> ring

/-! ### Over an ordered Euclidean commutative ring `K`, `qi = Ring.inverse q`, `q > 1` -/

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- Hoefsmit's seminormal `σ_{k+1}` on `(3,3)`, Young's normalisation. -/
noncomputable def young (k : Fin 5) (q : K) : Module.End K (Fin 5 → K) :=
  Ring.inverse (dY q) • ![youngP_1 q, youngP_2 q, youngP_3 q, youngP_4 q, youngP_5 q] k

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem young_0 (q : K) : young 0 q = Ring.inverse (dY q) • youngP_1 q := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem young_1 (q : K) : young 1 q = Ring.inverse (dY q) • youngP_2 q := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem young_2 (q : K) : young 2 q = Ring.inverse (dY q) • youngP_3 q := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem young_3 (q : K) : young 3 q = Ring.inverse (dY q) • youngP_4 q := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem young_4 (q : K) : young 4 q = Ring.inverse (dY q) • youngP_5 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem dY_ne_zero (q : K) (hq : 1 < q) : dY q ≠ 0 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [dY]; positivity

omit [QOU.Core.EuclideanSqrt K] in
theorem dT_ne_zero (q : K) (hq : 1 < q) : dT q ≠ 0 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [dT, neg_mul, neg_mul]
  exact neg_ne_zero.2 (by positivity)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem isUnit_dY (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : IsUnit (dY q) := by
  rw [dY]
  exact ((hqU.mul ((isUnit_qsq_add_one hpowU).pow 2)).mul
    ((isUnit_cyclo3_neg hpowU).pow 2)).mul ((isUnit_cyclo3_pos hpowU).pow 2)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- **Intertwining**: `tlIso · σ_1^{TL} = σ_1^{Young} · tlIso`. -/
theorem intertwine_1 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    tlIso q * (q • 1 - kop (tlE1S6D0 q (Ring.inverse q))) = young 0 q * tlIso q := by
  have h := intertwineP_1 q (Ring.inverse q) (Ring.mul_inverse_cancel q hqU)
  rw [mul_smul_comm] at h
  rw [young_0, smul_mul_assoc, ← h, smul_smul,
    Ring.inverse_mul_cancel _ (isUnit_dY q hqU hpowU), one_smul]

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- **Intertwining**: `tlIso · σ_2^{TL} = σ_2^{Young} · tlIso`. -/
theorem intertwine_2 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    tlIso q * (q • 1 - kop (tlE2S6D0 q (Ring.inverse q))) = young 1 q * tlIso q := by
  have h := intertwineP_2 q (Ring.inverse q) (Ring.mul_inverse_cancel q hqU)
  rw [mul_smul_comm] at h
  rw [young_1, smul_mul_assoc, ← h, smul_smul,
    Ring.inverse_mul_cancel _ (isUnit_dY q hqU hpowU), one_smul]

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- **Intertwining**: `tlIso · σ_3^{TL} = σ_3^{Young} · tlIso`. -/
theorem intertwine_3 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    tlIso q * (q • 1 - kop (tlE3S6D0 q (Ring.inverse q))) = young 2 q * tlIso q := by
  have h := intertwineP_3 q (Ring.inverse q) (Ring.mul_inverse_cancel q hqU)
  rw [mul_smul_comm] at h
  rw [young_2, smul_mul_assoc, ← h, smul_smul,
    Ring.inverse_mul_cancel _ (isUnit_dY q hqU hpowU), one_smul]

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- **Intertwining**: `tlIso · σ_4^{TL} = σ_4^{Young} · tlIso`. -/
theorem intertwine_4 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    tlIso q * (q • 1 - kop (tlE4S6D0 q (Ring.inverse q))) = young 3 q * tlIso q := by
  have h := intertwineP_4 q (Ring.inverse q) (Ring.mul_inverse_cancel q hqU)
  rw [mul_smul_comm] at h
  rw [young_3, smul_mul_assoc, ← h, smul_smul,
    Ring.inverse_mul_cancel _ (isUnit_dY q hqU hpowU), one_smul]

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- **Intertwining**: `tlIso · σ_5^{TL} = σ_5^{Young} · tlIso`. -/
theorem intertwine_5 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    tlIso q * (q • 1 - kop (tlE5S6D0 q (Ring.inverse q))) = young 4 q * tlIso q := by
  have h := intertwineP_5 q (Ring.inverse q) (Ring.mul_inverse_cancel q hqU)
  rw [mul_smul_comm] at h
  rw [young_4, smul_mul_assoc, ← h, smul_smul,
    Ring.inverse_mul_cancel _ (isUnit_dY q hqU hpowU), one_smul]

/-- The diagonal rescaling from Young's normalisation to Hoefsmit's orthogonal one. -/
noncomputable def hoefsmitD (q : K) : Module.End K (Fin 5 → K) :=
  kop fun i j => if i = j then ![hB (-3) q * hB (-2) q ^ 2, hB (-2) q ^ 2, hB (-2) q, hB (-2) q, 1] i else 0

/-- Its inverse. -/
noncomputable def hoefsmitDInv (q : K) : Module.End K (Fin 5 → K) :=
  kop fun i j => if i = j then ![Ring.inverse (hB (-3) q * hB (-2) q ^ 2), Ring.inverse (hB (-2) q ^ 2), Ring.inverse (hB (-2) q), Ring.inverse (hB (-2) q), Ring.inverse (1)] i else 0

theorem hoefsmitD_isInv (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * hoefsmitDInv q = 1 ∧ hoefsmitDInv q * hoefsmitD q = 1 := by
  have h3 := isUnit_hB_m3 q hq hqU hpowU
  have h2 := isUnit_hB_m2 q hq hqU hpowU
  refine kop_diag_inv fun i => ?_
  fin_cases i
  · exact Ring.mul_inverse_cancel _ (h3.mul (h2.pow 2))
  · exact Ring.mul_inverse_cancel _ (h2.pow 2)
  · exact Ring.mul_inverse_cancel _ h2
  · exact Ring.mul_inverse_cancel _ h2
  · exact Ring.mul_inverse_cancel _ isUnit_one

theorem hoefsmitD_mul_inv (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * hoefsmitDInv q = 1 :=
  (hoefsmitD_isInv q hq hqU hpowU).1

theorem hoefsmitD_inv_mul (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitDInv q * hoefsmitD q = 1 :=
  (hoefsmitD_isInv q hq hqU hpowU).2

/-- Hoefsmit's orthogonal `σ_{k+1}` on `(3,3)`, exactly as in `hoefsmit_mpmath.py`. -/
noncomputable def orth (k : Fin 5) (q : K) : Module.End K (Fin 5 → K) :=
  ![kop ![![hA 1 q, 0, 0, 0, 0], ![0, hA 1 q, 0, 0, 0], ![0, 0, hA 1 q, 0, 0], ![0, 0, 0, hA (-1) q, 0], ![0, 0, 0, 0, hA (-1) q]],
    kop ![![hA 1 q, 0, 0, 0, 0], ![0, hA (-2) q, 0, hB (-2) q, 0], ![0, 0, hA (-2) q, 0, hB (-2) q], ![0, hB (-2) q, 0, hA' (-2) q, 0], ![0, 0, hB (-2) q, 0, hA' (-2) q]],
    kop ![![hA (-3) q, hB (-3) q, 0, 0, 0], ![hB (-3) q, hA' (-3) q, 0, 0, 0], ![0, 0, hA 1 q, 0, 0], ![0, 0, 0, hA 1 q, 0], ![0, 0, 0, 0, hA (-1) q]],
    kop ![![hA 1 q, 0, 0, 0, 0], ![0, hA (-2) q, hB (-2) q, 0, 0], ![0, hB (-2) q, hA' (-2) q, 0, 0], ![0, 0, 0, hA (-2) q, hB (-2) q], ![0, 0, 0, hB (-2) q, hA' (-2) q]],
    kop ![![hA 1 q, 0, 0, 0, 0], ![0, hA 1 q, 0, 0, 0], ![0, 0, hA (-1) q, 0, 0], ![0, 0, 0, hA 1 q, 0], ![0, 0, 0, 0, hA (-1) q]]] k

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val0 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA 1 q := by
  rw [hA_p1 q hqU hpowU]
  exact ring_inverse_mul_eq_of_eq_mul (isUnit_dY q hqU hpowU) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val1 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (-(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-1) q := by
  rw [hA_m1 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY q hqU hpowU) hqU (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val2 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (-(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-2) q := by
  rw [hA_m2 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY q hqU hpowU)
    (hqU.mul (isUnit_qsq_add_one hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val3 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q ^ 4*(q ^ 2 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA' (-2) q := by
  rw [hA'_m2 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY q hqU hpowU)
    (isUnit_qsq_add_one hpowU) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val4 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 :=
  ring_inverse_mul_eq_of_eq_mul (isUnit_dY q hqU hpowU) (by rw [dY]; ring)

theorem val5 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3) = hB (-2) q ^ 2 := by
  rw [hB_m2_sq q hq hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY q hqU hpowU)
    ((isUnit_qsq_add_one hpowU).pow 2) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val6 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (-(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA (-3) q := by
  rw [hA_m3 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY q hqU hpowU)
    ((hqU.mul (isUnit_cyclo3_neg hpowU)).mul (isUnit_cyclo3_pos hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val7 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q ^ 6*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA' (-3) q := by
  rw [hA'_m3 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY q hqU hpowU)
    ((isUnit_cyclo3_neg hpowU).mul (isUnit_cyclo3_pos hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val8 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 :=
  ring_inverse_mul_eq_of_eq_mul (isUnit_dY q hqU hpowU) (by rw [dY]; ring)

theorem val9 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 + 1) ^ 4*(q ^ 4 + 1)) = hB (-3) q ^ 2 := by
  rw [hB_m3_sq q hq hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY q hqU hpowU)
    (((isUnit_cyclo3_neg hpowU).pow 2).mul ((isUnit_cyclo3_pos hpowU).pow 2)) (by rw [dY]; ring)

/-- **Young to Hoefsmit**: `hoefsmitD · σ_1^{Young} = σ_1^{orth} · hoefsmitD`. -/
theorem orth_intertwine_1 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young 0 q = orth 0 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (hB (-2) q) * val1 q hqU hpowU
  · linear_combination (1) * val1 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_2^{Young} = σ_2^{orth} · hoefsmitD`. -/
theorem orth_intertwine_2 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young 1 q = orth 1 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val2 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val4 q hqU hpowU
  · linear_combination (hB (-2) q) * val2 q hqU hpowU
  · linear_combination (hB (-2) q) * val4 q hqU hpowU
  · linear_combination (hB (-2) q) * val5 q hq hqU hpowU
  · linear_combination (hB (-2) q) * val3 q hqU hpowU
  · linear_combination (1) * val5 q hq hqU hpowU
  · linear_combination (1) * val3 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_3^{Young} = σ_3^{orth} · hoefsmitD`. -/
theorem orth_intertwine_3 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young 2 q = orth 2 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val6 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val8 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val9 q hq hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val7 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (1) * val1 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_4^{Young} = σ_4^{orth} · hoefsmitD`. -/
theorem orth_intertwine_4 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young 3 q = orth 3 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val2 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val4 q hqU hpowU
  · linear_combination (hB (-2) q) * val5 q hq hqU hpowU
  · linear_combination (hB (-2) q) * val3 q hqU hpowU
  · linear_combination (hB (-2) q) * val2 q hqU hpowU
  · linear_combination (hB (-2) q) * val4 q hqU hpowU
  · linear_combination (1) * val5 q hq hqU hpowU
  · linear_combination (1) * val3 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_5^{Young} = σ_5^{orth} · hoefsmitD`. -/
theorem orth_intertwine_5 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young 4 q = orth 4 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q) * val1 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (1) * val1 q hqU hpowU

/-! ### Consequences -/

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- `σ_{k+1}` on the TL module, at `qi = Ring.inverse q`. -/
noncomputable def tlSigma (k : Fin 5) (q : K) : Module.End K (Fin 5 → K) :=
  q • 1 - kop (![tlE1S6D0 q (Ring.inverse q), tlE2S6D0 q (Ring.inverse q), tlE3S6D0 q (Ring.inverse q), tlE4S6D0 q (Ring.inverse q), tlE5S6D0 q (Ring.inverse q)] k)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- `σ_{k+1}⁻¹` on the TL module, at `qi = Ring.inverse q`. -/
noncomputable def tlSigmaInv (k : Fin 5) (q : K) : Module.End K (Fin 5 → K) :=
  Ring.inverse q • 1 - kop (![tlE1S6D0 q (Ring.inverse q), tlE2S6D0 q (Ring.inverse q), tlE3S6D0 q (Ring.inverse q), tlE4S6D0 q (Ring.inverse q), tlE5S6D0 q (Ring.inverse q)] k)

/-- `σ_{k+1}⁻¹` in the orthogonal form: `σ − (q − q⁻¹)`. -/
noncomputable def orthInv (k : Fin 5) (q : K) : Module.End K (Fin 5 → K) :=
  orth k q - (q - Ring.inverse q) • 1

/-- The composite intertwiner `hoefsmitD · tlIso`, from the TL module to the orthogonal form. -/
noncomputable def fullIso (q : K) : Module.End K (Fin 5 → K) := hoefsmitD q * tlIso q

/-- Its inverse up to `dT`. -/
noncomputable def fullIsoAdj (q : K) : Module.End K (Fin 5 → K) := tlIsoAdj q * hoefsmitDInv q

section Ordered

variable (q : K) (hq : 1 < q) (hqU : IsUnit q)
  (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
include hq hqU hpowU

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] hq in
theorem young_sigma (k : Fin 5) : tlIso q * tlSigma k q = young k q * tlIso q := by
  fin_cases k
  · exact intertwine_1 q hqU hpowU
  · exact intertwine_2 q hqU hpowU
  · exact intertwine_3 q hqU hpowU
  · exact intertwine_4 q hqU hpowU
  · exact intertwine_5 q hqU hpowU

theorem orth_sigma (k : Fin 5) : hoefsmitD q * young k q = orth k q * hoefsmitD q := by
  fin_cases k
  · exact orth_intertwine_1 q hqU hpowU
  · exact orth_intertwine_2 q hq hqU hpowU
  · exact orth_intertwine_3 q hq hqU hpowU
  · exact orth_intertwine_4 q hq hqU hpowU
  · exact orth_intertwine_5 q hqU hpowU

theorem full_sigma (k : Fin 5) : fullIso q * tlSigma k q = orth k q * fullIso q := by
  rw [fullIso, mul_assoc, young_sigma q hqU hpowU, ← mul_assoc, orth_sigma q hq hqU hpowU, mul_assoc]

theorem full_sigmaInv (k : Fin 5) : fullIso q * tlSigmaInv k q = orthInv k q * fullIso q := by
  have hsplit : tlSigmaInv k q = tlSigma k q - (q - Ring.inverse q) • 1 := by
    rw [tlSigmaInv, tlSigma]; module
  rw [hsplit, mul_sub, full_sigma q hq hqU hpowU, orthInv, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_one, one_mul]

theorem fullIso_mul_adj : fullIso q * fullIsoAdj q = dT q • 1 := by
  rw [fullIso, fullIsoAdj, mul_assoc, ← mul_assoc (tlIso q), tlIso_mul_adj, smul_mul_assoc,
    one_mul, mul_smul_comm, hoefsmitD_mul_inv q hq hqU hpowU]

theorem fullIso_adj_mul : fullIsoAdj q * fullIso q = dT q • 1 := by
  rw [fullIso, fullIsoAdj, mul_assoc, ← mul_assoc (hoefsmitDInv q),
    hoefsmitD_inv_mul q hq hqU hpowU, one_mul, tlIso_adj_mul]

/-- **Every braid word has the same trace on the TL module and in Hoefsmit's orthogonal
`(3,3)`.** -/
theorem orth_word_trace (w : List (Fin 5 × Bool)) :
    LinearMap.trace K _ (wordEval (orth · q) (orthInv · q) w) =
      LinearMap.trace K _ (wordEval (tlSigma · q) (tlSigmaInv · q) w) :=
  trace_word_eq_of_intertwine_end (dT_ne_zero q hq) (fullIso_mul_adj q hq hqU hpowU)
    (fullIso_adj_mul q hq hqU hpowU) (full_sigma q hq hqU hpowU) (full_sigmaInv q hq hqU hpowU) w

/-- **The bond cubic in Hoefsmit's orthogonal `(3,3)`.** -/
theorem orth_bondCubic :
    BondCubic ((q - Ring.inverse q) ^ 2) (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) := by
  have hbond : kop (bondS6D0 q (Ring.inverse q)) =
      tlSigma 2 q * tlSigmaInv 3 q * tlSigma 1 q * tlSigmaInv 2 q := by
    simp only [tlSigma, tlSigmaInv, kop_eq_symm, bondS6D0, map_mul, map_sub, map_smul, map_one]
    rfl
  have h : fullIso q * kop (bondS6D0 q (Ring.inverse q)) =
      (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) * fullIso q :=
    hbond ▸ intertwine_mul (intertwine_mul (intertwine_mul (full_sigma q hq hqU hpowU 2)
      (full_sigmaInv q hq hqU hpowU 3)) (full_sigma q hq hqU hpowU 1))
      (full_sigmaInv q hq hqU hpowU 2)
  exact bondCubic_of_intertwine_end (dT_ne_zero q hq) (fullIso_mul_adj q hq hqU hpowU) h
    (by
      have h' := congrArg LinearMap.toMatrixAlgEquiv'.symm
        (bondS6D0_cubic q (Ring.inverse q) (Ring.mul_inverse_cancel q hqU))
      simp only [map_add, map_pow, map_smul, map_one] at h'
      rw [BondCubic, kop_eq_symm]
      exact h')

end Ordered

end QOU.Mass.TLHecke33
