/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# Definitions for Coleman's theorem on `p`-adic polylogarithms

Rigid functions on discs, branches of the logarithm, functions of log type, the shapes of the
polylogarithms near `1` and `∞`, and the properties (1), (2) and (3) of the theorem.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

/-- The sequence `c` has bounded Gauss norms `sup ‖c j‖ s^j` for every radius `s < r`: the power
series with these coefficients converges on the open disc of radius `r`. -/
def Conv {K : Type*} [Norm K] (r : ℝ) (c : ℕ → K) : Prop :=
  ∀ s, 0 < s → s < r → ∃ C, ∀ j, ‖c j‖ * s ^ j ≤ C

/-- `f` is given on the open disc of radius `r` about `0` by a power series that converges there.
For `r = 1` these are the rigid functions of a residue disc. -/
def Rig {K : Type*} [NontriviallyNormedField K] (r : ℝ) (f : K → K) : Prop :=
  ∃ c : ℕ → K, Conv r c ∧ ∀ x, ‖x‖ < r → HasSum (fun j => c j * x ^ j) (f x)

/-- `S n` is the sum of the series `∑ z^k / k^n` on the open unit disc. -/
def IsPolylogSeries {K : Type*} [NormedField K] (S : ℕ → K → K) : Prop :=
  ∀ (n : ℕ) (z : K), ‖z‖ < 1 →
    HasSum (fun j : ℕ => (if j = 0 then (0 : K) else ((j : K) ^ n)⁻¹) * z ^ j) (S n z)

/-- A branch of the `p`-adic logarithm: a homomorphism from `K^×` to `K` given by the logarithm
series on `1 + 𝔪`. The value at `0` is irrelevant. -/
structure IsLogBranch {K : Type*} [NontriviallyNormedField K] (log : K → K) : Prop where
  mul : ∀ x y, x ≠ 0 → y ≠ 0 → log (x * y) = log x + log y
  series : ∀ z, ‖z‖ < 1 → HasSum (fun j : ℕ => (-1) ^ j * z ^ (j + 1) / ((j + 1 : ℕ) : K))
      (log (1 + z))

/-- The coefficients of `log (1 + x)`. -/
noncomputable def logCoeff (K : Type*) [Field K] (j : ℕ) : K :=
  if j = 0 then 0 else (-1) ^ (j - 1) * (j : K)⁻¹

/-- The shape of `Li_{m+1}(1 + x)` on the punctured disc of `1`: the term `-log (-x) log^m(1 + x) /
m!` plus a rigid function. -/
noncomputable def oneShape {K : Type*} [NontriviallyNormedField K] (log : K → K) (m : ℕ)
    (g : K → K) (x : K) : K :=
  - log (-x) * (log (1 + x) ^ m / (m.factorial : K)) + g x

/-- The shape of `Li_n` at infinity, from the inversion formula. -/
noncomputable def inftyShape {K : Type*} [NontriviallyNormedField K] (S : ℕ → K → K) (log : K → K)
    (n : ℕ) (z : K) : K :=
  -(-1) ^ n * S n z⁻¹ - log z ^ n / (n.factorial : K)

/-- Functions of log type on the punctured open unit disc: polynomials in `log x` whose coefficients
are Laurent series in `x`. -/
def IsLogType {K : Type*} [NormedField K] (log f : K → K) : Prop :=
  ∃ (d : ℕ) (c : ℕ → ℤ → K), ∀ x, x ≠ 0 → ‖x‖ < 1 → ∃ v : ℕ → K,
    (∀ i, HasSum (fun m : ℤ => c i m * x ^ m) (v i)) ∧ f x = ∑ i ∈ range d, v i * log x ^ i

/-- The properties (1), (2) and (3) of the theorem, for functions `Li n` on `K`.

* `disc`, `one`, `infty`, `index_zero`, `deriv` are property (1): `Li n` is a convergent power
  series on every residue disc other than those of `1` and `∞`, is a polynomial in the logarithm
  with Laurent series as coefficients on the two punctured discs. The equations are `Li 0 z = z / (1
  - z)` and `z Li_{n+1}' = Li_n`.
* `series` is property (2): `Li n` is `∑ z^k / k^n` for `‖z‖ < 1`.
* `frob` is property (3): `Li n z - p^{-n} Li n (z^p)` is a convergent power series in `1 / (1 - z)`
  without constant term where `‖z - 1‖ > p^{-1/(p-1)}`. -/
structure IsColemanSystem (p : ℕ) {K : Type*} [NontriviallyNormedField K] (log : K → K)
    (Li : ℕ → K → K) : Prop where
  disc : ∀ n a, ‖a‖ ≤ 1 → ‖a - 1‖ = 1 →
    ∃ c : ℕ → K, ∀ x, ‖x‖ < 1 → HasSum (fun j => c j * x ^ j) (Li n (a + x))
  one : ∀ n, IsLogType log fun x => Li n (1 + x)
  infty : ∀ n, IsLogType log fun x => Li n x⁻¹
  index_zero : ∀ z, z ≠ 1 → Li 0 z = z / (1 - z)
  deriv : ∀ n z, z ≠ 1 → ∃ d, HasDerivAt (Li (n + 1)) d z ∧ z * d = Li n z
  series : ∀ n z, ‖z‖ < 1 → HasSum (fun k : ℕ => z ^ (k + 1) / ((k + 1 : ℕ) : K) ^ n) (Li n z)
  frob : ∀ n, ∃ c : ℕ → K, c 0 = 0 ∧ ∀ z, (p : ℝ) ^ (-(1 / ((p : ℝ) - 1))) < ‖z - 1‖ →
    HasSum (fun j => c j * (1 / (1 - z)) ^ j) (Li n z - 1 / (p : K) ^ n * Li n (z ^ p))

/-- The functions given region by region: the series on `|z| < 1`, the inversion formula on
`|z| > 1`, the logarithmic shape on `0 < |1 - z| < 1` and `L` elsewhere. -/
structure IsGlued {K : Type*} [NontriviallyNormedField K] (S : ℕ → K → K) (log : K → K)
    (L g Li : ℕ → K → K) : Prop where
  at_one : ∀ n, Li n 1 = 0
  zero : ∀ n z, ‖z‖ < 1 → Li n z = S n z
  infty : ∀ n z, 1 < ‖z‖ → Li n z = inftyShape S log n z
  one_zero : ∀ z, z ≠ 1 → ‖1 - z‖ < 1 → Li 0 z = z / (1 - z)
  one_succ : ∀ n z, z ≠ 1 → ‖1 - z‖ < 1 → Li (n + 1) z = oneShape log n (g n) (z - 1)
  unit : ∀ n z, ‖z‖ = 1 → ‖1 - z‖ = 1 → Li n z = L n z

/-- What the theorem uses about the field besides completeness: roots of unity of every order, a
dense value group, and residues algebraic over the prime field (every unit is fixed modulo the
maximal ideal by a power of the Frobenius). All three hold in `ℂ_p`. -/
structure IsColemanField (p : ℕ) (K : Type*) [NormedField K] : Prop where
  roots : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N
  dense : ∀ a b : ℝ, 0 < a → a < b → ∃ x : K, a < ‖x‖ ∧ ‖x‖ < b
  residue : ∀ z : K, ‖z‖ = 1 → ∃ k : ℕ, 1 ≤ k ∧ ‖z ^ p ^ k - z‖ < 1

end MathlibExt.ColemanPolylog
