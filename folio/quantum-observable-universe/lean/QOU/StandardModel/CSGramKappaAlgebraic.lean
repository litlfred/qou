import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import QOU.Core.RingInverse

/-!
# The Chern–Simons Gram ratio `κ` is algebraic: `π` cancels

Bean `qou-wkgp`. `def:cs-gram-determinant-ratio` defines `κ = det G^cl_CS / det G^q_CS`, the
ratio of the classical and `q`-deformed `2 × 2` Chern–Simons Gram matrices of the force-carrier
pair `T(2,9)`, `T(3,5)`. The entries (`fine-structure-data.md`,
`computations/meson_em_sinh_closed_form.py`) are, for a torus knot `T(m, n)`,

    G_ii = π²(m²−1)(n²−1)/(12 m n) + π² s²/(m n)²,   s = (m−1)(n−1)  (self-linking),
    G_12 = π² ℓ² / (m₁ n₁ m₂ n₂),                    ℓ = m₁ n₂ − m₂ n₁   (linking),

with the classical matrix at the integers `(2, 9, 3, 5)` and the `q`-deformed one at the quantum
integers `([2], [9], [3], [5])`. (The producer writes `|ℓ|`; only `ℓ²` enters, so the sign is
irrelevant.)

**Every entry is `π²` times a rational function of `(m₁, n₁, m₂, n₂)`.** So `π⁴` factors out
of both determinants and cancels in the ratio:

* `gram_eq_smul`: `G = p • A` with `p = π²` and `A` rational in the inputs.
* `kappa_p_free`: `det(p • A_cl) / det(p • A_q) = det A_cl / det A_q` for any `p ≠ 0`.
* `detA_classical`: `det A(2, 9, 3, 5) = 605/972`, so `det G^cl = (605/972) π⁴`, matching the
  recorded `60.630144…`.
* `kappa_eq`: `κ = (605/972) / det A([2], [9], [3], [5])`.

So `κ` is an **algebraic** quantity, a rational function of `q` evaluated at `q₀`. It needs no
`π`, no transcendental input and no Plancherel identification to be defined. The open question
of bean `qou-wkgp` is now only *why* this rational function has the value it has, i.e. whether
it equals some Hecke/Plancherel product. That identification remains unproved, and the fallback
for stating it is a hypothesis class at common `n = 3` with integer `S₃`-character exponents.

Algebraic over any commutative ring in which `2`, `3`, `5` and `p` are units; the `p` here is `π²`
in the application. No measured values.
-/

namespace QOU.StandardModel.CSGramKappa

open Matrix

variable {K : Type*} [CommRing K]

/-- The `π`-free part of the CS Gram matrix of a pair of torus knots `T(m₁,n₁)`, `T(m₂,n₂)`
(`x / y` is `x * Ring.inverse y`). -/
noncomputable def gramA (m₁ n₁ m₂ n₂ : K) : Matrix (Fin 2) (Fin 2) K :=
  !![(m₁ ^ 2 - 1) * (n₁ ^ 2 - 1) * Ring.inverse (12 * m₁ * n₁)
        + ((m₁ - 1) * (n₁ - 1)) ^ 2 * Ring.inverse ((m₁ * n₁) ^ 2),
     (m₁ * n₂ - m₂ * n₁) ^ 2 * Ring.inverse (m₁ * n₁ * m₂ * n₂);
     (m₁ * n₂ - m₂ * n₁) ^ 2 * Ring.inverse (m₁ * n₁ * m₂ * n₂),
     (m₂ ^ 2 - 1) * (n₂ ^ 2 - 1) * Ring.inverse (12 * m₂ * n₂)
        + ((m₂ - 1) * (n₂ - 1)) ^ 2 * Ring.inverse ((m₂ * n₂) ^ 2)]

/-- The CS Gram matrix as the corpus defines it, with `p = π²`. -/
noncomputable def gramCS (p m₁ n₁ m₂ n₂ : K) : Matrix (Fin 2) (Fin 2) K :=
  !![p * (m₁ ^ 2 - 1) * (n₁ ^ 2 - 1) * Ring.inverse (12 * m₁ * n₁)
        + p * ((m₁ - 1) * (n₁ - 1)) ^ 2 * Ring.inverse ((m₁ * n₁) ^ 2),
     p * (m₁ * n₂ - m₂ * n₁) ^ 2 * Ring.inverse (m₁ * n₁ * m₂ * n₂);
     p * (m₁ * n₂ - m₂ * n₁) ^ 2 * Ring.inverse (m₁ * n₁ * m₂ * n₂),
     p * (m₂ ^ 2 - 1) * (n₂ ^ 2 - 1) * Ring.inverse (12 * m₂ * n₂)
        + p * ((m₂ - 1) * (n₂ - 1)) ^ 2 * Ring.inverse ((m₂ * n₂) ^ 2)]

/-- **`G = π² · A`.** -/
theorem gram_eq_smul (p m₁ n₁ m₂ n₂ : K) : gramCS p m₁ n₁ m₂ n₂ = p • gramA m₁ n₁ m₂ n₂ := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gramCS, gramA] <;> ring

/-- **`π` cancels in the ratio.** -/
theorem kappa_p_free (p a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ : K) (hp : IsUnit p) :
    (gramCS p a₁ b₁ c₁ d₁).det * Ring.inverse (gramCS p a₂ b₂ c₂ d₂).det =
      (gramA a₁ b₁ c₁ d₁).det * Ring.inverse (gramA a₂ b₂ c₂ d₂).det := by
  rw [gram_eq_smul, gram_eq_smul, det_smul, det_smul, Fintype.card_fin, Ring.mul_inverse_rev]
  linear_combination (gramA a₁ b₁ c₁ d₁).det * Ring.inverse (gramA a₂ b₂ c₂ d₂).det
    * Ring.mul_inverse_cancel _ (hp.pow 2)

/-- **The classical determinant:** `det A(2, 9, 3, 5) = 605/972`, whenever `2`, `3`, `5` are
units (always, over a field of characteristic zero). -/
theorem detA_classical (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K)) :
    (gramA (2 : K) 9 3 5).det = 605 * Ring.inverse 972 := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e5 := Ring.mul_inverse_cancel _ h5
  set i2 := Ring.inverse (2 : K)
  set i3 := Ring.inverse (3 : K)
  set i5 := Ring.inverse (5 : K)
  clear_value i2 i3 i5
  rw [det_fin_two]
  simp only [gramA, of_apply, cons_val', cons_val_zero, cons_val_one, empty_val',
    cons_val_fin_one]
  rw [QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (a := (12 : K) * 2 * 9) (b := i2 ^ 3 * i3 ^ 3) (by
      linear_combination (27*i3^3*(4*i2^2 +
        2*i2 +
        1)) * e2 +
        (9*i3^2 +
        3*i3 +
        1) * e3),
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (a := ((2 : K) * 9) ^ 2) (b := i2 ^ 2 * i3 ^ 4) (by
      linear_combination (81*i3^4*(2*i2 +
        1)) * e2 +
        ((3*i3 +
        1)*(9*i3^2 +
        1)) * e3),
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (a := (2 : K) * 9 * 3 * 5) (b := i2 * i3 ^ 3 * i5) (by
      linear_combination (135*i3^3*i5) * e2 +
        (5*i5*(9*i3^2 +
        3*i3 +
        1)) * e3 +
        (1) * e5),
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (a := (12 : K) * 3 * 5) (b := i2 ^ 2 * i3 ^ 2 * i5) (by
      linear_combination (45*i3^2*i5*(2*i2 +
        1)) * e2 +
        (5*i5*(3*i3 +
        1)) * e3 +
        (1) * e5),
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (a := ((3 : K) * 5) ^ 2) (b := i3 ^ 2 * i5 ^ 2) (by
      linear_combination (25*i5^2*(3*i3 +
        1)) * e3 +
        (5*i5 +
        1) * e5),
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (a := (972 : K)) (b := i2 ^ 2 * i3 ^ 5) (by
      linear_combination (243*i3^5*(2*i2 +
        1)) * e2 +
        (81*i3^4 +
        27*i3^3 +
        9*i3^2 +
        3*i3 +
        1) * e3)]
  linear_combination (i2^2*i3^5*(317700*i2^2*i3*i5^2 - 12288*i2^2*i3*i5 - 30720*i2^2*i5^2
      + 2420*i2^2 + 158850*i2*i3*i5^2 - 15360*i2*i5^2 + 1210*i2 + 79425*i3*i5^2 + 605)) * e2
    + (-40*i2^5*i3^5*(1536*i5^2 + 1152*i5 - 121)) * e3 + (-24*i2^5*i3^6*(3759*i5 - 605)) * e5

/-- **`κ` as a rational function of the quantum integers.** With `p = π²` a unit, the CS Gram
ratio of `def:cs-gram-determinant-ratio` is `(605/972) / det A([2], [9], [3], [5])`. -/
theorem kappa_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K))
    (p q2 q9 q3 q5 : K) (hp : IsUnit p) :
    (gramCS p 2 9 3 5).det * Ring.inverse (gramCS p q2 q9 q3 q5).det =
      (605 * Ring.inverse 972) * Ring.inverse (gramA q2 q9 q3 q5).det := by
  rw [kappa_p_free p _ _ _ _ _ _ _ _ hp, detA_classical h2 h3 h5]

end QOU.StandardModel.CSGramKappa
