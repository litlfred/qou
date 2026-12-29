import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QCalculus.GaroufalidisWheelerSlash — algebraic slash operator, cocycle and monodromy law (`[CommRing R]` / `[Field K]`)

-- Ref: [garoufalidis-wheeler-modular] §1.3, eqs. (3)–(7); §2.4, eqs. (69)–(72) (p. 17).

Pure algebraic core (§7c / `qou-dk7p`) of `QCalculus.GaroufalidisWheelerSlash`, with **zero**
complex-analytic or transcendental imports (`0` `Complex.exp`, `0` `Real.pi`, `0` `MeromorphicOn`,
`0` `AnalyticAt`):

* Over any `Monoid`: `cocycle_eq_monoid`, the associativity core of eq. (72), from which both
  matrix forms below follow.
* Over `[CommRing R]`: automorphy factor `jfac γ τ = cτ + d`, unit diagonal weights
  `diagonal_zpow_neg_mul_unit`, the laws `jfac_mul_of_inv` and `nfac_mul_of_inv` behind
  `(ab)τ = a(bτ)` where `j(b, τ)` is invertible, and the pointwise matrix cocycle identity `cocycle_eq_matrix_unit`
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
open scoped MatrixGroups

section MonoidCore

variable {A : Type*} [Monoid A]

/-- **Equation (72), monoid core.** The cocycle identity uses only associativity: if
`U' = V' M'`, `d⁻_V d⁺_V = 1`, `d⁺_V (M' d⁻_U) = M`, `M M⁻ = 1` and `U⁻ = M⁻ V⁻`, then
`U' d⁻_U U⁻ = V' d⁻_V V⁻`. The matrix forms below instantiate it with diagonal weights and
`Matrix` inverses. -/
theorem cocycle_eq_monoid {U' V' M' M dU dVn dVp Ui Mi Vi : A} (hU' : U' = V' * M')
    (hcancel : dVn * dVp = 1) (hmod : dVp * (M' * dU) = M) (hM : M * Mi = 1)
    (hUi : Ui = Mi * Vi) :
    U' * dU * Ui = V' * dVn * Vi := by
  subst hU' hUi
  calc V' * M' * dU * (Mi * Vi)
      = V' * ((dVn * dVp) * (M' * dU)) * (Mi * Vi) := by rw [hcancel, one_mul, mul_assoc V']
    _ = V' * dVn * (dVp * (M' * dU) * Mi) * Vi := by simp only [mul_assoc]
    _ = V' * dVn * Vi := by rw [hmod, hM, mul_one]

end MonoidCore

section CommRingCore

variable {R : Type*} [CommRing R] {r : ℕ}

/-- `ad − bc = 1` for `γ ∈ SL(2, ℤ)`. -/
theorem entries_det (γ : SL(2, ℤ)) : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
  have h := γ.det_coe
  rwa [det_fin_two] at h

/-- The automorphy factor `cτ + d` over any `[CommRing R]`. -/
def jfac (γ : SL(2, ℤ)) (τ : R) : R :=
  ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : R) * τ + ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : R)

/-- The numerator `aτ + b` of `γτ` over any `[CommRing R]`. -/
def nfac (γ : SL(2, ℤ)) (τ : R) : R :=
  ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : R) * τ + ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 : R)

/-- The cocycle law `j(ab, τ) = j(a, bτ) j(b, τ)` over any commutative ring in which
`j(b, τ)` has the inverse `w`, with `bτ = (aτ + b)·w`. -/
theorem jfac_mul_of_inv (a b : SL(2, ℤ)) {τ w : R} (h : w * jfac b τ = 1) :
    jfac (a * b) τ = jfac a (nfac b τ * w) * jfac b τ := by
  simp only [jfac, nfac, SpecialLinearGroup.coe_mul, mul_apply, Fin.sum_univ_two] at h ⊢
  push_cast
  linear_combination (-((a 1 0 : ℤ) : R) * ((b 0 0 : ℤ) * τ + (b 0 1 : ℤ))) * h

/-- The same law for the numerator, `n(ab, τ) = n(a, bτ) j(b, τ)`; with `jfac_mul_of_inv` this is
`(ab)τ = a(bτ)`. -/
theorem nfac_mul_of_inv (a b : SL(2, ℤ)) {τ w : R} (h : w * jfac b τ = 1) :
    nfac (a * b) τ = nfac a (nfac b τ * w) * jfac b τ := by
  simp only [jfac, nfac, SpecialLinearGroup.coe_mul, mul_apply, Fin.sum_univ_two] at h ⊢
  push_cast
  linear_combination (-((a 0 0 : ℤ) : R) * ((b 0 0 : ℤ) * τ + (b 0 1 : ℤ))) * h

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
  exact cocycle_eq_monoid hU' (diagonal_zpow_neg_mul_unit j κV) hmod (mul_nonsing_inv _ hM)
    (by rw [hU, Matrix.mul_inv_rev])

end CommRingCore

section FieldCore

variable {K : Type*} [Field K] {P : Type*} [AddCommGroup P] [Module K P] {r : ℕ}

/-- `γτ = (aτ + b)/(cτ + d)` over any `[Field K]`. -/
def actT (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (τ : K) : K := nfac γ τ / jfac γ τ

/-- The cocycle law `j(ab, τ) = j(a, bτ) j(b, τ)` of the automorphy factor. -/
theorem jfac_mul (a b : SL(2, ℤ)) {τ : K} (h : jfac b τ ≠ 0) :
    jfac (a * b) τ = jfac a (actT b τ) * jfac b τ := by
  rw [jfac_mul_of_inv a b (inv_mul_cancel₀ h), ← div_eq_mul_inv]; rfl

/-- `(ab)τ = a(bτ)`. -/
theorem actT_mul (a b : SL(2, ℤ)) {τ : K} (h : jfac b τ ≠ 0) :
    actT (a * b) τ = actT a (actT b τ) := by
  have hn := nfac_mul_of_inv a b (inv_mul_cancel₀ h)
  rw [← div_eq_mul_inv] at hn
  rw [actT, jfac_mul a b h]
  exact (congrArg (· / _) hn).trans (mul_div_mul_right _ _ h)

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

/-- The monodromy law (6), entry by entry. -/
theorem monodromyLawAt_iff (κU κV : Fin r → ℤ) (M : K → P → K → Matrix (Fin r) (Fin r) K)
    (γ : SL(2, ℤ)) (z : K) (u : P) (τ : K) :
    MonodromyLawAt κU κV M γ z u τ ↔ ∀ i j, jfac γ τ ^ κV i *
      (M (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) i j * jfac γ τ ^ (-κU j)) = M z u τ i j := by
  rw [MonodromyLawAt, ← ext_iff]
  simp only [Delta, slash, diagonal_mul, mul_diagonal]

theorem diagonal_zpow_neg_mul {j : K} (hj : j ≠ 0) (κ : Fin r → ℤ) :
    (diagonal fun i => j ^ (-κ i)) * (diagonal fun i => j ^ κ i) = 1 := by
  simpa using diagonal_zpow_neg_mul_unit (Units.mk0 j hj) κ

/-- **Equation (72), pointwise matrix form over `[Field K]`.** -/
theorem cocycle_eq_matrix (κU κV : Fin r → ℤ) {j : K} (hj : j ≠ 0)
    {U V M U' V' M' : Matrix (Fin r) (Fin r) K} (hU : U = V * M) (hU' : U' = V' * M')
    (hmod : (diagonal fun i => j ^ κV i) * (M' * diagonal fun i => j ^ (-κU i)) = M)
    (hV : IsUnit V.det) (hM : IsUnit M.det) :
    U' * (diagonal fun i => j ^ (-κU i)) * U⁻¹ = V' * (diagonal fun i => j ^ (-κV i)) * V⁻¹ := by
  simpa using cocycle_eq_matrix_unit κU κV (Units.mk0 j hj) hU hU' (by simpa using hmod) hV hM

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

/-- The entries of the slash operator: column `k` is divided by `(cτ+d)^{κ_k}`. -/
theorem slash_entry (κ : Fin r → ℤ) (γ : SL(2, ℤ)) (F) (z : K) (u : P) (τ : K) (i k : Fin r) :
    slash κ γ F z u τ i k =
      F (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) i k * jfac γ τ ^ (-κ k) :=
  mul_diagonal _ _ _ _

/-- **The cocycle law** (5): `Ω_{ab}(x) = Ω_a(bx) Ω_b(x)` where `U` is invertible at `bx`. -/
theorem cocycle_mul (κ : Fin r → ℤ) (U) (a b : SL(2, ℤ)) {z : K} {u : P} {τ : K}
    (hj : jfac b τ ≠ 0)
    (hU : IsUnit (U (z / jfac b τ) ((jfac b τ)⁻¹ • u) (actT b τ)).det) :
    cocycle κ U (a * b) z u τ =
      cocycle κ U a (z / jfac b τ) ((jfac b τ)⁻¹ • u) (actT b τ) * cocycle κ U b z u τ := by
  have hd : (diagonal fun i => jfac (a * b) τ ^ (-κ i)) =
      (diagonal fun i => jfac a (actT b τ) ^ (-κ i)) * diagonal fun i => jfac b τ ^ (-κ i) := by
    rw [diagonal_mul_diagonal]
    congr 1; funext i; rw [jfac_mul a b hj, mul_zpow]
  simp only [cocycle, slash]
  rw [hd, actT_mul a b hj, jfac_mul a b hj, mul_comm (jfac a _), ← div_div, _root_.mul_inv_rev, ← smul_smul]
  simp only [_root_.mul_assoc]
  rw [nonsing_inv_mul_cancel_left _ _ hU]

/-- A `2 × 2` array is invertible where `ad − bc` is not zero. -/
theorem isUnit_det_two {a : Fin 2 → Fin 2 → K} (h : a 0 0 * a 1 1 - a 0 1 * a 1 0 ≠ 0) :
    IsUnit (det a) := by
  rw [det_fin_two]; exact h.isUnit

/-- The cocycle is determined by `U|γ = Ω U`, read entry by entry. -/
theorem cocycle_eq_of_entries (κ : Fin r → ℤ) (U) (γ : SL(2, ℤ)) {z : K} {u : P} {τ : K}
    (hU : IsUnit (U z u τ).det) (F : Fin r → Fin r → K)
    (h : ∀ i k, U (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) i k * jfac γ τ ^ (-κ k) =
      ∑ l, F i l * U z u τ l k) :
    cocycle κ U γ z u τ = F := by
  have e : slash κ γ U z u τ = of F * U z u τ := by
    ext i k; rw [slash_entry, h, mul_apply]; rfl
  rw [cocycle, e, mul_nonsing_inv_cancel_right _ _ hU]; rfl

end FieldCore

end QOU.QCalculus.GaroufalidisWheelerSlash
