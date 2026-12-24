import QOU.MassTheory.UrsellPartitionFunctionB3
import Mathlib.Tactic

/-!
# The body-number expansion has a classical floor: no power counting in `ε = q − 1`

Bean `qou-olxi`, attack option 1 (owner: "do as suggested", 2026-09-15). The
question was whether the many-body (body-number) expansion of the binding is
*ordered* in the deformation parameter `ε = q − 1` — the ingredient a Weinberg-style
power counting over body number would need. The answer is no, and the reason is an
identity rather than a measurement.

The interface (bond) factors of the multiplicative assembly are `z + d_kind`
(`bond_factors_are_z_plus_d_probe`), with `z = z_D = q³/(q² + 1)` the convention-D
Markov parameter and `d_kind` the kind-dependent correction, which is `O(ε)` for all
three interface kinds:

    kind                z + d at q = 1 + ε          d
    pp   (σ)            1/2 +  ε   + ε²/4           0
    pn   (averaged)     1/2 +  0   + 3ε²/4         −ε   + ε²/2
    nn   (σ⁻¹)          1/2 −  ε   + 5ε²/4         −2ε  + ε²

So at the classical point every bond factor is `z_D(1) = 1/2` (`zD_one`,
`bondFactor_classical`), its Mayer variable is `−1/2`, and the connected three-body
cumulant of the assembly — `b₃ = −φᵀ₃` by `b3corpus_eq_neg_phi3` — is

    b₃(1/2, 1/2, 1/2) = −(1 − 1/2)²·(1/2 + 2) = −5/8 ≠ 0     (`b3corpus_classical`).

Its `ε`-valuation is therefore `0`: the three-body term is not suppressed relative
to the two-body term by any power of `ε`, and the same holds for `b₄`. **What is
ordered in the corpus is the jet tower**, `T(ρ) = Σ_{n ≥ 1} ℏ_q^{2n} Δ^{(n)}(ρ)` with
remainder ratio `q⁻²` (`rem:brane-tower-q-laplacian-decay-interpretation`): the
expansion parameter of the framework counts *jet level*, not body number. The
body-number expansion at fixed `q` is a lattice-gas cluster expansion with `O(1)`
weights, and its convergence is a Mayer–Ursell question, not a power-counting one.

Scope: this is a scope-(b) exclusion — the invariant is the identity
`z_D(1) = 1/2` — of the *ordering in ε*; it says nothing against orderings in
another parameter. The `d_kind` series are the probe's measured coefficients, carried
here as truncations at second order and used only through their vanishing at
`ε = 0`. Any commutative ring in which `2` is invertible (§7c), with `1/2` read as `⅟2`; no numerics; no `sorry`.

-- Ref: [leitner2026] bean qou-olxi; computations/probes/bond_factors_are_z_plus_d_probe.py
-/

namespace QOU.MassTheory

open QOU.MassTheory.UrsellPartitionFunctionB3

variable {K : Type*} [CommRing K]

/-- The convention-D Markov parameter `z_D = q³/(q² + 1)`. -/
noncomputable def zD (q : K) : K := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- The three interface kinds of the canonical atom word. -/
inductive InterfaceKind
  | pp
  | pn
  | nn

variable [Invertible (2 : K)]

/-- **At the classical point `q = 1`, the parameter `z_D` is `1/2`.** -/
theorem zD_one : zD (1 : K) = ⅟2 := by
  rw [zD, show (1 : K) ^ 2 + 1 = 2 by norm_num, Ring.inverse_invertible, one_pow, one_mul]

/-- The kind-dependent correction `d_kind(ε)`, the probe's measured series truncated
at second order: `0`, `−ε + ε²/2`, `−2ε + ε²`. -/
def dKind : InterfaceKind → K → K
  | .pp, _ => 0
  | .pn, ε => -ε + ε ^ 2 * ⅟2
  | .nn, ε => -2 * ε + ε ^ 2

/-- The bond factor `z_D(1 + ε) + d_kind(ε)`. -/
noncomputable def bondFactor (k : InterfaceKind) (ε : K) : K := zD (1 + ε) + dKind k ε

/-- **Every bond factor is `1/2` at the classical point**, whatever its kind. -/
theorem bondFactor_classical (k : InterfaceKind) : bondFactor k (0 : K) = ⅟2 := by
  cases k <;> simp [bondFactor, dKind, zD_one]

/-- The Mayer variable of a classical bond is `−1/2`. -/
theorem mayer_classical : mayer (⅟2 : K) = -⅟2 := by
  rw [mayer]; linear_combination mul_invOf_self (2 : K)

/-- **The connected three-body cumulant at `q = 1`** is `b₃ = −5/8`, which is nonzero wherever
`5 ≠ 0`. Hence its `ε`-valuation is then `0`, and the body-number expansion carries no power
counting in `ε`. -/
theorem b3corpus_classical : b3corpus (⅟2 : K) ⅟2 ⅟2 = -(5 * ⅟2 ^ 3) := by
  rw [b3corpus_uniform_closed_form]
  linear_combination (2 * (⅟2 : K) ^ 2 + ⅟2 + 2) * mul_invOf_self (2 : K)

/-- The classical three-body cumulant is nonzero wherever `5 ≠ 0`. -/
theorem b3corpus_classical_ne_zero (h5 : (5 : K) ≠ 0) : b3corpus (⅟2 : K) ⅟2 ⅟2 ≠ 0 := by
  rw [b3corpus_classical]
  intro h
  have e := mul_invOf_self (2 : K)
  have e3 : (2 : K) ^ 3 * ⅟2 ^ 3 = 1 := by rw [← mul_pow, e, one_pow]
  exact h5 (by linear_combination -(2 : K) ^ 3 * h - 5 * e3)

/-- The same statement through the Ursell function: `φᵀ₃(−1/2, −1/2, −1/2) = 5/8`. -/
theorem phi3_classical : phi3 (-⅟2 : K) (-⅟2) (-⅟2) = 5 * ⅟2 ^ 3 := by
  rw [phi3]
  linear_combination -3 * (⅟2 : K) ^ 2 * mul_invOf_self (2 : K)

/-- Assembled: the classical three-body cumulant of the bond model, with every
bond factor evaluated at the classical point. -/
theorem b3_bondModel_classical (k₁ k₂ k₃ : InterfaceKind) :
    b3corpus (bondFactor k₁ (0 : K)) (bondFactor k₂ 0) (bondFactor k₃ 0) = -(5 * ⅟2 ^ 3) := by
  rw [bondFactor_classical, bondFactor_classical, bondFactor_classical]
  exact b3corpus_classical

/-- **Exact deviation of `z_D(1 + ε)` from the classical floor `1/2` (`qou-olxi`).** -/
theorem zD_sub_half (ε : K) (h : IsUnit ((1 + ε) ^ 2 + 1)) :
    zD (1 + ε) - ⅟2 =
      ε * (4 + 5 * ε + 2 * ε ^ 2) * (⅟2 * Ring.inverse ((1 + ε) ^ 2 + 1)) := by
  rw [zD]
  linear_combination ⅟2 * Ring.mul_inverse_cancel _ h -
    (1 + ε) ^ 3 * Ring.inverse ((1 + ε) ^ 2 + 1) * mul_invOf_self (2 : K)

/-- **Quadratic Taylor remainder of `z_D(1 + ε)` around `ε = 0` (`qou-olxi`).**
    `z_D(1 + ε) - (1/2 + ε + ε²/4) = -ε³(2 + ε) / (4((1 + ε)² + 1))`. -/
theorem zD_quadratic_remainder (ε : K) (h : IsUnit ((1 + ε) ^ 2 + 1)) :
    zD (1 + ε) - (⅟2 + ε + ε ^ 2 * ⅟2 ^ 2) =
      -(ε ^ 3 * (2 + ε)) * (⅟2 ^ 2 * Ring.inverse ((1 + ε) ^ 2 + 1)) := by
  rw [zD]
  linear_combination (⅟2 + ε + ε ^ 2 * ⅟2 ^ 2) * Ring.mul_inverse_cancel _ h -
    Ring.inverse ((1 + ε) ^ 2 + 1) * (1 + ε + ε ^ 2 * (1 + ⅟2)) * mul_invOf_self (2 : K)

/-- The quadratic truncation of `bondFactor k ε` around `ε = 0` displayed in the
    module table (`qou-olxi`). -/
def bondFactorQuadApprox : InterfaceKind → K → K
  | .pp, ε => ⅟2 + ε + ε ^ 2 * ⅟2 ^ 2
  | .pn, ε => ⅟2 + 3 * ε ^ 2 * ⅟2 ^ 2
  | .nn, ε => ⅟2 - ε + 5 * ε ^ 2 * ⅟2 ^ 2

/-- **All three interface kinds (`pp`, `pn`, `nn`) match the module table's
    quadratic expansion with the same exact rational remainder (`qou-olxi`).** -/
theorem bondFactor_sub_quadApprox (k : InterfaceKind) (ε : K)
    (h : IsUnit ((1 + ε) ^ 2 + 1)) :
    bondFactor k ε - bondFactorQuadApprox k ε =
      -(ε ^ 3 * (2 + ε)) * (⅟2 ^ 2 * Ring.inverse ((1 + ε) ^ 2 + 1)) := by
  have hz := zD_quadratic_remainder ε h
  have e := mul_invOf_self (2 : K)
  cases k <;> simp only [bondFactor, dKind, bondFactorQuadApprox]
  · linear_combination hz
  · linear_combination hz - ε ^ 2 * ⅟2 * e
  · linear_combination hz - ε ^ 2 * (2 * ⅟2 + 1) * e

end QOU.MassTheory
