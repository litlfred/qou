import QOU.MassTheory.BondCubicY311Poly
import QOU.Core.HeckeBlockHoefsmitOrth42
import QOU.MassTheory.HeckeTransport

/-!
# The bond cubic on the `H₅` block `(3,1,1)`, symbolically

The bond `B = σ₃σ₄⁻¹σ₂σ₃⁻¹` satisfies `B³ = −(1+x)B² + (1+x)B + 1`, `x = (q − q⁻¹)²`. On the two-row
blocks this is proved through Temperley–Lieb (`QOU.Mass.BondCubicTL`, `QOU.Mass.TLHecke*`). On
`(3,1,1)`, which is not two-row, it rested on a 300-digit numerical check. This file proves it
exactly.

`young k q = (dY q)⁻¹ • youngP_k` is Hoefsmit's seminormal `σ_{k+1}` in Young's rational
normalisation, on the corpus's standard tableaux, and `youngInv k = young k − (q − q⁻¹)`.
`bondP = dB · B` is a polynomial matrix: `bondProdP` is the product identity and `bondP_cubic` the
cubic, both polynomial and checked over any commutative ring. `young_bondCubic` is the cubic for
real `q > 1`, and `orth_bondCubic` carries it to Hoefsmit's orthogonal form `orth`, the corpus's
model (`computations/hoefsmit_mpmath.py`), along the diagonal `hoefsmitD`.

The matrices come from `computations/probes/bond_cubic_h5_lean_gen.py`; the proofs are written here. Nothing numerical
enters.
-/


namespace QOU.Mass.BondCubicY311

open QOU.Mass.HeckeTransport QOU.Mass.BondRecurrence QOU.KernelOperator
open QOU.Mass.HoefsmitOrth42 (
  hA hA' hB hA_m4 hA'_m4 hA_m3 hA'_m3 hA_m2 hA'_m2 hA_m1 hA_p1 hB_m4_sq hB_m4_pos hB_m3_sq
  hB_m3_pos hB_m2_sq hB_m2_pos cyclo_pos kop_diag_inv kop_diag_intertwine inv_smul_scale
  inv_smul_sub_scale)

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K]

/-! ### Over an ordered Euclidean field `K`, `q > 1` -/

omit [QOU.Core.EuclideanSqrt K] in
/-- Hoefsmit's seminormal `σ_{k+1}` on `(3,1,1)`, Young's normalisation. -/
noncomputable def young (k : Fin 4) (q : K) : Module.End K (Fin 6 → K) :=
  (dY q)⁻¹ • ![youngP_1 q, youngP_2 q, youngP_3 q, youngP_4 q] k

omit [QOU.Core.EuclideanSqrt K] in
/-- `σ_{k+1}⁻¹ = σ_{k+1} − (q − q⁻¹)`. -/
noncomputable def youngInv (k : Fin 4) (q : K) : Module.End K (Fin 6 → K) := young k q - (q - q⁻¹) • 1

omit [QOU.Core.EuclideanSqrt K] in
/-- The bond `σ₃σ₄⁻¹σ₂σ₃⁻¹` on `(3,1,1)`. -/
noncomputable def youngBond (q : K) : Module.End K (Fin 6 → K) := young 2 q * youngInv 3 q * young 1 q * youngInv 2 q

omit [QOU.Core.EuclideanSqrt K] in
/-- The shifted bond `σ₂σ₃⁻¹σ₁σ₂⁻¹` on `(3,1,1)`. -/
noncomputable def youngBond0 (q : K) : Module.End K (Fin 6 → K) :=
  young 1 q * youngInv 2 q * young 0 q * youngInv 1 q

omit [QOU.Core.EuclideanSqrt K] in
theorem young_0 (q : K) : young 0 q = (dY q)⁻¹ • youngP_1 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem young_1 (q : K) : young 1 q = (dY q)⁻¹ • youngP_2 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem young_2 (q : K) : young 2 q = (dY q)⁻¹ • youngP_3 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem young_3 (q : K) : young 3 q = (dY q)⁻¹ • youngP_4 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem dY_ne_zero (q : K) (hq : 1 < q) : dY q ≠ 0 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [dY]; positivity

omit [QOU.Core.EuclideanSqrt K] in
theorem dB_ne_zero (q : K) (hq : 1 < q) : dB q ≠ 0 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [dB]; positivity

omit [QOU.Core.EuclideanSqrt K] in
theorem young_eq_1 (q : K) (hq : 1 < q) : young 0 q = (q * dY q)⁻¹ • QP_1 q := by
  rw [young_0, QP_1]; exact inv_smul_scale (one_pos.trans hq).ne' _ (youngP_1 q)

omit [QOU.Core.EuclideanSqrt K] in
theorem youngInv_eq_1 (q : K) (hq : 1 < q) :
    youngInv 0 q = (q * dY q)⁻¹ • QI_1 q := by
  rw [youngInv, young_eq_1 q hq]
  exact inv_smul_sub_scale (by positivity) (dY_ne_zero q hq) _

omit [QOU.Core.EuclideanSqrt K] in
theorem young_eq_2 (q : K) (hq : 1 < q) : young 1 q = (q * dY q)⁻¹ • QP_2 q := by
  rw [young_1, QP_2]; exact inv_smul_scale (one_pos.trans hq).ne' _ (youngP_2 q)

omit [QOU.Core.EuclideanSqrt K] in
theorem youngInv_eq_2 (q : K) (hq : 1 < q) :
    youngInv 1 q = (q * dY q)⁻¹ • QI_2 q := by
  rw [youngInv, young_eq_2 q hq]
  exact inv_smul_sub_scale (by positivity) (dY_ne_zero q hq) _

omit [QOU.Core.EuclideanSqrt K] in
theorem young_eq_3 (q : K) (hq : 1 < q) : young 2 q = (q * dY q)⁻¹ • QP_3 q := by
  rw [young_2, QP_3]; exact inv_smul_scale (one_pos.trans hq).ne' _ (youngP_3 q)

omit [QOU.Core.EuclideanSqrt K] in
theorem youngInv_eq_3 (q : K) (hq : 1 < q) :
    youngInv 2 q = (q * dY q)⁻¹ • QI_3 q := by
  rw [youngInv, young_eq_3 q hq]
  exact inv_smul_sub_scale (by positivity) (dY_ne_zero q hq) _

omit [QOU.Core.EuclideanSqrt K] in
theorem young_eq_4 (q : K) (hq : 1 < q) : young 3 q = (q * dY q)⁻¹ • QP_4 q := by
  rw [young_3, QP_4]; exact inv_smul_scale (one_pos.trans hq).ne' _ (youngP_4 q)

omit [QOU.Core.EuclideanSqrt K] in
theorem youngInv_eq_4 (q : K) (hq : 1 < q) :
    youngInv 3 q = (q * dY q)⁻¹ • QI_4 q := by
  rw [youngInv, young_eq_4 q hq]
  exact inv_smul_sub_scale (by positivity) (dY_ne_zero q hq) _

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem youngBond0_eq (q : K) (hq : 1 < q) : youngBond0 q = (dB q)⁻¹ • bondP q := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  have hdB := dB_ne_zero q hq
  rw [youngBond0, young_eq_2 q hq, youngInv_eq_3 q hq, young_eq_1 q hq, youngInv_eq_2 q hq]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [bondProdP, smul_smul]
  congr 1
  rw [show gB q = (q * dY q) ^ 4 * (dB q)⁻¹ by rw [← gB_mul_dB q, mul_inv_cancel_right₀ hdB]]
  linear_combination (dB q)⁻¹ * (1 + (q * dY q)⁻¹ * (q * dY q) + ((q * dY q)⁻¹ * (q * dY q)) ^ 2 + ((q * dY q)⁻¹ * (q * dY q)) ^ 3) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)
  all_goals ring

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in

omit [QOU.Core.EuclideanSqrt K] in
/-- **The bond cubic on `(3,1,1)`**, shifted to `σ₂σ₃⁻¹σ₁σ₂⁻¹`, in Young's form. -/
theorem young_bond0_cubic (q : K) (hq : 1 < q) : BondCubic ((q - q⁻¹) ^ 2) (youngBond0 q) := by
  have hq0 : q ≠ 0 := by positivity
  have hdB := dB_ne_zero q hq
  have hs : (dB q)⁻¹ * dB q = 1 := inv_mul_cancel₀ hdB
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hP := bondP_cubic q
  unfold BondCubic
  rw [youngBond0_eq q hq]
  simp only [smul_pow]
  refine ext_ent fun i j => ?_
  have h := congrArg (fun T => ent T i j) hP
  simp only [ent_add, ent_sub, ent_smul, ent_zero] at h ⊢
  linear_combination ((dB q)⁻¹ ^ 3 * q⁻¹ ^ 2) * h + (q⁻¹ ^ 2*(ent (bondP q) i j*dB q*(dB q)⁻¹ ^ 2*q ^ 4 - ent (bondP q) i j*dB q*(dB q)⁻¹ ^ 2*q ^ 2 + ent (bondP q) i j*dB q*(dB q)⁻¹ ^ 2 + ent (bondP q) i j*(dB q)⁻¹*q ^ 4 - ent (bondP q) i j*(dB q)⁻¹*q ^ 2 + ent (bondP q) i j*(dB q)⁻¹ - ent (bondP q ^ 2) i j*(dB q)⁻¹ ^ 2*q ^ 4 + ent (bondP q ^ 2) i j*(dB q)⁻¹ ^ 2*q ^ 2 - ent (bondP q ^ 2) i j*(dB q)⁻¹ ^ 2 + dB q ^ 2*ent (1 : Module.End K (Fin 6 → K)) i j*(dB q)⁻¹ ^ 2*q ^ 2 + dB q*ent (1 : Module.End K (Fin 6 → K)) i j*(dB q)⁻¹*q ^ 2 + ent (1 : Module.End K (Fin 6 → K)) i j*q ^ 2)) * hs +
    (ent (bondP q) i j*q⁻¹*(dB q)⁻¹*q ^ 3 - ent (bondP q) i j*q⁻¹*(dB q)⁻¹*q + ent (bondP q) i j*(dB q)⁻¹*q ^ 2 + ent (bondP q) i j*(dB q)⁻¹ - ent (bondP q ^ 2) i j*q⁻¹*(dB q)⁻¹ ^ 2*q ^ 3 + ent (bondP q ^ 2) i j*q⁻¹*(dB q)⁻¹ ^ 2*q - ent (bondP q ^ 2) i j*(dB q)⁻¹ ^ 2*q ^ 2 - ent (bondP q ^ 2) i j*(dB q)⁻¹ ^ 2 - ent (bondP q ^ 3) i j*q⁻¹*(dB q)⁻¹ ^ 3*q - ent (bondP q ^ 3) i j*(dB q)⁻¹ ^ 3 + ent (1 : Module.End K (Fin 6 → K)) i j*q⁻¹*q + ent (1 : Module.End K (Fin 6 → K)) i j) * hqq

omit [QOU.Core.EuclideanSqrt K] in
theorem young_def_1 (q : K) : young 0 q = (dY q)⁻¹ • youngP_1 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem young_def_2 (q : K) : young 1 q = (dY q)⁻¹ • youngP_2 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem young_def_3 (q : K) : young 2 q = (dY q)⁻¹ • youngP_3 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem young_def_4 (q : K) : young 3 q = (dY q)⁻¹ • youngP_4 q := rfl

omit [QOU.Core.EuclideanSqrt K] in
theorem young_braid_1 (q : K) :
    young 0 q * young 1 q * young 0 q = young 1 q * young 0 q * young 1 q := by
  rw [young_def_1, young_def_2]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [braidP_1]

omit [QOU.Core.EuclideanSqrt K] in
theorem young_braid_2 (q : K) :
    young 1 q * young 2 q * young 1 q = young 2 q * young 1 q * young 2 q := by
  rw [young_def_2, young_def_3]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [braidP_2]

omit [QOU.Core.EuclideanSqrt K] in
theorem young_braid_3 (q : K) :
    young 2 q * young 3 q * young 2 q = young 3 q * young 2 q * young 3 q := by
  rw [young_def_3, young_def_4]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [braidP_3]

omit [QOU.Core.EuclideanSqrt K] in
theorem young_comm_13 (q : K) : young 0 q * young 2 q = young 2 q * young 0 q := by
  rw [young_def_1, young_def_3]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [commP_13]

omit [QOU.Core.EuclideanSqrt K] in
theorem young_comm_14 (q : K) : young 0 q * young 3 q = young 3 q * young 0 q := by
  rw [young_def_1, young_def_4]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [commP_14]

omit [QOU.Core.EuclideanSqrt K] in
theorem young_comm_24 (q : K) : young 1 q * young 3 q = young 3 q * young 1 q := by
  rw [young_def_2, young_def_4]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [commP_24]

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad_1 (q : K) (hq : 1 < q) : young 0 q * youngInv 0 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_1 q hq, youngInv_eq_1 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP_1, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad'_1 (q : K) (hq : 1 < q) : youngInv 0 q * young 0 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_1 q hq, youngInv_eq_1 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP'_1, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad_2 (q : K) (hq : 1 < q) : young 1 q * youngInv 1 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_2 q hq, youngInv_eq_2 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP_2, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad'_2 (q : K) (hq : 1 < q) : youngInv 1 q * young 1 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_2 q hq, youngInv_eq_2 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP'_2, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad_3 (q : K) (hq : 1 < q) : young 2 q * youngInv 2 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_3 q hq, youngInv_eq_3 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP_3, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad'_3 (q : K) (hq : 1 < q) : youngInv 2 q * young 2 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_3 q hq, youngInv_eq_3 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP'_3, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad_4 (q : K) (hq : 1 < q) : young 3 q * youngInv 3 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_4 q hq, youngInv_eq_4 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP_4, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
set_option linter.unnecessarySeqFocus false in
set_option linter.unusedSimpArgs false in
theorem young_quad'_4 (q : K) (hq : 1 < q) : youngInv 3 q * young 3 q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_4 q hq, youngInv_eq_4 q hq, smul_mul_assoc, mul_smul_comm, smul_smul,
    quadP'_4, smul_smul]
  convert one_smul K (1 : Module.End K (Fin 6 → K)) using 2
  linear_combination ((q * dY q)⁻¹ * (q * dY q) + 1) * mul_inv_cancel₀ (mul_ne_zero hq0 hY)

omit [QOU.Core.EuclideanSqrt K] in
/-- The shift `c = σ₁σ₂σ₃σ₄`. -/
noncomputable def shiftC (q : K) : Module.End K (Fin 6 → K) := young 0 q * young 1 q * young 2 q * young 3 q

omit [QOU.Core.EuclideanSqrt K] in
/-- `c⁻¹ = σ₄⁻¹σ₃⁻¹σ₂⁻¹σ₁⁻¹`. -/
noncomputable def shiftCInv (q : K) : Module.End K (Fin 6 → K) :=
  youngInv 3 q * youngInv 2 q * youngInv 1 q * youngInv 0 q

omit [QOU.Core.EuclideanSqrt K] in
theorem shiftC_mul_inv (q : K) (hq : 1 < q) : shiftC q * shiftCInv q = 1 :=
  mul4_inv (young_quad_1 q hq) (young_quad_2 q hq) (young_quad_3 q hq) (young_quad_4 q hq)

omit [QOU.Core.EuclideanSqrt K] in
theorem shiftC_inv_mul (q : K) (hq : 1 < q) : shiftCInv q * shiftC q = 1 :=
  inv4_mul (young_quad'_1 q hq) (young_quad'_2 q hq) (young_quad'_3 q hq) (young_quad'_4 q hq)

omit [QOU.Core.EuclideanSqrt K] in
theorem shift_1 (q : K) : shiftC q * young 0 q = young 1 q * shiftC q :=
  shift_one (young_comm_13 q).symm (young_comm_14 q).symm (young_braid_1 q)

omit [QOU.Core.EuclideanSqrt K] in
theorem shift_2 (q : K) : shiftC q * young 1 q = young 2 q * shiftC q :=
  shift_two (young_comm_13 q) (young_comm_24 q).symm (young_braid_2 q)

omit [QOU.Core.EuclideanSqrt K] in
theorem shift_3 (q : K) : shiftC q * young 2 q = young 3 q * shiftC q :=
  shift_three (young_comm_14 q) (young_comm_24 q) (young_braid_3 q)

omit [QOU.Core.EuclideanSqrt K] in
theorem shiftInv_1 (q : K) : shiftC q * youngInv 0 q = youngInv 1 q * shiftC q := by
  rw [youngInv, youngInv, mul_sub, shift_1 q, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one,
    one_mul]

omit [QOU.Core.EuclideanSqrt K] in
theorem shiftInv_2 (q : K) : shiftC q * youngInv 1 q = youngInv 2 q * shiftC q := by
  rw [youngInv, youngInv, mul_sub, shift_2 q, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one,
    one_mul]

omit [QOU.Core.EuclideanSqrt K] in
theorem shiftInv_3 (q : K) : shiftC q * youngInv 2 q = youngInv 3 q * shiftC q := by
  rw [youngInv, youngInv, mul_sub, shift_3 q, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one,
    one_mul]

omit [QOU.Core.EuclideanSqrt K] in
/-- **The bond cubic on `(3,1,1)`**, in Young's form: `c` conjugates the shifted bond to it. -/
theorem young_bondCubic (q : K) (hq : 1 < q) : BondCubic ((q - q⁻¹) ^ 2) (youngBond q) := by
  have h : shiftC q * (young 1 q * youngInv 2 q * young 0 q * youngInv 1 q) =
      (young 2 q * youngInv 3 q * young 1 q * youngInv 2 q) * shiftC q :=
    intertwine_mul (intertwine_mul (intertwine_mul (shift_2 q) (shiftInv_3 q)) (shift_1 q))
      (shiftInv_2 q)
  exact bondCubic_of_intertwine_end one_ne_zero (by rw [one_smul]; exact shiftC_mul_inv q hq) h
    (young_bond0_cubic q hq)

/-- The diagonal rescaling from Young's normalisation to Hoefsmit's orthogonal one. -/
noncomputable def hoefsmitD (q : K) : Module.End K (Fin 6 → K) :=
  kop fun i j => if i = j then ![hB (-4) q * hB (-3) q ^ 2 * hB (-2) q, hB (-4) q * hB (-3) q * hB (-2) q, hB (-3) q * hB (-2) q, hB (-4) q * hB (-3) q, hB (-3) q, 1] i else 0

/-- Its inverse. -/
noncomputable def hoefsmitDInv (q : K) : Module.End K (Fin 6 → K) :=
  kop fun i j => if i = j then ![(hB (-4) q * hB (-3) q ^ 2 * hB (-2) q)⁻¹, (hB (-4) q * hB (-3) q * hB (-2) q)⁻¹, (hB (-3) q * hB (-2) q)⁻¹, (hB (-4) q * hB (-3) q)⁻¹, (hB (-3) q)⁻¹, (1)⁻¹] i else 0

theorem hoefsmitD_isInv (q : K) (hq : 1 < q) :
    hoefsmitD q * hoefsmitDInv q = 1 ∧ hoefsmitDInv q * hoefsmitD q = 1 := by
  have := hB_m4_pos q hq
  have := hB_m3_pos q hq
  have := hB_m2_pos q hq
  refine kop_diag_inv (fun i => ?_) fun i => ?_ <;> fin_cases i
  all_goals first | rfl | exact ne_of_gt (by simp; try positivity)

theorem hoefsmitD_mul_inv (q : K) (hq : 1 < q) : hoefsmitD q * hoefsmitDInv q = 1 :=
  (hoefsmitD_isInv q hq).1

theorem hoefsmitD_inv_mul (q : K) (hq : 1 < q) : hoefsmitDInv q * hoefsmitD q = 1 :=
  (hoefsmitD_isInv q hq).2

/-- Hoefsmit's orthogonal `σ_{k+1}` on `(3,1,1)`, exactly as in `hoefsmit_mpmath.py`. -/
noncomputable def orth (k : Fin 4) (q : K) : Module.End K (Fin 6 → K) :=
  ![kop ![![hA 1 q, 0, 0, 0, 0, 0], ![0, hA 1 q, 0, 0, 0, 0], ![0, 0, hA 1 q, 0, 0, 0], ![0, 0, 0, hA (-1) q, 0, 0], ![0, 0, 0, 0, hA (-1) q, 0], ![0, 0, 0, 0, 0, hA (-1) q]],
    kop ![![hA 1 q, 0, 0, 0, 0, 0], ![0, hA (-2) q, 0, hB (-2) q, 0, 0], ![0, 0, hA (-2) q, 0, hB (-2) q, 0], ![0, hB (-2) q, 0, hA' (-2) q, 0, 0], ![0, 0, hB (-2) q, 0, hA' (-2) q, 0], ![0, 0, 0, 0, 0, hA (-1) q]],
    kop ![![hA (-3) q, hB (-3) q, 0, 0, 0, 0], ![hB (-3) q, hA' (-3) q, 0, 0, 0, 0], ![0, 0, hA (-1) q, 0, 0, 0], ![0, 0, 0, hA 1 q, 0, 0], ![0, 0, 0, 0, hA (-3) q, hB (-3) q], ![0, 0, 0, 0, hB (-3) q, hA' (-3) q]],
    kop ![![hA (-1) q, 0, 0, 0, 0, 0], ![0, hA (-4) q, hB (-4) q, 0, 0, 0], ![0, hB (-4) q, hA' (-4) q, 0, 0, 0], ![0, 0, 0, hA (-4) q, hB (-4) q, 0], ![0, 0, 0, hB (-4) q, hA' (-4) q, 0], ![0, 0, 0, 0, 0, hA 1 q]]] k

omit [QOU.Core.EuclideanSqrt K] in
theorem val0 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA 1 q := by
  rw [hA_p1 q hq, inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val1 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-1) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m1 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val2 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1)*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-2) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m2 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val3 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 4*(q ^ 2 + 1)*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA' (-2) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA'_m2 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val4 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 := by
  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

theorem val5 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3) = hB (-2) q ^ 2 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hB_m2_sq q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val6 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA (-3) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m3 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val7 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 6*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA' (-3) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA'_m3 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val8 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 := by
  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

theorem val9 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 4*(q ^ 4 + 1) ^ 3) = hB (-3) q ^ 2 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hB_m3_sq q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val10 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1)*(q ^ 4 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-4) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m4 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val11 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 8*(q ^ 2 + 1)*(q ^ 4 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA' (-4) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA'_m4 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val12 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 := by
  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

theorem val13 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3*(q ^ 4 - q ^ 3 + q ^ 2 - q + 1)*(q ^ 4 + q ^ 3 + q ^ 2 + q + 1)) = hB (-4) q ^ 2 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hB_m4_sq q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

/-- **Young to Hoefsmit**: `hoefsmitD · σ_1^{Young} = σ_1^{orth} · hoefsmitD`. -/
theorem orth_intertwine_1 (q : K) (hq : 1 < q) :
    hoefsmitD q * young 0 q = orth 0 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q) * val0 q hq
  · linear_combination (hB (-4) q * hB (-3) q * hB (-2) q) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val0 q hq
  · linear_combination (hB (-4) q * hB (-3) q) * val1 q hq
  · linear_combination (hB (-3) q) * val1 q hq
  · linear_combination (1) * val1 q hq

/-- **Young to Hoefsmit**: `hoefsmitD · σ_2^{Young} = σ_2^{orth} · hoefsmitD`. -/
theorem orth_intertwine_2 (q : K) (hq : 1 < q) :
    hoefsmitD q * young 1 q = orth 1 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q) * val0 q hq
  · linear_combination (hB (-4) q * hB (-3) q * hB (-2) q) * val2 q hq
  · linear_combination (hB (-4) q * hB (-3) q * hB (-2) q) * val4 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val2 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val4 q hq
  · linear_combination (hB (-4) q * hB (-3) q) * val5 q hq
  · linear_combination (hB (-4) q * hB (-3) q) * val3 q hq
  · linear_combination (hB (-3) q) * val5 q hq
  · linear_combination (hB (-3) q) * val3 q hq
  · linear_combination (1) * val1 q hq

/-- **Young to Hoefsmit**: `hoefsmitD · σ_3^{Young} = σ_3^{orth} · hoefsmitD`. -/
theorem orth_intertwine_3 (q : K) (hq : 1 < q) :
    hoefsmitD q * young 2 q = orth 2 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q) * val6 q hq
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q) * val8 q hq
  · linear_combination (hB (-4) q * hB (-3) q * hB (-2) q) * val9 q hq
  · linear_combination (hB (-4) q * hB (-3) q * hB (-2) q) * val7 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val1 q hq
  · linear_combination (hB (-4) q * hB (-3) q) * val0 q hq
  · linear_combination (hB (-3) q) * val6 q hq
  · linear_combination (hB (-3) q) * val8 q hq
  · linear_combination (1) * val9 q hq
  · linear_combination (1) * val7 q hq

/-- **Young to Hoefsmit**: `hoefsmitD · σ_4^{Young} = σ_4^{orth} · hoefsmitD`. -/
theorem orth_intertwine_4 (q : K) (hq : 1 < q) :
    hoefsmitD q * young 3 q = orth 3 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q) * val1 q hq
  · linear_combination (hB (-4) q * hB (-3) q * hB (-2) q) * val10 q hq
  · linear_combination (hB (-4) q * hB (-3) q * hB (-2) q) * val12 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val13 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val11 q hq
  · linear_combination (hB (-4) q * hB (-3) q) * val10 q hq
  · linear_combination (hB (-4) q * hB (-3) q) * val12 q hq
  · linear_combination (hB (-3) q) * val13 q hq
  · linear_combination (hB (-3) q) * val11 q hq
  · linear_combination (1) * val0 q hq

/-- `σ_{k+1}⁻¹` in the orthogonal form. -/
noncomputable def orthInv (k : Fin 4) (q : K) : Module.End K (Fin 6 → K) := orth k q - (q - q⁻¹) • 1

theorem orth_sigma (q : K) (hq : 1 < q) (k : Fin 4) :
    hoefsmitD q * young k q = orth k q * hoefsmitD q := by
  fin_cases k
  · exact orth_intertwine_1 q hq
  · exact orth_intertwine_2 q hq
  · exact orth_intertwine_3 q hq
  · exact orth_intertwine_4 q hq

theorem orth_sigmaInv (q : K) (hq : 1 < q) (k : Fin 4) :
    hoefsmitD q * youngInv k q = orthInv k q * hoefsmitD q := by
  rw [youngInv, orthInv, mul_sub, orth_sigma q hq k, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_one, one_mul]

/-- **The bond cubic on `(3,1,1)`, in the corpus's orthogonal form.** -/
theorem orth_bondCubic (q : K) (hq : 1 < q) :
    BondCubic ((q - q⁻¹) ^ 2) (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) := by
  have h : hoefsmitD q * youngBond q =
      (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) * hoefsmitD q :=
    intertwine_mul (intertwine_mul (intertwine_mul (orth_sigma q hq 2) (orth_sigmaInv q hq 3))
      (orth_sigma q hq 1)) (orth_sigmaInv q hq 2)
  exact bondCubic_of_intertwine_end one_ne_zero (by rw [one_smul]; exact hoefsmitD_mul_inv q hq) h
    (young_bondCubic q hq)

end QOU.Mass.BondCubicY311
