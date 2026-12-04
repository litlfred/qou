import Mathlib.NumberTheory.Bernoulli
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import MathlibExt.DividedPowerHurwitzRing

/-!
# The `q`-involution gives the trivial zeros, and only those

This file answers the question of whether the functional equation `s ↦ 1 − s` of `ζ` comes
from the `q`-involution `q ↦ q⁻¹`. Write `q = e^h`, so the involution is `h ↦ −h`. The answer
is **half of it**. The involution gives the parity half: the trivial zeros `ζ(−2m) = 0`,
equivalently `B_{2m+1} = 0` for `m ≥ 1`. The other half, `ζ(1 − 2m) ↔ ζ(2m)`, cannot come
from `h ↦ −h`. The values `ζ(2m)` never occur in the `h`-adic jet at `q = 1`, and relating
them to `ζ(1 − 2m)` needs a formal period `P` (`P = 2πi` under evaluation).

## The `h`-adic jet and the involution

For `k ≥ 0` the negative-index polylogarithm `Li_{−k}(q) = Σ_{n ≥ 1} n^k qⁿ` is a rational
function of `q`. In `q = e^h` its expansion at `h = 0` is
`Li_{−k}(e^h) = k! (−h)^{−k−1} + Σ_{n ≥ 0} ζ(−k−n) hⁿ / n!`.
The `q`-involution acts on these rational functions as follows.

* **`k = 0`:** `Li₀(q⁻¹) + Li₀(q) = −1` (`li0_bar_add`). The defect `−1` is the only
  constant that survives.
* **`k ≥ 1`:** `Li_{−k}(q⁻¹) = (−1)^{k+1} Li_{−k}(q)` (Eulerian palindromy, in
  `MathlibExt.Polylog.Formal`). It follows from `k = 0` by applying `(q d/dq)^k = (d/dh)^k`,
  which anticommutes with `h ↦ −h` and kills the constant `−1`.

In the `h`-adic variable, the `k = 0` statement is an identity of power series. Let
`B(h) = Σ B'_n hⁿ / n! = h eʰ / (eʰ − 1) = −h · Li₀(e^h)`. Then
`B(−h) = B(h) − h` (`bar_bernoulli'Series`). Comparing odd coefficients gives
`B'_{2m+1} = 0` for `m ≥ 1` (`bernoulli'_odd_eq_zero_of_bar`). Through
`ζ(−j) = −B'_{j+1}/(j+1)` that is exactly `ζ(−2m) = 0`; the bridge is in
`QOU.Transcendental.Zeta.IntegerFunctionalEquation`. The coefficient at `h¹` is the defect
`−1`, which gives `B'_1 = 1/2`, i.e. `ζ(0) = −1/2`.

## What the involution cannot see

`h ↦ −h` is `τ ↦ −τ` on the upper half plane, an element of determinant `−1` in `GL₂(ℤ)`. It
fixes both cusps `q = 0` and `q = 1`. The relation `ζ(1 − 2m) ↔ ζ(2m)` instead uses `S`,
which swaps the cusps (Lipschitz's formula / the Eisenstein series `G_{2m}`). Its algebraic
shadow is the formal-period identity `formalZetaEven_eq` below: with an indeterminate period
`P`, the formal even value `−B_{2m} P^{2m} / (2 (2m)!)` equals
`ζ(1−2m) · P^{2m} / (2 (2m−1)!)`. Over `ℚ` this is a definition-level rewriting. Its content
is the bridge theorem `riemannZeta_two_mul_eq_formalPeriod`, which shows that Mathlib's
analytic `ζ(2m)` is this formal value at `P = 2πi`.

Sorry-free, axiom-free, no analysis.
-/

namespace QOU.Infra.ZetaInvolutionParity

open PowerSeries Nat

/-- **`k = 0` defect of the `q`-involution.** `Li₀(q) = q/(1−q)` satisfies
`Li₀(q⁻¹) + Li₀(q) = −1` in any commutative ring, for a unit `q` with `1 − q` a unit (over a
field: `q ≠ 0, 1`). The division is `Ring.inverse`. -/
theorem li0_bar_add {K : Type*} [CommRing K] (q : Kˣ) (h1 : IsUnit (1 - (q : K))) :
    ((q⁻¹ : Kˣ) : K) * Ring.inverse (1 - ((q⁻¹ : Kˣ) : K)) +
      (q : K) * Ring.inverse (1 - (q : K)) = -1 := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  have e : (1 : K) - ((q⁻¹ : Kˣ) : K) = -(1 - (q : K)) * ((q⁻¹ : Kˣ) : K) := by
    linear_combination -hq
  have hu : IsUnit (1 - ((q⁻¹ : Kˣ) : K)) := by
    rw [e]; exact h1.neg.mul q⁻¹.isUnit
  have ha := Ring.mul_inverse_cancel _ hu
  have hb := Ring.mul_inverse_cancel _ h1
  generalize Ring.inverse (1 - ((q⁻¹ : Kˣ) : K)) = a at ha ⊢
  generalize Ring.inverse (1 - (q : K)) = b at hb ⊢
  generalize ((q⁻¹ : Kˣ) : K) = w at ha hq ⊢
  linear_combination (-a * b * w * q + a * b * w - a * w - b * q - 1) * ha +
    (a * (w - 1) * (a * w + 1)) * hb + (-a * b) * hq

/-- The exponential generating series `B(h) = Σ B'_n hⁿ/n! = h eʰ/(eʰ − 1)` over `ℚ`. -/
noncomputable def bernoulli'Series : ℚ⟦X⟧ := mk fun n => bernoulli' n / (n ! : ℚ)

theorem bernoulli'Series_mul : bernoulli'Series * (exp ℚ - 1) = X * exp ℚ := by
  simpa [bernoulli'PowerSeries, bernoulli'Series] using bernoulli'PowerSeries_mul_exp_sub_one ℚ

theorem exp_sub_one_ne_zero : (exp ℚ - 1 : ℚ⟦X⟧) ≠ 0 := by
  intro h
  have := congrArg (coeff 1) h
  simp at this

/-- **The `q`-involution in the `h`-adic variable.** `h ↦ −h` (`evalNegHom`) sends
`B(h) = −h · Li₀(eʰ)` to `B(h) − h`. This is `Li₀(q⁻¹) + Li₀(q) = −1` multiplied by `h`. -/
theorem bar_bernoulli'Series : evalNegHom bernoulli'Series = bernoulli'Series - X := by
  set B := bernoulli'Series
  have h : B * (exp ℚ - 1) = X * exp ℚ := bernoulli'Series_mul
  -- apply `h ↦ −h` to `h`, then multiply by `eʰ`
  have hneg : evalNegHom B * (exp ℚ - 1) = X := by
    have e := congrArg (fun F => evalNegHom F * exp ℚ) h
    simp only [map_mul, map_sub, map_one] at e
    have hx : evalNegHom (X : ℚ⟦X⟧) = -X := by simp [evalNegHom]
    rw [hx] at e
    have he : evalNegHom (exp ℚ) * exp ℚ = 1 := by
      rw [mul_comm]; exact exp_mul_exp_neg_eq_one
    have : evalNegHom B * (exp ℚ - 1) = -(evalNegHom B * (evalNegHom (exp ℚ) - 1) * exp ℚ) := by
      linear_combination (evalNegHom B) * he
    rw [this, e]
    linear_combination X * he
  have : (evalNegHom B - (B - X)) * (exp ℚ - 1) = 0 := by
    linear_combination hneg - h
  have key : evalNegHom B - (B - X) = 0 :=
    (mul_eq_zero.mp this).resolve_right exp_sub_one_ne_zero
  exact sub_eq_zero.mp key

/-- **Odd Bernoulli numbers vanish, from the `q`-involution.** Comparing the coefficient of
`hⁿ`, `n` odd, `n > 1`, in `B(−h) = B(h) − h` gives `−B'_n = B'_n`. -/
theorem bernoulli'_odd_eq_zero_of_bar {n : ℕ} (hodd : Odd n) (h1 : 1 < n) :
    bernoulli' n = 0 := by
  have e := congrArg (coeff n) bar_bernoulli'Series
  have hn1 : n ≠ 1 := by omega
  simp only [evalNegHom, rescale, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, coeff_mk,
    bernoulli'Series, map_sub, coeff_X, hn1, if_false, sub_zero, hodd.neg_one_pow] at e
  have hf : (n ! : ℚ) ≠ 0 := by exact_mod_cast factorial_ne_zero n
  have : bernoulli' n / (n ! : ℚ) = 0 := by linarith
  rcases div_eq_zero_iff.mp this with h | h
  · exact h
  · exact absurd h hf

/-- **The defect gives `B'₁ = 1/2`** (equivalently `ζ(0) = −1/2`): the coefficient of `h¹` in
`B(−h) = B(h) − h` reads `−B'₁ = B'₁ − 1`. -/
theorem bernoulli'_one_of_bar : bernoulli' 1 = 1 / 2 := by
  have e := congrArg (coeff 1) bar_bernoulli'Series
  simp only [evalNegHom, rescale, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, coeff_mk,
    bernoulli'Series, map_sub, coeff_X, if_true, pow_one, factorial_one, cast_one,
    div_one] at e
  linarith

/-! ## Denominator-free form: the divided-power (Hurwitz) series

`B(h) = Σ B'_n γ_n(h)` in the Hurwitz ring of divided-power series, with no factorial
inverted: the coefficient of `γ_n = hⁿ/n!` is `B'_n` itself. The involution `h ↦ −h` acts by
`γ_n ↦ (−1)ⁿ γ_n`, and the identity `B(−h) = B(h) − h` (`bar_bernoulli'Series`) reads
coefficientwise `(−1)ⁿ B'_n = B'_n − [n = 1]`, which is `B(−h) = B(h) − γ₁` there. The `ℚ⟦X⟧`
form above is kept as the comparison bridge. -/

open MathlibExt.DividedPowerHurwitzRing in
/-- `B(h) = Σ B'_n γ_n(h)` as a divided-power series over `ℚ`. -/
def bernoulli'Hurwitz : HurwitzSeries ℚ := ⟨fun n => bernoulli' n⟩

open MathlibExt.DividedPowerHurwitzRing in
/-- **The `q`-involution, denominator-free.** In the divided-power basis,
`B(−h) = B(h) − γ₁(h)`: the coefficient of `γ_n` on the left is `(−1)ⁿ B'_n`. -/
theorem bar_bernoulli'Hurwitz (n : ℕ) :
    (-1 : ℚ) ^ n * bernoulli'Hurwitz.coeff n =
      (bernoulli'Hurwitz - HurwitzSeries.dpGamma 1).coeff n := by
  show (-1 : ℚ) ^ n * bernoulli' n = bernoulli' n - (HurwitzSeries.dpGamma 1 : HurwitzSeries ℚ).coeff n
  rw [HurwitzSeries.coeff_dpGamma]
  rcases Nat.even_or_odd n with he | ho
  · have hn : n ≠ 1 := by rintro rfl; exact Nat.not_even_one he
    rw [he.neg_one_pow, if_neg hn]; ring
  · rw [ho.neg_one_pow]
    by_cases hn : n = 1
    · subst hn; rw [if_pos rfl, bernoulli'_one_of_bar]; norm_num
    · rw [if_neg hn, bernoulli'_odd_eq_zero_of_bar ho (by obtain ⟨k, rfl⟩ := ho; omega)]; ring

/-! ## The other half needs a period -/

/-- The formal value `ζ(1 − 2m) = −B_{2m}/(2m)` (a rational number). -/
def zetaOneSubTwoMul (m : ℕ) : ℚ := -bernoulli (2 * m) / (2 * m)

/-- The formal even value with an indeterminate period `P` (standing for `2πi`):
`ζ_P(2m) = −B_{2m} P^{2m} / (2 · (2m)!)`. -/
def formalZetaEven {A : Type*} [CommRing A] [Algebra ℚ A] (P : A) (m : ℕ) : A :=
  algebraMap ℚ A (-bernoulli (2 * m) / (2 * (2 * m)! : ℚ)) * P ^ (2 * m)

/-- **The integer functional equation in formal-period form.** For `m ≥ 1`,
`ζ_P(2m) = ζ(1 − 2m) · P^{2m} / (2 (2m−1)!)`. -/
theorem formalZetaEven_eq {A : Type*} [CommRing A] [Algebra ℚ A] (P : A) (n : ℕ) :
    formalZetaEven P (n + 1) =
      algebraMap ℚ A (zetaOneSubTwoMul (n + 1) / (2 * (2 * n + 1)! : ℚ)) * P ^ (2 * (n + 1)) := by
  unfold formalZetaEven zetaOneSubTwoMul
  congr 2
  have h2 : 2 * (n + 1) = (2 * n + 1) + 1 := by ring
  rw [h2, factorial_succ]
  push_cast
  rw [div_div]
  congr 1
  ring

end QOU.Infra.ZetaInvolutionParity
