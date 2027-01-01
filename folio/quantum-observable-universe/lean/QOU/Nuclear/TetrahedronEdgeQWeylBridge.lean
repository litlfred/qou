import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Derivative
import QOU.Nuclear.TetBlockFactorisation
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Tetrahedral Edge `q`-Weyl Algebra `𝒲_q(Δ)`, Tangent Heisenberg Shadow, Block Annihilation, & Symplectic Gluing

Formalizes the pre-Archimedean multiplicative edge `q`-Weyl algebra `𝒲_q(Δ)` of an ideal
`3`-simplex `Δ` (Kashaev 1998, Chekhov–Fock 1999, Dimofte–Gaiotto–Gukov 2013) over an arbitrary
commutative ring `R` with half-twist unit `qHalf : Rˣ` (`q = qHalf ^ 2`), requiring zero analytic
logarithms and zero `ℝ`/`ℂ` imports:

1. **Multiplicative Edge `q`-Weyl Presentation, Cyclic `ℤ₃` Triality, & Non-Vacuity (`section EdgeQWeylTriality`):**
   - `QWeylTetrahedron R A qHalf`: invertible opposite-edge cross-ratio operators `z, zp, zpp : Aˣ`
     satisfying `z * zp = q • (zp * z)`, `zp * zpp = q • (zpp * zp)`, `zpp * z = q • (z * zpp)`,
     and central cyclic product `z * zp * zpp = - (qHalf • 1)`.
   - `trialityEquiv`: exact order-`3` cyclic automorphism `(z, zp, zpp) ↦ (zp, zpp, z)` preserving
     all commutation relations and the cyclic product (`prod_cyclic_rot1`, `prod_cyclic_rot2`).
   - `ahatOp`, `ahatOp'`, `ahatOp''`: the three tetrahedral `Â`-operators (2D boundary Lagrangian
     constraint generators) `z'' + z⁻¹ - 1`, `z + qHalf⁻¹ (z')⁻¹ - 1`, `qHalf z' + (z'')⁻¹ - 1`
     are related by invertible left multipliers (`ahatOp'_eq_neg_z_mul_ahatOp`,
     `ahatOp''_eq_neg_qHalf_zp_mul_ahatOp'`, `ahatOp_eq_neg_zpp_mul_ahatOp''`), hence annihilate
     identical states in every left `A`-module (`ahatOp_smul_eq_zero_iff`).
   - `standardShiftQWeylTetrahedron`: explicit shift-and-clock realization on `ℤ → R` proving
     `Nonempty (QWeylTetrahedron R (Module.End R (ℤ → R)) qHalf)` for **every** `[CommRing R]`
     and `qHalf : Rˣ`.

2. **Formal Tangent (`Jet1` / `Jet2`) Shadow = Canonical Heisenberg `[Z, Z'] = ℏ` (`section TangentHeisenbergShadow`):**
   - `jet1_qweyl_iff_derivation`: over `A[ε]/(ε²)`, `z (1 + ε Z') = (1 + ε ℏ)(1 + ε Z') z` holds
     if and only if `z Z' - Z' z = ℏ • z`.
   - `jet2_qweyl_iff_heisenberg`: over `A[ε]/(ε³)` (requiring **zero `1/2` division**, valid in
     arbitrary characteristic!), `(1 + ε Z + ε² Z₂)(1 + ε Z' + ε² Z'₂) =
     (1 + ε q₁ + ε² ℏ)(1 + ε Z' + ε² Z'₂)(1 + ε Z + ε² Z₂)` holds if and only if
     `algebraMap R A q₁ = 0 ∧ Z * Z' - Z' * Z = algebraMap R A ℏ`.

3. **Explicit `q`-Shift Representation Annihilating the DGG / Euler Block & 3D→2D Hamilton–Jacobi (`section BlockAnnihilation`):**
   - `seqZinv_comp_seqZpp`: concrete `q`-shift and `x`-multiplication operators on formal
     `x`-series (`ℕ → R`) satisfy `Zinv ∘ Zpp = q • (Zpp ∘ Zinv)`.
   - `ahat_bDeltaN_eq_qPow_rem`, `qPow_dvd_ahat_bDeltaN`, & `ahat_bDeltaInf_eq_zero`: deduced
     directly from `QOU.QBeta.TetBlockFactorisation.pN_fe` and `T_fe`, showing that the finite
     DGG block `bDeltaN N` (`(q z⁻¹; q)_N`) satisfies `(ẑ'' + ẑ⁻¹ - 1) B_{Δ,N} ≡ 0 (mod q^N)` and
     its formal limit `bDeltaInf` (`(q z⁻¹; q)_∞`) satisfies `(ẑ'' + ẑ⁻¹ - 1) B_Δ = 0` identically.
   - `eulerDeriv_tetBulkDilog` & `one_sub_X_mul_deriv_tetBoundaryLog`: formal 3D-bulk dilogarithm
     generating potential `-Li₂(X)` differentiates under `X d/dX` to the 2D-boundary momentum
     `ln(1 - X)` defining the classical boundary locus `z'' + z⁻¹ - 1 = 0`.

4. **Multi-Tetrahedron Symplectic Gluing (`Neumann–Zagier (A * Bᵀ).IsSymm`, `section SymplecticGluing`):**
   - `weylMonomial_braiding`: on `n` commuting copies of the `q`-Weyl algebra acting on
     `((ι → ℤ) → R)`, `M_q(a, b) * M_q(a', b') = (q ^ sympPair a b a' b') • (M_q(a', b') * M_q(a, b))`.
   - `all_sympPair_eq_zero_iff_isSymm` & `glued_weylMonomials_commute_iff_isSymm`: for integer
     gluing matrices `A, B : Matrix m ι ℤ` and torsion-free `q : Rˣ`, all `m` glued-edge Weyl
     monomials commute pairwise if and only if `(A * Bᵀ).IsSymm`, which for square matrices implies
     symmetry of the cleared Nahm form `B.det • clearedNahmForm A B`
     (`clearedNahmForm_symm_of_commuting_glued_monomials`).

-- Ref: [kashaev1998] https://doi.org/10.1023/A:1007460128279
-- Ref: [chekhov-fock1999] https://doi.org/10.1007/BF02557246
-- Ref: [dimofte-gaiotto-gukov2013] https://doi.org/10.4310/ATMP.2013.v17.n5.a3
-- Ref: [neumann-zagier1985] https://doi.org/10.1016/0040-9383(85)90004-7
-/

set_option autoImplicit false

namespace QOU.Nuclear.TetrahedronEdgeQWeylBridge

open PowerSeries Matrix
open QOU.QBeta.TetBlockFactorisation
open QOU.Archimedean.TetraplecticNahmQuadraticClassification

/-! ## 1. Multiplicative Edge `q`-Weyl Presentation, Cyclic `ℤ₃` Triality, & Boundary `Â`-Ideal -/

section EdgeQWeylTriality

/-- **Multiplicative Edge `q`-Weyl Datum `𝒲_q(Δ)`** of a single ideal `3`-simplex over `[CommRing R]`
in an `R`-algebra `A`, parameterized by a half-twist unit `qHalf : Rˣ` (`q = qHalf ^ 2`). -/
structure QWeylTetrahedron (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A]
    (qHalf : Rˣ) where
  /-- Invertible cross-ratio operator `ẑ` on opposite-edge pair `e`. -/
  z : Aˣ
  /-- Invertible cross-ratio operator `ẑ'` on opposite-edge pair `e'`. -/
  zp : Aˣ
  /-- Invertible cross-ratio operator `ẑ''` on opposite-edge pair `e''`. -/
  zpp : Aˣ
  /-- Multiplicative `q`-Weyl commutation `ẑ ẑ' = q ẑ' ẑ` (`q = qHalf²`). -/
  comm_z_zp : (z : A) * zp = ((qHalf ^ 2 : Rˣ) : R) • ((zp : A) * z)
  /-- Multiplicative `q`-Weyl commutation `ẑ' ẑ'' = q ẑ'' ẑ'`. -/
  comm_zp_zpp : (zp : A) * zpp = ((qHalf ^ 2 : Rˣ) : R) • ((zpp : A) * zp)
  /-- Multiplicative `q`-Weyl commutation `ẑ'' ẑ = q ẑ ẑ''`. -/
  comm_zpp_z : (zpp : A) * z = ((qHalf ^ 2 : Rˣ) : R) • ((z : A) * zpp)
  /-- Central cyclic edge product `ẑ ẑ' ẑ'' = -qHalf`. -/
  prod_cyclic : (z : A) * zp * zpp = - ((qHalf : R) • (1 : A))

namespace QWeylTetrahedron

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {qHalf : Rˣ}

/-- Cyclic rotation `ẑ' ẑ'' ẑ = -qHalf` follows automatically from centrality of `-qHalf • 1`. -/
theorem prod_cyclic_rot1 (T : QWeylTetrahedron R A qHalf) :
    (T.zp : A) * T.zpp * T.z = - ((qHalf : R) • (1 : A)) := by
  calc (T.zp : A) * T.zpp * T.z
      = (↑T.z⁻¹ * (T.z : A)) * ((T.zp : A) * T.zpp * T.z) := by rw [Units.inv_mul, one_mul]
    _ = ↑T.z⁻¹ * ((T.z : A) * T.zp * T.zpp) * T.z := by simp only [mul_assoc]
    _ = ↑T.z⁻¹ * (- ((qHalf : R) • (1 : A))) * T.z := by rw [T.prod_cyclic]
    _ = - ((qHalf : R) • (↑T.z⁻¹ * (T.z : A))) := by
          rw [mul_neg, neg_mul, Algebra.mul_smul_comm, mul_one, Algebra.smul_mul_assoc]
    _ = - ((qHalf : R) • (1 : A)) := by rw [Units.inv_mul]

/-- Cyclic `ℤ₃` rotation `(ẑ, ẑ', ẑ'') ↦ (ẑ', ẑ'', ẑ)` of `QWeylTetrahedron`. -/
def rotate (T : QWeylTetrahedron R A qHalf) : QWeylTetrahedron R A qHalf where
  z := T.zp
  zp := T.zpp
  zpp := T.z
  comm_z_zp := T.comm_zp_zpp
  comm_zp_zpp := T.comm_zpp_z
  comm_zpp_z := T.comm_z_zp
  prod_cyclic := T.prod_cyclic_rot1

/-- Second cyclic rotation `ẑ'' ẑ ẑ' = -qHalf`. -/
theorem prod_cyclic_rot2 (T : QWeylTetrahedron R A qHalf) :
    (T.zpp : A) * T.z * T.zp = - ((qHalf : R) • (1 : A)) :=
  T.rotate.prod_cyclic_rot1

@[simp] theorem rotate_three (T : QWeylTetrahedron R A qHalf) :
    T.rotate.rotate.rotate = T := by
  cases T; rfl

/-- **Exact `ℤ₃` Triality Automorphism** on `QWeylTetrahedron R A qHalf`. -/
def trialityEquiv : QWeylTetrahedron R A qHalf ≃ QWeylTetrahedron R A qHalf where
  toFun := rotate
  invFun := fun T => T.rotate.rotate
  left_inv := rotate_three
  right_inv := rotate_three

/-- Primary tetrahedral `Â`-operator (2D boundary Lagrangian generator): `Â_Δ = ẑ'' + ẑ⁻¹ - 1`. -/
def ahatOp (T : QWeylTetrahedron R A qHalf) : A :=
  (T.zpp : A) + ↑T.z⁻¹ - 1

/-- Once-rotated tetrahedral `Â`-operator: `Â'_Δ = ẑ + qHalf⁻¹ (ẑ')⁻¹ - 1`. -/
def ahatOp' (T : QWeylTetrahedron R A qHalf) : A :=
  (T.z : A) + ((qHalf⁻¹ : Rˣ) : R) • (↑T.zp⁻¹ : A) - 1

/-- Twice-rotated tetrahedral `Â`-operator: `Â''_Δ = qHalf ẑ' + (ẑ'')⁻¹ - 1`. -/
def ahatOp'' (T : QWeylTetrahedron R A qHalf) : A :=
  (qHalf : R) • (T.zp : A) + ↑T.zpp⁻¹ - 1

/-- Exact non-commutative identity `ẑ ẑ'' = -qHalf⁻¹ • (ẑ')⁻¹`. -/
theorem z_mul_zpp_eq (T : QWeylTetrahedron R A qHalf) :
    (T.z : A) * T.zpp = - (((qHalf⁻¹ : Rˣ) : R) • (↑T.zp⁻¹ : A)) := by
  have h1 : ((qHalf ^ 2 : Rˣ) : R) • ((T.zp : A) * ((T.z : A) * T.zpp)) =
      - ((qHalf : R) • (1 : A)) := by
    calc ((qHalf ^ 2 : Rˣ) : R) • ((T.zp : A) * ((T.z : A) * T.zpp))
        = (((qHalf ^ 2 : Rˣ) : R) • ((T.zp : A) * T.z)) * T.zpp := by
            rw [← mul_assoc, Algebra.smul_mul_assoc]
      _ = (T.z : A) * T.zp * T.zpp := by rw [← T.comm_z_zp]
      _ = - ((qHalf : R) • (1 : A)) := T.prod_cyclic
  have h2 := congrArg (fun x : A => (((qHalf⁻¹ ^ 2 : Rˣ) : R) • (↑T.zp⁻¹ * x))) h1
  try dsimp only at h2
  have hq1 : ((qHalf⁻¹ ^ 2 : Rˣ) : R) * ((qHalf ^ 2 : Rˣ) : R) = 1 := by
    have hu : qHalf⁻¹ ^ 2 * qHalf ^ 2 = 1 := by rw [inv_pow, inv_mul_cancel]
    rw [← Units.val_mul, hu, Units.val_one]
  have hq2 : ((qHalf⁻¹ ^ 2 : Rˣ) : R) * (qHalf : R) = ((qHalf⁻¹ : Rˣ) : R) := by
    have hu : qHalf⁻¹ ^ 2 * qHalf = qHalf⁻¹ := by
      rw [sq, mul_assoc, inv_mul_cancel, mul_one]
    exact_mod_cast hu
  rw [Algebra.mul_smul_comm, smul_smul, hq1, one_smul, ← mul_assoc, Units.inv_mul, one_mul] at h2
  rw [mul_neg, Algebra.mul_smul_comm, mul_one, smul_neg, smul_smul, hq2] at h2
  exact h2

/-- Exact non-commutative identity `ẑ' ẑ = -qHalf⁻¹ • (ẑ'')⁻¹`. -/
theorem zp_mul_z_eq (T : QWeylTetrahedron R A qHalf) :
    (T.zp : A) * T.z = - (((qHalf⁻¹ : Rˣ) : R) • (↑T.zpp⁻¹ : A)) :=
  T.rotate.z_mul_zpp_eq

/-- Exact non-commutative identity `ẑ'' ẑ' = -qHalf⁻¹ • ẑ⁻¹`. -/
theorem zpp_mul_zp_eq (T : QWeylTetrahedron R A qHalf) :
    (T.zpp : A) * T.zp = - (((qHalf⁻¹ : Rˣ) : R) • (↑T.z⁻¹ : A)) :=
  T.rotate.rotate.z_mul_zpp_eq

/-- **Quantum Triality Multiplier 1:** `Â'_Δ = -ẑ · Â_Δ`. -/
theorem ahatOp'_eq_neg_z_mul_ahatOp (T : QWeylTetrahedron R A qHalf) :
    T.ahatOp' = -(T.z : A) * T.ahatOp := by
  unfold ahatOp' ahatOp
  rw [neg_mul, mul_sub, mul_add, T.z_mul_zpp_eq, Units.mul_inv, mul_one]
  abel

/-- **Quantum Triality Multiplier 2:** `Â''_Δ = (-qHalf • ẑ') · Â'_Δ`. -/
theorem ahatOp''_eq_neg_qHalf_zp_mul_ahatOp' (T : QWeylTetrahedron R A qHalf) :
    T.ahatOp'' = - ((qHalf : R) • (T.zp : A)) * T.ahatOp' := by
  have hq : (qHalf : R) * ((qHalf⁻¹ : Rˣ) : R) = 1 := by
    exact_mod_cast Units.mul_inv qHalf
  unfold ahatOp'' ahatOp'
  rw [neg_mul, mul_sub, mul_add, Algebra.smul_mul_assoc, T.zp_mul_z_eq, smul_neg, smul_smul,
    hq, one_smul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, Units.mul_inv, smul_smul,
    hq, one_smul, mul_one]
  abel

/-- **Quantum Triality Multiplier 3:** `Â_Δ = -ẑ'' · Â''_Δ`. -/
theorem ahatOp_eq_neg_zpp_mul_ahatOp'' (T : QWeylTetrahedron R A qHalf) :
    T.ahatOp = -(T.zpp : A) * T.ahatOp'' := by
  have hq : (qHalf : R) * ((qHalf⁻¹ : Rˣ) : R) = 1 := by
    exact_mod_cast Units.mul_inv qHalf
  unfold ahatOp ahatOp''
  rw [neg_mul, mul_sub, mul_add, Algebra.mul_smul_comm, T.zpp_mul_zp_eq, smul_neg, smul_smul,
    hq, one_smul, Units.mul_inv, mul_one]
  abel

/-- **Left-Module Annihilator Triality (`q`-Weyl Ward Equivalence):**
for any left `A`-module `M` and state `B : M`, `Â_Δ`, `Â'_Δ`, and `Â''_Δ` annihilate `B`
simultaneously. -/
theorem ahatOp_smul_eq_zero_iff {M : Type*} [AddCommGroup M] [Module A M]
    (T : QWeylTetrahedron R A qHalf) (B : M) :
    (T.ahatOp • B = 0 ↔ T.ahatOp' • B = 0) ∧
      (T.ahatOp' • B = 0 ↔ T.ahatOp'' • B = 0) := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [T.ahatOp'_eq_neg_z_mul_ahatOp, mul_smul, h, smul_zero]
  · have h'' : T.ahatOp'' • B = 0 := by
      rw [T.ahatOp''_eq_neg_qHalf_zp_mul_ahatOp', mul_smul, h, smul_zero]
    rw [T.ahatOp_eq_neg_zpp_mul_ahatOp'', mul_smul, h'', smul_zero]
  · rw [T.ahatOp''_eq_neg_qHalf_zp_mul_ahatOp', mul_smul, h, smul_zero]
  · have h0 : T.ahatOp • B = 0 := by
      rw [T.ahatOp_eq_neg_zpp_mul_ahatOp'', mul_smul, h, smul_zero]
    rw [T.ahatOp'_eq_neg_z_mul_ahatOp, mul_smul, h0, smul_zero]

/-- At `qHalf = 1` (`q = 1`), `Â'_Δ = z + (z')⁻¹ - 1` and `Â''_Δ = z' + (z'')⁻¹ - 1` recover
classical cross-ratio triality `1 - (z')⁻¹ = z`, `1 - (z'')⁻¹ = z'`. -/
theorem classical_triality_at_one (T : QWeylTetrahedron R A 1) :
    T.ahatOp' = (T.z : A) + ↑T.zp⁻¹ - 1 ∧ T.ahatOp'' = (T.zp : A) + ↑T.zpp⁻¹ - 1 := by
  simp [ahatOp', ahatOp'']

end QWeylTetrahedron

/-- Concrete shift operator `(Z ψ)(k) = ψ(k + 1)` as a unit in `Module.End R (ℤ → R)`. -/
def latticeShiftUnit (R : Type*) [CommRing R] : (Module.End R (ℤ → R))ˣ where
  val :=
    { toFun := fun ψ k => ψ (k + 1)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  inv :=
    { toFun := fun ψ k => ψ (k - 1)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  val_inv := by
    ext ψ k
    change ψ (k + 1 - 1) = ψ k
    rw [add_sub_cancel_right]
  inv_val := by
    ext ψ k
    change ψ (k - 1 + 1) = ψ k
    rw [sub_add_cancel]

/-- Concrete clock operator `(Zp ψ)(k) = (q ^ k) * ψ(k)` as a unit in `Module.End R (ℤ → R)`. -/
def latticeClockUnit {R : Type*} [CommRing R] (q : Rˣ) : (Module.End R (ℤ → R))ˣ where
  val :=
    { toFun := fun ψ k => ((q ^ k : Rˣ) : R) * ψ k
      map_add' := fun _ _ => by ext k; simp [mul_add]
      map_smul' := fun _ _ => by ext k; simp [smul_eq_mul, mul_left_comm] }
  inv :=
    { toFun := fun ψ k => ((q ^ (-k) : Rˣ) : R) * ψ k
      map_add' := fun _ _ => by ext k; simp [mul_add]
      map_smul' := fun _ _ => by ext k; simp [smul_eq_mul, mul_left_comm] }
  val_inv := by
    ext ψ k
    change ((q ^ k : Rˣ) : R) * (((q ^ (-k) : Rˣ) : R) * ψ k) = ψ k
    have h : ((q ^ k : Rˣ) : R) * ((q ^ (-k) : Rˣ) : R) = 1 := by
      have hu : q ^ k * q ^ (-k) = 1 := by rw [← zpow_add, add_neg_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    rw [← mul_assoc, h, one_mul]
  inv_val := by
    ext ψ k
    change ((q ^ (-k) : Rˣ) : R) * (((q ^ k : Rˣ) : R) * ψ k) = ψ k
    have h : ((q ^ (-k) : Rˣ) : R) * ((q ^ k : Rˣ) : R) = 1 := by
      have hu : q ^ (-k) * q ^ k = 1 := by rw [← zpow_add, neg_add_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    rw [← mul_assoc, h, one_mul]

/-- Concrete scalar multiplication unit `(c • 1)` in `Module.End R (ℤ → R)`. -/
def latticeScalarUnit {R : Type*} [CommRing R] (c : Rˣ) : (Module.End R (ℤ → R))ˣ where
  val :=
    { toFun := fun ψ k => (c : R) * ψ k
      map_add' := fun _ _ => by ext k; simp [mul_add]
      map_smul' := fun _ _ => by ext k; simp [smul_eq_mul, mul_left_comm] }
  inv :=
    { toFun := fun ψ k => ((c⁻¹ : Rˣ) : R) * ψ k
      map_add' := fun _ _ => by ext k; simp [mul_add]
      map_smul' := fun _ _ => by ext k; simp [smul_eq_mul, mul_left_comm] }
  val_inv := by
    ext ψ k
    change (c : R) * (((c⁻¹ : Rˣ) : R) * ψ k) = ψ k
    rw [← mul_assoc, Units.mul_inv, one_mul]
  inv_val := by
    ext ψ k
    change ((c⁻¹ : Rˣ) : R) * ((c : R) * ψ k) = ψ k
    rw [← mul_assoc, Units.inv_mul, one_mul]

/-- **Explicit Non-Vacuity Witness:** for **every** `[CommRing R]` and `qHalf : Rˣ`, `QWeylTetrahedron`
is constructively inhabited on `Module.End R (ℤ → R)`. -/
def standardShiftQWeylTetrahedron (R : Type*) [CommRing R] (qHalf : Rˣ) :
    QWeylTetrahedron R (Module.End R (ℤ → R)) qHalf where
  z := latticeShiftUnit R
  zp := latticeClockUnit (qHalf ^ 2)
  zpp := latticeScalarUnit (-qHalf) * (latticeClockUnit (qHalf ^ 2))⁻¹ * (latticeShiftUnit R)⁻¹
  comm_z_zp := by
    ext ψ k
    change (((qHalf ^ 2) ^ (k + 1) : Rˣ) : R) * ψ (k + 1) =
      ((qHalf ^ 2 : Rˣ) : R) * ((((qHalf ^ 2) ^ k : Rˣ) : R) * ψ (k + 1))
    have hpow : (((qHalf ^ 2) ^ (k + 1) : Rˣ) : R) =
        ((qHalf ^ 2 : Rˣ) : R) * (((qHalf ^ 2) ^ k : Rˣ) : R) := by
      have hu : (qHalf ^ 2) ^ (k + 1) = (qHalf ^ 2) * (qHalf ^ 2) ^ k := by
        rw [zpow_add_one, mul_comm]
      exact_mod_cast hu
    rw [hpow, mul_assoc]
  comm_zp_zpp := by
    ext ψ k
    change (((qHalf ^ 2) ^ k : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ (k - 1))) =
      ((qHalf ^ 2 : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) *
          ((((qHalf ^ 2) ^ (k - 1) : Rˣ) : R) * ψ (k - 1))))
    have h1 : (((qHalf ^ 2) ^ k : Rˣ) : R) * (((qHalf ^ 2) ^ (-k) : Rˣ) : R) = 1 := by
      have hu : (qHalf ^ 2) ^ k * (qHalf ^ 2) ^ (-k) = 1 := by
        rw [← zpow_add, add_neg_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    have h2 : ((qHalf ^ 2 : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) *
        (((qHalf ^ 2) ^ (k - 1) : Rˣ) : R)) = 1 := by
      have hu : (qHalf ^ 2) * ((qHalf ^ 2) ^ (-k) * (qHalf ^ 2) ^ (k - 1)) = 1 := by
        rw [← zpow_add, ← zpow_one_add]
        have hexp : 1 + (-k + (k - 1)) = 0 := by ring
        rw [hexp, zpow_zero]
      rw [← Units.val_mul, ← Units.val_mul, hu, Units.val_one]
    calc (((qHalf ^ 2) ^ k : Rˣ) : R) *
          (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ (k - 1)))
        = (((-qHalf : Rˣ) : R) * ψ (k - 1)) *
            ((((qHalf ^ 2) ^ k : Rˣ) : R) * (((qHalf ^ 2) ^ (-k) : Rˣ) : R)) := by ring
      _ = ((-qHalf : Rˣ) : R) * ψ (k - 1) := by rw [h1, mul_one]
      _ = (((-qHalf : Rˣ) : R) * ψ (k - 1)) *
            (((qHalf ^ 2 : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) *
              (((qHalf ^ 2) ^ (k - 1) : Rˣ) : R))) := by rw [h2, mul_one]
      _ = ((qHalf ^ 2 : Rˣ) : R) *
            (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) *
              ((((qHalf ^ 2) ^ (k - 1) : Rˣ) : R) * ψ (k - 1)))) := by ring
  comm_zpp_z := by
    ext ψ k
    change ((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ (k - 1 + 1)) =
      ((qHalf ^ 2 : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ (k + 1 - 1)))
    rw [sub_add_cancel, add_sub_cancel_right]
    have hpow : ((qHalf ^ 2 : Rˣ) : R) * (((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) =
        (((qHalf ^ 2) ^ (-k) : Rˣ) : R) := by
      have hu : (qHalf ^ 2) * (qHalf ^ 2) ^ (-(k + 1)) = (qHalf ^ 2) ^ (-k) := by
        rw [← zpow_one_add]
        have hexp : 1 + -(k + 1) = -k := by ring
        rw [hexp]
      exact_mod_cast hu
    calc ((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-k) : Rˣ) : R) * ψ k)
        = ((-qHalf : Rˣ) : R) * ((((qHalf ^ 2 : Rˣ) : R) *
            (((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R)) * ψ k) := by rw [hpow]
      _ = ((qHalf ^ 2 : Rˣ) : R) *
            (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ k)) := by ring
  prod_cyclic := by
    ext ψ k
    change (((qHalf ^ 2) ^ (k + 1) : Rˣ) : R) *
        (((-qHalf : Rˣ) : R) * ((((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ (k + 1 - 1))) =
      -((qHalf : R) * ψ k)
    rw [add_sub_cancel_right, Units.val_neg]
    have h1 : (((qHalf ^ 2) ^ (k + 1) : Rˣ) : R) * (((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) = 1 := by
      have hu : (qHalf ^ 2) ^ (k + 1) * (qHalf ^ 2) ^ (-(k + 1)) = 1 := by
        rw [← zpow_add, add_neg_cancel, zpow_zero]
      rw [← Units.val_mul, hu, Units.val_one]
    calc (((qHalf ^ 2) ^ (k + 1) : Rˣ) : R) *
          (-(qHalf : R) * ((((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R) * ψ k))
        = ((((qHalf ^ 2) ^ (k + 1) : Rˣ) : R) * (((qHalf ^ 2) ^ (-(k + 1)) : Rˣ) : R)) *
            (-((qHalf : R) * ψ k)) := by ring
      _ = -((qHalf : R) * ψ k) := by rw [h1, one_mul]

theorem nonempty_qWeylTetrahedron (R : Type*) [CommRing R] (qHalf : Rˣ) :
    Nonempty (QWeylTetrahedron R (Module.End R (ℤ → R)) qHalf) :=
  ⟨standardShiftQWeylTetrahedron R qHalf⟩

end EdgeQWeylTriality

/-! ## 2. Formal Tangent (`Jet1` / `Jet2`) Shadow = Canonical Heisenberg `[Z, Z'] = ℏ` -/

section TangentHeisenbergShadow

/-- First-order non-commutative jet `A[ε]/(ε²)` (`a₀ + ε a₁`). -/
@[ext]
structure Jet1 (A : Type*) where
  val : A
  tan : A

namespace Jet1

/-- Multiplication `(a₀ + ε a₁)(b₀ + ε b₁) = a₀ b₀ + ε(a₀ b₁ + a₁ b₀)` in `A[ε]/(ε²)`. -/
def mul {A : Type*} [Ring A] (x y : Jet1 A) : Jet1 A :=
  ⟨x.val * y.val, x.val * y.tan + x.tan * y.val⟩

instance {A : Type*} [Ring A] : Mul (Jet1 A) := ⟨mul⟩

@[simp] theorem mul_val {A : Type*} [Ring A] (x y : Jet1 A) :
    (x * y).val = x.val * y.val := rfl

@[simp] theorem mul_tan {A : Type*} [Ring A] (x y : Jet1 A) :
    (x * y).tan = x.val * y.tan + x.tan * y.val := rfl

end Jet1

/-- **First-Order `DualNumber` Derivation Shadow (`A[ε]/(ε²)`):**
for `z, Z' : A` and `ℏ : R`, `z (1 + ε Z') = (1 + ε ℏ)(1 + ε Z') z` in `Jet1 A` holds if and
only if `[z, Z'] = ℏ • z`. -/
theorem jet1_qweyl_iff_derivation {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (z Z' : A) (ħ : R) :
    (⟨z, 0⟩ : Jet1 A) * ⟨1, Z'⟩ =
      (⟨1, algebraMap R A ħ⟩ : Jet1 A) * ⟨1, Z'⟩ * ⟨z, 0⟩ ↔
      z * Z' - Z' * z = ħ • z := by
  rw [Jet1.ext_iff]
  simp only [Jet1.mul_val, Jet1.mul_tan, mul_one, one_mul, add_zero, zero_add,
    true_and, Algebra.smul_def]
  constructor
  · intro h
    calc z * Z' - Z' * z
        = (Z' + algebraMap R A ħ) * z - Z' * z := by rw [← h]
      _ = algebraMap R A ħ * z := by rw [add_mul]; abel
  · intro h
    rw [add_mul]
    calc z * Z' = (z * Z' - Z' * z) + Z' * z := by abel
      _ = algebraMap R A ħ * z + Z' * z := by rw [h]
      _ = Z' * z + algebraMap R A ħ * z := by abel

/-- Second-order non-commutative jet `A[ε]/(ε³)` (`a₀ + ε a₁ + ε² a₂`). -/
@[ext]
structure Jet2 (A : Type*) where
  c0 : A
  c1 : A
  c2 : A

namespace Jet2

/-- Truncated multiplication modulo `ε³` over any `[Ring A]`. -/
def mul {A : Type*} [Ring A] (x y : Jet2 A) : Jet2 A :=
  ⟨x.c0 * y.c0,
   x.c0 * y.c1 + x.c1 * y.c0,
   x.c0 * y.c2 + x.c1 * y.c1 + x.c2 * y.c0⟩

instance {A : Type*} [Ring A] : Mul (Jet2 A) := ⟨mul⟩

@[simp] theorem mul_c0 {A : Type*} [Ring A] (x y : Jet2 A) : (x * y).c0 = x.c0 * y.c0 := rfl
@[simp] theorem mul_c1 {A : Type*} [Ring A] (x y : Jet2 A) :
    (x * y).c1 = x.c0 * y.c1 + x.c1 * y.c0 := rfl
@[simp] theorem mul_c2 {A : Type*} [Ring A] (x y : Jet2 A) :
    (x * y).c2 = x.c0 * y.c2 + x.c1 * y.c1 + x.c2 * y.c0 := rfl

end Jet2

/-- **Formal Logarithmic Tangent Shadow = Canonical Heisenberg `[Z, Z'] = ℏ` (`0` division by `2`!):**
Over **any** commutative ring `R` and `R`-algebra `A` (including characteristic `2`), expanding
`z = 1 + ε Z + ε² Z₂`, `z' = 1 + ε Z' + ε² Z'₂`, and `q = 1 + ε q₁ + ε² ℏ` in `A[ε]/(ε³)`,
the multiplicative `q`-Weyl law `z z' = q z' z` holds modulo `ε³` **if and only if** the linear
drift `algebraMap R A q₁` vanishes and the tangent generators satisfy `[Z, Z'] = ℏ · 1_A`. -/
theorem jet2_qweyl_iff_heisenberg {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (Z Z' Z₂ Z'₂ : A) (q₁ ħ : R) :
    (⟨1, Z, Z₂⟩ : Jet2 A) * ⟨1, Z', Z'₂⟩ =
      (⟨1, algebraMap R A q₁, algebraMap R A ħ⟩ : Jet2 A) *
        (⟨1, Z', Z'₂⟩ * ⟨1, Z, Z₂⟩) ↔
      algebraMap R A q₁ = 0 ∧ Z * Z' - Z' * Z = algebraMap R A ħ := by
  rw [Jet2.ext_iff]
  simp only [Jet2.mul_c0, Jet2.mul_c1, Jet2.mul_c2, one_mul, mul_one, true_and]
  constructor
  · rintro ⟨h1, h2⟩
    have hc1 : algebraMap R A q₁ = 0 := by
      have hsub : ((Z + Z') + algebraMap R A q₁) - (Z' + Z) = 0 := sub_eq_zero.mpr h1.symm
      simpa [add_comm, add_left_comm, add_assoc] using hsub
    refine ⟨hc1, ?_⟩
    rw [hc1, zero_mul] at h2
    calc Z * Z' - Z' * Z
        = (Z'₂ + Z * Z' + Z₂) - (Z₂ + Z' * Z + Z'₂) := by abel
      _ = ((Z₂ + Z' * Z + Z'₂) + 0 + algebraMap R A ħ) - (Z₂ + Z' * Z + Z'₂) := by rw [h2]
      _ = algebraMap R A ħ := by abel
  · rintro ⟨hc1, hcomm⟩
    refine ⟨by rw [hc1]; abel, ?_⟩
    rw [hc1, zero_mul, ← hcomm]
    abel

end TangentHeisenbergShadow

/-! ## 3. `q`-Shift Representation Annihilating the DGG Block & 3D→2D Hamilton–Jacobi Potential -/

section BlockAnnihilation

/-- Formal `x`-multiplication operator `(Zinv F) = x · F(x)` on `x`-series `F : ℕ → R`. -/
def seqZinv {R : Type*} [CommRing R] : (ℕ → R) →ₗ[R] (ℕ → R) where
  toFun F n := match n with
    | 0 => 0
    | m + 1 => F m
  map_add' f g := by ext (_ | m) <;> simp
  map_smul' c f := by ext (_ | m) <;> simp

/-- Formal `q`-dilation operator `(seqZshift q F)(x) = F(q x)` on `x`-series `F : ℕ → R`. -/
def seqZshift {R : Type*} [CommRing R] (q : R) : (ℕ → R) →ₗ[R] (ℕ → R) where
  toFun F n := q ^ n * F n
  map_add' f g := by ext n; simp [mul_add]
  map_smul' c f := by ext n; simp [smul_eq_mul, mul_left_comm]

/-- Opposite-edge `q⁻¹`-dilation operator `Zpp(q) := seqZshift (q⁻¹)`. -/
def seqZpp {R : Type*} [CommRing R] (q : Rˣ) : (ℕ → R) →ₗ[R] (ℕ → R) :=
  seqZshift ((q⁻¹ : Rˣ) : R)

/-- `seqZshift q ∘ seqZinv = q • (seqZinv ∘ seqZshift q)` over every `[CommRing R]`. -/
theorem seqZshift_comp_seqZinv {R : Type*} [CommRing R] (q : R) :
    (seqZshift q).comp seqZinv = q • (seqZinv.comp (seqZshift q)) := by
  ext F (_ | n)
  · simp [seqZshift, seqZinv]
  · simp [seqZshift, seqZinv, pow_succ', mul_assoc]

/-- **Concrete `q`-Weyl Operator Relation on Formal Series:**
`seqZinv ∘ seqZpp q = q • (seqZpp q ∘ seqZinv)` (`ẑ⁻¹ ẑ'' = q ẑ'' ẑ⁻¹`). -/
theorem seqZinv_comp_seqZpp {R : Type*} [CommRing R] (q : Rˣ) :
    seqZinv.comp (seqZpp q) = (q : R) • ((seqZpp q).comp seqZinv) := by
  ext F (_ | n)
  · simp [seqZpp, seqZshift, seqZinv]
  · change ((q⁻¹ : Rˣ) : R) ^ n * F n = (q : R) * (((q⁻¹ : Rˣ) : R) ^ (n + 1) * F n)
    calc ((q⁻¹ : Rˣ) : R) ^ n * F n
        = 1 * (((q⁻¹ : Rˣ) : R) ^ n * F n) := (one_mul _).symm
      _ = ((q : R) * ((q⁻¹ : Rˣ) : R)) * (((q⁻¹ : Rˣ) : R) ^ n * F n) := by rw [Units.mul_inv]
      _ = (q : R) * ((((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) ^ n) * F n) := by ring
      _ = (q : R) * (((q⁻¹ : Rˣ) : R) ^ (n + 1) * F n) := by rw [pow_succ']

/-- Finite-`N` DGG tetrahedron block `B_{Δ,N}(z; q) = (q z⁻¹; q)_N` in `x = z⁻¹`,
whose `xⁿ` coefficient in `ℤ⟦q⟧` (`q = X`) is `X ^ n * pN N n`. -/
noncomputable def bDeltaN (N n : ℕ) : PowerSeries ℤ :=
  X ^ n * pN N n

/-- Formal `N → ∞` DGG tetrahedron block `B_Δ(z; q) = (q z⁻¹; q)_∞` in `x = z⁻¹`,
whose `xⁿ` coefficient in `ℤ⟦q⟧` is `X ^ n * T n`. -/
noncomputable def bDeltaInf (n : ℕ) : PowerSeries ℤ :=
  X ^ n * T n

/-- **Finite-`N` Tetrahedral `Â`-Annihilation Identity (via `TetBlockFactorisation.pN_fe`):**
acting on `bDeltaN N` with `ẑ'' : x ↦ q⁻¹ x` yields `pN N`, and
`(ẑ'' + ẑ⁻¹ - 1) B_{Δ,N} = q^N · ẑ⁻¹ P_N`, vanishing modulo `q^N` (`X ^ N`). -/
theorem ahat_bDeltaN_eq_qPow_rem (N n : ℕ) :
    pN N n + seqZinv (bDeltaN N) n - bDeltaN N n = X ^ N * seqZinv (pN N) n := by
  rcases n with _ | m
  · simp [seqZinv, bDeltaN]
  · simp only [seqZinv, bDeltaN, LinearMap.coe_mk, AddHom.coe_mk]
    have hfe := pN_fe N m
    linear_combination hfe

/-- Every `xⁿ` coefficient of `(ẑ'' + ẑ⁻¹ - 1) B_{Δ,N}` is divisible by `X ^ N` (`q^N`). -/
theorem qPow_dvd_ahat_bDeltaN (N n : ℕ) :
    (X : PowerSeries ℤ) ^ N ∣ (pN N n + seqZinv (bDeltaN N) n - bDeltaN N n) := by
  rw [ahat_bDeltaN_eq_qPow_rem]
  exact dvd_mul_right _ _

/-- **Exact `N → ∞` Quantum Boundary Ward Identity (`Â_Δ B_Δ = 0`):**
on the formal DGG tetrahedron block `bDeltaInf`, `(ẑ'' + ẑ⁻¹ - 1) B_Δ = 0` identically at every
degree `n : ℕ` (deduced from `TetBlockFactorisation.T_fe`). -/
theorem ahat_bDeltaInf_eq_zero (n : ℕ) :
    T n + seqZinv bDeltaInf n - bDeltaInf n = 0 := by
  rcases n with _ | m
  · simp [seqZinv, bDeltaInf]
  · simp only [seqZinv, bDeltaInf, LinearMap.coe_mk, AddHom.coe_mk]
    have hfe := T_fe m
    linear_combination hfe

/-- Dual chiral Pochhammer identity on `hN N` (`1 / (x; q)_N`, via `TetBlockFactorisation.hN_fe`):
`(T_q + X - 1) H_N = q^N X T_q H_N`. -/
theorem ahat_dual_hN_eq_qPow_rem (N n : ℕ) :
    seqZshift X (hN N) n + seqZinv (hN N) n - hN N n =
      X ^ N * seqZinv (seqZshift X (hN N)) n := by
  rcases n with _ | m
  · simp [seqZshift, seqZinv]
  · simp only [seqZshift, seqZinv, LinearMap.coe_mk, AddHom.coe_mk]
    have hfe := hN_fe N m
    linear_combination -hfe

/-- Formal 3D-bulk dilogarithm action potential `S_tet(X) = -Li₂(X) = -∑_{n ≥ 1} Xⁿ / n²`. -/
noncomputable def tetBulkDilog (R : Type*) [CommRing R] [Algebra ℚ R] : PowerSeries R :=
  PowerSeries.mk fun n => if n = 0 then 0 else - algebraMap ℚ R (1 / (n : ℚ) ^ 2)

/-- Formal 2D-boundary canonical momentum `P_bdry(X) = ln(1 - X) = -∑_{n ≥ 1} Xⁿ / n`. -/
noncomputable def tetBoundaryLog (R : Type*) [CommRing R] [Algebra ℚ R] : PowerSeries R :=
  PowerSeries.mk fun n => if n = 0 then 0 else - algebraMap ℚ R (1 / (n : ℚ))

/-- **3D-Bulk → 2D-Boundary Hamilton–Jacobi Generating Identity (`dS_bulk = ln z'' d ln z`):**
`X · d/dX (-Li₂(X)) = ln(1 - X)` in `PowerSeries R` over every `ℚ`-algebra `R`. -/
theorem eulerDeriv_tetBulkDilog (R : Type*) [CommRing R] [Algebra ℚ R] :
    X * d⁄dX (tetBulkDilog R) = tetBoundaryLog R := by
  ext (_ | m)
  · simp [tetBoundaryLog]
  · rw [mul_comm, coeff_succ_mul_X, coeff_derivative, tetBulkDilog, tetBoundaryLog,
      coeff_mk, coeff_mk]
    simp only [Nat.succ_ne_zero, if_false]
    have hm : ((m + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)
    have hrat : (1 / ((m + 1 : ℕ) : ℚ) ^ 2) * ((m + 1 : ℕ) : ℚ) = 1 / ((m + 1 : ℕ) : ℚ) := by
      rw [one_div, one_div, pow_two, mul_inv, mul_assoc, inv_mul_cancel₀ hm, mul_one]
    have h1 : -(algebraMap ℚ R (1 / ((m + 1 : ℕ) : ℚ) ^ 2)) * ((m + 1 : ℕ) : R) =
        -algebraMap ℚ R (1 / ((m + 1 : ℕ) : ℚ)) := by
      calc -(algebraMap ℚ R (1 / ((m + 1 : ℕ) : ℚ) ^ 2)) * ((m + 1 : ℕ) : R)
          = -(algebraMap ℚ R ((1 / ((m + 1 : ℕ) : ℚ) ^ 2) * ((m + 1 : ℕ) : ℚ))) := by
              rw [map_mul, map_natCast, neg_mul]
        _ = -algebraMap ℚ R (1 / ((m + 1 : ℕ) : ℚ)) := by rw [hrat]
    rw [← Nat.cast_succ]
    exact h1

/-- Differential form of the 2D boundary locus `z'' = 1 - z⁻¹` (`(1 - X) · d/dX ln(1 - X) = -1`). -/
theorem one_sub_X_mul_deriv_tetBoundaryLog (R : Type*) [CommRing R] [Algebra ℚ R] :
    (1 - X) * d⁄dX (tetBoundaryLog R) = -1 := by
  ext (_ | m)
  · rw [sub_mul, one_mul, map_sub, mul_comm X, coeff_zero_mul_X, sub_zero, coeff_derivative,
      tetBoundaryLog, coeff_mk]
    simp
  · rw [sub_mul, one_mul, map_sub, mul_comm X, coeff_succ_mul_X, coeff_derivative,
      coeff_derivative, tetBoundaryLog, coeff_mk, coeff_mk]
    simp only [Nat.succ_ne_zero, if_false, map_neg, coeff_one]
    have hm1 : ((m + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)
    have hm2 : ((m + 1 + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero (m + 1))
    have h1 : -(algebraMap ℚ R (1 / ((m + 1 + 1 : ℕ) : ℚ))) * ((m + 1 + 1 : ℕ) : R) = -1 := by
      calc -(algebraMap ℚ R (1 / ((m + 1 + 1 : ℕ) : ℚ))) * ((m + 1 + 1 : ℕ) : R)
          = -algebraMap ℚ R ((1 / ((m + 1 + 1 : ℕ) : ℚ)) * ((m + 1 + 1 : ℕ) : ℚ)) := by
              rw [map_mul, map_natCast, neg_mul]
        _ = -1 := by rw [one_div_mul_cancel hm2, map_one]
    have h2 : -(algebraMap ℚ R (1 / ((m + 1 : ℕ) : ℚ))) * ((m + 1 : ℕ) : R) = -1 := by
      calc -(algebraMap ℚ R (1 / ((m + 1 : ℕ) : ℚ))) * ((m + 1 : ℕ) : R)
          = -algebraMap ℚ R ((1 / ((m + 1 : ℕ) : ℚ)) * ((m + 1 : ℕ) : ℚ)) := by
              rw [map_mul, map_natCast, neg_mul]
        _ = -1 := by rw [one_div_mul_cancel hm1, map_one]
    have h1' : -(algebraMap ℚ R (1 / ((m + 1 + 1 : ℕ) : ℚ))) * (((m + 1 : ℕ) : R) + 1) = -1 := by
      rw [← Nat.cast_succ]; exact h1
    have h2' : -(algebraMap ℚ R (1 / ((m + 1 : ℕ) : ℚ))) * ((m : R) + 1) = -1 := by
      rw [← Nat.cast_succ]; exact h2
    rw [h1', h2', sub_self, neg_zero]

end BlockAnnihilation

/-! ## 4. Multi-Tetrahedron Symplectic Gluing (`(A * Bᵀ).IsSymm ↔` Commuting Edge Monomials) -/

section SymplecticGluing

/-- **Neumann–Zagier Symplectic Pairing** `⟨(a, b), (a', b')⟩_NZ = ∑_j (a_j b'_j - b_j a'_j)`. -/
def sympPair {ι : Type*} [Fintype ι] {S : Type*} [CommRing S]
    (a b a' b' : ι → S) : S :=
  ∑ j, (a j * b' j - b j * a' j)

section SymplecticPairHelper
variable {m ι S : Type*} [Fintype ι] [CommRing S] (A B : Matrix m ι S)

/-- Entrywise identity `(A * Bᵀ - (A * Bᵀ)ᵀ) i k = sympPair (A i) (B i) (A k) (B k)`. -/
theorem mul_transpose_sub_apply_eq_sympPair (i k : m) :
    (A * Bᵀ - (A * Bᵀ)ᵀ) i k = sympPair (A i) (B i) (A k) (B k) := by
  simp only [sub_apply (A := _), transpose_apply, mul_apply, sympPair, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun j _ => by ring

/-- **Algebraic Neumann–Zagier Matrix Criterion:**
all rows of `(A, B)` are pairwise symplectically orthogonal (`sympPair = 0`) if and only if
`A * Bᵀ` is symmetric. -/
theorem all_sympPair_eq_zero_iff_isSymm :
    (∀ i k, sympPair (A i) (B i) (A k) (B k) = 0) ↔ (A * Bᵀ).IsSymm := by
  unfold IsSymm
  constructor
  · intro h
    ext i k
    have hik := mul_transpose_sub_apply_eq_sympPair A B i k
    rw [h i k] at hik
    simp only [sub_apply (A := _)] at hik
    exact (sub_eq_zero.mp hik).symm
  · intro h i k
    rw [← mul_transpose_sub_apply_eq_sympPair, h, sub_self, zero_apply (m := _)]

end SymplecticPairHelper

/-- Concrete `n`-tetrahedron Weyl monomial `M_q(a, b)` acting on `n`-lattice functions
`ψ : (ι → ℤ) → R` by `(M_q(a, b) ψ)(k) = q^{∑_j a_j k_j} · ψ(k - b)`. -/
def weylMonomial {ι R : Type*} [Fintype ι] [CommRing R] (q : Rˣ) (a b : ι → ℤ) :
    Module.End R ((ι → ℤ) → R) where
  toFun ψ k := ((q ^ (∑ j, a j * k j) : Rˣ) : R) * ψ (k - b)
  map_add' _ _ := by ext k; simp [mul_add]
  map_smul' _ _ := by ext k; simp [smul_eq_mul, mul_left_comm]

/-- Normal-ordered product law `M_q(a, b) * M_q(a', b') = q^{-∑_j b_j a'_j} • M_q(a + a', b + b')`. -/
theorem weylMonomial_mul {ι R : Type*} [Fintype ι] [CommRing R] (q : Rˣ)
    (a b a' b' : ι → ℤ) :
    weylMonomial q a b * weylMonomial q a' b' =
      ((q ^ (- ∑ j, b j * a' j) : Rˣ) : R) • weylMonomial q (a + a') (b + b') := by
  ext ψ k
  change ((q ^ (∑ j, a j * k j) : Rˣ) : R) * (((q ^ (∑ j, a' j * (k - b) j) : Rˣ) : R) * ψ (k - b - b')) =
    ((q ^ (- ∑ j, b j * a' j) : Rˣ) : R) * (((q ^ (∑ j, (a + a') j * k j) : Rˣ) : R) * ψ (k - (b + b')))
  simp only [Pi.add_apply]
  have hexp : (∑ j, a j * k j) + (∑ j, a' j * (k - b) j) =
      (- ∑ j, b j * a' j) + ∑ j, (a j + a' j) * k j := by
    simp only [Pi.sub_apply, mul_sub, add_mul, Finset.sum_sub_distrib, Finset.sum_add_distrib]
    have hcomm : ∑ j, a' j * b j = ∑ j, b j * a' j :=
      Finset.sum_congr rfl fun j _ => mul_comm (a' j) (b j)
    linarith
  have hq : ((q ^ (∑ j, a j * k j) : Rˣ) : R) * ((q ^ (∑ j, a' j * (k - b) j) : Rˣ) : R) =
      ((q ^ (- ∑ j, b j * a' j) : Rˣ) : R) * ((q ^ (∑ j, (a j + a' j) * k j) : Rˣ) : R) := by
    have hu : q ^ (∑ j, a j * k j) * q ^ (∑ j, a' j * (k - b) j) =
        q ^ (- ∑ j, b j * a' j) * q ^ (∑ j, (a j + a' j) * k j) := by
      rw [← zpow_add, ← zpow_add, hexp]
    exact_mod_cast hu
  have hsub : k - b - b' = k - (b + b') := sub_sub k b b'
  rw [← mul_assoc, hq, mul_assoc, hsub]

/-- **Multi-Tetrahedron Weyl Monomial Braiding Theorem (`0 sorry` over every `[CommRing R]`):**
`M_q(a, b) * M_q(a', b') = q^{⟨(a, b), (a', b')⟩_NZ} • (M_q(a', b') * M_q(a, b))`. -/
theorem weylMonomial_braiding {ι R : Type*} [Fintype ι] [CommRing R] (q : Rˣ)
    (a b a' b' : ι → ℤ) :
    weylMonomial q a b * weylMonomial q a' b' =
      ((q ^ sympPair a b a' b' : Rˣ) : R) • (weylMonomial q a' b' * weylMonomial q a b) := by
  rw [weylMonomial_mul, weylMonomial_mul, smul_smul, add_comm a' a, add_comm b' b]
  have hexp : sympPair a b a' b' + (- ∑ j, b' j * a j) = - ∑ j, b j * a' j := by
    unfold sympPair
    rw [Finset.sum_sub_distrib]
    have hcomm : ∑ j, b' j * a j = ∑ j, a j * b' j :=
      Finset.sum_congr rfl fun j _ => mul_comm (b' j) (a j)
    linarith
  have hq : ((q ^ sympPair a b a' b' : Rˣ) : R) * ((q ^ (- ∑ j, b' j * a j) : Rˣ) : R) =
      ((q ^ (- ∑ j, b j * a' j) : Rˣ) : R) := by
    have hu : q ^ sympPair a b a' b' * q ^ (- ∑ j, b' j * a j) = q ^ (- ∑ j, b j * a' j) := by
      rw [← zpow_add, hexp]
    exact_mod_cast hu
  rw [hq]

/-- Two Weyl monomials commute on `((ι → ℤ) → R)` (`[Nontrivial R]`) if and only if
`q ^ sympPair a b a' b' = 1` in `Rˣ`. -/
theorem weylMonomial_commute_iff_zpow_eq_one {ι R : Type*} [Fintype ι] [DecidableEq ι]
    [CommRing R] [Nontrivial R] (q : Rˣ) (a b a' b' : ι → ℤ) :
    weylMonomial q a b * weylMonomial q a' b' = weylMonomial q a' b' * weylMonomial q a b ↔
      q ^ sympPair a b a' b' = 1 := by
  constructor
  · intro h
    rw [weylMonomial_mul, weylMonomial_mul, add_comm a' a, add_comm b' b] at h
    let ψ₀ : (ι → ℤ) → R := fun w => if w = -(b + b') then 1 else 0
    have hev := congrArg (fun L : Module.End R ((ι → ℤ) → R) => L ψ₀ 0) h
    change ((q ^ (- ∑ j, b j * a' j) : Rˣ) : R) *
        (((q ^ (∑ j, (a + a') j * (0 : ι → ℤ) j) : Rˣ) : R) * ψ₀ (0 - (b + b'))) =
      ((q ^ (- ∑ j, b' j * a j) : Rˣ) : R) *
        (((q ^ (∑ j, (a + a') j * (0 : ι → ℤ) j) : Rˣ) : R) * ψ₀ (0 - (b + b'))) at hev
    have hψ : ((q ^ (∑ j, (a + a') j * (0 : ι → ℤ) j) : Rˣ) : R) * ψ₀ (0 - (b + b')) = 1 := by
      simp [ψ₀]
    rw [hψ, mul_one, mul_one] at hev
    have hu : q ^ (- ∑ j, b j * a' j) = q ^ (- ∑ j, b' j * a j) := Units.ext hev
    have hmul : q ^ (- ∑ j, b j * a' j) * (q ^ (- ∑ j, b' j * a j))⁻¹ = 1 :=
      mul_inv_eq_one.mpr hu
    rw [← zpow_neg, neg_neg, ← zpow_add] at hmul
    have hexp : (- ∑ j, b j * a' j) + ∑ j, b' j * a j = sympPair a b a' b' := by
      unfold sympPair
      rw [Finset.sum_sub_distrib]
      have hcomm : ∑ j, b' j * a j = ∑ j, a j * b' j :=
        Finset.sum_congr rfl fun j _ => mul_comm (b' j) (a j)
      linarith
    rwa [hexp] at hmul
  · intro h
    rw [weylMonomial_braiding, h, Units.val_one, one_smul]

/-- **Multi-Tetrahedron Symplectic Gluing Equivalence (`Neumann–Zagier ↔ Commuting Edge Operators`):**
for integer gluing matrices `A, B : Matrix m ι ℤ` and a torsion-free unit `q : Rˣ` over
`[CommRing R] [Nontrivial R]`, all `m` glued-edge Weyl monomials commute pairwise if and only if
`(A * Bᵀ).IsSymm`. -/
theorem glued_weylMonomials_commute_iff_isSymm {m ι R : Type*} [Fintype ι] [DecidableEq ι]
    [CommRing R] [Nontrivial R] {q : Rˣ} (hq_tf : ∀ d : ℤ, q ^ d = 1 → d = 0)
    (A B : Matrix m ι ℤ) :
    (∀ i k, weylMonomial q (A i) (B i) * weylMonomial q (A k) (B k) =
      weylMonomial q (A k) (B k) * weylMonomial q (A i) (B i)) ↔
      (A * Bᵀ).IsSymm := by
  rw [← all_sympPair_eq_zero_iff_isSymm]
  refine ⟨fun h i k => hq_tf _ ((weylMonomial_commute_iff_zpow_eq_one q _ _ _ _).mp (h i k)),
    fun h i k => (weylMonomial_commute_iff_zpow_eq_one q _ _ _ _).mpr (by rw [h i k, zpow_zero])⟩

/-- **Bridge to `TetraplecticNahmQuadraticClassification`:**
for square integer gluing matrices `A, B : Matrix ι ι ℤ` and torsion-free `q : Rˣ`, pairwise
commutativity of the `n` glued-edge Weyl monomials forces `B.det • clearedNahmForm A B` to be
symmetric. -/
theorem clearedNahmForm_symm_of_commuting_glued_monomials {ι R : Type*}
    [Fintype ι] [DecidableEq ι] [CommRing R] [Nontrivial R] {q : Rˣ}
    (hq_tf : ∀ d : ℤ, q ^ d = 1 → d = 0) {A B : Matrix ι ι ℤ}
    (hcomm : ∀ i k, weylMonomial q (A i) (B i) * weylMonomial q (A k) (B k) =
      weylMonomial q (A k) (B k) * weylMonomial q (A i) (B i)) :
    (B.det • clearedNahmForm A B).IsSymm :=
  det_smul_clearedNahmForm_isSymm
    ((glued_weylMonomials_commute_iff_isSymm hq_tf A B).mp hcomm)

/-- Complete Item-4 package combining Weyl monomial braiding, `m × n` Neumann–Zagier gluing,
and the `m = n` adjugate/determinant Nahm symmetry corollary. -/
theorem neumann_zagier_gluing_and_nahm_symmetry_complete :
    (∀ (n : ℕ) (R : Type) [CommRing R] (q : Rˣ) (a b a' b' : Fin n → ℤ),
      weylMonomial q a b * weylMonomial q a' b' =
        ((q ^ sympPair a b a' b' : Rˣ) : R) • (weylMonomial q a' b' * weylMonomial q a b)) ∧
    (∀ (m n : ℕ) (R : Type) [CommRing R] [Nontrivial R] (q : Rˣ),
      (∀ d : ℤ, q ^ d = 1 → d = 0) →
      ∀ (A B : Matrix (Fin m) (Fin n) ℤ),
        ((∀ i k, weylMonomial q (A i) (B i) * weylMonomial q (A k) (B k) =
          weylMonomial q (A k) (B k) * weylMonomial q (A i) (B i)) ↔ (A * Bᵀ).IsSymm)) ∧
    (∀ (n : ℕ) (R : Type) [CommRing R] [Nontrivial R] (q : Rˣ),
      (∀ d : ℤ, q ^ d = 1 → d = 0) →
      ∀ (A B : Matrix (Fin n) (Fin n) ℤ),
        (∀ i k, weylMonomial q (A i) (B i) * weylMonomial q (A k) (B k) =
          weylMonomial q (A k) (B k) * weylMonomial q (A i) (B i)) →
        clearedNahmForm A B = -B.adjugate * A ∧
        (B.det • clearedNahmForm A B).IsSymm) :=
  ⟨fun _ _ _ q a b a' b' => weylMonomial_braiding q a b a' b',
    fun _ _ _ _ _ _ hq A B => glued_weylMonomials_commute_iff_isSymm hq A B,
    fun _ _ _ _ _ hq A B hcomm => ⟨rfl, clearedNahmForm_symm_of_commuting_glued_monomials hq hcomm⟩⟩

end SymplecticGluing

/-! ## 5. Master Package for `prop:tetrahedron-edge-q-weyl-bridge` -/

/-- Equality of principal left ideals `A · Â_Δ = A · Â'_Δ = A · Â''_Δ` in any `R`-algebra `A`,
since `-ẑ`, `-u • ẑ'`, and `-ẑ''` are invertible in `A`. -/
theorem QWeylTetrahedron.ahatOp_leftIdeal_equiv
    {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {u : Rˣ}
    (T : QWeylTetrahedron R A u) (x : A) :
    ((∃ u1 : A, x = u1 * T.ahatOp) ↔ (∃ v1 : A, x = v1 * T.ahatOp')) ∧
      ((∃ v1 : A, x = v1 * T.ahatOp') ↔ (∃ w1 : A, x = w1 * T.ahatOp'')) := by
  have hcyc : ∀ (a b c : A),
      (∃ u1 : A, b = u1 * a) → (∃ u2 : A, c = u2 * b) → (∃ u3 : A, a = u3 * c) →
      ((∃ u1 : A, x = u1 * a) ↔ (∃ v1 : A, x = v1 * b)) := by
    intro a b c ⟨u1, hb⟩ ⟨u2, hc⟩ ⟨u3, ha⟩
    constructor
    · rintro ⟨u0, rfl⟩
      exact ⟨u0 * u3 * u2, by rw [ha, hc]; simp [mul_assoc]⟩
    · rintro ⟨v0, rfl⟩
      exact ⟨v0 * u1, by rw [hb]; simp [mul_assoc]⟩
  have h1 : ∃ u1 : A, T.ahatOp' = u1 * T.ahatOp := ⟨-(T.z : A), T.ahatOp'_eq_neg_z_mul_ahatOp⟩
  have h2 : ∃ u2 : A, T.ahatOp'' = u2 * T.ahatOp' :=
    ⟨-((u : R) • (T.zp : A)), T.ahatOp''_eq_neg_qHalf_zp_mul_ahatOp'⟩
  have h3 : ∃ u3 : A, T.ahatOp = u3 * T.ahatOp'' := ⟨-(T.zpp : A), T.ahatOp_eq_neg_zpp_mul_ahatOp''⟩
  exact ⟨hcyc _ _ _ h1 h2 h3, hcyc _ _ _ h2 h3 h1⟩

/-- Complete Item-1 bundle for `prop:tetrahedron-edge-q-weyl-bridge`: non-vacuity on
`Module.End R (ℤ → R)`, `ℤ/3ℤ` triality, left-unit `Â`-operator relations, principal left-ideal
equivalence, left-module annihilator equivalence across every left `A`-module `M`, and `u = 1`
specialization across every `R`-algebra `A`. -/
theorem qweyl_tetrahedron_item1_complete :
    (∀ (R : Type) [CommRing R] (u : Rˣ),
      Nonempty (QWeylTetrahedron R (Module.End R (ℤ → R)) u)) ∧
    (∀ (R : Type) [CommRing R] (u : Rˣ) (A : Type) [Ring A] [Algebra R A]
        (T : QWeylTetrahedron R A u),
      T.rotate.rotate.rotate = T ∧
      (T.zp : A) * T.zpp * T.z = -((u : R) • (1 : A)) ∧
      (T.zpp : A) * T.z * T.zp = -((u : R) • (1 : A)) ∧
      T.ahatOp' = -(T.z : A) * T.ahatOp ∧
      T.ahatOp'' = -((u : R) • (T.zp : A)) * T.ahatOp' ∧
      T.ahatOp = -(T.zpp : A) * T.ahatOp'' ∧
      (∀ x : A,
        ((∃ u1 : A, x = u1 * T.ahatOp) ↔ (∃ v1 : A, x = v1 * T.ahatOp')) ∧
        ((∃ v1 : A, x = v1 * T.ahatOp') ↔ (∃ w1 : A, x = w1 * T.ahatOp''))) ∧
      (∀ (M : Type) [AddCommGroup M] [Module A M] (B : M),
        (T.ahatOp • B = 0 ↔ T.ahatOp' • B = 0) ∧
        (T.ahatOp' • B = 0 ↔ T.ahatOp'' • B = 0))) ∧
    (∀ (R : Type) [CommRing R] (A : Type) [Ring A] [Algebra R A]
        (T1 : QWeylTetrahedron R A 1),
      T1.ahatOp' = (T1.z : A) + ↑T1.zp⁻¹ - 1 ∧
      T1.ahatOp'' = (T1.zp : A) + ↑T1.zpp⁻¹ - 1) :=
  ⟨nonempty_qWeylTetrahedron,
    fun _ _ _ _ _ _ T =>
      ⟨T.rotate_three, T.prod_cyclic_rot1, T.prod_cyclic_rot2,
        T.ahatOp'_eq_neg_z_mul_ahatOp, T.ahatOp''_eq_neg_qHalf_zp_mul_ahatOp',
        T.ahatOp_eq_neg_zpp_mul_ahatOp'', T.ahatOp_leftIdeal_equiv,
        fun _ _ _ B => T.ahatOp_smul_eq_zero_iff B⟩,
    fun _ _ _ _ _ T1 => T1.classical_triality_at_one⟩

/-- Master four-part package certifying `prop:tetrahedron-edge-q-weyl-bridge` over `[CommRing R]`. -/
theorem tetrahedron_edge_q_weyl_bridge_package :
    (∀ (R : Type) [CommRing R] (u : Rˣ),
      Nonempty (QWeylTetrahedron R (Module.End R (ℤ → R)) u) ∧
      ∀ (T : QWeylTetrahedron R (Module.End R (ℤ → R)) u),
        T.rotate.rotate.rotate = T ∧
        T.ahatOp' = -(T.z : Module.End R (ℤ → R)) * T.ahatOp ∧
        T.ahatOp'' = - ((u : R) • (T.zp : Module.End R (ℤ → R))) * T.ahatOp' ∧
        T.ahatOp = -(T.zpp : Module.End R (ℤ → R)) * T.ahatOp'') ∧
    (∀ (R : Type) [CommRing R] (A : Type) [Ring A] [Algebra R A] (Z Z' Z₂ Z'₂ : A) (q₁ ħ : R),
      ((⟨1, Z, Z₂⟩ : Jet2 A) * ⟨1, Z', Z'₂⟩ =
        (⟨1, algebraMap R A q₁, algebraMap R A ħ⟩ : Jet2 A) * (⟨1, Z', Z'₂⟩ * ⟨1, Z, Z₂⟩) ↔
        algebraMap R A q₁ = 0 ∧ Z * Z' - Z' * Z = algebraMap R A ħ)) ∧
    ((∀ (R : Type) [CommRing R] (q : Rˣ),
        seqZinv.comp (seqZpp q) = (q : R) • ((seqZpp q).comp seqZinv)) ∧
      (∀ N n : ℕ, (X : PowerSeries ℤ) ^ N ∣ (pN N n + seqZinv (bDeltaN N) n - bDeltaN N n)) ∧
      (∀ n : ℕ, T n + seqZinv bDeltaInf n - bDeltaInf n = 0)) ∧
    (∀ (m n : ℕ) (R : Type) [CommRing R] [Nontrivial R] (q : Rˣ),
      (∀ d : ℤ, q ^ d = 1 → d = 0) →
      ∀ (A B : Matrix (Fin m) (Fin n) ℤ),
        ((∀ i k, weylMonomial q (A i) (B i) * weylMonomial q (A k) (B k) =
          weylMonomial q (A k) (B k) * weylMonomial q (A i) (B i)) ↔ (A * Bᵀ).IsSymm)) :=
  ⟨fun R _ u =>
    ⟨nonempty_qWeylTetrahedron R u, fun T =>
      ⟨T.rotate_three, T.ahatOp'_eq_neg_z_mul_ahatOp,
        T.ahatOp''_eq_neg_qHalf_zp_mul_ahatOp', T.ahatOp_eq_neg_zpp_mul_ahatOp''⟩⟩,
   fun _ _ _ _ _ Z Z' Z₂ Z'₂ q₁ ħ => jet2_qweyl_iff_heisenberg Z Z' Z₂ Z'₂ q₁ ħ,
   ⟨fun _ _ q => seqZinv_comp_seqZpp q, qPow_dvd_ahat_bDeltaN, ahat_bDeltaInf_eq_zero⟩,
   fun _ _ _ _ _ _ hq A B => glued_weylMonomials_commute_iff_isSymm hq A B⟩

end QOU.Nuclear.TetrahedronEdgeQWeylBridge
