/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.SpectralDualityTransfer
import QOU.Nuclear.HeckePairTemperleyLieb

/-!
# The two-row Jimbo data on `V ⊗ V ⊗ V`

Continuation of `SpectralDualityTransfer` (bean `qou-brng`). Any commutative ring `R`, `q : Rˣ`,
with `[3]` a unit (the semisimple locus at three strands). No `sorry`, no `ℝ`, no measured value.

**Human statement.** On `V^{⊗3}`, `V = R²`, let `T₁ = Ř ⊗ 1`, `T₂ = 1 ⊗ Ř` (standard braiding).

* `T₁`, `T₂` satisfy the Hecke relation (`T1_sq`, `T2_sq`).
* The coproduct cleared Casimir is `(3 − 2q⁻² + q⁻⁴) + q⁻¹(q − q⁻¹)²·S` with
  `S = T₁ + T₂ + T₂T₁T₂` the sum of the three Hecke reflections (`casimirVVV_eq`).
* `S` has only the two eigenvalues `q³ + 2q` and `q − q⁻¹` on `V^{⊗3}` (`Slit_quad`): the
  `(1,1,1)` block does not occur, as Jimbo duality predicts for `dim V = 2`.
* The JM sum `J = L₁ + L₂ + L₃ = 1 + T₁² + T₂T₁²T₂` equals `3 + (q − q⁻¹)·S` (`jm3_eq`).
* Hence `jimboThree`: an instance of `TwoRowJimboData q (End V^{⊗3}) 3` with `J` the JM sum and `C`
  the coproduct Casimir, both literal operators, and `jimboThree_operator`:
  `(q² − 1)·J + (1 + q⁻²) = q²·C` on `V^{⊗3}`.

The `8 × 8` entry checks are brute force (`fin_cases` + `grind`, heartbeats raised).

-- Ref: [jimbo1986] Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [leitner2026] docs/audits/2026-12-05-spectral-relations-across-duality.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.SpectralDualityTransfer

open Finset Polynomial Matrix QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.BlockSimilarityInvariants
open scoped Kronecker

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! #### Three strands: `V ⊗ V ⊗ V` -/

/-- `End(V ⊗ V ⊗ V)`, basis `v_a ⊗ v_b ⊗ v_c` indexed by `(a, (b, c))`. -/
abbrev M8 (R : Type*) [CommRing R] := Matrix (Fin 2 × (Fin 2 × Fin 2)) (Fin 2 × (Fin 2 × Fin 2)) R

/-- `Δ³(K) = K ⊗ K ⊗ K`. -/
def K3 : M8 R := K1 q ⊗ₖ DK q
/-- `Δ³(K⁻¹)`. -/
def Kinv3 : M8 R := Kinv1 q ⊗ₖ DKinv q
/-- `Δ³(E) = (id ⊗ Δ)Δ(E) = E ⊗ Δ(K) + 1 ⊗ Δ(E)`. -/
def E3 : M8 R := E1 ⊗ₖ DK q + (1 : M2 R) ⊗ₖ DE q
/-- `Δ³(F) = F ⊗ 1 + K⁻¹ ⊗ Δ(F)`. -/
def F3 : M8 R := F1 ⊗ₖ (1 : M4 R) + Kinv1 q ⊗ₖ DF q

/-- **The coproduct cleared Casimir on `V ⊗ V ⊗ V`.** -/
def casimirVVV : M8 R :=
  (qp q 1 - qp q (-1)) ^ 2 • (F3 q * E3 q) + qp q 1 • K3 q + qp q (-1) • Kinv3 q

/-- The Hecke generator on strands 1, 2: `T₁ = Ř ⊗ 1`. -/
def T1 : M8 R := Matrix.of fun x y => Rcheck q (x.1, x.2.1) (y.1, y.2.1) * (1 : M2 R) x.2.2 y.2.2
/-- The Hecke generator on strands 2, 3: `T₂ = 1 ⊗ Ř`. -/
def T2 : M8 R := (1 : M2 R) ⊗ₖ Rcheck q

theorem M8_ext_iff {X Y : M8 R} :
    X = Y ↔ ∀ i j k i' j' k' : Fin 2, X (i, j, k) (i', j', k') = Y (i, j, k) (i', j', k') := by
  constructor
  · rintro rfl; simp
  · intro h; ext ⟨i, j, k⟩ ⟨i', j', k'⟩; exact h i j k i' j' k'

theorem T2_sq : T2 q * T2 q = (qp q 1 - qp q (-1)) • T2 q + (1 : M8 R) := by
  rw [T2, ← mul_kronecker_mul, one_mul, Rcheck_sq, kronecker_add, kronecker_smul,
    one_kronecker_one]

set_option maxHeartbeats 4000000 in
theorem T1_sq : T1 q * T1 q = (qp q 1 - qp q (-1)) • T1 q + (1 : M8 R) := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M8_ext_iff]
  intro i j k i' j' k'
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases i' <;> fin_cases j' <;> fin_cases k' <;>
    simp [T1, Rcheck, e00, e01, e10, e11, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.one_apply] <;> grind

set_option maxHeartbeats 20000000 in
/-- **The three-strand Casimir in the Hecke generators:**
`C_{V⊗V⊗V} = (3 − 2q⁻² + q⁻⁴) + q⁻¹(q − q⁻¹)²·(T₁ + T₂ + T₂T₁T₂)`. -/
theorem casimirVVV_eq : casimirVVV q
    = (3 - 2 * qp q (-1) ^ 2 + qp q (-1) ^ 4) • (1 : M8 R)
      + (qp q (-1) * (qp q 1 - qp q (-1)) ^ 2) • (T1 q + T2 q + T2 q * T1 q * T2 q) := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M8_ext_iff]
  intro i j k i' j' k'
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases i' <;> fin_cases j' <;> fin_cases k' <;>
    simp [casimirVVV, T1, T2, K3, Kinv3, E3, F3, DK, DKinv, DE, DF, K1, Kinv1, E1, F1, Rcheck,
      e00, e01, e10, e11, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Matrix.one_apply] <;> grind

/-- `T₁ + T₂ + T₂T₁T₂` (the sum of the three Hecke reflections) written out entrywise, basis
`v_a ⊗ v_b ⊗ v_c` with `x = q`, `y = q⁻¹`. -/
def Slit : M8 R := Matrix.of fun x y =>
  (![![![![![![(qp q 1^3 + 2*qp q 1), (0)], ![(0), (0)]], ![![(0), (0)], ![(0), (0)]]], ![![![(0), (qp q 1)], ![(1), (0)]], ![![(qp q 1), (0)], ![(0), (0)]]]], ![![![![(0), (1)], ![(2*qp q 1 - qp q (-1)), (0)]], ![![(qp q 1^2), (0)], ![(0), (0)]]], ![![![(0), (0)], ![(0), (qp q 1)]], ![![(0), (1)], ![(qp q 1), (0)]]]]], ![![![![![(0), (qp q 1)], ![(qp q 1^2), (0)]], ![![(qp q 1^3 + qp q 1 - qp q (-1)), (0)], ![(0), (0)]]], ![![![(0), (0)], ![(0), (1)]], ![![(0), (2*qp q 1 - qp q (-1))], ![(qp q 1^2), (0)]]]], ![![![![(0), (0)], ![(0), (qp q 1)]], ![![(0), (qp q 1^2)], ![(qp q 1^3 + qp q 1 - qp q (-1)), (0)]]], ![![![(0), (0)], ![(0), (0)]], ![![(0), (0)], ![(0), (qp q 1^3 + 2*qp q 1)]]]]]] : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → R) x.1 x.2.1 x.2.2 y.1 y.2.1 y.2.2

set_option maxHeartbeats 20000000 in
theorem reflSum_eq_Slit : T1 q + T2 q + T2 q * T1 q * T2 q = Slit q := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M8_ext_iff]
  intro i j k i' j' k'
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases i' <;> fin_cases j' <;> fin_cases k' <;>
    simp [Slit, T1, T2, Rcheck, e00, e01, e10, e11, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.one_apply] <;> grind

set_option maxHeartbeats 4000000 in
/-- **No `(1,1,1)` block on `V^{⊗3}`:** the reflection sum has only the two eigenvalues
`q³ + 2q` (block `(3)`) and `q − q⁻¹` (block `(2,1)`). -/
theorem Slit_quad : (Slit q - (qp q 1 ^ 3 + 2 * qp q 1) • (1 : M8 R))
    * (Slit q - (qp q 1 - qp q (-1)) • (1 : M8 R)) = 0 := by
  have hxy := qp_one_mul_qp_neg_one q
  rw [M8_ext_iff]
  intro i j k i' j' k'
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases i' <;> fin_cases j' <;> fin_cases k' <;>
    simp [Slit, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply,
      Matrix.sub_apply] <;> grind

theorem qp_four : qp q 4 = (qp q 1 : R) ^ 4 := by
  rw [show (4 : ℤ) = 2 + 2 by norm_num, qp_add, qp_two]; ring

theorem qp_neg_four : qp q (-4) = (qp q (-1) : R) ^ 4 := by
  rw [show (-4 : ℤ) = -2 + -2 by norm_num, qp_add, qp_neg_two]; ring

/-- The JM sum on three strands, `L₁ + L₂ + L₃ = 1 + T₁² + T₂T₁²T₂`. -/
def jm3 : M8 R := 1 + T1 q * T1 q + T2 q * T1 q * T1 q * T2 q

/-- **`J = 3 + (q − q⁻¹)·S`** with `S = T₁ + T₂ + T₂T₁T₂`. -/
theorem jm3_eq : jm3 q = (3 : R) • (1 : M8 R) + (qp q 1 - qp q (-1)) • Slit q := by
  rw [← reflSum_eq_Slit, jm3]
  have h : T2 q * T1 q * T1 q * T2 q = T2 q * (T1 q * T1 q) * T2 q := by simp [mul_assoc]
  rw [h, T1_sq, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, T2_sq]
  module

/-- The two isotypic idempotents on `V^{⊗3}` as polynomials in `S`, with `u = (s₃ − s₁)⁻¹`,
`s₃ = q³ + 2q`, `s₁ = q − q⁻¹`. -/
noncomputable def idem3Poly (u : R) : Fin 2 → R[X] :=
  ![C u * (X - C (qp q 1 - qp q (-1))), C u * (C (qp q 1 ^ 3 + 2 * qp q 1) - X)]

theorem aeval_Slit_quad :
    aeval (Slit q) ((X - C (qp q 1 ^ 3 + 2 * qp q 1)) * (X - C (qp q 1 - qp q (-1)))) = 0 := by
  rw [map_mul, map_sub, map_sub, aeval_X, aeval_C, aeval_C, Algebra.algebraMap_eq_smul_one,
    Algebra.algebraMap_eq_smul_one]
  exact Slit_quad q

/-- **The two-row Jimbo data on `V ⊗ V ⊗ V`.** `u` inverts `s₃ − s₁ = q³ + q + q⁻¹ = q⁻¹(q⁴+q²+1)`,
i.e. `[3]` is a unit. -/
noncomputable def jimboThree (u : R) (hu : u * (qp q 1 ^ 3 + qp q 1 + qp q (-1)) = 1) :
    TwoRowJimboData q (M8 R) 3 where
  e i := aeval (Slit q) (idem3Poly q u i)
  complete := by
    have hxy := qp_one_mul_qp_neg_one q
    have huC : C u * (C (qp q 1) ^ 3 + C (qp q 1) + C (qp q (-1))) = (1 : R[X]) := by
      simp only [← C_pow, ← C_add, ← C_mul, hu, C_1]
    have hxyC : C (qp q 1) * C (qp q (-1)) = (1 : R[X]) := by rw [← C_mul, hxy, C_1]
    have hT := aeval_Slit_quad q
    refine ⟨⟨fun i => ?_, fun i j hij => ?_⟩, ?_⟩
    · show aeval (Slit q) _ * aeval (Slit q) _ = aeval (Slit q) _
      rw [← map_mul]
      refine aeval_eq_of_sub_eq_mul hT (r := C u ^ 2) ?_
      fin_cases i <;> simp [idem3Poly, map_ofNat] <;> grind
    · show aeval (Slit q) _ * aeval (Slit q) _ = 0
      rw [← map_mul, ← map_zero (aeval (R := R) (Slit q))]
      fin_cases i <;> fin_cases j
      · exact absurd rfl hij
      · refine aeval_eq_of_sub_eq_mul hT (r := -C u ^ 2) ?_
        simp [idem3Poly, map_ofNat]
        grind
      · refine aeval_eq_of_sub_eq_mul hT (r := -C u ^ 2) ?_
        simp [idem3Poly, map_ofNat]
        grind
      · exact absurd rfl hij
    · rw [Fin.sum_univ_two, ← map_add, ← map_one (aeval (R := R) (Slit q))]
      congr 1
      simp [idem3Poly, map_ofNat]
      grind
  J := jm3 q
  J_eq := by
    have hxy := qp_one_mul_qp_neg_one q
    have huC : C u * (C (qp q 1) ^ 3 + C (qp q 1) + C (qp q (-1))) = (1 : R[X]) := by
      simp only [← C_pow, ← C_add, ← C_mul, hu, C_1]
    have hxyC : C (qp q 1) * C (qp q (-1)) = (1 : R[X]) := by rw [← C_mul, hxy, C_1]
    have hJ : jm3 q = aeval (Slit q) (C 3 + C (qp q 1 - qp q (-1)) * X) := by
      rw [jm3_eq]
      simp only [map_add, map_mul, aeval_C, aeval_X, Algebra.algebraMap_eq_smul_one,
        smul_mul_assoc, one_mul]
    rw [hJ, spectralElement, Fin.sum_univ_two]
    simp only [Fin.val_zero, Fin.val_one, ← map_smul, ← map_add]
    congr 1
    simp [idem3Poly, jm, Finset.sum_range_succ, Polynomial.smul_eq_C_mul, map_ofNat]
    norm_num [qp_two, qp_neg_two, qp_four]
    grind
  C := casimirVVV q
  C_eq := by
    have hxy := qp_one_mul_qp_neg_one q
    have huC : C u * (C (qp q 1) ^ 3 + C (qp q 1) + C (qp q (-1))) = (1 : R[X]) := by
      simp only [← C_pow, ← C_add, ← C_mul, hu, C_1]
    have hxyC : C (qp q 1) * C (qp q (-1)) = (1 : R[X]) := by rw [← C_mul, hxy, C_1]
    have hC : casimirVVV q = aeval (Slit q)
        (C (3 - 2 * qp q (-1) ^ 2 + qp q (-1) ^ 4)
          + C (qp q (-1) * (qp q 1 - qp q (-1)) ^ 2) * X) := by
      rw [casimirVVV_eq, reflSum_eq_Slit]
      simp only [map_add, map_mul, aeval_C, aeval_X, Algebra.algebraMap_eq_smul_one,
        smul_mul_assoc, one_mul]
      rw [add_smul, mul_smul]
    rw [hC, spectralElement, Fin.sum_univ_two]
    simp only [Fin.val_zero, Fin.val_one, ← map_smul, ← map_add]
    congr 1
    simp [idem3Poly, cas, Polynomial.smul_eq_C_mul, map_ofNat]
    norm_num [qp_two, qp_neg_two, qp_four, qp_neg_four]
    grind

/-- **The spectral relation as an operator identity on `V ⊗ V ⊗ V`:**
`(q² − 1)·(L₁ + L₂ + L₃) + (1 + q⁻²) = q²·C_{V⊗V⊗V}`. -/
theorem jimboThree_operator (u : R) (hu : u * (qp q 1 ^ 3 + qp q 1 + qp q (-1)) = 1) :
    (qp q 2 - 1) • jm3 q + (1 + qp q (-2) : R) • (1 : M8 R) = qp q 2 • casimirVVV q := by
  have h := jm_casimir_operator q (jimboThree q u hu)
  simpa [jimboThree] using h

end QOU.Nuclear.SpectralDualityTransfer

/-! ## The braiding on three strands as module endomorphisms

Owner ruling 2026-12-31 on audit gap 2: the three-strand operators restated over `Module.End`.

`V ⊗ V` is the function module `ι × ι → R` and `V ⊗ V ⊗ V` is `ι × ι × ι → R`.

* `slot12`, `slot23` place an endomorphism of `ι × ι → R` on the first two, respectively the last
  two, tensor factors.  Both respect `1`, `*`, `+` and scalars, so every polynomial identity of an
  endomorphism passes to both placements without a computation on `V ⊗ V ⊗ V`.
* `braidEnd x y` is `Ř` with `x` in the place of `q` and `y` of `q⁻¹`: it scales the two symmetric
  basis vectors by `x`, exchanges the two mixed ones, and adds `(x - y)` on the one in the order
  `(1, 0)`.  It satisfies the Hecke relation when `x * y = 1` (`braidEnd_sq`), hence so do
  `T1End` and `T2End` (`T1End_sq`, `T2End_sq`).

These are the `Module.End` forms of `Rcheck`, `T1`, `T2` above; the equality with those coordinate
operators is not stated in this section.  No coordinate matrix is used here.

-- Ref: jimbo1986 (Lett. Math. Phys. 11, 247–252), the R-matrix of the vector representation
-/

namespace QOU.Nuclear.ThreeStrand

variable {R : Type*} [CommRing R] {ι : Type*}

/-- Place an endomorphism of `ι × ι → R` on the first two factors of `ι × ι × ι → R`. -/
def slot12 (g : Module.End R (ι × ι → R)) : Module.End R (ι × ι × ι → R) where
  toFun f := fun t => g (fun p => f (p.1, p.2, t.2.2)) (t.1, t.2.1)
  map_add' f f' := by
    funext t
    exact congrFun (map_add g (fun p => f (p.1, p.2, t.2.2)) (fun p => f' (p.1, p.2, t.2.2))) _
  map_smul' c f := by
    funext t
    exact congrFun (map_smul g c (fun p => f (p.1, p.2, t.2.2))) _

/-- Place an endomorphism of `ι × ι → R` on the last two factors of `ι × ι × ι → R`. -/
def slot23 (g : Module.End R (ι × ι → R)) : Module.End R (ι × ι × ι → R) where
  toFun f := fun t => g (fun p => f (t.1, p.1, p.2)) (t.2.1, t.2.2)
  map_add' f f' := by
    funext t
    exact congrFun (map_add g (fun p => f (t.1, p.1, p.2)) (fun p => f' (t.1, p.1, p.2))) _
  map_smul' c f := by
    funext t
    exact congrFun (map_smul g c (fun p => f (t.1, p.1, p.2))) _

@[simp] theorem slot12_apply (g : Module.End R (ι × ι → R)) (f : ι × ι × ι → R) (t : ι × ι × ι) :
    slot12 g f t = g (fun p => f (p.1, p.2, t.2.2)) (t.1, t.2.1) := rfl

@[simp] theorem slot23_apply (g : Module.End R (ι × ι → R)) (f : ι × ι × ι → R) (t : ι × ι × ι) :
    slot23 g f t = g (fun p => f (t.1, p.1, p.2)) (t.2.1, t.2.2) := rfl

theorem slot12_one : slot12 (1 : Module.End R (ι × ι → R)) = 1 := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

theorem slot23_one : slot23 (1 : Module.End R (ι × ι → R)) = 1 := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

theorem slot12_mul (g h : Module.End R (ι × ι → R)) : slot12 (g * h) = slot12 g * slot12 h := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

theorem slot23_mul (g h : Module.End R (ι × ι → R)) : slot23 (g * h) = slot23 g * slot23 h := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

theorem slot12_add (g h : Module.End R (ι × ι → R)) : slot12 (g + h) = slot12 g + slot12 h := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

theorem slot23_add (g h : Module.End R (ι × ι → R)) : slot23 (g + h) = slot23 g + slot23 h := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

theorem slot12_smul (c : R) (g : Module.End R (ι × ι → R)) : slot12 (c • g) = c • slot12 g := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

theorem slot23_smul (c : R) (g : Module.End R (ι × ι → R)) : slot23 (c • g) = c • slot23 g := by
  refine LinearMap.ext fun f => funext fun t => ?_; rfl

/-- **The braiding `Ř` on `V ⊗ V`**, `V` of rank two, with `x` for `q` and `y` for `q⁻¹`. -/
def braidEnd (x y : R) : Module.End R (Fin 2 × Fin 2 → R) where
  toFun f := fun p =>
    if p.1 = p.2 then x * f p
    else f (p.2, p.1) + (if p.1 = 1 then (x - y) * f p else 0)
  map_add' f f' := by
    funext p
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' c f := by
    funext p
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

theorem braidEnd_apply (x y : R) (f : Fin 2 × Fin 2 → R) (p : Fin 2 × Fin 2) :
    braidEnd x y f p =
      if p.1 = p.2 then x * f p
      else f (p.2, p.1) + (if p.1 = 1 then (x - y) * f p else 0) := rfl

/-- **Hecke relation for `Ř`:** `Ř² = (x - y) Ř + 1`. -/
theorem braidEnd_sq {x y : R} (hxy : x * y = 1) :
    braidEnd x y * braidEnd x y = (x - y) • braidEnd x y + 1 := by
  refine LinearMap.ext fun f => funext fun p => ?_
  obtain ⟨i, j⟩ := p
  fin_cases i <;> fin_cases j <;>
    simp [braidEnd_apply] <;>
    first
      | linear_combination (f (0, 0)) * hxy
      | linear_combination (f (1, 1)) * hxy
      | ring1

/-- `T₁ = Ř ⊗ 1` on three strands. -/
def T1End (x y : R) : Module.End R (Fin 2 × Fin 2 × Fin 2 → R) := slot12 (braidEnd x y)

/-- `T₂ = 1 ⊗ Ř` on three strands. -/
def T2End (x y : R) : Module.End R (Fin 2 × Fin 2 × Fin 2 → R) := slot23 (braidEnd x y)

/-- **Hecke relation for `T₁`**, from that of `Ř` and the functoriality of `slot12`. -/
theorem T1End_sq {x y : R} (hxy : x * y = 1) :
    T1End x y * T1End x y = (x - y) • T1End x y + 1 := by
  rw [T1End, ← slot12_mul, braidEnd_sq hxy, slot12_add, slot12_smul, slot12_one]

/-- **Hecke relation for `T₂`**, from that of `Ř` and the functoriality of `slot23`. -/
theorem T2End_sq {x y : R} (hxy : x * y = 1) :
    T2End x y * T2End x y = (x - y) • T2End x y + 1 := by
  rw [T2End, ← slot23_mul, braidEnd_sq hxy, slot23_add, slot23_smul, slot23_one]

/-! ### The `q`-antisymmetriser vanishes: Temperley–Lieb pair on three strands

Stage 2 of the owner ruling of 2026-12-31 on audit gap 2.  On `V ⊗ V ⊗ V` with `V` of rank two the
three-strand `q`-antisymmetriser `T₁T₂T₁ - x (T₁T₂ + T₂T₁) + x² (T₁ + T₂) - x³` is zero: the sign
representation of `H₃` does not occur, as Jimbo duality predicts.  By
`IsHeckePairAntisymmZero.isTLPair` the elements `eᵢ = x - Tᵢ` are then a Temperley–Lieb pair with
loop value `x + y`.  The eight basis vectors are checked one by one; `x * y = 1` is the only
hypothesis.
-/

set_option maxHeartbeats 2000000 in
/-- The three-strand `q`-antisymmetriser vanishes (form with `T₁T₂T₁`). -/
theorem antisymm₁ {x y : R} (hxy : x * y = 1) :
    T1End x y * T2End x y * T1End x y - x • (T1End x y * T2End x y + T2End x y * T1End x y)
      + (x * x) • (T1End x y + T2End x y) - (x * x * x) • (1 : Module.End R _) = 0 := by
  refine LinearMap.ext fun f => funext fun t => ?_
  obtain ⟨i, j, k⟩ := t
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [T1End, T2End, braidEnd_apply] <;>
    first
      | ring1
      | linear_combination (-(x * f (0, 1, 0))) * hxy
      | linear_combination (f (1, 0, 0) * (y - x)) * hxy
      | linear_combination (-(x * f (1, 0, 1))) * hxy

set_option maxHeartbeats 2000000 in
/-- The three-strand `q`-antisymmetriser vanishes (form with `T₂T₁T₂`). -/
theorem antisymm₂ {x y : R} (hxy : x * y = 1) :
    T2End x y * T1End x y * T2End x y - x • (T1End x y * T2End x y + T2End x y * T1End x y)
      + (x * x) • (T1End x y + T2End x y) - (x * x * x) • (1 : Module.End R _) = 0 := by
  refine LinearMap.ext fun f => funext fun t => ?_
  obtain ⟨i, j, k⟩ := t
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [T1End, T2End, braidEnd_apply] <;>
    first
      | ring1
      | linear_combination (-(x * f (0, 1, 0))) * hxy
      | linear_combination (f (1, 0, 0) * (y - x)) * hxy
      | linear_combination (-(x * f (1, 0, 1))) * hxy
      | linear_combination (f (1, 1, 0) * (y - x) + x * f (1, 0, 1)) * hxy
      | linear_combination (f (1, 1, 0) * (y - x)) * hxy

/-- **The three-strand braiding is a Hecke pair on which the `q`-antisymmetriser vanishes.** -/
theorem isHeckePairAntisymmZero {x y : R} (hxy : x * y = 1) :
    IsHeckePairAntisymmZero x y (T1End x y) (T2End x y) where
  unit := hxy
  quad₁ := T1End_sq hxy
  quad₂ := T2End_sq hxy
  antisymm₁ := antisymm₁ hxy
  antisymm₂ := antisymm₂ hxy

/-- **Temperley–Lieb pair on three strands.**  `eᵢ = x - Tᵢ` satisfy `eᵢ² = (x + y) eᵢ`,
`e₁e₂e₁ = e₁`, `e₂e₁e₂ = e₂` on `V ⊗ V ⊗ V`, so the cleared Jones–Wenzl and hook idempotents of
`MathlibExt.QuantumSixJ.IsTLPair` exist there. -/
theorem isTLPair {x y : R} (hxy : x * y = 1) :
    MathlibExt.QuantumSixJ.IsTLPair (x + y)
      (x • (1 : Module.End R (Fin 2 × Fin 2 × Fin 2 → R)) - T1End x y)
      (x • (1 : Module.End R (Fin 2 × Fin 2 × Fin 2 → R)) - T2End x y) :=
  (isHeckePairAntisymmZero hxy).isTLPair

/-- The braid relation `T₁T₂T₁ = T₂T₁T₂` on three strands. -/
theorem braid {x y : R} (hxy : x * y = 1) :
    T1End x y * T2End x y * T1End x y = T2End x y * T1End x y * T2End x y :=
  (isHeckePairAntisymmZero hxy).braid

end QOU.Nuclear.ThreeStrand
