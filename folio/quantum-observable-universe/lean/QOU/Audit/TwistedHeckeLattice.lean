import Mathlib

/-!
# Which Hecke functors survive a twist by `q`: the lattice `Λ♯(q, κ)`

For a unit `q` of a commutative ring `R` and an integer form `κ` on a lattice `Λ`, put
`Λ♯ = {λ : q^{κ(λ, μ)} = 1 for all μ}`. A `D_q`-module (twist `q`) can be nonzero at a bundle of
degree `λ` only if `λ ∈ Λ♯` (`prop:dq-module-support`, item 1), and the twisted Hecke functors that
survive are those with `λ ∈ Λ♯`.

* `sharp_iff_radical`: if `q^n - 1` is a unit for every `n ≠ 0` (generic `q`) and `R` is nontrivial,
  `Λ♯` is the radical of `κ`; so for non-degenerate `κ` only `λ = 0` survives (`sharp_eq_zero`).
* `sharp_iff_dvd`: if `q` has finite order `N`, `Λ♯ = {λ : N ∣ κ(λ, μ) for all μ}`, the lattice of
  the metaplectic dual group.
* `formal_family`: with `q = 1 + ħ`, `q^n - 1` vanishes at `ħ = 0` but is a nonzero polynomial:
  the vanishing of item 1 applies on the generic fibre of the family and not at `q = 1`.
-/

namespace QOU.Audit.TwistedHeckeLattice

variable {R : Type*} [CommRing R] {Λ : Type*}

/-- `λ ∈ Λ♯(q, κ)`. -/
def Sharp (q : Rˣ) (κ : Λ → Λ → ℤ) (l : Λ) : Prop := ∀ m, q ^ (κ l m) = 1

theorem sharp_iff_radical [Nontrivial R] (q : Rˣ) (κ : Λ → Λ → ℤ)
    (hgen : ∀ n : ℤ, n ≠ 0 → IsUnit (((q ^ n : Rˣ) : R) - 1)) (l : Λ) :
    Sharp q κ l ↔ ∀ m, κ l m = 0 := by
  constructor
  · intro h m
    by_contra hn
    have hu := hgen _ hn
    rw [h m, Units.val_one, sub_self] at hu
    exact not_isUnit_zero hu
  · intro h m
    rw [h m, zpow_zero]

theorem sharp_eq_zero [Nontrivial R] [Zero Λ] (q : Rˣ) (κ : Λ → Λ → ℤ)
    (hgen : ∀ n : ℤ, n ≠ 0 → IsUnit (((q ^ n : Rˣ) : R) - 1))
    (hnd : ∀ l, (∀ m, κ l m = 0) → l = 0) (hz : ∀ m, κ 0 m = 0) (l : Λ) :
    Sharp q κ l ↔ l = 0 := by
  rw [sharp_iff_radical q κ hgen]
  exact ⟨hnd l, fun h => h ▸ hz⟩

theorem sharp_iff_dvd (q : Rˣ) (κ : Λ → Λ → ℤ) (l : Λ) :
    Sharp q κ l ↔ ∀ m, (orderOf q : ℤ) ∣ κ l m := by
  simp only [Sharp, orderOf_dvd_iff_zpow_eq_one]

open Polynomial in
/-- With `q = 1 + ħ` over `ℚ`, `q^n - 1` is zero at `ħ = 0` and nonzero as a polynomial. -/
theorem formal_family (n : ℕ) (hn : n ≠ 0) :
    ((1 + X : ℚ[X]) ^ n - 1).eval 0 = 0 ∧ ((1 + X : ℚ[X]) ^ n - 1) ≠ 0 := by
  refine ⟨by simp, fun h => ?_⟩
  have := congrArg (eval 1) h
  simp only [eval_sub, eval_pow, eval_add, eval_one, eval_X, eval_zero] at this
  have h2 : (1 : ℚ) < (1 + 1) ^ n := one_lt_pow₀ (by norm_num) hn
  linarith

end QOU.Audit.TwistedHeckeLattice
