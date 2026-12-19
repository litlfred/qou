import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Rat.Floor
import Mathlib.RingTheory.Coprime.Basic

/-!
# Beta systems: the common algebra of `Γ` values and Gauss sums

`Γ` at rational arguments (periods of Fermat curves) and Gauss sums (Frobenius eigenvalues on
the cohomology of the same Fermat curves, Weil 1952) obey the same formal relations:

* a **Beta law** `f a * f b = B(a, b) * f (a + b)` (Euler's Beta integral on one side, the
  Jacobi sum on the other);
* a **reflection law** `f a * f (-a) = ε(a)` with `ε` a known, "forced" factor
  (`π / sin(πa)` on one side, `χ(-1) · q` on the other).

This file isolates that algebra over an arbitrary commutative monoid, with no field and no
analysis, and proves the telescoping consequence that both sides share:

  `f a ^ n = (∏_{k=1}^{n-1} B(a, k a)) * f (n a)`.

It also defines the combinatorial *balance* condition on a `Γ` / Gauss monomial
`∏ f(a)^{m(a)}` (Koblitz–Ogus): the weight `t ↦ Σ_a m(a) ⟨t a⟩` is constant on the units
`t` modulo the level. It proves that the reflection monomial `[a] + [-a]` is balanced, which is
the combinatorial half of "every standard relation is a balanced relation".

Nothing here is transcendental. The two instances live in
`MathlibExt.GaussSumSpectralDual` (Gauss and Jacobi sums, finite fields) and
`QOU.Transcendental.Zeta.GammaGaussSpectralDual` (Euler's `Γ` and `B`).
-/

namespace BetaSystem

open Finset

variable {A : Type*} [AddMonoid A] {M : Type*} [CommMonoid M]

/-- **Telescoping of a Beta law.** If `f a * f (k • a) = B k * f ((k + 1) • a)` for every
`1 ≤ k < n`, then `f a ^ n = (∏_{k ∈ [1, n)} B k) * f (n • a)`.

This is the shared skeleton of `Γ(a)^n = Γ(na) ∏_{k=1}^{n-1} B(a, ka)` and of
`g(χ)^n = g(χ^n) ∏_{k=1}^{n-1} J(χ, χ^k)`. -/
theorem pow_eq_prod_mul (f : A → M) (a : A) (B : ℕ → M) (n : ℕ) (hn : 1 ≤ n)
    (h : ∀ k, 1 ≤ k → k < n → f a * f (k • a) = B k * f ((k + 1) • a)) :
    f a ^ n = (∏ k ∈ Ico 1 n, B k) * f (n • a) := by
  induction n, hn using Nat.le_induction with
  | base =>
    simp only [pow_one, Finset.Ico_self, Finset.prod_empty, one_mul]
    exact congrArg f (one_nsmul a).symm
  | succ n hn ih =>
    have ih' := ih (fun k hk hkn => h k hk (by omega))
    rw [pow_succ, ih', Finset.prod_Ico_succ_top hn, mul_assoc, mul_comm (f (n • a)) (f a),
      h n hn (by omega), ← mul_assoc]

/-! ## Balanced monomials -/

/-- A `Γ` / Gauss monomial `∏_a f(a)^{m(a)}`, recorded by its exponent function
`m : ℚ →₀ ℤ` (arguments are rationals, read modulo `1`). -/
abbrev Monomial := ℚ →₀ ℤ

/-- The **weight** of a monomial at the multiplier `t`: `w_m(t) = Σ_a m(a) · ⟨t a⟩`, where
`⟨x⟩ = x - ⌊x⌋` is the fractional part. On the Gauss side this is the Stickelberger exponent;
on the `Γ` side it is the Hodge type of the Fermat motive. -/
def weight (m : Monomial) (t : ℤ) : ℚ :=
  m.sum fun a k => (k : ℚ) * Int.fract ((t : ℚ) * a)

/-- A monomial is **balanced at level `N`** if its weight is the same for every multiplier `t`
coprime to `N` (Koblitz–Ogus). -/
def IsBalanced (N : ℕ) (m : Monomial) : Prop :=
  ∀ t : ℤ, IsCoprime t (N : ℤ) → weight m t = weight m 1

/-- `⟨x⟩ + ⟨-x⟩ = 1` when `x` is not an integer. -/
theorem fract_add_fract_neg {x : ℚ} (hx : Int.fract x ≠ 0) :
    Int.fract x + Int.fract (-x) = 1 := by
  rw [Int.fract_neg hx]; ring

/-- If `a = r / N` with `N ∤ r` and `t` is coprime to `N`, then `t a` is not an integer. -/
theorem fract_mul_ne_zero {N : ℕ} (hN : 0 < N) {r t : ℤ} (hr : ¬ (N : ℤ) ∣ r)
    (ht : IsCoprime t (N : ℤ)) : Int.fract ((t : ℚ) * ((r : ℚ) / N)) ≠ 0 := by
  intro h0
  rw [Int.fract_eq_iff] at h0
  obtain ⟨-, -, z, hz⟩ := h0
  have hNq : (N : ℚ) ≠ 0 := by exact_mod_cast hN.ne'
  have : (t * r : ℤ) = (N : ℤ) * z := by
    have h1 : (t : ℚ) * ((r : ℚ) / N) = z := by simpa using hz
    rw [mul_div_assoc', div_eq_iff hNq] at h1
    exact_mod_cast (by linarith : ((t : ℚ) * r) = N * z)
  have hdvd : (N : ℤ) ∣ t * r := ⟨z, this⟩
  exact hr (ht.symm.dvd_of_dvd_mul_left hdvd)

/-- **The reflection monomial is balanced.** For `a = r / N` with `N ∤ r`, the monomial
`[a] + [-a]` (that is, `f(a) f(-a)`, which `Γ` reflection and `g(χ) g(χ⁻¹) = χ(-1) q` both
evaluate to a forced factor) has weight `1` at every multiplier coprime to `N`. -/
theorem weight_reflection {N : ℕ} (hN : 0 < N) {r : ℤ} (hr : ¬ (N : ℤ) ∣ r) {t : ℤ}
    (ht : IsCoprime t (N : ℤ)) :
    weight (Finsupp.single ((r : ℚ) / N) 1 + Finsupp.single (-((r : ℚ) / N)) 1) t = 1 := by
  unfold weight
  rw [Finsupp.sum_add_index' (fun _ => by simp) (fun _ _ _ => by push_cast; ring),
    Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp)]
  push_cast
  rw [one_mul, one_mul, mul_neg]
  exact fract_add_fract_neg (fract_mul_ne_zero hN hr ht)

/-- Corollary: the reflection monomial is balanced at its level. -/
theorem isBalanced_reflection {N : ℕ} (hN : 0 < N) {r : ℤ} (hr : ¬ (N : ℤ) ∣ r) :
    IsBalanced N (Finsupp.single ((r : ℚ) / N) 1 + Finsupp.single (-((r : ℚ) / N)) 1) := by
  intro t ht
  rw [weight_reflection hN hr ht, weight_reflection hN hr isCoprime_one_left]

end BetaSystem
