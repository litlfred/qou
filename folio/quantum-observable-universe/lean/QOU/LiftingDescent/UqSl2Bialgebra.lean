/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.MatrixCoefficientBialgebra
import Mathlib.Algebra.RingQuot
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Basis.Basic
import MathlibExt.UqSl2Classification

/-!
# `U_q(sl₂)` as an algebra, its coproduct, and its matrix-coefficient form

The corpus had `U_q(sl₂)` only through its representations
(`BraidKnotOctonion/QuantumSl2RepAlgebra.lean`, `RepIn.tensor`). This file presents the
algebra over a generic commutative ring `R`, with `q : Rˣ` and a scalar `c` standing for
`(q - q⁻¹)⁻¹`:

  `K K⁻¹ = K⁻¹ K = 1`,  `K E = q² E K`,  `K F = q⁻² F K`,  `E F = F E + c (K - K⁻¹)`.

No hypothesis on `c` is needed: the coproduct respects the relations for every `c`.

The coproduct is the corpus convention of `Rep.tensor`:
`Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ K^{±1} = K^{±1} ⊗ K^{±1}`, with
`ε E = ε F = 0`, `ε K^{±1} = 1`. `instBialgebra` proves the bialgebra axioms.

**Matrix-coefficient form.** Both Borel halves are matrix-coefficient coproducts:
`((1, E), (0, K))` and `((K⁻¹, F), (0, 1))`. Their block sum `uqMatrix` has entries
`1, E, K, K⁻¹, F`, which generate, so `Δ` is the only coproduct of matrix-coefficient type for
it (`comul_unique`). So `U_q(sl₂)`'s `Δ` is the same construction as the coproducts of
`O_q(SU(2))`, Sweedler's algebra and the additive and affine formal groups.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

namespace QOU.UqSl2

open TensorProduct _root_.Coproduct

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

/-- Generators `E, F, K, K⁻¹`. -/
inductive Gen
  | E | F | K | Kinv
  deriving DecidableEq

local notation "ι" => FreeAlgebra.ι R

/-- `q²` and `q⁻²` as scalars. -/
abbrev q2 : R := ((q ^ 2 : Rˣ) : R)
abbrev q2i : R := (((q ^ 2)⁻¹ : Rˣ) : R)

/-- The defining relations. -/
inductive Rel : FreeAlgebra R Gen → FreeAlgebra R Gen → Prop
  | K_Kinv : Rel (ι .K * ι .Kinv) 1
  | Kinv_K : Rel (ι .Kinv * ι .K) 1
  | K_E : Rel (ι .K * ι .E) (q2 q • (ι .E * ι .K))
  | K_F : Rel (ι .K * ι .F) (q2i q • (ι .F * ι .K))
  | E_F : Rel (ι .E * ι .F) (ι .F * ι .E + c • (ι .K - ι .Kinv))

/-- **`U_q(sl₂)`** over `R`. -/
abbrev Uq : Type _ := RingQuot (Rel (R := R) q c)

/-- The quotient map. -/
def mk : FreeAlgebra R Gen →ₐ[R] Uq q c := RingQuot.mkAlgHom R (Rel q c)

def E : Uq q c := mk q c (ι .E)
def F : Uq q c := mk q c (ι .F)
def K : Uq q c := mk q c (ι .K)
def Kinv : Uq q c := mk q c (ι .Kinv)

theorem K_Kinv : K q c * Kinv q c = 1 := by
  simpa [K, Kinv, mk] using RingQuot.mkAlgHom_rel R (Rel.K_Kinv (q := q) (c := c))
theorem Kinv_K : Kinv q c * K q c = 1 := by
  simpa [K, Kinv, mk] using RingQuot.mkAlgHom_rel R (Rel.Kinv_K (q := q) (c := c))
theorem K_E : K q c * E q c = q2 q • (E q c * K q c) := by
  simpa [K, E, mk] using RingQuot.mkAlgHom_rel R (Rel.K_E (q := q) (c := c))
theorem K_F : K q c * F q c = q2i q • (F q c * K q c) := by
  simpa [K, F, mk] using RingQuot.mkAlgHom_rel R (Rel.K_F (q := q) (c := c))
theorem E_F : E q c * F q c = F q c * E q c + c • (K q c - Kinv q c) := by
  simpa [K, E, F, Kinv, mk] using RingQuot.mkAlgHom_rel R (Rel.E_F (q := q) (c := c))

/-! ## Maps out of `U_q(sl₂)` -/

variable {B : Type*} [Ring B] [Algebra R B]

/-- The algebra map sending `E, F, K, K⁻¹` to elements satisfying the relations. -/
def lift (e f k ki : B) (h1 : k * ki = 1) (h2 : ki * k = 1) (h3 : k * e = q2 q • (e * k))
    (h4 : k * f = q2i q • (f * k)) (h5 : e * f = f * e + c • (k - ki)) : Uq q c →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun g => match g with
      | .E => e | .F => f | .K => k | .Kinv => ki, by
    rintro _ _ h
    cases h <;> simp [h1, h2, h3, h4, h5]⟩

section LiftApply
variable (e f k ki : B) (h1 : k * ki = 1) (h2 : ki * k = 1) (h3 : k * e = q2 q • (e * k))
    (h4 : k * f = q2i q • (f * k)) (h5 : e * f = f * e + c • (k - ki))
@[simp] theorem lift_E : lift q c e f k ki h1 h2 h3 h4 h5 (E q c) = e := by simp [lift, E, mk]
@[simp] theorem lift_F : lift q c e f k ki h1 h2 h3 h4 h5 (F q c) = f := by simp [lift, F, mk]
@[simp] theorem lift_K : lift q c e f k ki h1 h2 h3 h4 h5 (K q c) = k := by simp [lift, K, mk]
@[simp] theorem lift_Kinv : lift q c e f k ki h1 h2 h3 h4 h5 (Kinv q c) = ki := by
  simp [lift, Kinv, mk]
end LiftApply

/-- Maps out of `U_q(sl₂)` are determined on `E, F, K, K⁻¹`. -/
theorem hom_ext {B : Type*} [Semiring B] [Algebra R B] {φ ψ : Uq q c →ₐ[R] B} (hE : φ (E q c) = ψ (E q c)) (hF : φ (F q c) = ψ (F q c))
    (hK : φ (K q c) = ψ (K q c)) (hKi : φ (Kinv q c) = ψ (Kinv q c)) : φ = ψ := by
  apply RingQuot.ringQuot_ext'
  apply FreeAlgebra.hom_ext
  funext g
  cases g
  · exact hE
  · exact hF
  · exact hK
  · exact hKi

/-! ## The coproduct and counit -/

theorem q2_mul_q2i : q2 q * q2i q = 1 := Units.mul_inv _
theorem q2i_mul_q2 : q2i q * q2 q = 1 := Units.inv_mul _

theorem E_Kinv : E q c * Kinv q c = q2 q • (Kinv q c * E q c) := by
  calc E q c * Kinv q c = Kinv q c * (K q c * E q c) * Kinv q c := by
        rw [← mul_assoc (Kinv q c), Kinv_K, one_mul]
    _ = q2 q • (Kinv q c * E q c) := by
        rw [K_E]
        simp only [mul_smul_comm, smul_mul_assoc, mul_assoc, K_Kinv, mul_one]

local notation "UU" => Uq q c ⊗[R] Uq q c

theorem comul_rel_K_E :
    (K q c ⊗ₜ[R] K q c) * (E q c ⊗ₜ[R] K q c + 1 ⊗ₜ E q c) =
      q2 q • ((E q c ⊗ₜ[R] K q c + 1 ⊗ₜ E q c) * (K q c ⊗ₜ[R] K q c)) := by
  simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, K_E,
    smul_add, ← smul_tmul', tmul_smul]

theorem comul_rel_K_F :
    (K q c ⊗ₜ[R] K q c) * (F q c ⊗ₜ[R] 1 + Kinv q c ⊗ₜ F q c) =
      q2i q • ((F q c ⊗ₜ[R] 1 + Kinv q c ⊗ₜ F q c) * (K q c ⊗ₜ[R] K q c)) := by
  simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, K_F,
    K_Kinv, Kinv_K, smul_add, ← smul_tmul', tmul_smul]

theorem comul_rel_E_F :
    (E q c ⊗ₜ[R] K q c + 1 ⊗ₜ E q c) * (F q c ⊗ₜ[R] 1 + Kinv q c ⊗ₜ F q c) =
      (F q c ⊗ₜ[R] 1 + Kinv q c ⊗ₜ F q c) * (E q c ⊗ₜ[R] K q c + 1 ⊗ₜ E q c) +
        c • (K q c ⊗ₜ[R] K q c - Kinv q c ⊗ₜ Kinv q c) := by
  have cross : (E q c * Kinv q c) ⊗ₜ[R] (K q c * F q c) =
      (Kinv q c * E q c) ⊗ₜ[R] (F q c * K q c) := by
    rw [E_Kinv, K_F, ← smul_tmul', tmul_smul, smul_smul, q2_mul_q2i, one_smul]
  simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, cross,
    E_F, add_tmul, tmul_add, smul_tmul', tmul_smul, sub_tmul, tmul_sub, smul_sub]
  rw [smul_tmul]
  abel

/-- **The coproduct** `Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ K^{±1} = K^{±1} ⊗ K^{±1}`. -/
def comul : Uq q c →ₐ[R] Uq q c ⊗[R] Uq q c :=
  lift q c (E q c ⊗ₜ[R] K q c + 1 ⊗ₜ[R] E q c) (F q c ⊗ₜ[R] 1 + Kinv q c ⊗ₜ[R] F q c)
    (K q c ⊗ₜ[R] K q c) (Kinv q c ⊗ₜ[R] Kinv q c)
    (by rw [Algebra.TensorProduct.tmul_mul_tmul, K_Kinv, Algebra.TensorProduct.one_def])
    (by rw [Algebra.TensorProduct.tmul_mul_tmul, Kinv_K, Algebra.TensorProduct.one_def])
    (comul_rel_K_E q c) (comul_rel_K_F q c) (comul_rel_E_F q c)

/-- The counit `ε E = ε F = 0`, `ε K^{±1} = 1`. -/
def counit : Uq q c →ₐ[R] R :=
  lift q c 0 0 1 1 (by simp) (by simp) (by simp) (by simp) (by simp)

@[simp] theorem comul_E : comul q c (E q c) = E q c ⊗ₜ K q c + 1 ⊗ₜ E q c := by simp [comul]
@[simp] theorem comul_F : comul q c (F q c) = F q c ⊗ₜ 1 + Kinv q c ⊗ₜ F q c := by simp [comul]
@[simp] theorem comul_K : comul q c (K q c) = K q c ⊗ₜ K q c := by simp [comul]
@[simp] theorem comul_Kinv : comul q c (Kinv q c) = Kinv q c ⊗ₜ Kinv q c := by simp [comul]
@[simp] theorem counit_E : counit q c (E q c) = 0 := by simp [counit]
@[simp] theorem counit_F : counit q c (F q c) = 0 := by simp [counit]
@[simp] theorem counit_K : counit q c (K q c) = 1 := by simp [counit]
@[simp] theorem counit_Kinv : counit q c (Kinv q c) = 1 := by simp [counit]

theorem comul_coassoc :
    (Algebra.TensorProduct.assoc R R R (Uq q c) (Uq q c) (Uq q c)).toAlgHom.comp
      ((Algebra.TensorProduct.map (comul q c) (.id R _)).comp (comul q c))
      = (Algebra.TensorProduct.map (.id R _) (comul q c)).comp (comul q c) := by
  apply hom_ext <;>
    simp [tmul_add, add_tmul, add_assoc, Algebra.TensorProduct.one_def]

theorem counit_rTensor :
    (Algebra.TensorProduct.map (counit q c) (.id R _)).comp (comul q c)
      = (Algebra.TensorProduct.lid R (Uq q c)).symm := by
  apply hom_ext <;> simp

theorem counit_lTensor :
    (Algebra.TensorProduct.map (.id R _) (counit q c)).comp (comul q c)
      = (Algebra.TensorProduct.rid R R (Uq q c)).symm := by
  apply hom_ext <;> simp

/-- **`U_q(sl₂)` is a bialgebra** over any commutative ring. -/
instance instBialgebra : Bialgebra R (Uq q c) :=
  Bialgebra.ofAlgHom (comul q c) (counit q c)
    (comul_coassoc q c) (counit_rTensor q c) (counit_lTensor q c)

/-! ## Matrix-coefficient form -/

/-- The block sum of the Borel matrices `((1, E), (0, K))` and `((K⁻¹, F), (0, 1))`. -/
def uqMatrix : Matrix (Fin 4) (Fin 4) (Uq q c) :=
  Matrix.of ![![1, E q c, 0, 0], ![0, K q c, 0, 0], ![0, 0, Kinv q c, F q c], ![0, 0, 0, 1]]

theorem comul_isMatrixCoproduct : IsMatrixCoproduct (R := R) (uqMatrix q c) (comul q c) := by
  rw [isMatrixCoproduct_iff]
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp only [uqMatrix, Matrix.of_apply, Fin.sum_univ_four, Fin.isValue, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk] <;>
    simp [Algebra.TensorProduct.one_def, add_comm]

theorem counit_isMatrixCounit : IsMatrixCounit (R := R) (uqMatrix q c) (counit q c) := by
  rw [isMatrixCounit_iff]
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp only [uqMatrix, Matrix.of_apply, Fin.isValue, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk] <;>
    simp

theorem present_surjective : Function.Surjective (present (R := R) (uqMatrix q c)) := by
  have h : (present (R := R) (uqMatrix q c)).comp
      (FreeAlgebra.lift R fun g : Gen => match g with
        | .E => u R 0 1 | .F => u R 2 3 | .K => u R 1 1 | .Kinv => u R 2 2) = mk q c := by
    apply FreeAlgebra.hom_ext
    funext g
    cases g <;>
      simp only [Function.comp_apply, AlgHom.coe_comp, FreeAlgebra.lift_ι_apply, present_u,
        uqMatrix, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Fin.isValue, Fin.reduceFinMk] <;> rfl
  intro a
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel (R := R) q c) a
  exact ⟨_, congrArg (fun f => f x) h⟩

/-- `Δ` is the only coproduct of matrix-coefficient type for the Borel block matrix. -/
theorem comul_unique {Δ : Uq q c →ₐ[R] Uq q c ⊗[R] Uq q c}
    (h : IsMatrixCoproduct (uqMatrix q c) Δ) : Δ = comul q c :=
  IsMatrixCoproduct.unique (present_surjective q c) h (comul_isMatrixCoproduct q c)

end

/-! ## The modules `V_n` of `U_q(sl₂)` (Kassel, *Quantum Groups*, VI.3)

Over a commutative ring `R` with `q` a unit and `c (q − q⁻¹) = 1` (so `c = 1/(q − q⁻¹)`), the
`(n + 1)`-dimensional module `V_n` has basis `v_0, …, v_n` and

  `K v_p = q^{n−2p} v_p`,  `E v_p = [n − p + 1] v_{p−1}`,  `F v_p = [p + 1] v_{p+1}`,

with `[m] = c (q^m − q^{−m})` the quantum integer, `v_{−1} = v_{n+1} = 0`.  `rep q c n hc` is this
representation as an algebra map `U_q(sl₂) → End_R(R^{n+1})`.
-/

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

/-- `q^m` as a scalar, for an integer `m`. -/
abbrev qz (m : ℤ) : R := ((q ^ m : Rˣ) : R)

theorem qz_add (a b : ℤ) : qz q (a + b) = qz q a * qz q b := by
  simp only [qz, zpow_add, Units.val_mul]

theorem qz_mul_neg (a : ℤ) : qz q a * qz q (-a) = 1 := by
  rw [← qz_add, add_neg_cancel]; simp [qz]

theorem qz_zero : qz q 0 = 1 := by simp [qz]

/-- **The quantum integer** `[m] = c (q^m − q^{−m})`. -/
def qint (m : ℤ) : R := c * (qz q m - qz q (-m))

theorem qint_zero : qint q c 0 = 0 := by simp [qint]

/-- **The commutator identity** `[a][b+1] − [b][a+1] = c (q^{a−b} − q^{b−a})`, the scalar form of
`EF − FE = (K − K⁻¹)/(q − q⁻¹)` on a weight vector. -/
theorem qint_comm (hc : c * (qz q 1 - qz q (-1)) = 1) (a b : ℤ) :
    qint q c a * qint q c (b + 1) - qint q c b * qint q c (a + 1)
      = c * (qz q (a - b) - qz q (b - a)) := by
  unfold qint
  rw [qz_add q b 1, qz_add q a 1, show -(b + 1) = -b + -1 by ring, qz_add q (-b) (-1),
    show -(a + 1) = -a + -1 by ring, qz_add q (-a) (-1), show a - b = a + -b by ring,
    qz_add q a (-b), show b - a = b + -a by ring, qz_add q b (-a)]
  linear_combination
    (c * (qz q a * qz q (-b) - qz q (-a) * qz q b)) * hc

/-! ## The module -/

variable (n : ℕ)

/-- The basis vector `v_p` of `R^{n+1}`, and `0` outside the range. -/
def vec (p : ℕ) : Fin (n + 1) → R :=
  if h : p < n + 1 then Pi.single ⟨p, h⟩ 1 else 0

theorem vec_of_lt {p : ℕ} (h : n + 1 ≤ p) : vec (R := R) n p = 0 := by
  simp [vec, show ¬ p < n + 1 by omega]

theorem basisFun_eq_vec (i : Fin (n + 1)) : Pi.basisFun R (Fin (n + 1)) i = vec n i := by
  simp [vec, i.2]

theorem vec_eq_basisFun (p : ℕ) (h : p < n + 1) :
    vec (R := R) n p = Pi.basisFun R (Fin (n + 1)) ⟨p, h⟩ := by
  simp [vec, h]

/-- The weight `n − 2p` of `v_p`. -/
def wt (p : ℕ) : ℤ := (n : ℤ) - 2 * p

/-- `K` on `V_n`. -/
def Kend : Module.End R (Fin (n + 1) → R) :=
  (Pi.basisFun R (Fin (n + 1))).constr R fun i => qz q (wt n i) • vec n i

/-- `K⁻¹` on `V_n`. -/
def Kinvend : Module.End R (Fin (n + 1) → R) :=
  (Pi.basisFun R (Fin (n + 1))).constr R fun i => qz q (-wt n i) • vec n i

/-- `E` on `V_n`: `v_p ↦ [n − p + 1] v_{p−1}`, `v_0 ↦ 0`. -/
def Eend : Module.End R (Fin (n + 1) → R) :=
  (Pi.basisFun R (Fin (n + 1))).constr R fun i =>
    if (i : ℕ) = 0 then 0 else qint q c ((n : ℤ) - i + 1) • vec n ((i : ℕ) - 1)

/-- `F` on `V_n`: `v_p ↦ [p + 1] v_{p+1}`. -/
def Fend : Module.End R (Fin (n + 1) → R) :=
  (Pi.basisFun R (Fin (n + 1))).constr R fun i => qint q c ((i : ℤ) + 1) • vec n ((i : ℕ) + 1)

theorem Kend_vec (p : ℕ) : Kend q n (vec n p) = qz q (wt n p) • vec n p := by
  by_cases h : p < n + 1
  · have h' := vec_eq_basisFun (R := R) n p h
    conv_lhs => rw [h']
    rw [Kend, Module.Basis.constr_basis]
  · rw [vec_of_lt n (by omega), map_zero, smul_zero]

theorem Kinvend_vec (p : ℕ) : Kinvend q n (vec n p) = qz q (-wt n p) • vec n p := by
  by_cases h : p < n + 1
  · have h' := vec_eq_basisFun (R := R) n p h
    conv_lhs => rw [h']
    rw [Kinvend, Module.Basis.constr_basis]
  · rw [vec_of_lt n (by omega), map_zero, smul_zero]

theorem Fend_vec (p : ℕ) : Fend q c n (vec n p) = qint q c ((p : ℤ) + 1) • vec n (p + 1) := by
  by_cases h : p < n + 1
  · have h' := vec_eq_basisFun (R := R) n p h
    conv_lhs => rw [h']
    rw [Fend, Module.Basis.constr_basis]
  · rw [vec_of_lt n (by omega), vec_of_lt n (by omega), map_zero, smul_zero]

theorem Eend_vec_zero : Eend q c n (vec n 0) = 0 := by
  have h' := vec_eq_basisFun (R := R) n 0 (by omega)
  rw [h', Eend, Module.Basis.constr_basis]
  simp

theorem Eend_vec_succ (p : ℕ) :
    Eend q c n (vec n (p + 1)) = qint q c ((n : ℤ) - p) • vec n p := by
  by_cases h : p + 1 < n + 1
  · have h' := vec_eq_basisFun (R := R) n (p + 1) h
    rw [h', Eend, Module.Basis.constr_basis]
    simp only [Nat.add_one_ne_zero, if_false, Nat.add_sub_cancel]
    congr 2
    push_cast; ring
  · rw [vec_of_lt n (by omega), map_zero]
    rcases Nat.lt_or_ge p (n + 1) with hp | hp
    · have : p = n := by omega
      subst this
      rw [sub_self, qint_zero, zero_smul]
    · rw [vec_of_lt n hp, smul_zero]

/-- Two endomorphisms of `R^{n+1}` agreeing on every `v_p` are equal. -/
theorem end_ext {f g : Module.End R (Fin (n + 1) → R)} (h : ∀ p, p < n + 1 → f (vec n p) = g (vec n p)) :
    f = g :=
  (Pi.basisFun R (Fin (n + 1))).ext fun i => by rw [basisFun_eq_vec]; exact h i i.2

/-! ## The relations -/

theorem rel_K_Kinv : Kend q n * Kinvend q n = 1 := by
  refine end_ext n fun p _ => ?_
  rw [Module.End.mul_apply, Kinvend_vec, map_smul, Kend_vec, smul_smul, mul_comm,
    qz_mul_neg, one_smul, Module.End.one_apply]

theorem rel_Kinv_K : Kinvend q n * Kend q n = 1 := by
  refine end_ext n fun p _ => ?_
  rw [Module.End.mul_apply, Kend_vec, map_smul, Kinvend_vec, smul_smul, qz_mul_neg, one_smul,
    Module.End.one_apply]

theorem rel_K_E : Kend q n * Eend q c n = q2 q • (Eend q c n * Kend q n) := by
  refine end_ext n fun p _ => ?_
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, Kend_vec, map_smul]
  rcases p with _ | p
  · rw [Eend_vec_zero, map_zero, smul_zero, smul_zero]
  · rw [Eend_vec_succ, map_smul, Kend_vec, smul_smul, smul_smul, smul_smul]
    congr 1
    have hw : wt n p = 2 + wt n (p + 1) := by simp only [wt]; push_cast; ring
    rw [hw, qz_add]
    simp only [q2, qz, zpow_ofNat]
    ring

theorem rel_K_F : Kend q n * Fend q c n = q2i q • (Fend q c n * Kend q n) := by
  refine end_ext n fun p _ => ?_
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, Kend_vec, map_smul,
    Fend_vec, map_smul, Kend_vec, smul_smul, smul_smul, smul_smul]
  congr 1
  have hw : wt n (p + 1) = -2 + wt n p := by simp only [wt]; push_cast; ring
  rw [hw, qz_add]
  simp only [q2i, qz, zpow_neg, zpow_ofNat]
  ring

theorem rel_E_F (hc : c * (qz q 1 - qz q (-1)) = 1) :
    Eend q c n * Fend q c n
      = Fend q c n * Eend q c n + c • (Kend q n - Kinvend q n) := by
  refine end_ext n fun p _ => ?_
  rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply,
    Module.End.mul_apply, Fend_vec, map_smul, Eend_vec_succ, Kend_vec, Kinvend_vec, smul_smul]
  have key := qint_comm q c hc ((n : ℤ) - p) p
  have hwt : wt n p = (n : ℤ) - p - p := by simp only [wt]; ring
  rw [show (p : ℤ) - ((n : ℤ) - p) = -((n : ℤ) - p - p) by ring] at key
  rcases p with _ | p
  · rw [Eend_vec_zero, map_zero, zero_add, ← sub_smul, smul_smul]
    congr 1
    rw [hwt]
    simp only [Nat.cast_zero] at key ⊢
    rw [qint_zero] at key
    linear_combination key
  · rw [Eend_vec_succ, map_smul, Fend_vec, smul_smul, ← sub_smul, smul_smul, ← add_smul]
    congr 1
    rw [hwt]
    have e1 : ((n : ℤ) - ↑(p + 1) + 1) = (n : ℤ) - p := by push_cast; ring
    rw [e1] at key
    have e3 : ((p + 1 : ℕ) : ℤ) = (p : ℤ) + 1 := by push_cast; ring
    simp only [e3] at key ⊢
    linear_combination key

/-- **The representation `V_n` of `U_q(sl₂)`** over a commutative ring, `c (q − q⁻¹) = 1`. -/
def rep (hc : c * (qz q 1 - qz q (-1)) = 1) :
    Uq q c →ₐ[R] Module.End R (Fin (n + 1) → R) :=
  lift q c (Eend q c n) (Fend q c n) (Kend q n) (Kinvend q n) (rel_K_Kinv q n) (rel_Kinv_K q n)
    (rel_K_E q c n) (rel_K_F q c n) (rel_E_F q c n hc)


@[simp] theorem rep_E (hc : c * (qz q 1 - qz q (-1)) = 1) : rep q c n hc (E q c) = Eend q c n := by
  simp [rep]

@[simp] theorem rep_F (hc : c * (qz q 1 - qz q (-1)) = 1) : rep q c n hc (F q c) = Fend q c n := by
  simp [rep]

@[simp] theorem rep_K (hc : c * (qz q 1 - qz q (-1)) = 1) : rep q c n hc (K q c) = Kend q n := by
  simp [rep]

@[simp] theorem rep_Kinv (hc : c * (qz q 1 - qz q (-1)) = 1) :
    rep q c n hc (Kinv q c) = Kinvend q n := by
  simp [rep]

/-! ## Powers of `E` and `F` on the basis -/

theorem Fend_pow_vec (p : ℕ) :
    ∀ k : ℕ, (Fend q c n ^ k) (vec n p)
      = (∏ i ∈ Finset.range k, qint q c ((p : ℤ) + i + 1)) • vec n (p + k) := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
      rw [pow_succ', Module.End.mul_apply, ih, map_smul, Fend_vec, smul_smul,
        Finset.prod_range_succ,
        show ((p + k : ℕ) : ℤ) + 1 = (p : ℤ) + k + 1 by push_cast; ring,
        show p + k + 1 = p + (k + 1) by ring]

theorem Eend_pow_vec (p : ℕ) :
    ∀ k : ℕ, (Eend q c n ^ k) (vec n (p + k))
      = (∏ i ∈ Finset.range k, qint q c ((n : ℤ) - p - i)) • vec n p := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
      rw [pow_succ, Module.End.mul_apply, show p + (k + 1) = (p + k) + 1 by ring, Eend_vec_succ,
        map_smul, ih, smul_smul, Finset.prod_range_succ, mul_comm,
        show ((n : ℤ) - ((p + k : ℕ) : ℤ)) = (n : ℤ) - p - k by push_cast; ring]

theorem Eend_pow_vec_of_lt : ∀ (k p : ℕ), p < k → (Eend q c n ^ k) (vec n p) = 0 := by
  intro k
  induction k with
  | zero => intro p h; omega
  | succ k ih =>
      intro p hp
      rw [pow_succ, Module.End.mul_apply]
      rcases p with _ | p
      · rw [Eend_vec_zero, map_zero]
      · rw [Eend_vec_succ, map_smul, ih p (by omega), smul_zero]

/-! ## Matrix units in the image -/

/-- The elementary endomorphism `v_b ↦ v_a`, `v_p ↦ 0` for `p ≠ b`. -/
def unitEnd (a b : Fin (n + 1)) : Module.End R (Fin (n + 1) → R) :=
  (LinearMap.proj b).smulRight (vec n a)

theorem unitEnd_vec (a b : Fin (n + 1)) (p : ℕ) (hp : p < n + 1) :
    unitEnd n a b (vec (R := R) n p) = if p = b then vec n a else 0 := by
  simp only [unitEnd, LinearMap.smulRight_apply, LinearMap.proj_apply, vec, dif_pos hp]
  by_cases h : p = b
  · subst h; simp
  · rw [if_neg h, Pi.single_apply, if_neg (fun e => h (by rw [e])), zero_smul]

/-- `∏_{k=1}^{n} [k]`, the coefficient of `E^n` on `v_n`. -/
def alphaN : R := ∏ i ∈ Finset.range n, qint q c ((n : ℤ) - 0 - i)

/-- `F^a E^n F^{n−b} = α β_a γ_b · e_{ab}`. -/
theorem FEF_eq (a b : Fin (n + 1)) :
    Fend q c n ^ (a : ℕ) * Eend q c n ^ n * Fend q c n ^ (n - b)
      = (alphaN q c n * (∏ i ∈ Finset.range a, qint q c ((0 : ℕ) + (i : ℤ) + 1))
          * (∏ i ∈ Finset.range (n - b), qint q c ((b : ℕ) + (i : ℤ) + 1))) • unitEnd n a b := by
  refine end_ext n fun p hp => ?_
  rw [LinearMap.smul_apply, unitEnd_vec n a b p hp, Module.End.mul_apply, Module.End.mul_apply,
    Fend_pow_vec]
  by_cases hpb : p = b
  · subst hpb
    rw [if_pos rfl, map_smul, map_smul,
      show (b : ℕ) + (n - b) = 0 + n by have := b.2; omega, Eend_pow_vec, map_smul,
      Fend_pow_vec, smul_smul, smul_smul, zero_add]
    congr 1
    simp only [alphaN]; ring
  · rw [if_neg hpb, smul_zero]
    rcases Nat.lt_or_ge p b with hlt | hge
    · rw [map_smul, Eend_pow_vec_of_lt q c n n _ (by have := b.2; omega), smul_zero, map_zero]
    · rw [vec_of_lt n (by have := b.2; omega), smul_zero, map_zero, map_zero]

/-- **`V_n` is absolutely irreducible when `[1], …, [n]` are units**: `U_q(sl₂)` maps onto
`End_R(V_n)`.  Over a field this says `V_n` is simple (and stays simple after any field extension);
the hypothesis is generic `q` in the form Kassel uses, every `[k]`, `1 ≤ k ≤ n`, nonzero. -/
theorem rep_surjective (hc : c * (qz q 1 - qz q (-1)) = 1)
    (hgen : ∀ k : ℕ, 1 ≤ k → k ≤ n → IsUnit (qint q c k)) :
    Function.Surjective (rep q c n hc) := by
  have hu : ∀ a b : Fin (n + 1), IsUnit (alphaN q c n
      * (∏ i ∈ Finset.range a, qint q c ((0 : ℕ) + (i : ℤ) + 1))
      * (∏ i ∈ Finset.range (n - b), qint q c ((b : ℕ) + (i : ℤ) + 1))) := by
    intro a b
    refine ((IsUnit.mul ?_ ?_).mul ?_)
    · refine (IsUnit.prod_iff (M := R)).mpr fun i hi => ?_
      have hi := Finset.mem_range.mp hi
      have := hgen (n - i) (by omega) (by omega)
      rwa [show ((n - i : ℕ) : ℤ) = (n : ℤ) - 0 - i by push_cast [Nat.cast_sub hi.le]; ring] at this
    · refine (IsUnit.prod_iff (M := R)).mpr fun i hi => ?_
      have hi := Finset.mem_range.mp hi
      have := hgen (i + 1) (by omega) (by have := a.2; omega)
      rwa [show ((i + 1 : ℕ) : ℤ) = ((0 : ℕ) : ℤ) + i + 1 by push_cast; ring] at this
    · refine (IsUnit.prod_iff (M := R)).mpr fun i hi => ?_
      have hi := Finset.mem_range.mp hi
      have := hgen (b + i + 1) (by omega) (by omega)
      rwa [show ((b + i + 1 : ℕ) : ℤ) = ((b : ℕ) : ℤ) + i + 1 by push_cast; ring] at this
  have hmem : ∀ a b : Fin (n + 1), unitEnd n a b ∈ (rep q c n hc).range := by
    intro a b
    obtain ⟨u, hu'⟩ := hu a b
    refine ⟨(↑u⁻¹ : R) • (F q c ^ (a : ℕ) * E q c ^ n * F q c ^ (n - b)), ?_⟩
    change rep q c n hc _ = _
    rw [map_smul, map_mul, map_mul, map_pow, map_pow, map_pow, rep_E, rep_F, FEF_eq, ← hu',
      smul_smul, Units.inv_mul, one_smul]
  intro f
  have hf : f = ∑ a : Fin (n + 1), ∑ b : Fin (n + 1), f (vec n b) a • unitEnd n a b := by
    refine end_ext n fun p hp => ?_
    simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smul_apply, unitEnd_vec n _ _ p hp,
      smul_ite, smul_zero]
    have hin : ∀ a : Fin (n + 1), (∑ b : Fin (n + 1),
        if p = (b : ℕ) then f (vec n (b : ℕ)) a • vec (R := R) n (a : ℕ) else 0)
        = f (vec n p) a • vec n a := by
      intro a
      rw [Finset.sum_eq_single (⟨p, hp⟩ : Fin (n + 1))]
      · simp
      · intro b _ hb
        rw [if_neg]
        intro e
        exact hb (Fin.ext e.symm)
      · intro h
        exact absurd (Finset.mem_univ _) h
    simp only [hin]
    conv_lhs => rw [← Finset.univ_sum_single (f (vec n p))]
    refine Finset.sum_congr rfl fun a _ => ?_
    funext i
    simp only [vec, a.2, dif_pos, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one,
      mul_zero]
  have : f ∈ (rep q c n hc).range := by
    rw [hf]
    exact Subalgebra.sum_mem _ fun a _ => Subalgebra.sum_mem _ fun b _ =>
      Subalgebra.smul_mem _ (hmem a b) _
  exact this


/-! ## The `q`-Casimir element (Kassel VI.4)

`C_q = F E + c² (q K + q⁻¹ K⁻¹ − (q + q⁻¹))`, with `c = (q − q⁻¹)⁻¹`, is central in `U_q(sl₂)` over
any commutative ring in which `c (q − q⁻¹) = 1` (`Uq.casimir_central`). It is checked on the four
generators, where it reduces to the scalar identities `c² (q − q⁻¹) = c` and `q q⁻¹ = 1`.
-/

section Casimir

theorem q2_eq_qz : q2 q = qz q 2 := by
  simp only [q2, qz]; rw [zpow_two, pow_two]

theorem q2i_eq_qz : q2i q = qz q (-2) := by
  simp only [q2i, qz]; rw [zpow_neg, zpow_two, pow_two]

theorem E_K : E q c * K q c = qz q (-2) • (K q c * E q c) := by
  rw [K_E, smul_smul, ← q2i_eq_qz, q2i_mul_q2, one_smul]

theorem F_K : F q c * K q c = qz q 2 • (K q c * F q c) := by
  rw [K_F, smul_smul, ← q2_eq_qz, q2_mul_q2i, one_smul]

theorem F_Kinv : F q c * Kinv q c = qz q (-2) • (Kinv q c * F q c) := by
  have h : Kinv q c * (K q c * F q c) * Kinv q c = F q c * Kinv q c := by
    rw [← mul_assoc, Kinv_K, one_mul]
  rw [← h, K_F, ← q2i_eq_qz, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, K_Kinv, mul_one]

theorem E_Kinv' : E q c * Kinv q c = qz q 2 • (Kinv q c * E q c) := by
  rw [E_Kinv, q2_eq_qz]

/-- The `q`-Casimir element `C_q = F E + c² (q K + q⁻¹ K⁻¹ − (q + q⁻¹))`, with `c = (q − q⁻¹)⁻¹`. -/
def casimir : Uq q c :=
  F q c * E q c + (c ^ 2) • (qz q 1 • K q c + qz q (-1) • Kinv q c - (qz q 1 + qz q (-1)) • 1)

theorem casimir_K : casimir q c * K q c = K q c * casimir q c := by
  have hKKi : Kinv q c * K q c = K q c * Kinv q c := by rw [Kinv_K, K_Kinv]
  have hFEK : F q c * E q c * K q c = K q c * (F q c * E q c) := by
    rw [mul_assoc, E_K, mul_smul_comm, ← mul_assoc, F_K, smul_mul_assoc, smul_smul, ← qz_add]
    norm_num [qz_zero, mul_assoc]
  simp only [casimir, add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul,
    mul_one, hFEK, hKKi]

theorem qz_two : qz q 2 = qz q 1 * qz q 1 := by rw [← qz_add]; norm_num
theorem qz_neg_two : qz q (-2) = qz q (-1) * qz q (-1) := by rw [← qz_add]; norm_num

theorem casimir_Kinv : casimir q c * Kinv q c = Kinv q c * casimir q c := by
  have hKKi : Kinv q c * K q c = K q c * Kinv q c := by rw [Kinv_K, K_Kinv]
  have hFEK : F q c * E q c * Kinv q c = Kinv q c * (F q c * E q c) := by
    rw [mul_assoc, E_Kinv', mul_smul_comm, ← mul_assoc, F_Kinv, smul_mul_assoc, smul_smul, ← qz_add]
    norm_num [qz_zero, mul_assoc]
  simp only [casimir, add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul,
    mul_one, hFEK, hKKi]

theorem casimir_E (hc : c * (qz q 1 - qz q (-1)) = 1) :
    casimir q c * E q c = E q c * casimir q c := by
  have hxy : qz q 1 * qz q (-1) = 1 := qz_mul_neg q 1
  have h1 : E q c * (F q c * E q c)
      = F q c * (E q c * E q c) + c • (K q c * E q c) - c • (Kinv q c * E q c) := by
    rw [← mul_assoc, E_F, add_mul, smul_mul_assoc, sub_mul, smul_sub, mul_assoc]; abel
  simp only [casimir, add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul,
    mul_one, h1, E_K, E_Kinv', smul_smul, mul_assoc, qz_two, qz_neg_two]
  linear_combination (norm := module) hc • (c • (K q c * E q c) - c • (Kinv q c * E q c))
    - hxy • ((c ^ 2 * qz q (-1)) • (K q c * E q c) + (c ^ 2 * qz q 1) • (Kinv q c * E q c))

theorem casimir_F (hc : c * (qz q 1 - qz q (-1)) = 1) :
    casimir q c * F q c = F q c * casimir q c := by
  have hxy : qz q 1 * qz q (-1) = 1 := qz_mul_neg q 1
  have h1 : F q c * (E q c * F q c)
      = F q c * (F q c * E q c) + c • (F q c * K q c) - c • (F q c * Kinv q c) := by
    rw [E_F, mul_add, mul_smul_comm, mul_sub, smul_sub]; abel
  simp only [casimir, add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul,
    mul_one, mul_assoc, h1, F_K, F_Kinv, smul_smul, qz_two, qz_neg_two]
  linear_combination (norm := module)
    hc • ((-(c * qz q 1 * qz q 1)) • (K q c * F q c) + (c * qz q (-1) * qz q (-1)) • (Kinv q c * F q c))
    + hxy • ((-(c ^ 2 * qz q 1)) • (K q c * F q c) + (-(c ^ 2 * qz q (-1))) • (Kinv q c * F q c))

/-- **The `q`-Casimir is central** in `U_q(sl₂)` over any commutative ring with `c (q − q⁻¹) = 1`
(Kassel VI.4). -/
theorem Uq.casimir_central (hc : c * (qz q 1 - qz q (-1)) = 1) (a : Uq q c) :
    casimir q c * a = a * casimir q c := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q c) a
  induction a using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes, Algebra.commutes]
  | grade1 g =>
    cases g
    · exact casimir_E q c hc
    · exact casimir_F q c hc
    · exact casimir_K q c
    · exact casimir_Kinv q c
  | mul a b ha hb => rw [map_mul, ← mul_assoc, ha, mul_assoc, hb, mul_assoc]
  | add a b ha hb => rw [map_add, mul_add, add_mul, ha, hb]

end Casimir

/-! ## The bridge to operator data `UqSl2Mod.QRep`

An algebra map `U_q(sl₂) → End_R(M)` is the same thing as operator data `e, f, k, k⁻¹` on `M`
satisfying the relations (`UqSl2Mod.QRep q M`), once `c (q − q⁻¹) = 1` (`qrepEquiv`). The two
notions of stable submodule agree (`stable_iff`), and `V_n` above is the module `V_{1,n}` of
`MathlibExt.UqSl2Modules` (`toQRep_rep`). So the classification of simple finite-dimensional
modules at generic `q` (`UqSl2Mod.QRep.exists_iso_of_isSimple`, `UqSl2Mod.QRep.isSimple_V`,
[kassel1995, VI.3]) applies to `U_q(sl₂)`-modules as stated there.
-/

section Bridge

theorem q2_eq_sq : q2 q = (q : R) ^ 2 := Units.val_pow_eq_pow_val q 2

theorem kinvV_single (n : ℕ) (i : Fin (n + 1)) :
    UqSl2Mod.kinvV q (1 : R) n (Pi.single i 1) =
      (1 * ((q⁻¹ : Rˣ) : R) ^ (n - i.val) * (q : R) ^ i.val) • (Pi.single i 1 : Fin (n + 1) → R) := by
  funext j
  simp only [UqSl2Mod.kinvV_apply, Pi.single_apply, Pi.smul_apply, smul_eq_mul]
  split_ifs with h <;> simp [h]

theorem vec_eq_single (n p : ℕ) (h : p < n + 1) :
    vec (R := R) n p = Pi.single (⟨p, h⟩ : Fin (n + 1)) 1 := by
  simp [vec, h]

variable (hc : c * (qz q 1 - qz q (-1)) = 1)
variable {M : Type*} [AddCommGroup M] [Module R M]
include hc


theorem hc_units : c * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 1 := by simpa [qz] using hc

/-- The operator data of a `U_q(sl₂)`-module. -/
def toQRep (ρ : Uq q c →ₐ[R] Module.End R M) : UqSl2Mod.QRep q M where
  e := ρ (E q c)
  f := ρ (F q c)
  k := ρ (K q c)
  kinv := ρ (Kinv q c)
  k_kinv := by rw [← map_mul, K_Kinv, map_one]
  kinv_k := by rw [← map_mul, Kinv_K, map_one]
  ke := by rw [← map_mul, K_E, map_smul, map_mul, q2_eq_sq]
  kf := by rw [← map_mul, K_F, map_smul, map_mul, smul_smul, ← q2_eq_sq, q2_mul_q2i, one_smul]
  ef := by
    have h : E q c * F q c - F q c * E q c = c • (K q c - Kinv q c) := by rw [E_F]; abel
    rw [← map_mul, ← map_mul, ← map_sub, h, map_smul, smul_smul, mul_comm, hc_units q c hc,
      one_smul, map_sub]

/-- The `U_q(sl₂)`-module of operator data. -/
def ofQRep (σ : UqSl2Mod.QRep q M) : Uq q c →ₐ[R] Module.End R M :=
  lift q c σ.e σ.f σ.k σ.kinv σ.k_kinv σ.kinv_k (by rw [σ.ke, q2_eq_sq])
    (by
      have h : q2i q * (q : R) ^ 2 = 1 := by rw [← Units.val_pow_eq_pow_val]; exact Units.inv_mul _
      rw [← σ.kf, smul_smul, h, one_smul])
    (by
      have h : c • (σ.k - σ.kinv) = σ.e * σ.f - σ.f * σ.e := by
        rw [← σ.ef, smul_smul, hc_units q c hc, one_smul]
      rw [h]; abel)

@[simp] theorem toQRep_e (ρ : Uq q c →ₐ[R] Module.End R M) : (toQRep q c hc ρ).e = ρ (E q c) := rfl
@[simp] theorem toQRep_f (ρ : Uq q c →ₐ[R] Module.End R M) : (toQRep q c hc ρ).f = ρ (F q c) := rfl
@[simp] theorem toQRep_k (ρ : Uq q c →ₐ[R] Module.End R M) : (toQRep q c hc ρ).k = ρ (K q c) := rfl
@[simp] theorem toQRep_kinv (ρ : Uq q c →ₐ[R] Module.End R M) :
    (toQRep q c hc ρ).kinv = ρ (Kinv q c) := rfl

theorem toQRep_ofQRep (σ : UqSl2Mod.QRep q M) : toQRep q c hc (ofQRep q c hc σ) = σ := by
  cases σ
  simp [toQRep, ofQRep]

theorem ofQRep_toQRep (ρ : Uq q c →ₐ[R] Module.End R M) : ofQRep q c hc (toQRep q c hc ρ) = ρ :=
  hom_ext q c (by simp [ofQRep]) (by simp [ofQRep]) (by simp [ofQRep]) (by simp [ofQRep])

/-- **Modules are operator data.** For `c (q − q⁻¹) = 1`, algebra maps `U_q(sl₂) → End_R(M)` are
in bijection with `UqSl2Mod.QRep q M`. -/
def qrepEquiv : (Uq q c →ₐ[R] Module.End R M) ≃ UqSl2Mod.QRep q M where
  toFun := toQRep q c hc
  invFun := ofQRep q c hc
  left_inv := ofQRep_toQRep q c hc
  right_inv := toQRep_ofQRep q c hc

/-- A submodule is stable under the operator data iff it is stable under all of `U_q(sl₂)`. -/
theorem stable_iff (ρ : Uq q c →ₐ[R] Module.End R M) (S : Submodule R M) :
    (toQRep q c hc ρ).Stable S ↔ ∀ x, ∀ m ∈ S, ρ x m ∈ S := by
  refine ⟨fun h x => ?_, fun h m hm => ⟨h _ m hm, h _ m hm, h _ m hm, h _ m hm⟩⟩
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q c) x
  induction a using FreeAlgebra.induction with
  | grade0 r =>
    intro m hm
    rw [AlgHom.commutes, AlgHom.commutes, Module.algebraMap_end_apply]
    exact S.smul_mem r hm
  | grade1 g =>
    intro m hm
    cases g
    · exact (h m hm).1
    · exact (h m hm).2.1
    · exact (h m hm).2.2.1
    · exact (h m hm).2.2.2
  | mul a b ha hb =>
    intro m hm
    rw [map_mul, map_mul, Module.End.mul_apply]
    exact ha _ (hb m hm)
  | add a b ha hb =>
    intro m hm
    rw [map_add, map_add, LinearMap.add_apply]
    exact S.add_mem (ha m hm) (hb m hm)

theorem qint_natCast (m : ℕ) : qint q c (m : ℤ) = UqSl2Mod.qInt q m := by
  have hm : qz q (m : ℤ) = (q : R) ^ m := by
    rw [qz, zpow_natCast, Units.val_pow_eq_pow_val]
  have hm' : qz q (-(m : ℤ)) = ((q⁻¹ : Rˣ) : R) ^ m := by
    rw [qz, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  rw [qint, hm, hm', ← UqSl2Mod.sub_mul_qInt, ← mul_assoc, hc_units q c hc, one_mul]

/-- **`V_n` is `V_{1,n}`.** The operator data of `rep q c n hc` is the module `V_{1,n}` of
`MathlibExt.UqSl2Modules`, on the same basis. -/
theorem toQRep_rep (n : ℕ) :
    toQRep q c hc (rep q c n hc) = UqSl2Mod.V q n (ε := (1 : R)) (one_mul 1) := by
  have hK : ∀ p, p < n + 1 → qz q (wt n p) = (q : R) ^ (n - p) * ((q⁻¹ : Rˣ) : R) ^ p := by
    intro p hp
    have : (q ^ (n - p) * q⁻¹ ^ p : Rˣ) = q ^ wt n p := by
      rw [← zpow_natCast, ← zpow_natCast, inv_zpow', ← zpow_add]
      congr 1
      unfold wt
      push_cast [Nat.cast_sub (show p ≤ n by omega)]
      ring
    rw [qz, ← this, Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  have hKi : ∀ p, p < n + 1 → qz q (-wt n p) = ((q⁻¹ : Rˣ) : R) ^ (n - p) * (q : R) ^ p := by
    intro p hp
    have : (q⁻¹ ^ (n - p) * q ^ p : Rˣ) = q ^ (-wt n p) := by
      rw [← zpow_natCast, ← zpow_natCast, inv_zpow', ← zpow_add]
      congr 1
      unfold wt
      push_cast [Nat.cast_sub (show p ≤ n by omega)]
      ring
    rw [qz, ← this, Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  have key : ∀ (f g : Module.End R (Fin (n + 1) → R)),
      (∀ p (hp : p < n + 1), f (vec n p) = g (Pi.single (⟨p, hp⟩ : Fin (n + 1)) 1)) → f = g := by
    intro f g h
    exact end_ext n fun p hp => by rw [h p hp, vec_eq_single n p hp]
  simp only [toQRep, UqSl2Mod.V, UqSl2Mod.QRep.mk.injEq]
  refine ⟨key _ _ fun p hp => ?_, key _ _ fun p hp => ?_, key _ _ fun p hp => ?_,
    key _ _ fun p hp => ?_⟩
  · rw [rep_E, UqSl2Mod.eV_single]
    rcases p with _ | p
    · simp [Eend_vec_zero]
    · rw [Eend_vec_succ, dif_pos (Nat.succ_pos p), vec_eq_single n p (by omega), one_mul]
      congr 1
      rw [show n - (p + 1) + 1 = n - p by omega, ← qint_natCast q c hc,
        Nat.cast_sub (show p ≤ n by omega)]
  · rw [rep_F, UqSl2Mod.fV_single, Fend_vec]
    by_cases hpn : p < n
    · rw [dif_pos hpn, vec_eq_single n (p + 1) (by omega), ← qint_natCast q c hc]
      push_cast
      rfl
    · rw [dif_neg hpn, vec_of_lt n (by omega), smul_zero]
  · rw [rep_K, UqSl2Mod.kV_single, Kend_vec, hK p hp, vec_eq_single n p hp, one_mul]
  · rw [rep_Kinv, kinvV_single q, Kinvend_vec, hKi p hp, vec_eq_single n p hp, one_mul]

end Bridge

end

end QOU.UqSl2
