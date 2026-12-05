import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic

/-!
# Why the classical binding count is an integer, and the mass weights give none

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.BindingIntegerWeights`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Bean `qou-brng`, residual (ii), as restated by the owner on 2026-11-20: the mass multiplier
`lw` comes from the Wedderburn spectrum, while the binding multiplier is a topological count.
Audit: `docs/audits/2026-12-03-brng-integer-binding-weights.md`; probe:
`computations/probes/brng_integer_binding/brng_integer_binding_probe.py`.

## Setting

The two multipliers are two weightings of one Wedderburn sum `∑_λ y_λ χ_λ` on `Sₙ`.

* Binding (the ruled log law, `ClassicalLogBindingCycleCount`): at `q = 1` the
  convention-D trace is the permutation character of `(ℂ²)^{⊗n}`, `2^{c(π)}`, with `c` the
  number of closure components. Its block weights are `s_λ(1²)`, zero on three-row `λ`.
* Mass: `lw = (1/4) ∑_{λ⊢4} dim_q V_λ` (`LinkingWeightWedderburn`): unit weights `y_λ = 1`.
  At `q = 1` this is the Gelfand character `∑_λ χ_λ`, whose value at `π` is the number of
  square roots of `π` (Frobenius–Schur; all characters of `Sₙ` are real). At the identity
  that is the involution number, `I(4) = 10` (`InvolutionNumbers`).

The probe checks, exactly for `n = 2..7`, that `∑_λ s_λ(1^t) χ_λ(μ) = t^{ℓ(μ)}` and that the
character table is invertible. So the weights `s_λ(1^t)` are the only ones that make the sum
proportional to `t^{c(π)}` (Frobenius formula, cited, not re-proved here).

## What is proved

1. `logRatio_pow` — if a trace is `t^{c}`, the log binding is `(c_free − c_atom)·log t`: an
   integer times `log t`. For convention D, `t = 1/z_D(1) = 2`.
2. `no_square_root_of_swap` — no permutation squares to a transposition (sign). Hence
   `sqrtCount_swap_eq_zero`: the Gelfand character vanishes on a single bond transposition,
   and `sqrtCount_not_exponential`: it is not of the form `A · t^{c(π)}` with `A, t ≠ 0` for
   **any** function `c` on permutations. The unit (mass) weights admit no log count at all.
3. `mergeFactor_one` — with the weight deformation `K = diag(1, q²)`
   (`WeightedPermutationCharacter`: one factor `1 + x^ℓ` per orbit of size `ℓ`, `x = q²`), the
   factor gained by merging two orbits is `1/2` at `x = 1`, whatever the sizes.
4. `mergeFactor_11_eq_12_iff`, `mergeFactor_11_eq_12_iff'` — away from that point the merge
   factor depends on the orbit sizes: `r(1,1) = r(1,2) ↔ x (x − 1)² = 0 ↔ x = 0 ∨ x = 1`.
   So the integer count is exactly a `q² = 1` phenomenon even on the weight deformation.

## What is NOT claimed

It does not derive **why** the mass channel uses unit weights; that is how
`m = m_e Vol lw / ħ_q²` is defined, and it stays open. The Hecke braiding deformation is not
touched (see the `WeightedPermutationCharacter` header). Nothing is evaluated at `q₀` and no
empirical number enters any statement.

## Base ring (§7c)

Items 2–4 are over a generic field `R` or a generic finite type. Item 1 is over `ℝ` because
`Real.log` is archimedean.

-- Ref: [macdonald1995] Ch. I §7, the Frobenius formula `p_μ = ∑_λ χ^λ_μ s_λ`.
-/

namespace QOU.MassTheory.BindingIntegerWeights

open Equiv Equiv.Perm

/-! ### 1. A `t^{c}` trace gives an integer log count -/

/-! ### 2. The unit (Gelfand) weights admit no log count -/

section Perm

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- **No permutation squares to a transposition.** `sign (σ * σ) = 1` while a transposition
has sign `-1`. -/
theorem no_square_root_of_swap {a b : α} (hab : a ≠ b) (σ : Perm α) : σ * σ ≠ swap a b := by
  intro h
  have hs := congrArg sign h
  rw [Perm.sign_mul, sign_swap hab, Int.units_mul_self] at hs
  exact (by decide : (1 : ℤˣ) ≠ -1) hs

/-- The number of square roots of `π`. At `q = 1` this is the Gelfand character
`∑_λ χ_λ(π)` of `Sₙ` (Frobenius–Schur, checked in the probe for `n ≤ 6`). -/
def sqrtCount (π : Perm α) : ℕ :=
  (Finset.univ.filter fun σ : Perm α => σ * σ = π).card

/-- **The Gelfand character vanishes on a transposition.** -/
theorem sqrtCount_swap_eq_zero {a b : α} (hab : a ≠ b) : sqrtCount (swap a b) = 0 := by
  unfold sqrtCount
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro σ _
  exact no_square_root_of_swap hab σ

/-- **The unit weights are not exponential in any count.** For every function `c` on
permutations (the closure component count in particular) and every `A, t ≠ 0`, the
square-root count is not `A · t^{c(π)}`. So the mass weights give no log count. -/
theorem sqrtCount_not_exponential {R : Type*} [CommRing R] [NoZeroDivisors R] {a b : α} (hab : a ≠ b)
    (c : Perm α → ℕ) {A t : R} (hA : A ≠ 0) (ht : t ≠ 0) :
    ¬ ∀ π : Perm α, (sqrtCount π : R) = A * t ^ c π := by
  intro h
  have h0 := h (swap a b)
  rw [sqrtCount_swap_eq_zero hab, Nat.cast_zero] at h0
  exact mul_ne_zero hA (pow_ne_zero _ ht) h0.symm

end Perm

/-! ### 3–4. The merge factor of the weight deformation -/

section Generic

variable {R : Type*} [CommRing R]

/-- Cross-multiplication for quotients by units in a commutative ring:
`a / b = c / d ↔ a d = c b` with `Ring.inverse` in place of division. -/
theorem mul_inverse_eq_mul_inverse_iff {a b c d : R} (hb : IsUnit b) (hd : IsUnit d) :
    a * Ring.inverse b = c * Ring.inverse d ↔ a * d = c * b := by
  have eb : Ring.inverse b * b = 1 := Ring.inverse_mul_cancel b hb
  have ed : Ring.inverse d * d = 1 := Ring.inverse_mul_cancel d hd
  constructor
  · intro h
    linear_combination (b * d) * h - (a * d) * eb + (c * b) * ed
  · intro h
    linear_combination (Ring.inverse b * Ring.inverse d) * h - (a * Ring.inverse b) * ed +
      (c * Ring.inverse d) * eb

/-- The factor gained when two orbits of sizes `a, b` merge, for the per-orbit weight
`1 + x^ℓ` of `WeightedPermutationCharacter` (`x = q²`). Over a field this is
`(1 + x^(a+b)) / ((1 + x^a)(1 + x^b))`; `Ring.inverse` is the inverse of a unit. -/
noncomputable def mergeFactor (x : R) (a b : ℕ) : R :=
  (1 + x ^ (a + b)) * Ring.inverse ((1 + x ^ a) * (1 + x ^ b))

/-- **At `x = 1` every merge costs a factor `1/2`**, whatever the orbit sizes
(`2` a unit). -/
theorem mergeFactor_one (h2 : IsUnit (2 : R)) (a b : ℕ) :
    mergeFactor (1 : R) a b = Ring.inverse 2 := by
  unfold mergeFactor
  simp only [one_pow]
  rw [show (1 : R) + 1 = 2 by norm_num, Ring.mul_inverse_rev]
  have e := Ring.mul_inverse_cancel (2 : R) h2
  linear_combination (Ring.inverse (2 : R)) * e

/-- **Away from `x = 1` the merge factor depends on the orbit sizes.**
`r(1,1) = r(1,2)` exactly when `x (x − 1)² = 0` (`1 + x`, `1 + x²` units). -/
theorem mergeFactor_11_eq_12_iff (x : R) (h1 : IsUnit (1 + x)) (h2 : IsUnit (1 + x ^ 2)) :
    mergeFactor x 1 1 = mergeFactor x 1 2 ↔ x * (x - 1) ^ 2 = 0 := by
  unfold mergeFactor
  rw [pow_one, mul_inverse_eq_mul_inverse_iff (h1.mul h1) (h1.mul h2)]
  constructor
  · intro h
    have h' : (1 + x) * (x * (x - 1) ^ 2) = 0 := by linear_combination (-1 : R) * h
    exact h1.mul_right_eq_zero.mp h'
  · intro h
    linear_combination (-(1 + x)) * h

/-- The same statement with the roots named: `r(1,1) = r(1,2) ↔ x = 0 ∨ x = 1`. -/
theorem mergeFactor_11_eq_12_iff' [NoZeroDivisors R] (x : R) (h1 : IsUnit (1 + x))
    (h2 : IsUnit (1 + x ^ 2)) :
    mergeFactor x 1 1 = mergeFactor x 1 2 ↔ x = 0 ∨ x = 1 := by
  rw [mergeFactor_11_eq_12_iff x h1 h2, mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero]

end Generic

end QOU.MassTheory.BindingIntegerWeights
