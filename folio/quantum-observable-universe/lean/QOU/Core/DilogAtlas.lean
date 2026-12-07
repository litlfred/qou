import QOU.Core.PolylogStep
import QOU.Core.OddPowerStep
import QOU.Core.CutAtlas
import Mathlib.Algebra.Polynomial.Derivative

/-!
# QOU.Core.DilogAtlas — the dilogarithm's functional equations, pre-archimedean

The Rogers dilogarithm `L(x) = Li₂(x) + ½ log x · log(1−x)` on `(0,1)` has two functional
equations: the reflection `L(x) + L(1−x) = L(1)` and Abel's five-term relation
`Σᵢ L(xᵢ) = 3 L(1)` over the pentagon `x, y, (1−x)/(1−xy), 1−xy, (1−y)/(1−xy)`. This file
splits each into what is algebraic and what is archimedean.

* **The symbol (algebraic, proved).** `dL` is the regulator of the symbol `x ∧ (1−x)` in
  `Λ²(ℚ(x,y)^×)`. Over the multiplicative basis `x, y, 1−x, 1−y, 1−xy`, the five pentagon
  points and their complements factor by three ring identities (`pentagon_factorisations`,
  any commutative ring) and their symbols sum to zero in `Λ²(ℤ⁵)` (`five_term_symbol`). The
  reflection's symbol `x∧(1−x) + (1−x)∧x` is zero by antisymmetry (`reflection_symbol`). So
  both relations hold with derivative zero, with no analysis: they are *constant* functional
  equations, and only the constant is left.
* **The finite places (proved).** On the polylog towers, `X · ∂ Li₂ = Li₁ = −log(1−X)`
  holds exactly at every stage (`euler_operator_stage`), the formal content of
  `d Li₂ = −log(1−x) d log x`.
* **The constant (named, archimedean).** Both constants are `L(1) = Li₂(1) = ζ(2)`, a located
  cut (`PolylogStep.zetaStep 2`). `RogersReflection` and `RogersFiveTerm` state the two
  relations on cuts; `ζ(2) = π²/6` (Basel) is the separate archimedean identification.

Divided powers: `2 L` is used throughout, so no `½` appears.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.DilogAtlas

open QOU.Core.ArchimedeanStep QOU.Core.PolylogStep Polynomial Finset

/-! ### The symbol -/

/-- The wedge `v ∧ w` in `Λ²(ℤⁿ)`, as the antisymmetric matrix `v wᵀ − w vᵀ`. -/
def wedge {n : ℕ} (v w : Fin n → ℤ) : Fin n → Fin n → ℤ := fun i j => v i * w j - v j * w i

theorem wedge_antisymm {n : ℕ} (v w : Fin n → ℤ) : wedge v w + wedge w v = 0 := by
  funext i j; simp only [wedge, Pi.add_apply, Pi.zero_apply]; ring

/-- The pentagon's factorisations, in any commutative ring: `(1−xy) − (1−x) = x(1−y)`,
`(1−xy) − (1−y) = y(1−x)` and `1 − (1−xy) = xy`. With `u = 1 − xy` a unit these say
`1 − (1−x)/u = x(1−y)/u`, `1 − (1−y)/u = y(1−x)/u`, `1 − u = xy`. -/
theorem pentagon_factorisations {R : Type*} [CommRing R] (x y : R) :
    (1 - x * y) - (1 - x) = x * (1 - y) ∧ (1 - x * y) - (1 - y) = y * (1 - x) ∧
      1 - (1 - x * y) = x * y := by
  refine ⟨by ring, by ring, by ring⟩

/-- Exponent vectors over the basis `x, y, 1−x, 1−y, 1−xy` of the pentagon points `xᵢ`. -/
def pt : Fin 5 → Fin 5 → ℤ
  | 0 => ![1, 0, 0, 0, 0]
  | 1 => ![0, 1, 0, 0, 0]
  | 2 => ![0, 0, 1, 0, -1]
  | 3 => ![0, 0, 0, 0, 1]
  | 4 => ![0, 0, 0, 1, -1]

/-- Exponent vectors of the complements `1 − xᵢ` (by `pentagon_factorisations`). -/
def co : Fin 5 → Fin 5 → ℤ
  | 0 => ![0, 0, 1, 0, 0]
  | 1 => ![0, 0, 0, 1, 0]
  | 2 => ![1, 0, 0, 1, -1]
  | 3 => ![1, 1, 0, 0, 0]
  | 4 => ![0, 1, 1, 0, -1]

/-- **Abel's five-term relation at the symbol level:** `Σᵢ xᵢ ∧ (1 − xᵢ) = 0`. -/
theorem five_term_symbol : ∑ i, wedge (pt i) (co i) = 0 := by
  funext a b
  fin_cases a <;> fin_cases b <;> rfl

/-- **The reflection at the symbol level:** `x ∧ (1−x) + (1−x) ∧ x = 0`. -/
theorem reflection_symbol : wedge (pt 0) (co 0) + wedge (co 0) (pt 0) = 0 :=
  wedge_antisymm _ _

/-! ### The finite places -/

theorem liCoeff_two_mul (k : ℕ) : liCoeff 2 k * ((k : ℚ) + 1) = liCoeff 1 k := by
  have h : (k : ℚ) + 1 ≠ 0 := by positivity
  rw [liCoeff, liCoeff, one_div, one_div, pow_two, pow_one, mul_inv, mul_assoc,
    inv_mul_cancel₀ h, mul_one]

/-- **The Euler operator on the towers:** `X · ∂(Li₂ stage n) = Li₁ stage n`, exactly. -/
theorem euler_operator_stage (n : ℕ) : X * derivative (liPoly 2 n) = liPoly 1 n := by
  rw [liPoly, liPoly, derivative_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [derivative_C_mul_X_pow, ← liCoeff_two_mul k]
  simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, C_mul, map_add, map_natCast,
    C_1]
  ring

/-! ### The real place -/

/-- Stages of `2 L(x) = 2 Li₂(x) + log x · log(1−x)` for `0 < x < 1` (zero elsewhere). -/
noncomputable def twoL (x : ℚ) (n : ℕ) : ℚ :=
  if h : 0 < x ∧ x < 1 then
    2 * (liTwoStep x (abs_le.mpr ⟨by linarith [h.1], h.2.le⟩)).realStage n
      + (QOU.Core.OddPowerStep.logStep x h.1).realStage n
        * (QOU.Core.OddPowerStep.logStep (1 - x) (by linarith [h.2])).realStage n
  else 0

/-- Stages of `2 L(1) = 2 ζ(2)`. -/
noncomputable def twoZetaTwo (n : ℕ) : ℚ := 2 * (zetaStep 2 le_rfl).realStage n

/-- **The reflection on cuts** (named; the archimedean constant). For `0 < x < 1`,
`2L(x) + 2L(1−x) = 2ζ(2)` as located cuts. -/
def RogersReflection : Prop :=
  ∀ x : ℚ, 0 < x → x < 1 →
    QOU.Core.Atlas.Agree (fun n => twoL x n + twoL (1 - x) n) twoZetaTwo

/-- **Abel's five-term relation on cuts** (named; the archimedean constant). For
`0 < x, y < 1`, `Σᵢ 2L(xᵢ) = 6ζ(2)` over the pentagon as located cuts. -/
def RogersFiveTerm : Prop :=
  ∀ x y : ℚ, 0 < x → x < 1 → 0 < y → y < 1 →
    QOU.Core.Atlas.Agree
      (fun n => twoL x n + twoL y n + twoL ((1 - x) / (1 - x * y)) n + twoL (1 - x * y) n
        + twoL ((1 - y) / (1 - x * y)) n)
      (fun n => 3 * twoZetaTwo n)

end QOU.Core.DilogAtlas
