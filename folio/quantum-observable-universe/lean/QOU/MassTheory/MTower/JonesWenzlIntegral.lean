import QOU.MassTheory.MTower.JonesWenzlBar
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# Jones–Wenzl bar invariance over the ground ring: the integral form `[k]! P_k`

Lead queue item (3) (owner, 2026-12-01: *"work on all open prrofs"*). `JonesWenzlBar.bar_jw` proves
`β P_k = P_k` over a ring in which the balanced integers `[k+1]` are units, because the Wenzl
recursion divides by them. They are not units of the ground ring `ℤ[q^{±1}, …]`
(`QStepIdentities.zmod13_three_zero`). This file states what holds **without inverting them**.

**(a) The one-row relations are bar-stable, over any ring** (`bar_oneRow_left`, `bar_oneRow_right`):
if `σ_i y = q y` then `σ_i (β y) = q (β y)`, and likewise on the right. No `q`-integer is
inverted. So `β` preserves the one-row eigenspace of every `H_k`; bar invariance of the integral
form reduces to its normalisation.

**(b) The integral form is bar-invariant wherever `P_k` exists** (`bar_factorial_jw`): with
`[k]! = [1][2]⋯[k]` (bar-invariant, `theta_factorial`), `β([k]! P_k) = [k]! P_k`.

**(c) `k = 2`, any algebra with bar data, no inverse** (`bar_Y2`): `Y₂ = [2] P₂ = σ₀ + q⁻¹`
satisfies `β Y₂ = Y₂`.

**(d) `k = 3`, the corpus model `QOU.Machinery.H3` over any commutative ring with `q · qi = 1`,
no inverse of `[2]` or `[3]`.** `Y₃ = q⁻³ Σ_w q^{ℓ(w)} T_w = [2][3] P₃` has coefficients
`(qi³, qi², qi², qi, qi, 1)`, so it is integral. It satisfies:
* `Y3_left0`, `Y3_left1`, `Y3_right0`, `Y3_right1`: `σ_i Y₃ = q Y₃ = Y₃ σ_i`;
* `Y3_sq`: `Y₃² = [2][3] Y₃` (so `Y₃ / ([2][3]) = P₃` wherever `[2][3]` is a unit);
* **`bar_Y3`**: `barNF Y₃ = Y₃` for every ring endomorphism `θ` with `θ qi = q` (only `qi`
  occurs in `Y₃`), where `barNF` is the `θ`-semilinear extension of
  `T_w ↦ β(T_w)` (`β σ_i = σ_i − h`) on the normal-form basis.

`k ≥ 4` would need the `H_k` normal form, which the corpus does not have beyond `H₃`.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.JonesWenzlIntegral

open QOU.MTower.JonesWenzlBar

/-! ## (a) The one-row relations are bar-stable, over any ring -/

section General

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {q qi : R} {σ : ℕ → A} (D : BarData q qi σ)

theorem bar_oneRow_left (i : ℕ) (y : A) (hy : σ i * y = q • y) :
    σ i * D.β y = q • D.β y := by
  have h := congrArg D.β hy
  rw [map_mul, D.beta_sigma, D.semilinear, D.theta_q, sub_mul, smul_mul_assoc, one_mul] at h
  have : σ i * D.β y = qi • D.β y + (q - qi) • D.β y := by rw [← h]; abel
  rw [this, ← add_smul]; congr 1; ring

theorem bar_oneRow_right (i : ℕ) (y : A) (hy : y * σ i = q • y) :
    D.β y * σ i = q • D.β y := by
  have h := congrArg D.β hy
  rw [map_mul, D.beta_sigma, D.semilinear, D.theta_q, mul_sub, mul_smul_comm, mul_one] at h
  have : D.β y * σ i = qi • D.β y + (q - qi) • D.β y := by rw [← h]; abel
  rw [this, ← add_smul]; congr 1; ring

/-! ## (b) `[k]! P_k` -/

/-- `[k]! = [1][2]⋯[k]`. -/
def qfact (t : R) : ℕ → R
  | 0 => 1
  | k + 1 => qfact t k * bal t (k + 1)

theorem theta_factorial (k : ℕ) : D.θ (qfact (q + qi) k) = qfact (q + qi) k := by
  induction k with
  | zero => simp [qfact]
  | succ k ih => rw [qfact, map_mul, ih, theta_bal D]

/-- **`β([k]! P_k) = [k]! P_k`** wherever `P_k` is defined (the `[k+1]` units `u`). -/
theorem bar_factorial_jw (u : ℕ → Rˣ) (hu : ∀ k, (u k : R) = bal (q + qi) (k + 1)) (k : ℕ) :
    D.β (qfact (q + qi) k • jw (q := q) (qi := qi) (σ := σ) u k) =
      qfact (q + qi) k • jw (q := q) (qi := qi) (σ := σ) u k := by
  rw [D.semilinear, theta_factorial D, bar_jw D u hu]

/-! ## (c) `k = 2`: `Y₂ = σ₀ + q⁻¹`, no inverse -/

/-- **`β(σ₀ + q⁻¹) = σ₀ + q⁻¹`** over the ground ring. -/
theorem bar_Y2 (i : ℕ) : D.β (σ i + qi • (1 : A)) = σ i + qi • (1 : A) := by
  rw [map_add, D.semilinear, D.beta_sigma, D.theta_qi, map_one]
  module

end General

/-! ## (d) `k = 3` in the corpus model, over any commutative ring with `q · qi = 1` -/

section H3

open QOU.Machinery.H3

variable {R : Type*} [CommRing R] (q qi : R)

/-- `h = q − qi`. -/
def hh : R := q - qi

/-- `Y₃ = q⁻³ Σ_w q^{ℓ(w)} T_w` on the basis `[1, σ₀, σ₁, σ₁σ₀, σ₀σ₁, σ₀σ₁σ₀]`. -/
def Y3 : Fin 6 → R := ![qi ^ 3, qi ^ 2, qi ^ 2, qi, qi, 1]

def e0 : Fin 6 → R := ![1, 0, 0, 0, 0, 0]
def s0v : Fin 6 → R := ![0, 1, 0, 0, 0, 0]
def s1v : Fin 6 → R := ![0, 0, 1, 0, 0, 0]
/-- `β σ₀ = σ₀ − h`, `β σ₁ = σ₁ − h`. -/
def bs0 : Fin 6 → R := ![-(hh q qi), 1, 0, 0, 0, 0]
def bs1 : Fin 6 → R := ![-(hh q qi), 0, 1, 0, 0, 0]

/-- `β T_w` on the basis: the product of the `β` of its letters, in order. -/
def barBasis : Fin 6 → Fin 6 → R :=
  ![e0, bs0 q qi, bs1 q qi, mulNF (hh q qi) (bs1 q qi) (bs0 q qi),
    mulNF (hh q qi) (bs0 q qi) (bs1 q qi),
    mulNF (hh q qi) (mulNF (hh q qi) (bs0 q qi) (bs1 q qi)) (bs0 q qi)]

/-- The bar on the model: `θ`-semilinear extension of `T_w ↦ β T_w`. -/
def barNF (θ : R →+* R) (v : Fin 6 → R) : Fin 6 → R :=
  ∑ j, θ (v j) • barBasis q qi j

variable (hqi : q * qi = 1)
include hqi

theorem Y3_right0 : mulNF (hh q qi) (Y3 qi) (s0v) = q • Y3 qi := by
  funext i; fin_cases i <;>
    simp [Y3, s0v, mulNF, mulσ₀, mulσ₁, hh] <;>
    first
    | linear_combination (-qi ^ 2) * hqi
    | linear_combination (-qi) * hqi
    | linear_combination (-1 : R) * hqi
    | ring1

theorem Y3_right1 : mulNF (hh q qi) (Y3 qi) (s1v) = q • Y3 qi := by
  funext i; fin_cases i <;>
    simp [Y3, s1v, mulNF, mulσ₀, mulσ₁, hh] <;>
    first
    | linear_combination (-qi ^ 2) * hqi
    | linear_combination (-qi) * hqi
    | linear_combination (-1 : R) * hqi
    | ring1

theorem Y3_left0 : mulNF (hh q qi) (s0v) (Y3 qi) = q • Y3 qi := by
  funext i; fin_cases i <;>
    simp [Y3, s0v, mulNF, mulσ₀, mulσ₁, hh] <;>
    first
    | linear_combination (-qi ^ 2) * hqi
    | linear_combination (-qi) * hqi
    | linear_combination (-1 : R) * hqi
    | ring1

theorem Y3_left1 : mulNF (hh q qi) (s1v) (Y3 qi) = q • Y3 qi := by
  funext i; fin_cases i <;>
    simp [Y3, s1v, mulNF, mulσ₀, mulσ₁, hh] <;>
    first
    | linear_combination (-qi ^ 2) * hqi
    | linear_combination (-qi) * hqi
    | linear_combination (-1 : R) * hqi
    | ring1

/-- **`Y₃² = [2][3] Y₃`**: `Y₃` is `[2][3]` times an idempotent wherever `[2][3]` is a unit. -/
theorem Y3_sq : mulNF (hh q qi) (Y3 qi) (Y3 qi) =
    ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) • Y3 qi := by
  funext i; fin_cases i <;> simp [Y3, mulNF, mulσ₀, mulσ₁, hh]
  · linear_combination (-q ^ 2 * qi ^ 2 - q * qi ^ 3 - q * qi - qi ^ 4 - 2 * qi ^ 2 - 1) * hqi
  · linear_combination (-q ^ 2 * qi - q * qi ^ 2 - q - qi) * hqi
  · linear_combination (-q ^ 2 * qi - q * qi ^ 2 - q - qi) * hqi
  · linear_combination (-q ^ 2 - q * qi + qi ^ 2) * hqi
  · linear_combination (-q ^ 2 - q * qi + qi ^ 2) * hqi
  · linear_combination (2 * qi) * hqi

/-- **`barNF Y₃ = Y₃` over the ground ring** (no `[2]` or `[3]` inverted). -/
theorem bar_Y3 (θ : R →+* R) (hθqi : θ qi = q) :
    barNF q qi θ (Y3 qi) = Y3 qi := by
  funext i
  simp only [barNF, Finset.sum_apply, Fin.sum_univ_succ, Fin.sum_univ_zero, Pi.smul_apply,
    smul_eq_mul]
  fin_cases i <;>
    simp [Y3, barBasis, e0, bs0, bs1, mulNF, mulσ₀, mulσ₁, hh, map_pow, hθqi]
  · linear_combination (q - qi) * hqi
  all_goals ring1

end H3

end QOU.MTower.JonesWenzlIntegral
