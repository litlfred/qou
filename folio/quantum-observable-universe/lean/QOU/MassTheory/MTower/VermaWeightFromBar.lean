import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The Verma weight of the radial slot is forced by bar covariance

The radial form of the mass slot (`prop:mtower-verma-origin`) sums one function over the levels
`K_m = q^{−(2m+1)}`, which are the `K`-weights `q^{λ − 2m}` of the lowering ladder of highest weight
`λ = −1` (the Verma module `M(−ρ)`). Read module-free, a highest weight `λ ∈ ℤ` and its lowering
ladder `λ − 2m`, `m ∈ ℕ`, give the level sum `Σ_m q^{n(λ−2m)}`, whose closed form `S_n(λ)` satisfies
`(q^n − q^{−n}) S_n(λ) = q^{n(λ+1)}`. With `h = q − q⁻¹` the slot coefficient is `c_n(λ) = h S_n(λ)`.

This file shows that premise `P_f` (each `c_n` invariant under the bar involution `q ↦ q⁻¹`)
singles out `λ = −1`. The bar image of `c_n(λ)` is the solution of the barred equation, which is the
same equation with `q^{n(λ+1)}` replaced by `q^{−n(λ+1)}`. So `P_f` at index `n` holds iff
`q^{n(λ+1)} = q^{−n(λ+1)}`, and at `n = 1` this says `q^{2(λ+1)} = 1`. When `q` has no torsion
(`q^k = 1` only for `k = 0`, the generic case), the only solution is `λ = −1`.

So the Verma reading of the radial form is not an extra input: among all lowering ladders, the one
whose slot satisfies `P_f` is the `M(−ρ)` ladder. Over a commutative ring, with `q` a unit; no
division.

## Results
* `bar_coeff_eq_iff`: for a unit `D = q^n − q^{−n}`, the coefficient `c` with `D c = h q^a` and its bar
  image `c'` with `D c' = h q^{−a}` agree iff `h q^a = h q^{−a}`.
* `weight_eq_neg_one_of_bar`: if `q^{2(λ+1)} = 1` and `q` has no torsion, then `λ = −1`.
* `bar_covariant_iff`: `P_f` at index `1`, for a non-zero-divisor `h`, holds iff `λ = −1`.
-/

namespace QOU.MassTheory.MTower.VermaWeight

variable {R : Type*} [CommRing R]

/-- Two solutions of `D c = u`, `D c' = u'` with `D` a unit agree iff `u = u'`. -/
theorem bar_coeff_eq_iff (D c c' u u' : R) (hD : IsUnit D) (hc : D * c = u)
    (hc' : D * c' = u') : c = c' ↔ u = u' := by
  constructor
  · rintro rfl; rw [← hc, ← hc']
  · intro hu
    obtain ⟨d, rfl⟩ := hD
    have : (d : R) * (c - c') = 0 := by linear_combination hc - hc' + hu
    have h0 : c - c' = 0 := by
      have := congrArg (fun t => (↑d⁻¹ : R) * t) this
      simpa [← mul_assoc] using this
    exact sub_eq_zero.mp h0

/-- With no torsion, `q^{2(λ+1)} = 1` forces `λ = −1`. -/
theorem weight_eq_neg_one_of_bar (q : Rˣ) (hfree : ∀ k : ℤ, q ^ k = 1 → k = 0) (lam : ℤ)
    (h : q ^ (2 * (lam + 1)) = 1) : lam = -1 := by
  have := hfree _ h
  omega

/-- **`P_f` at index one singles out `λ = −1`.** For a unit `q` without torsion and `h` not a
zero divisor, `h q^{λ+1} = h q^{−(λ+1)}` holds iff `λ = −1`. -/
theorem bar_covariant_iff (q : Rˣ) (hfree : ∀ k : ℤ, q ^ k = 1 → k = 0) (h : R)
    (hreg : ∀ r : R, h * r = 0 → r = 0) (lam : ℤ) :
    h * ((q ^ (lam + 1) : Rˣ) : R) = h * ((q ^ (-(lam + 1)) : Rˣ) : R) ↔ lam = -1 := by
  constructor
  · intro hb
    have hr : ((q ^ (lam + 1) : Rˣ) : R) = ((q ^ (-(lam + 1)) : Rˣ) : R) :=
      sub_eq_zero.mp (hreg _ (by rw [mul_sub, hb, sub_self]))
    have hu : q ^ (lam + 1) = q ^ (-(lam + 1)) := Units.ext hr
    have h2 : q ^ (2 * (lam + 1)) = 1 := by
      have : q ^ (2 * (lam + 1)) = q ^ (lam + 1) * (q ^ (-(lam + 1)))⁻¹ := by
        rw [← zpow_neg, neg_neg, ← zpow_add]; ring_nf
      rw [this, hu, mul_inv_cancel]
    exact weight_eq_neg_one_of_bar q hfree lam h2
  · rintro rfl; simp

end QOU.MassTheory.MTower.VermaWeight
