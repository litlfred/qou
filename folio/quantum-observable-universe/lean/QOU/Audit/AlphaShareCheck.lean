import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Audit: the "6j share" reading of `1/(q[9][10])` (2027-01-02)

Research check of four claims about the bare coupling `1/(q[9]_q[10]_q)`. No page, number,
label or definition is changed by this file, and no measured value enters it.

Setting: a commutative ring `R`, the loop value `δ`, and the quantum integers `[n]` given by the
three-term rule `[0] = 0`, `[1] = 1`, `[n+2] = δ[n+1] − [n]`. With a unit `q` (inverse `qi`) and
`δ = q + qi` these are the usual balanced quantum integers. Everything is ring-first: a share
`p` of a whole `N` is written `N * p = w`, never as a fraction.

* `qint_add`, `hopf_step`, `sum_even`: `[2] + [4] + … + [2n] = [n][n+1]` for every `n`, over any
  commutative ring and any `δ` (main already has this as `VacuumStrip.hopf_sum` and
  `MathlibExt.QuantumSixJ.VacuumTriangle.sum_even`; it is re-proved here only so that this file
  imports Mathlib alone).
* `letter_share`: the product of the channel share and the letter share is the letter's share of
  the whole, `N * (pV * pl) = qi`, with no unit needed (the `[2]` cancels because it is
  never divided by).
* `bar_qint`, `bar_letter_share`, `no_invariant_rule_picks`, `laurent_letters_differ`: the bar
  involution `q ↦ qi` fixes every `[n]` and exchanges the two letter shares, so no bar-invariant
  rule can pick the `qi` letter; in `ℤ[T, T⁻¹]` the two readings are different elements.
* `jackson_force_coeff`, `force_potential_ratio`: under the forward q-step derivative the force
  coefficient is `qi` times the potential coefficient, whatever the potential coefficient is.
-/

namespace QOU.Audit.AlphaShareCheck

open Finset

variable {R : Type*} [CommRing R]

/-- The quantum integer `[n]` by the three-term rule with loop value `δ`. -/
def qint (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qint δ (n + 1) - qint δ n

@[simp] theorem qint_zero (δ : R) : qint δ 0 = 0 := rfl
@[simp] theorem qint_one (δ : R) : qint δ 1 = 1 := rfl
theorem qint_succ_succ (δ : R) (n : ℕ) :
    qint δ (n + 2) = δ * qint δ (n + 1) - qint δ n := rfl

/-- The addition rule `[a + b + 1] = [a + 1][b + 1] − [a][b]`. -/
theorem qint_add (δ : R) : ∀ a b : ℕ,
    qint δ (a + b + 1) = qint δ (a + 1) * qint δ (b + 1) - qint δ a * qint δ b
  | 0, b => by simp
  | 1, b => by
      have h := qint_succ_succ δ b
      have e : 1 + b + 1 = b + 2 := by omega
      rw [e, h, qint_succ_succ δ 0]; simp
  | a + 2, b => by
      have h0 := qint_add δ a b
      have h1 := qint_add δ (a + 1) b
      have r1 := qint_succ_succ δ (a + b + 1)
      have r2 := qint_succ_succ δ (a + 1)
      have r3 := qint_succ_succ δ a
      have e1 : a + 2 + b + 1 = a + b + 1 + 2 := by omega
      have e2 : a + b + 1 + 1 = a + 1 + b + 1 := by omega
      have e3 : a + 2 + 1 = a + 1 + 2 := by omega
      rw [e1, r1, e2, h1, h0, e3, r2]
      rw [show a + 1 + 1 = a + 2 from rfl, r3]
      ring

/-- The telescoping step `[2(n+1)] = [n+1][n+2] − [n][n+1]`. -/
theorem hopf_step (δ : R) (n : ℕ) :
    qint δ (2 * n + 2) = qint δ (n + 1) * qint δ (n + 2) - qint δ n * qint δ (n + 1) := by
  have h := qint_add δ (n + 1) n
  have e : n + 1 + n + 1 = 2 * n + 2 := by omega
  rw [e] at h
  rw [h]; ring

/-- **The channel sum.** `[2] + [4] + … + [2n] = [n][n+1]`, every `n`, any `δ`. -/
theorem sum_even (δ : R) (n : ℕ) :
    ∑ k ∈ range n, qint δ (2 * k + 2) = qint δ n * qint δ (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [sum_range_succ, ih, hopf_step]
      ring

/-- The shares of the `n` channels add up to one: if `N * p k = [2k+2]` for each channel,
then `N * Σ p k = N`, with `N = [n][n+1]`. -/
theorem channel_shares_sum (δ : R) (n : ℕ) (p : ℕ → R)
    (hp : ∀ k ∈ range n, qint δ n * qint δ (n + 1) * p k = qint δ (2 * k + 2)) :
    qint δ n * qint δ (n + 1) * ∑ k ∈ range n, p k = qint δ n * qint δ (n + 1) := by
  rw [mul_sum]
  conv_rhs => rw [← sum_even δ n]
  exact sum_congr rfl hp

/-- **The cancellation, ring-first.** If the channel V has the share `pV` of the whole
(`N * pV = [2]`) and the letter of weight `qi` has the share `pl` of V (`[2] * pl = qi`), then the
product is the letter's share of the whole: `N * (pV * pl) = qi`. No unit is needed. -/
theorem letter_share (N two qi pV pl : R) (hV : N * pV = two) (hl : two * pl = qi) :
    N * (pV * pl) = qi := by
  rw [← mul_assoc, hV, hl]

/-- The two letter shares of V add up to the share of V: `[2] (p₋ + p₊) = qi + q = [2]`. -/
theorem letter_shares_sum (q qi pm pp : R) (hm : (q + qi) * pm = qi) (hp : (q + qi) * pp = q) :
    (q + qi) * (pm + pp) = q + qi := by
  rw [mul_add, hm, hp]; ring

/-! ### The bar involution -/

/-- A ring endomorphism that fixes `δ` fixes every `[n]`. -/
theorem bar_qint (σ : R →+* R) (δ : R) (hδ : σ δ = δ) : ∀ n, σ (qint δ n) = qint δ n
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
      rw [qint_succ_succ, map_sub, map_mul, hδ, bar_qint σ δ hδ (n + 1), bar_qint σ δ hδ n]

/-- **Bar exchanges the two readings.** If `σ` swaps `q` and `qi`, then `σ` fixes
`N = [n][n+1]` (with `δ = q + qi`), and it sends a solution of `N p = qi` (the `qi` letter) to a
solution of `N p = q` (the `q` letter). -/
theorem bar_letter_share (σ : R →+* R) (q qi : R) (hq : σ q = qi) (hqi : σ qi = q)
    (n : ℕ) (p : R) (h : qint (q + qi) n * qint (q + qi) (n + 1) * p = qi) :
    qint (q + qi) n * qint (q + qi) (n + 1) * σ p = q := by
  have hδ : σ (q + qi) = q + qi := by rw [map_add, hq, hqi, add_comm]
  have := congrArg σ h
  rw [map_mul, map_mul, bar_qint σ _ hδ, bar_qint σ _ hδ, hqi] at this
  exact this

/-- **No bar-invariant rule picks a letter.** If a property `P` of elements of `R` is unchanged
by `σ`, and `σ` swaps `q` and `qi`, then `P q ↔ P qi`. -/
theorem no_invariant_rule_picks (σ : R →+* R) (q qi : R) (hq : σ q = qi)
    (P : R → Prop) (hP : ∀ x, P (σ x) ↔ P x) : P q ↔ P qi := by
  rw [← hq, hP]

/-- The two letter weights of the pivotal map `−diag(qi, q)`, as a function on the two letters. -/
def letterWeight (q qi : R) : Fin 2 → R := ![qi, q]

/-- Bar relabels the letters: `σ (w i) = w (swap i)`. Choosing "the vacuum doublet" still has to
choose one of the two letters, and bar carries each choice to the other. -/
theorem bar_relabels (σ : R →+* R) (q qi : R) (hq : σ q = qi) (hqi : σ qi = q) (i : Fin 2) :
    σ (letterWeight q qi i) = letterWeight q qi (Equiv.swap 0 1 i) := by
  fin_cases i <;> simp [letterWeight, hq, hqi]

/-! ### The choice is real: the Laurent model -/

open LaurentPolynomial in
/-- In `ℤ[T, T⁻¹]` with `q = T` and `qi = T⁻¹`, `invert` is a ring automorphism swapping them. -/
theorem laurent_bar :
    (invert (T 1 : ℤ[T;T⁻¹]) = T (-1)) ∧ (invert (T (-1) : ℤ[T;T⁻¹]) = T 1) := by
  constructor <;> simp [invert_T]

open LaurentPolynomial in
theorem laurent_q_ne_qi : (T 1 : ℤ[T;T⁻¹]) ≠ T (-1) := by
  intro h
  unfold T at h
  have := AddMonoidAlgebra.single_left_injective (one_ne_zero (α := ℤ)) h
  omega

open LaurentPolynomial in
/-- **The two readings differ.** In `ℤ[T, T⁻¹]`, a share of the `qi` letter and a share of the `q`
letter of the same whole `N` are different elements. -/
theorem laurent_letters_differ (N pm pp : ℤ[T;T⁻¹]) (hm : N * pm = T (-1)) (hp : N * pp = T 1) :
    pm ≠ pp := by
  intro h
  rw [h] at hm
  exact laurent_q_ne_qi (hp.symm.trans hm)

/-! ### Force and potential under the q-step derivative -/

/-- **The forward q-step derivative of a potential `a/r`.** With `qi = q⁻¹`, `ri = r⁻¹` and
`c = (q − 1)⁻¹` (all cleared), `(a·qi·ri − a·ri)·c·ri = −(qi·a)·ri²`. So the force coefficient is
`qi·a`, for every potential coefficient `a`. -/
theorem jackson_force_coeff (q qi c ri a : R) (hq : q * qi = 1) (hc : c * (q - 1) = 1) :
    (a * (qi * ri) - a * ri) * c * ri = -(qi * a) * ri ^ 2 := by
  linear_combination (-(a * qi * ri ^ 2)) * hc + (a * c * ri ^ 2) * hq

/-- **The ratio of force to potential does not depend on where `qi` sits.** Whether the potential
coefficient is `A` (the earlier reading) or `qi·A` (the letter-share reading), the force
coefficient is `qi` times it. They agree with the potential coefficient only if `(qi − 1)·a = 0`. -/
theorem force_potential_ratio (q qi c ri A : R) (hq : q * qi = 1) (hc : c * (q - 1) = 1) :
    ((A * (qi * ri) - A * ri) * c * ri = -(qi * A) * ri ^ 2) ∧
    (((qi * A) * (qi * ri) - (qi * A) * ri) * c * ri = -(qi * (qi * A)) * ri ^ 2) :=
  ⟨jackson_force_coeff q qi c ri A hq hc, jackson_force_coeff q qi c ri (qi * A) hq hc⟩

end QOU.Audit.AlphaShareCheck
