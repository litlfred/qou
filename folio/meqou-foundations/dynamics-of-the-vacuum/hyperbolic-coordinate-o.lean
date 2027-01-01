import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# QOU.QuantumObservableUniverses.HyperbolicCoordinate

The hyperbolic coordinate `o = (q² − 1)/(q² + 1)` on the split torus `G_m`,
stated over a generic field (`skills/local/qou-lean-rules.md` §7c): no real-only
construct occurs. It is a rational function of `Q = q²` (the Cayley coordinate),
and at real `q > 1` it equals `tanh (ln q)`; that real reading is a separate,
archimedean statement and is not made here.

LaTeX label: `def:hyperbolic-coordinate-o`

No measured value enters any statement.
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses

section Cayley

variable {K : Type*} [Field K]

/-- **The Cayley coordinate** `c(Q) = (Q − 1)/(Q + 1)` of `Q`. -/
def cayley (Q : K) : K := (Q - 1) / (Q + 1)

/-- **The hyperbolic coordinate** `o(q) = (q² − 1)/(q² + 1) = cayley (q²)`,
the Cayley coordinate of `Q = q²`. -/
def hyperbolicCoordinate (q : K) : K := cayley (q ^ 2)

/-- `o` unfolded: `o(q) = (q² − 1)/(q² + 1)`. -/
theorem hyperbolicCoordinate_eq (q : K) :
    hyperbolicCoordinate q = (q ^ 2 - 1) / (q ^ 2 + 1) := rfl

/-- **`o = h/[2]`** with `h = q − q⁻¹` and `[2] = q + q⁻¹`. -/
theorem hyperbolicCoordinate_eq_h_div_two {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    hyperbolicCoordinate q = (q - q⁻¹) / (q + q⁻¹) := by
  have h2 : q + q⁻¹ ≠ 0 := by
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
    rw [this]; exact div_ne_zero h1 hq
  rw [hyperbolicCoordinate_eq, div_eq_div_iff h1 h2]
  field_simp

/-- **Addition law, product form.** For `Q + 1 ≠ 0`, `Q' + 1 ≠ 0`, `QQ' + 1 ≠ 0`:
`c(QQ')·(1 + c(Q)c(Q')) = c(Q) + c(Q')`. -/
theorem cayley_mul_mul {Q Q' : K} (h : Q + 1 ≠ 0) (h' : Q' + 1 ≠ 0)
    (hQQ : Q * Q' + 1 ≠ 0) :
    cayley (Q * Q') * (1 + cayley Q * cayley Q') = cayley Q + cayley Q' := by
  unfold cayley
  field_simp
  ring

/-- **The hyperbolic formal group law**, quotient form: if `2 ≠ 0` then
`1 + o(q)o(q') ≠ 0` and `o(qq') = (o(q) + o(q'))/(1 + o(q)o(q'))`. The law is
`F(x, y) = (x + y)/(1 + xy)`; `o(1) = 0` is its identity. -/
theorem hyperbolicCoordinate_mul {q q' : K} (h2 : (2 : K) ≠ 0)
    (h : q ^ 2 + 1 ≠ 0) (h' : q' ^ 2 + 1 ≠ 0) (hqq : (q * q') ^ 2 + 1 ≠ 0) :
    hyperbolicCoordinate (q * q') =
      (hyperbolicCoordinate q + hyperbolicCoordinate q') /
        (1 + hyperbolicCoordinate q * hyperbolicCoordinate q') := by
  have hQQ : q ^ 2 * q' ^ 2 + 1 ≠ 0 := by
    have : (q * q') ^ 2 = q ^ 2 * q' ^ 2 := by ring
    rwa [this] at hqq
  have hden : 1 + hyperbolicCoordinate q * hyperbolicCoordinate q' ≠ 0 := by
    have e : 1 + hyperbolicCoordinate q * hyperbolicCoordinate q'
        = 2 * (q ^ 2 * q' ^ 2 + 1) / ((q ^ 2 + 1) * (q' ^ 2 + 1)) := by
      simp only [hyperbolicCoordinate_eq]
      field_simp
      ring
    rw [e]
    exact div_ne_zero (mul_ne_zero h2 hQQ) (mul_ne_zero h h')
  rw [eq_div_iff hden]
  have := cayley_mul_mul (K := K) (Q := q ^ 2) (Q' := q' ^ 2) h h' hQQ
  have e2 : (q * q') ^ 2 = q ^ 2 * q' ^ 2 := by ring
  simpa [hyperbolicCoordinate, e2] using this

/-- `o(1) = 0`: the classical point is the identity. -/
theorem hyperbolicCoordinate_one : hyperbolicCoordinate (1 : K) = 0 := by
  simp [hyperbolicCoordinate, cayley]

/-- **`(1 + o) = q²(1 − o)`**, i.e. `(1 + o)/(1 − o) = q²` where `1 − o ≠ 0`. -/
theorem one_add_eq_sq_mul_one_sub {q : K} (h : q ^ 2 + 1 ≠ 0) :
    1 + hyperbolicCoordinate q = q ^ 2 * (1 - hyperbolicCoordinate q) := by
  rw [hyperbolicCoordinate_eq]
  field_simp
  ring

/-- **`(1 + o)/(1 − o) = q²`**, quotient form, for `2 ≠ 0`. -/
theorem one_add_div_one_sub {q : K} (h2 : (2 : K) ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    (1 + hyperbolicCoordinate q) / (1 - hyperbolicCoordinate q) = q ^ 2 := by
  have hne : 1 - hyperbolicCoordinate q ≠ 0 := by
    have e : 1 - hyperbolicCoordinate q = 2 / (q ^ 2 + 1) := by
      rw [hyperbolicCoordinate_eq]; field_simp; ring
    rw [e]; exact div_ne_zero h2 h
  rw [div_eq_iff hne]
  exact one_add_eq_sq_mul_one_sub h

/-- **`1 + o = 2q/[2]`** with `[2] = q + q⁻¹`. -/
theorem one_add_eq {q : K} (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    1 + hyperbolicCoordinate q = 2 * q / (q + q⁻¹) := by
  have h2 : q + q⁻¹ ≠ 0 := by
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
    rw [this]; exact div_ne_zero h hq
  rw [hyperbolicCoordinate_eq, eq_div_iff h2]
  field_simp
  ring

/-- **`1 − o = 2/(q[2])`** with `[2] = q + q⁻¹`. -/
theorem one_sub_eq {q : K} (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    1 - hyperbolicCoordinate q = 2 / (q * (q + q⁻¹)) := by
  have h2 : q * (q + q⁻¹) ≠ 0 := by
    have : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp
    rw [this]; exact h
  rw [hyperbolicCoordinate_eq, eq_div_iff h2]
  field_simp
  ring

/-- **`z_D = q(1 + o)/2`** for the Markov parameter `z_D = q³/(q² + 1)` of convention D,
when `2 ≠ 0`. -/
theorem markovZ_eq_mul_one_add {q : K} (h2 : (2 : K) ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    q ^ 3 / (q ^ 2 + 1) = q * (1 + hyperbolicCoordinate q) / 2 := by
  rw [hyperbolicCoordinate_eq]
  field_simp
  ring

/-- **Bar-odd:** `o(q⁻¹) = −o(q)` for `q ≠ 0`, `q² + 1 ≠ 0`. -/
theorem hyperbolicCoordinate_inv {q : K} (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    hyperbolicCoordinate q⁻¹ = -hyperbolicCoordinate q := by
  have h' : q⁻¹ ^ 2 + 1 ≠ 0 := by
    have : q⁻¹ ^ 2 + 1 = (q ^ 2 + 1) / q ^ 2 := by field_simp; ring
    rw [this]; exact div_ne_zero h (pow_ne_zero 2 hq)
  rw [hyperbolicCoordinate_eq, hyperbolicCoordinate_eq, neg_div', div_eq_div_iff h' h]
  field_simp
  ring

/-- **Relation to the multiplicative coordinate.** With `s = 1 − Q⁻¹ = ℏ_{q²}`,
`o(q) = s/(2 − s)`; conversely `s = 2o/(1 + o)`. The change of coordinate
`s ↦ s/(2 − s)` carries `s + t − st` to `(x + y)/(1 + xy)`, and is invertible
as a power series exactly when `2` is invertible. -/
theorem hyperbolicCoordinate_eq_hbar_sq {q : K} (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    hyperbolicCoordinate q = (1 - (q ^ 2)⁻¹) / (2 - (1 - (q ^ 2)⁻¹)) := by
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have : (2 : K) - (1 - (q ^ 2)⁻¹) ≠ 0 := by
    have e : (2 : K) - (1 - (q ^ 2)⁻¹) = (q ^ 2 + 1) / q ^ 2 := by field_simp; ring_nf
    rw [e]; exact div_ne_zero h hq2
  rw [hyperbolicCoordinate_eq, div_eq_div_iff h this]
  field_simp
  ring

theorem hbar_sq_eq_two_mul_div {q : K} (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    1 - (q ^ 2)⁻¹ = 2 * hyperbolicCoordinate q / (1 + hyperbolicCoordinate q) := by
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have hne : 1 + hyperbolicCoordinate q ≠ 0 := by
    have e : 1 + hyperbolicCoordinate q = 2 * q ^ 2 / (q ^ 2 + 1) := by
      rw [hyperbolicCoordinate_eq]; field_simp; ring
    rw [e]; exact div_ne_zero (mul_ne_zero h2 hq2) h
  rw [eq_div_iff hne, hyperbolicCoordinate_eq]
  field_simp
  ring

end Cayley

end QOU.QuantumObservableUniverses
