import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Antidiag.Prod
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# prop:q-logarithm-unique — uniqueness of the `q`-logarithm

`GradedCompletion A` models the completion `∏_d H_d` of a graded algebra, such as the
`q`-shuffle Hopf algebra: degree projections that determine an element, and a product
computed degree by degree. Commutativity is not assumed.

`GradedCompletion.eq_of_series_eq`: for any coefficients `c` with `c₁ = 1` (for `exp_q`,
`cₙ [n]_q! = 1`, so `c₁ = 1`), two elements `p₁`, `p₂` without degree-`0` part with
`∑ cₙ p₁ⁿ = ∑ cₙ p₂ⁿ` are equal. A primitive with vanishing counit has no degree-`0` part,
so at most one primitive `p` has `𝓔_q(p) = exp_q`.

The degree-`d` part of `pⁿ`, `n ≥ 2`, involves only parts of `p` of degree `< d`
(`pi_pow_eq_of_lt`), so the series fixes `p` one degree at a time.
`powerSeriesGradedCompletion` shows the structure is inhabited by `R⟦X⟧`.

This replaces the previous witness file, which restated the conditional
`QLogarithm.unique_of_prim_rigid`; that library theorem is unchanged.

LaTeX: `\label{prop:q-logarithm-unique}`

## References

- [leitner2026] §2-quantum-observable-universes/q-logarithm-unique
- [kassel1995] Quantum Groups (Springer GTM 155), §III.2 (graded bialgebras)
-/

set_option autoImplicit false

namespace QOU.QLogarithm

open Finset

/-- **A completed graded algebra.** `A` is a ring with degree projections `π d` (`d ∈ ℕ`) such
that an element is determined by its components, and the product is computed degree by degree:
`π d (x y) = ∑_{i + j = d} π i x · π j y`. The completion `∏_d H_d` of a graded algebra
`H = ⊕_d H_d`, such as the `q`-shuffle Hopf algebra, is of this form. Commutativity is not
assumed. -/
structure GradedCompletion (A : Type*) [Ring A] where
  /-- The degree-`d` component. -/
  π : ℕ → A →+ A
  /-- An element is determined by its components. -/
  ext : ∀ x y : A, (∀ d, π d x = π d y) → x = y
  /-- The product is the Cauchy product of components. -/
  mul : ∀ (d : ℕ) (x y : A), π d (x * y) = ∑ ij ∈ antidiagonal d, π ij.1 x * π ij.2 y

namespace GradedCompletion

variable {A : Type*} [Ring A] (G : GradedCompletion A)

/-- The degree-`j` component of `x ^ n` depends only on the components of `x` of degree `≤ j`. -/
theorem pi_pow_congr {x y : A} :
    ∀ (n j : ℕ), (∀ e ≤ j, G.π e x = G.π e y) → G.π j (x ^ n) = G.π j (y ^ n) := by
  intro n
  induction n with
  | zero => intro j _; simp
  | succ n ih =>
    intro j hj
    rw [pow_succ', pow_succ', G.mul, G.mul]
    refine sum_congr rfl fun ik hik => ?_
    have hik' : ik.1 + ik.2 = j := mem_antidiagonal.mp hik
    rw [hj ik.1 (by omega), ih ik.2 fun e he => hj e (by omega)]

/-- A power `x ^ m`, `m ≥ 1`, of an element without degree-`0` part has none either. -/
theorem pi_zero_pow {x : A} (hx : G.π 0 x = 0) : ∀ m : ℕ, 1 ≤ m → G.π 0 (x ^ m) = 0 := by
  intro m hm
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  rw [pow_succ', G.mul]
  simp [hx]

/-- **The key step.** For `x`, `y` without degree-`0` part that agree below degree `d`, every
power `x ^ n` with `n ≥ 2` agrees with `y ^ n` in degree `d`. -/
theorem pi_pow_eq_of_lt {x y : A} (hx : G.π 0 x = 0) (hy : G.π 0 y = 0) {d : ℕ}
    (hlt : ∀ e < d, G.π e x = G.π e y) {n : ℕ} (hn : 2 ≤ n) :
    G.π d (x ^ n) = G.π d (y ^ n) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [pow_succ', pow_succ', G.mul, G.mul]
  refine sum_congr rfl fun ik hik => ?_
  have hik' : ik.1 + ik.2 = d := mem_antidiagonal.mp hik
  by_cases hi : ik.1 = 0
  · rw [hi, hx, hy, zero_mul, zero_mul]
  by_cases hk : ik.2 = 0
  · rw [hk, G.pi_zero_pow hx m (by omega), G.pi_zero_pow hy m (by omega), mul_zero, mul_zero]
  rw [hlt ik.1 (by omega), G.pi_pow_congr m ik.2 fun e he => hlt e (by omega)]

variable {R : Type*} [CommRing R] [Algebra R A]

/-- The degree-`d` component of `∑ₙ cₙ pⁿ`, for `p` without degree-`0` part: only `n ≤ d`
contribute, since `pⁿ` starts in degree `n`. -/
def seriesComponent (c : ℕ → R) (p : A) (d : ℕ) : A :=
  ∑ n ∈ range (d + 1), c n • G.π d (p ^ n)

/-- **Uniqueness.** Let `c₁ = 1`. If `p₁`, `p₂` have no degree-`0` part and
`∑ cₙ p₁ⁿ = ∑ cₙ p₂ⁿ` in every degree, then `p₁ = p₂`. -/
theorem eq_of_series_eq (c : ℕ → R) (hc : c 1 = 1) {p₁ p₂ : A} (h₁ : G.π 0 p₁ = 0)
    (h₂ : G.π 0 p₂ = 0) (h : ∀ d, G.seriesComponent c p₁ d = G.seriesComponent c p₂ d) :
    p₁ = p₂ := by
  apply G.ext
  intro d
  induction d using Nat.strong_induction_on with
  | _ d ih =>
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · rw [h₁, h₂]
    have hmem : 1 ∈ range (d + 1) := mem_range.mpr (by omega)
    have hd' := h d
    unfold seriesComponent at hd'
    rw [← add_sum_erase _ _ hmem, ← add_sum_erase _ _ hmem] at hd'
    have hrest : ∑ n ∈ (range (d + 1)).erase 1, c n • G.π d (p₁ ^ n) =
        ∑ n ∈ (range (d + 1)).erase 1, c n • G.π d (p₂ ^ n) := by
      refine sum_congr rfl fun n hn => ?_
      have hn1 : n ≠ 1 := ne_of_mem_erase hn
      rcases Nat.lt_or_ge n 2 with hlt | hge
      · have : n = 0 := by omega
        subst this; simp
      · rw [G.pi_pow_eq_of_lt h₁ h₂ ih hge]
    rw [hrest, add_left_inj, pow_one, pow_one, hc, one_smul, one_smul] at hd'
    exact hd'

end GradedCompletion

/-- The power series ring `R⟦X⟧`, graded by degree, is a completed graded algebra: the
structure is not vacuous. -/
noncomputable def powerSeriesGradedCompletion (R : Type*) [CommRing R] :
    GradedCompletion (PowerSeries R) where
  π d := (PowerSeries.monomial d).toAddMonoidHom.comp (PowerSeries.coeff d).toAddMonoidHom
  ext x y h := by
    ext d
    have := h d
    simp only [AddMonoidHom.coe_comp, Function.comp_apply] at this
    simpa using congrArg (PowerSeries.coeff d) this
  mul d x y := by
    simp only [AddMonoidHom.coe_comp, Function.comp_apply, LinearMap.toAddMonoidHom_coe,
      PowerSeries.coeff_mul, map_sum]
    refine sum_congr rfl fun ij hij => ?_
    rw [PowerSeries.monomial_mul_monomial, (mem_antidiagonal.mp hij)]

end QOU.QLogarithm
