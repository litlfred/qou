import HeckeTemperleyLieb.MarkovTraceOnHecke
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases

/-!
# Backing for `prop:h3-markov-wenzl-weights`

`H₃(q)` is the six-dimensional normal-form algebra of
`HeckeTemperleyLieb.MarkovTraceOnHecke` (basis `1, σ₀, σ₁, σ₁σ₀, σ₀σ₁, σ₀σ₁σ₀`,
Hecke parameter `h = q − q⁻¹`), and `trM z h` is its Markov trace with
`tr(1) = 1`, `tr(σᵢ) = z`, `tr(L±) = z²`, `tr(e⁻) = hz² + z`.

The three irreducible characters of `H₃(q)` are taken from explicit
representations:

* `χ^(3)`: `σᵢ ↦ q`;
* `χ^(1³)`: `σᵢ ↦ −q⁻¹`;
* `χ^(2,1)`: the trace of the seminormal (Hoefsmit) representation
  `σ₀ ↦ diag(q, −q⁻¹)`, `σ₁ ↦ [[a₋, 1], [1 − [2]⁻², a₊]]`,
  `a₊ = q²/[2]`, `a₋ = −q⁻²/[2]` (`a_ρ` at axial distance `ρ = ±2`), which is
  proved here to satisfy the Hecke and braid relations.

At the Jones–Temperley–Lieb Markov parameter `z = q³/(q² + 1) = q²/[2]`, the
Markov trace expands as `y_(3) χ^(3) + y_(2,1) χ^(2,1) + y_(1³) χ^(1³)` with
`y_(3) = [4]/[2]³`, `y_(2,1) = 1/[2]²`, `y_(1³) = 0`, on all of `H₃(q)`. The
weights are unique when `[3]_q = q² + 1 + q⁻²` is invertible, and at `q = 1`
they are `(1/2, 1/4, 0)`.

Base ring: any commutative ring with `q·q⁻¹ = 1` and `[2]_q = q + q⁻¹`
invertible.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.H3MarkovWenzlWeights

open Matrix QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- `σ₀` in the seminormal representation of shape `(2,1)`. -/
def S0 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -qi]

/-- `σ₁` in the seminormal representation of shape `(2,1)`; `u = [2]⁻¹`. -/
def S1 (q qi u : R) : Matrix (Fin 2) (Fin 2) R := !![-qi ^ 2 * u, 1; 1 - u ^ 2, q ^ 2 * u]

/-- The `(2,1)` representation on an element of `H₃(q)` in normal-form coordinates
(coordinate 3 is `σ₁σ₀`, coordinate 4 is `σ₀σ₁`, coordinate 5 is `σ₀σ₁σ₀`). -/
def rho21 (q qi u : R) (v : Fin 6 → R) : Matrix (Fin 2) (Fin 2) R :=
  v 0 • 1 + v 1 • S0 q qi + v 2 • S1 q qi u + v 3 • (S1 q qi u * S0 q qi)
    + v 4 • (S0 q qi * S1 q qi u) + v 5 • (S0 q qi * S1 q qi u * S0 q qi)

/-- The character `χ^(2,1)(v) = tr(ρ_{(2,1)}(v))` of the two-dimensional seminormal
representation of `H₃(q)` on normal-form coordinates `v : Fin 6 → R`. -/
def chi21 (q qi u : R) (v : Fin 6 → R) : R :=
  trace (rho21 q qi u v)

/-- The character of `σᵢ ↦ c` (one-dimensional representation), by word length. -/
def chi1 (c : R) (v : Fin 6 → R) : R :=
  v 0 + c * v 1 + c * v 2 + c ^ 2 * v 3 + c ^ 2 * v 4 + c ^ 3 * v 5

/-- Closed-form normal-form evaluation of `χ^(2,1)(v) = tr(ρ_{(2,1)}(v))`. -/
theorem chi21_eq (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) (v : Fin 6 → R) :
    chi21 q qi u v = 2 * v 0 + (q - qi) * (v 1 + v 2) - v 3 - v 4 := by
  simp only [chi21, rho21, S0, S1, trace_add, trace_smul, trace_one,
    Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.of_apply,
    smul_eq_mul, Fintype.card_fin,
    Matrix.empty_val', Matrix.cons_val_fin_one]
  norm_num
  grind

/-- The `(2,1)` seminormal matrices satisfy the Hecke relations and the braid
relation, so `rho21` is a representation of `H₃(q)`. -/
theorem rho21_relations (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    S0 q qi * S0 q qi = (q - qi) • S0 q qi + 1 ∧
    S1 q qi u * S1 q qi u = (q - qi) • S1 q qi u + 1 ∧
    S0 q qi * S1 q qi u * S0 q qi = S1 q qi u * S0 q qi * S1 q qi u := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two] <;> grind

/-- The one-dimensional representations `σ ↦ q` and `σ ↦ −q⁻¹` satisfy the
Hecke relation `c² = (q − q⁻¹)c + 1`. -/
theorem chi1_hecke (q qi : R) (hq : q * qi = 1) :
    q ^ 2 = (q - qi) * q + 1 ∧ (-qi) ^ 2 = (q - qi) * (-qi) + 1 := by
  constructor <;> grind

/-- **`prop:h3-markov-wenzl-weights`.** At `z = q²/[2] = q³/(q² + 1)` the Markov
trace on `H₃(q)` has Frobenius weights `y_(3) = [4]/[2]³`, `y_(2,1) = 1/[2]²`,
`y_(1³) = 0`:
`trM z h x = y_(3) χ^(3)(x) + y_(2,1) χ^(2,1)(x) + y_(1³) χ^(1³)(x)` for every
`x ∈ H₃(q)`. If `[3]_q` is invertible these are the only such weights, and at
`q = 1` they are `(1/2, 1/4, 0)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/h3-markov-wenzl-weights.md
theorem h3_markov_wenzl_weights (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    let y3 := (q ^ 3 + q + qi + qi ^ 3) * u ^ 3
    let y21 := u ^ 2
    let y111 : R := 0
    (∀ v : Fin 6 → R, trM (q ^ 2 * u) (q - qi) v
        = y3 * chi1 q v + y21 * trace (rho21 q qi u v) + y111 * chi1 (-qi) v) ∧
    (∀ t : R, (q ^ 2 + 1 + qi ^ 2) * t = 1 → ∀ a b c : R,
      (∀ v : Fin 6 → R, trM (q ^ 2 * u) (q - qi) v
        = a * chi1 q v + b * trace (rho21 q qi u v) + c * chi1 (-qi) v) →
      a = y3 ∧ b = y21 ∧ c = y111) ∧
    (q = 1 → qi = 1 → 2 * y3 = 1 ∧ 4 * y21 = 1) := by
  intro y3 y21 y111
  have htr21 : ∀ w : Fin 6 → R, trace (rho21 q qi u w) = chi21 q qi u w := fun _ => rfl
  have key : ∀ v : Fin 6 → R, trM (q ^ 2 * u) (q - qi) v
      = y3 * chi1 q v + y21 * trace (rho21 q qi u v) + y111 * chi1 (-qi) v := by
    intro v
    rw [htr21 v, chi21_eq q qi u hq hu v]
    simp only [trM, TRM, Fin.sum_univ_six, chi1, y3, y21, y111,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    norm_num
    grind
  refine ⟨key, ?_, ?_⟩
  · intro t ht a b c hexp
    have e : ∀ i : Fin 6, a * chi1 q (Pi.single i 1) + b * trace (rho21 q qi u (Pi.single i 1))
        + c * chi1 (-qi) (Pi.single i 1) = y3 * chi1 q (Pi.single i 1)
        + y21 * trace (rho21 q qi u (Pi.single i 1)) + y111 * chi1 (-qi) (Pi.single i 1) := by
      intro i; rw [← hexp, key]
    have e0 := e 0
    have e1 := e 1
    have e3 := e 3
    rw [htr21, chi21_eq q qi u hq hu] at e0 e1 e3
    simp only [chi1, y3, y21, y111, Pi.single_apply] at e0 e1 e3
    norm_num at e0 e1 e3
    refine ⟨?_, ?_, ?_⟩ <;> grind
  · intro h1 h1'
    subst h1 h1'
    constructor <;> grind

/-- General-`z` cleared `(q² + 1)(q⁴ + q² + 1)` character decomposition of the `H₃(q)` Markov
trace `trM z (q - qi)` into `χ^(3)`, `χ^(2,1)`, and `χ^(1³)`. -/
theorem h3_markov_general_z_character_expansion (q qi u z : R)
    (hq : q * qi = 1) (hu : (q + qi) * u = 1) (v : Fin 6 → R) :
    (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * trM z (q - qi) v =
      (q * z + 1) * (q ^ 3 * z + q * z + 1) * chi1 q v +
        (-q * (q ^ 2 + 1) * (z - q) * (q * z + 1)) * chi21 q qi u v +
        (q ^ 2 * (z - q) * ((q ^ 2 + 1) * z - q ^ 3)) * chi1 (-qi) v := by
  rw [chi21_eq q qi u hq hu v]
  simp only [trM, TRM, Fin.sum_univ_six, chi1,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  norm_num
  grind

end QOU.MassTheory.Backing.H3MarkovWenzlWeights
