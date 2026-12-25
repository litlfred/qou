import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Ideal.Span
import Mathlib.NumberTheory.ArithmeticFunction.Defs
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.NumberTheory.ArithmeticFunction.Zeta
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The algebraic skeleton of Mathlib's continuation of `ζ`: two cusps and a polar part

Mathlib proves the continuation and functional equation of `ζ` (and of Dirichlet `L`-functions)
through `Mathlib.NumberTheory.LSeries.AbstractFuncEq`: a *weak FE-pair* `(f, g, k, ε, f₀, g₀)`
with `f(1/x) = ε x^k g(x)`, where `f − f₀` and `g − g₀` decay rapidly at `∞`. Its Mellin
transform is `Λ(s) = Λ₀(s) − f₀/s − ε g₀/(k − s)` with `Λ₀` entire, and
`Λ(k − s) = ε Λ'(s)` for the dual pair. For `ζ`, `f = g = θ` (`evenKernel`), `k = 1/2`,
`ε = 1`, `f₀ = g₀ = 1`.

This file isolates what in that argument is algebraic.

* **The cusp `q = 0` is the ideal `(q)`.** In the variable `q = e^{−πx}`,
  `θ(q) = 1 + 2 Σ_{n ≥ 1} q^{n²}` (`theta`). "Rapid decay at `∞`" is membership in the ideal
  `(q)` (`theta_sub_one_mem_span_X`), and the constant term `f₀` is the class of `θ` in
  `R⟦q⟧/(q) ≅ R` (`constantCoeff_theta`).
* **Dirichlet coefficients see only `(q)`.** `dirichletCoeffs f` reads the coefficients of
  `q^n`, `n ≥ 1`, as an arithmetic function (`q^n ↦ n^{−s}`). It ignores the constant term
  (`dirichletCoeffs_add_C`). For `θ` it is twice the indicator of the squares, i.e. the
  Dirichlet series `2ζ(2s)` (`dirichletCoeffs_theta`).
* **The polar part and its functional equation are rational in `s`.** The poles of `Λ` come
  only from the residues `f₀, g₀` modulo `(q)`. Their contribution
  `polar f₀ g₀ ε k s = −f₀/s − ε g₀/(k − s)` satisfies the functional equation exactly, as an
  identity in any field (`polar_functional_equation`). So the polar part's functional
  equation is algebraic, and only the entire part `Λ₀` (the Mellin integral of the
  `(q)`-part) is transcendental.
* **The cusp `q = 1`** is the `h`-adic / Habiro side. There the values at negative integers
  are rational (`MathlibExt.NegativePolylogRational`, `distributionRelation`). The functional
  equation `S : x ↦ 1/x` swaps the two cusps; at a finite level it is Gauss reciprocity
  (`HeckeTemperleyLieb.TLGaussSumModulus`).

Sorry-free, axiom-free, no analysis.
-/

namespace ZetaTwoCusps

open PowerSeries

variable {R : Type*} [CommRing R]

/-- The theta series `θ(q) = Σ_{n ∈ ℤ} q^{n²} = 1 + 2 Σ_{n ≥ 1} q^{n²}` as a formal power series
in `q = e^{−πx}`: coefficient `1` at `0`, `2` at nonzero squares, `0` elsewhere. -/
noncomputable def theta : R⟦X⟧ :=
  PowerSeries.mk fun m => if m = 0 then 1 else if IsSquare m then 2 else 0

/-- The constant term of `θ` (its class modulo `(q)`, Mathlib's `f₀`) is `1`. -/
theorem constantCoeff_theta : constantCoeff (theta : R⟦X⟧) = 1 := by
  simp [theta, ← coeff_zero_eq_constantCoeff_apply]

/-- **Rapid decay at the cusp is the ideal `(q)`**: `θ − 1 ∈ (q)`. -/
theorem theta_sub_one_mem_span_X :
    (theta : R⟦X⟧) - 1 ∈ Ideal.span {(X : R⟦X⟧)} := by
  rw [Ideal.mem_span_singleton, X_dvd_iff, map_sub, constantCoeff_theta, map_one, sub_self]

/-- Dirichlet coefficients of a `q`-series: the coefficient of `q^n` for `n ≥ 1`, read as an
arithmetic function. Under `q^n ↦ n^{−s}` this is the Dirichlet series of the `(q)`-part. -/
noncomputable def dirichletCoeffs (f : R⟦X⟧) : ArithmeticFunction R :=
  ⟨fun n => if n = 0 then 0 else coeff n f, by simp⟩

/-- Dirichlet coefficients ignore the constant term: they only see `f` modulo constants, i.e.
the `(q)`-part. The constant term is exactly the pole datum. -/
theorem dirichletCoeffs_add_C (f : R⟦X⟧) (c : R) :
    dirichletCoeffs (f + C c) = dirichletCoeffs f := by
  ext n
  by_cases hn : n = 0
  · simp [dirichletCoeffs, hn]
  · simp [dirichletCoeffs, hn, coeff_C]

/-- For `θ`, the Dirichlet coefficients are `2` at the squares `n ≥ 1`: the Dirichlet series is
`2 Σ_{n ≥ 1} (n²)^{−s} = 2ζ(2s)`. -/
theorem dirichletCoeffs_theta (n : ℕ) :
    dirichletCoeffs (theta : R⟦X⟧) n = if n ≠ 0 ∧ IsSquare n then 2 else 0 := by
  by_cases hn : n = 0
  · simp [dirichletCoeffs, hn]
  · simp [dirichletCoeffs, theta, hn]

/-- The polar part of a weak FE-pair's completed function: `−f₀/s − ε g₀/t` with `t = k − s`,
for units `s`, `t`. It depends only on the residues `f₀, g₀` modulo `(q)`. -/
def polar (f₀ g₀ ε : R) (s t : Rˣ) : R := -f₀ * ↑s⁻¹ - ε * g₀ * ↑t⁻¹

/-- **The polar part satisfies the functional equation exactly.** With the dual pair
`(g, f, ε⁻¹)`, the reflection `s ↦ k − s` exchanges `s` and `t`, and
`polar f₀ g₀ ε t s = ε · polar g₀ f₀ ε⁻¹ s t`. This is the algebraic part of Mathlib's
`WeakFEPair.functional_equation`; the remaining part is the entire `Λ₀`. -/
theorem polar_functional_equation (f₀ g₀ : R) (ε s t : Rˣ) :
    polar f₀ g₀ ε t s = ε * polar g₀ f₀ (↑ε⁻¹ : R) s t := by
  unfold polar
  linear_combination (f₀ * ↑t⁻¹) * ε.mul_inv

end ZetaTwoCusps
