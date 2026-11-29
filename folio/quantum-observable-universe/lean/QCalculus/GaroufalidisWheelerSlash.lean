import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup

/-!
# QCalculus.GaroufalidisWheelerSlash — slash operator, cocycle and modularity (Def. 1.1)

-- Ref: [garoufalidis-wheeler-modular-q-holonomic] §1.3, eqs. (3)–(7) and Definition 1.1
-- (pp. 3–4); §2.4, eqs. (69)–(72) (p. 17).

Shared infrastructure for the Garoufalidis–Wheeler statements
`QCalculus.GaroufalidisWheelerHypergeometric` (Theorem 1.4) and
`QCalculus.GaroufalidisWheelerFigureEight` (Theorem 1.7). Mathlib has `SL(2, ℤ)` and its action on
`ℍ`, but not the Jacobi-type action on matrix-valued functions of `(z, u, τ)`, the cocycle (4), or
the paper's notion of modularity (Definition 1.1). They are *defined* here, not postulated.

* `jfac γ τ = cτ + d`, and `γ` acts on `(z, u, τ)` by `(z/(cτ+d), u/(cτ+d), (aτ+b)/(cτ+d))`. The
  extra parameters `u` (in any `ℂ`-module `P`) are the paper's Jacobi variables `λᵢ = e(uᵢ)`,
  `aᵢ = e(αᵢ)`, `bᵢ = e(βᵢ)`; the convention `ã = e(α/τ)` (§3.3, after (137)) says they transform
  like `z`.
* `slash κ γ F = F ∘ γ · diag((cτ+d)^{−κ})` (70) and `Δ κ γ = diag((cτ+d)^{κ})`.
* `cocycle κ U γ = (U|_κ γ) U⁻¹` (4).
* `IsModular`: Definition 1.1. Two-variable meromorphy is not in Mathlib; the reading chosen is:
  there is a function `F` of `(z, τ)` that is jointly analytic (on `ℂ × ℂ`) at every `(z, τ)` with
  `τ ∈ C_γ` and `z ∉ S_γ + ℤ + τℤ`, meromorphic in `z` on `ℂ` for each `τ ∈ C_γ`, and equal to the
  cocycle wherever the latter is given by its defining (convergent) formulas. Since `C_γ` contains
  the upper half-plane and is connected, `F` is unique when that agreement locus has interior
  (comment 1 after Def. 1.1).

**Proved here** (`cocycle_eq_of_monodromy_modular`): the paper's computation (72), i.e. that if
`U = V M` at a point and at its `γ`-image and `Δ_{κ_V,γ} (M|_{κ_U} γ) = M`, then
`Ω_{U,γ} = Ω_{V,γ}` there. It is pure matrix algebra and is proved for all `r`.

§7c: the functions are complex-valued in `(z, τ) ∈ ℂ × ℂ` (`q = e(τ)`), as in the source.
-/

namespace QOU.QCalculus.GaroufalidisWheelerSlash

noncomputable section

open Matrix Complex

/-- `e(x) = exp(2πix)`. -/
noncomputable def e (x : ℂ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

theorem e_add (x y : ℂ) : e (x + y) = e x * e y := by
  rw [e, e, e, ← Complex.exp_add]; ring_nf

theorem e_one : e 1 = 1 := by
  rw [e, mul_one]; exact Complex.exp_two_pi_mul_I

theorem e_half : e (1 / 2) = -1 := by
  rw [e, show 2 * (Real.pi : ℂ) * I * (1 / 2) = Real.pi * I by ring]; exact Complex.exp_pi_mul_I

theorem e_int (n : ℤ) : e n = 1 := by
  rw [e, show 2 * (Real.pi : ℂ) * I * n = n * (2 * Real.pi * I) by ring]
  exact Complex.exp_int_mul_two_pi_mul_I n

theorem e_ne_zero (x : ℂ) : e x ≠ 0 := Complex.exp_ne_zero _

/-- The automorphy factor `cτ + d`. -/
def jfac (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (τ : ℂ) : ℂ :=
  ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : ℂ) * τ + ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℂ)

/-- `γτ = (aτ + b)/(cτ + d)`. -/
noncomputable def actT (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (τ : ℂ) : ℂ :=
  (((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ℂ) * τ + ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 : ℂ)) /
    jfac γ τ

variable {P : Type*} [AddCommGroup P] [Module ℂ P] {r : ℕ}

/-- The slash operator (70) on a matrix-valued function of `(z, u, τ)` of weight `κ`:
`(F|_κ γ)(z, u, τ) = F(z/(cτ+d), u/(cτ+d), γτ) · diag((cτ+d)^{−κ})`. -/
noncomputable def slash (κ : Fin r → ℤ) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ)
    (F : ℂ → P → ℂ → Matrix (Fin r) (Fin r) ℂ) (z : ℂ) (u : P) (τ : ℂ) :
    Matrix (Fin r) (Fin r) ℂ :=
  F (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) * diagonal fun i => jfac γ τ ^ (-κ i)

/-- `Δ_{κ,γ}(τ) = diag((cτ+d)^{κ})`. -/
def Delta (κ : Fin r → ℤ) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (τ : ℂ) :
    Matrix (Fin r) (Fin r) ℂ :=
  diagonal fun i => jfac γ τ ^ κ i

/-- The cocycle (4): `Ω_{U,γ} = (U|_κ γ) U⁻¹`. -/
noncomputable def cocycle (κ : Fin r → ℤ) (U : ℂ → P → ℂ → Matrix (Fin r) (Fin r) ℂ)
    (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z : ℂ) (u : P) (τ : ℂ) :
    Matrix (Fin r) (Fin r) ℂ :=
  slash κ γ U z u τ * (U z u τ)⁻¹

/-- The monodromy transformation law (6) at a point: `Δ_{κ_V,γ} (M|_{κ_U} γ) = M`. -/
def MonodromyLawAt (κU κV : Fin r → ℤ) (M : ℂ → P → ℂ → Matrix (Fin r) (Fin r) ℂ)
    (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z : ℂ) (u : P) (τ : ℂ) : Prop :=
  Delta κV γ τ * slash κU γ M z u τ = M z u τ

/-- The cut plane `C_γ`: `ℂ ∖ (−∞, −d/c]` if `c > 0`, `ℂ ∖ [−d/c, ∞)` if `c < 0`, `ℂ ∖ ℝ` if
`c = 0`. -/
def cutPlane (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Set ℂ :=
  let c : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0
  let d : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1
  if 0 < c then {τ | ¬ (τ.im = 0 ∧ τ.re ≤ -(d : ℝ) / c)}
  else if c < 0 then {τ | ¬ (τ.im = 0 ∧ -(d : ℝ) / c ≤ τ.re)}
  else {τ | τ.im ≠ 0}

/-- The potential pole set `S + ℤ + τℤ`. -/
def latticeTranslates (S : Finset ℂ) (τ : ℂ) : Set ℂ :=
  {z | ∃ s ∈ S, ∃ m n : ℤ, z = s + m + n * τ}

/-- **Definition 1.1** (modularity of a cocycle). `valid γ z u τ` is the locus where the cocycle
is given by its defining formulas (for instance, where the series in the fundamental solutions
converge); off it the Lean value of `Ω` is junk and is not compared. For every `γ` and every
value of the Jacobi parameters, `Ω_γ` agrees on that locus with a function `F` of `(z, τ)` that is
jointly analytic on `{τ ∈ C_γ, z ∉ S_γ + ℤ + τℤ}` (`S_γ` finite) and meromorphic in `z` on `ℂ`
for each `τ ∈ C_γ`. -/
def IsModular (Ω : Matrix.SpecialLinearGroup (Fin 2) ℤ → ℂ → P → ℂ → Matrix (Fin r) (Fin r) ℂ)
    (valid : Matrix.SpecialLinearGroup (Fin 2) ℤ → ℂ → P → ℂ → Prop) : Prop :=
  ∀ γ (u : P), ∃ S : Finset ℂ, ∃ F : ℂ → ℂ → Matrix (Fin r) (Fin r) ℂ,
    (∀ z τ, valid γ z u τ → z ∉ latticeTranslates S τ → F z τ = Ω γ z u τ) ∧
    (∀ τ ∈ cutPlane γ, ∀ z, z ∉ latticeTranslates S τ → ∀ i j,
      AnalyticAt ℂ (fun p : ℂ × ℂ => F p.1 p.2 i j) (z, τ)) ∧
    (∀ τ ∈ cutPlane γ, ∀ i j, MeromorphicOn (fun z => F z τ i j) Set.univ)

theorem diagonal_zpow_neg_mul {j : ℂ} (hj : j ≠ 0) (κ : Fin r → ℤ) :
    (diagonal fun i => j ^ (-κ i)) * (diagonal fun i => j ^ κ i) = 1 := by
  rw [diagonal_mul_diagonal, ← diagonal_one]
  congr 1; funext i
  rw [zpow_neg, inv_mul_cancel₀ (zpow_ne_zero _ hj)]

/-- **Equation (72), pointwise matrix form.** If `U = VM` at a point (`U, V, M`) and at its image
(`U', V', M'`), and `diag(j^{κ_V}) M' diag(j^{−κ_U}) = M`, with `V` and `M` invertible, then
`U' diag(j^{−κ_U}) U⁻¹ = V' diag(j^{−κ_V}) V⁻¹`. -/
theorem cocycle_eq_matrix (κU κV : Fin r → ℤ) {j : ℂ} (hj : j ≠ 0)
    {U V M U' V' M' : Matrix (Fin r) (Fin r) ℂ} (hU : U = V * M) (hU' : U' = V' * M')
    (hmod : (diagonal fun i => j ^ κV i) * (M' * diagonal fun i => j ^ (-κU i)) = M)
    (hV : IsUnit V.det) (hM : IsUnit M.det) :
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

/-- **Equation (72)** for functions: if `U = VM` at `(z, u, τ)` and at `γ(z, u, τ)`, the
monodromy law (6) holds at `(z, u, τ)`, `cτ + d ≠ 0`, and `V`, `M` are invertible at `(z, u, τ)`,
then `Ω_{U,γ} = Ω_{V,γ}` at `(z, u, τ)`. -/
theorem cocycle_eq_of_monodromy_modular (κU κV : Fin r → ℤ)
    (U V M : ℂ → P → ℂ → Matrix (Fin r) (Fin r) ℂ) (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ)
    {z : ℂ} {u : P} {τ : ℂ} (hj : jfac γ τ ≠ 0)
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

end

end QOU.QCalculus.GaroufalidisWheelerSlash
