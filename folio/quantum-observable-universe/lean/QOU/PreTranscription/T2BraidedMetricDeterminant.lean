import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# N28: the central Heckenberger–Schmüdgen metric is a braided q-determinant

Setting (cited, not formalised here). `V` is the fundamental `U_q(sl₂)`-module with basis `e₀, e₁`.
Axiom W2's volume form `ε : V ⊗ V → 𝟙` is, up to scale, `ε(e₀ ⊗ e₁) = −q`, `ε(e₁ ⊗ e₀) = 1`; the
module map `φ : V* → V` is `φ(e⁰) = e₁`, `φ(e¹) = −q⁻¹ e₀`. On `V ⊗ V` the braiding `c` and its
inverse act, in the basis `e₀e₀, e₀e₁, e₁e₀, e₁e₁`, by
`c = [[q,0,0,0],[0,0,1,0],[0,1,q−q⁻¹,0],[0,0,0,q]]`,
`c⁻¹ = [[q⁻¹,0,0,0],[0,q⁻¹−q,1,0],[0,1,0,0],[0,0,0,q⁻¹]]`.
The left-invariant forms `η_ij` of the four-dimensional calculus `Γ₁(u)` are identified with
`e^i ⊗ e_j ∈ V* ⊗ V`; this dictionary is the only one of the eight natural ones under which both
Heckenberger–Schmüdgen invariant metrics
`A(η_ij ⊗ η_kl) = q^{−2(j+1)} δ_il δ_jk`, `B(η_ij ⊗ η_kl) = δ_ij δ_kl`
(Heckenberger–Schmüdgen, q-alg/9512001, Lemma `l-invmetrika`, with their `q` equal to `q⁻¹` here)
are `U_q(sl₂)`-invariant (exact computation, preregistered; audit
`docs/audits/2026-12-20-n28-braided-q-determinant.md`).

The braided q-determinant built from `ε` is
`G_c(X, Y) = (ε ⊗ ε)(id ⊗ c ⊗ id)(φX ⊗ φY)` for `X, Y ∈ V* ⊗ V`.

This file proves, ring-first, with `p` standing for `q⁻¹` through the single relation `q p = 1`:
* `braidedDet_inv_eq`: with the inverse crossing, `G_{c⁻¹} = −q³ A + q⁻¹ B`, so `β/α = −q⁻⁴`,
  which is the bimodule ratio `β = −q_HS⁴ α` of `QOU.PreTranscription.T2BimoduleMetricRatio`
  (`q_HS = q⁻¹`): the central metric.
* `braidedDet_eq`: with the crossing `c`, `G_c = −q³ A + q B`, so `β/α = −q⁻² `: an invariant
  metric that is not central.
At `q = p = 1` both ratios are `−1`, the polarised determinant of
`T2BimoduleMetricRatio.classical_form_is_minus_two_det`.
-/

namespace QOU.PreTranscription.T2BraidedMetricDeterminant

open Finset

variable {R : Type*} [CommRing R] (q p : R)

/-- Axiom W2's volume form on `V ⊗ V`. -/
def eps : Fin 2 → Fin 2 → R
  | 0, 1 => -q
  | 1, 0 => 1
  | _, _ => 0

/-- The module map `φ : V* → V`; `phi a x` is the `e_a` coefficient of `φ(e^x)`. -/
def phi : Fin 2 → Fin 2 → R
  | 0, 1 => -p
  | 1, 0 => 1
  | _, _ => 0

/-- The braiding `c` on `V ⊗ V`: `braid b c b' c'` is the `(e_b e_c, e_b' e_c')` entry. -/
def braid : Fin 2 → Fin 2 → Fin 2 → Fin 2 → R
  | 0, 0, 0, 0 => q
  | 0, 1, 1, 0 => 1
  | 1, 0, 0, 1 => 1
  | 1, 0, 1, 0 => q - p
  | 1, 1, 1, 1 => q
  | _, _, _, _ => 0

/-- The inverse braiding `c⁻¹` on `V ⊗ V`. -/
def braidInv : Fin 2 → Fin 2 → Fin 2 → Fin 2 → R
  | 0, 0, 0, 0 => p
  | 0, 1, 0, 1 => p - q
  | 0, 1, 1, 0 => 1
  | 1, 0, 0, 1 => 1
  | 1, 1, 1, 1 => p
  | _, _, _, _ => 0

/-- The braided q-determinant `(ε ⊗ ε)(id ⊗ r ⊗ id)(φ ⊗ id ⊗ φ ⊗ id)`, evaluated on
`η_{x₁x₂} ⊗ η_{x₃x₄}`, for a crossing `r` on the middle two strands. -/
def braidedDet (r : Fin 2 → Fin 2 → Fin 2 → Fin 2 → R) (x₁ x₂ x₃ x₄ : Fin 2) : R :=
  ∑ a : Fin 2, ∑ b : Fin 2, ∑ c : Fin 2, ∑ c' : Fin 2,
    eps q a b * eps q c x₄ * r b c x₂ c' * phi p a x₁ * phi p c' x₃

/-- Heckenberger–Schmüdgen's metric `A(η_ij ⊗ η_kl) = q^{−2(j+1)} δ_il δ_jk`. -/
def hsA (i j k l : Fin 2) : R :=
  if i = l ∧ j = k then p ^ (2 * ((j : ℕ) + 1)) else 0

/-- Heckenberger–Schmüdgen's metric `B(η_ij ⊗ η_kl) = δ_ij δ_kl`. -/
def hsB (i j k l : Fin 2) : R :=
  if i = j ∧ k = l then 1 else 0

/-- The inverse crossing gives the central metric: `G_{c⁻¹} = −q³ A + q⁻¹ B`. -/
theorem braidedDet_inv_eq (h : q * p = 1) (i j k l : Fin 2) :
    braidedDet q p (braidInv q p) i j k l = -q ^ 3 * hsA p i j k l + p * hsB i j k l := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [braidedDet, eps, phi, braidInv, hsA, hsB, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination p * h
    | linear_combination (-p) * h
    | linear_combination (p * q ^ 2) * h
    | linear_combination (-(p * q ^ 2)) * h
    | linear_combination (q * (p * q + 1)) * h
    | linear_combination (-(q * (p * q + 1))) * h
    | linear_combination (p * (p ^ 2 * q ^ 2 + p * q + 1)) * h
    | linear_combination (-(p * (p ^ 2 * q ^ 2 + p * q + 1))) * h

/-- The crossing `c` gives a non-central invariant metric: `G_c = −q³ A + q B`. -/
theorem braidedDet_eq (h : q * p = 1) (i j k l : Fin 2) :
    braidedDet q p (braid q p) i j k l = -q ^ 3 * hsA p i j k l + q * hsB i j k l := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [braidedDet, eps, phi, braid, hsA, hsB, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination q * h
    | linear_combination (-q) * h
    | linear_combination (p * q ^ 2) * h
    | linear_combination (-(p * q ^ 2)) * h
    | linear_combination (q * (p * q + 1)) * h
    | linear_combination (-(q * (p * q + 1))) * h
    | linear_combination (p * (p ^ 2 * q ^ 2 + p * q + 1)) * h
    | linear_combination (-(p * (p ^ 2 * q ^ 2 + p * q + 1))) * h
    | linear_combination (q * (p ^ 3 * q + p * q + 1)) * h
    | linear_combination (-(q * (p ^ 3 * q + p * q + 1))) * h

/-- The two ratios: `q⁻¹ = −q⁻⁴ · (−q³)` (central, `= −q_HS⁴` with `q_HS = q⁻¹`) and
`q = −q⁻² · (−q³)` (non-central, `−q_HS²`). -/
theorem braided_ratios (h : q * p = 1) :
    p = -p ^ 4 * (-q ^ 3) ∧ q = -p ^ 2 * (-q ^ 3) := by
  constructor
  · linear_combination (-(p * (p ^ 2 * q ^ 2 + p * q + 1))) * h
  · linear_combination (-(q * (p * q + 1))) * h

end QOU.PreTranscription.T2BraidedMetricDeterminant
