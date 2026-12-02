import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup

/-!
# QCalculus.GaroufalidisWheelerSlash — algebraic slash operator, cocycle and monodromy law (`[CommRing R]` / `[Field K]`)

-- Ref: [garoufalidis-wheeler-modular-q-holonomic] §1.3, eqs. (3)–(7); §2.4, eqs. (69)–(72) (p. 17).

Pure algebraic core (§7c / `qou-dk7p`) of `QCalculus.GaroufalidisWheelerSlash`, with **zero**
complex-analytic or transcendental imports (`0` `Complex.exp`, `0` `Real.pi`, `0` `MeromorphicOn`,
`0` `AnalyticAt`):

* Over `[CommRing R]`: automorphy factor `jfac γ τ = cτ + d`, unit diagonal weights
  `diagonal_zpow_neg_mul_unit`, and the pointwise matrix cocycle identity `cocycle_eq_matrix_unit`
  for `j : Rˣ` and invertible `V`, `M`.
* Over `[Field K]`: fractional linear action `actT`, slash operator `slash`, diagonal factor
  `Delta`, cocycle `cocycle`, `MonodromyLawAt`, `diagonal_zpow_neg_mul`, `cocycle_eq_matrix`, and
  `cocycle_eq_of_monodromy_modular` (eq. (72) for all ranks `r` and any `K`-module `P` of Jacobi
  parameters).

The complex-analytic exponential `e(x) = exp(2πix)`, `cutPlane`, `latticeTranslates`, and
`IsModular` (Definition 1.1) live behind the boundary in
`QOU/Transcendental/QCalculus/GaroufalidisWheelerSlashReal.lean`.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open Matrix

section CommRingCore

variable {R : Type*} [CommRing R] {r : ℕ}

/-- The automorphy factor `cτ + d` over any `[CommRing R]`. -/
def jfac (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (τ : R) : R :=
  ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : R) * τ + ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : R)

/-- Unit diagonal weight cancellation over `[CommRing R]`. -/
theorem diagonal_zpow_neg_mul_unit (j : Rˣ) (κ : Fin r → ℤ) :
    (diagonal fun i => ((j ^ (-κ i) : Rˣ) : R)) *
      (diagonal fun i => ((j ^ κ i : Rˣ) : R)) = 1 := by
  rw [diagonal_mul_diagonal, ← diagonal_one]
  congr 1; funext i
  rw [← Units.val_mul, zpow_neg, inv_mul_cancel, Units.val_one]

/-- **Equation (72), `[CommRing R]` unit form.** -/
theorem cocycle_eq_matrix_unit (κU κV : Fin r → ℤ) (j : Rˣ)
    {U V M U' V' M' : Matrix (Fin r) (Fin r) R} (hU : U = V * M) (hU' : U' = V' * M')
    (hmod : (diagonal fun i => ((j ^ κV i : Rˣ) : R)) *
      (M' * diagonal fun i => ((j ^ (-κU i) : Rˣ) : R)) = M)
    (_hV : IsUnit V.det) (hM : IsUnit M.det) :
    U' * (diagonal fun i => ((j ^ (-κU i) : Rˣ) : R)) * U⁻¹ =
      V' * (diagonal fun i => ((j ^ (-κV i) : Rˣ) : R)) * V⁻¹ := by
  have h1 : U' * (diagonal fun i => ((j ^ (-κU i) : Rˣ) : R)) =
      V' * (diagonal fun i => ((j ^ (-κV i) : Rˣ) : R)) * M := by
    calc U' * (diagonal fun i => ((j ^ (-κU i) : Rˣ) : R))
        = V' * (((diagonal fun i => ((j ^ (-κV i) : Rˣ) : R)) *
            (diagonal fun i => ((j ^ κV i : Rˣ) : R))) *
            (M' * diagonal fun i => ((j ^ (-κU i) : Rˣ) : R))) := by
          rw [diagonal_zpow_neg_mul_unit j κV, Matrix.one_mul, hU', Matrix.mul_assoc]
      _ = V' * (diagonal fun i => ((j ^ (-κV i) : Rˣ) : R)) *
            ((diagonal fun i => ((j ^ κV i : Rˣ) : R)) *
              (M' * diagonal fun i => ((j ^ (-κU i) : Rˣ) : R))) := by
          simp only [Matrix.mul_assoc]
      _ = _ := by rw [hmod]
  rw [h1, hU, Matrix.mul_inv_rev, Matrix.mul_assoc, ← Matrix.mul_assoc M,
    mul_nonsing_inv _ hM, Matrix.one_mul]

end CommRingCore

section FieldCore

variable {K : Type*} [Field K] {P : Type*} [AddCommGroup P] [Module K P] {r : ℕ}

/-- `γτ = (aτ + b)/(cτ + d)` over any `[Field K]`. -/
def actT (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (τ : K) : K :=
  (((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : K) * τ + ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 : K)) /
    jfac γ τ

/-- The slash operator (70) on a matrix-valued function of `(z, u, τ)` of weight `κ`:
`(F|_κ γ)(z, u, τ) = F(z/(cτ+d), u/(cτ+d), γτ) · diag((cτ+d)^{−κ})`. -/
def slash (κ : Fin r → ℤ) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ)
    (F : K → P → K → Matrix (Fin r) (Fin r) K) (z : K) (u : P) (τ : K) :
    Matrix (Fin r) (Fin r) K :=
  F (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) * diagonal fun i => jfac γ τ ^ (-κ i)

/-- `Δ_{κ,γ}(τ) = diag((cτ+d)^{κ})`. -/
def Delta (κ : Fin r → ℤ) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (τ : K) :
    Matrix (Fin r) (Fin r) K :=
  diagonal fun i => jfac γ τ ^ κ i

/-- The cocycle (4): `Ω_{U,γ} = (U|_κ γ) U⁻¹`. -/
noncomputable def cocycle (κ : Fin r → ℤ) (U : K → P → K → Matrix (Fin r) (Fin r) K)
    (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z : K) (u : P) (τ : K) :
    Matrix (Fin r) (Fin r) K :=
  slash κ γ U z u τ * (U z u τ)⁻¹

/-- The monodromy transformation law (6) at a point: `Δ_{κ_V,γ} (M|_{κ_U} γ) = M`. -/
def MonodromyLawAt (κU κV : Fin r → ℤ) (M : K → P → K → Matrix (Fin r) (Fin r) K)
    (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z : K) (u : P) (τ : K) : Prop :=
  Delta κV γ τ * slash κU γ M z u τ = M z u τ

theorem diagonal_zpow_neg_mul {j : K} (hj : j ≠ 0) (κ : Fin r → ℤ) :
    (diagonal fun i => j ^ (-κ i)) * (diagonal fun i => j ^ κ i) = 1 := by
  rw [diagonal_mul_diagonal, ← diagonal_one]
  congr 1; funext i
  rw [zpow_neg, inv_mul_cancel₀ (zpow_ne_zero _ hj)]

/-- **Equation (72), pointwise matrix form over `[Field K]`.** -/
theorem cocycle_eq_matrix (κU κV : Fin r → ℤ) {j : K} (hj : j ≠ 0)
    {U V M U' V' M' : Matrix (Fin r) (Fin r) K} (hU : U = V * M) (hU' : U' = V' * M')
    (hmod : (diagonal fun i => j ^ κV i) * (M' * diagonal fun i => j ^ (-κU i)) = M)
    (_hV : IsUnit V.det) (hM : IsUnit M.det) :
    U' * (diagonal fun i => j ^ (-κU i)) * U⁻¹ = V' * (diagonal fun i => j ^ (-κV i)) * V⁻¹ := by
  have h1 : U' * (diagonal fun i => j ^ (-κU i)) = V' * (diagonal fun i => j ^ (-κV i)) * M := by
    calc U' * (diagonal fun i => j ^ (-κU i))
        = V' * (((diagonal fun i => j ^ (-κV i)) * (diagonal fun i => j ^ κV i)) *
            (M' * diagonal fun i => j ^ (-κU i))) := by
          rw [diagonal_zpow_neg_mul hj, Matrix.one_mul, hU', Matrix.mul_assoc]
      _ = V' * (diagonal fun i => j ^ (-κV i)) *
            ((diagonal fun i => j ^ κV i) * (M' * diagonal fun i => j ^ (-κU i))) := by
          simp only [Matrix.mul_assoc]
      _ = _ := by rw [hmod]
  rw [h1, hU, Matrix.mul_inv_rev, Matrix.mul_assoc, ← Matrix.mul_assoc M,
    mul_nonsing_inv _ hM, Matrix.one_mul]

/-- **Equation (72)** for functions over `[Field K]`. -/
theorem cocycle_eq_of_monodromy_modular (κU κV : Fin r → ℤ)
    (U V M : K → P → K → Matrix (Fin r) (Fin r) K) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ)
    {z : K} {u : P} {τ : K} (hj : jfac γ τ ≠ 0)
    (hU : U z u τ = V z u τ * M z u τ)
    (hU' : U (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) =
      V (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) *
        M (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ))
    (hmod : MonodromyLawAt κU κV M γ z u τ)
    (hV : IsUnit (V z u τ).det) (hM : IsUnit (M z u τ).det) :
    cocycle κU U γ z u τ = cocycle κV V γ z u τ := by
  unfold MonodromyLawAt Delta slash at hmod
  unfold cocycle slash
  exact cocycle_eq_matrix κU κV hj hU hU' hmod hV hM

end FieldCore

end QOU.QCalculus.GaroufalidisWheelerSlash
