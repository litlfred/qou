import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.AlgebraMap

/-!
# QOU.FluidDynamics.kelvin_dispersion_derivation — Kelvin dispersion from the q-Laplacian

The `q`-Laplacian `Δ_q = -(z D_q)∘(z D_q)` acts on the monomial `zᵏ` with
eigenvalue `-[k]_q²` (since `z D_q (zᵏ) = [k]_q zᵏ`); restoring units gives
the spectrum `λ_k = [k]_q² ℏ_q / L_q²`. The Kelvin-wave model is a hypothesis,
carried by fields of `KelvinDispersionContext`: the undamped dispersion `ω_k = Γ_q^{1/2}/(2√π a_q)·[k]_q/L_q`
and the damped decay rate `γ_k = ν_q/2·[k]_q²/L_q²`.

LaTeX label: `prop:kelvin-dispersion-derivation`

Promotes the non-decoy chapter sibling (`fluid-dynamics/kelvin-dispersion-derivation.lean`)
into the library tree (`qou-enyo` / `qou-klr1` §0a-inverse completion: removes the
antecedent-asserting `dispersion_derived : Prop` + `dispersion_active` decoy class).

## References
- [leitner2026] §Fluid dynamics / Kelvin dispersion derivation,
  prop:kelvin-dispersion-derivation

Base ring (§7c): the quantities live in any ordered commutative ring `K`, with every
denominator cleared (each one is positive); no statement
needs `ℝ` (the real realisation is behind the cut).
-/

namespace QOU.FluidDynamics

/-- Data of the linearised Kelvin-wave problem on a filament: the
    `q`-integer `[k]_q`, the operator `zD_q` and the `q`-Laplacian `Δ_q`
    (as their action on the `k`-th mode, valued in the coefficient of
    `zᵏ`), the physical scales, and the dispersion / decay rates. -/
class KelvinDispersionContext (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- The `q`-integer `[k]_q`. -/
  qInt : ℕ → K
  /-- Coefficient of `zᵏ` in `z D_q (zᵏ)`. The md computes this `= [k]_q`. -/
  zDq : ℕ → K
  /-- Coefficient of `zᵏ` in `Δ_q (zᵏ) = -(z D_q)∘(z D_q)(zᵏ)`. -/
  laplacian : ℕ → K
  /-- Quantum of action `ℏ_q > 0`, filament length `L_q > 0`. -/
  hbar : K
  hbar_pos : 0 < hbar
  Lq : K
  Lq_pos : 0 < Lq
  /-- Eigenvalues of the `q`-Laplacian with physical units. -/
  lam : ℕ → K
  /-- Core radius `a_q`, viscosity `ν_q`, `sqrtΓ_q = Γ_q^{1/2}`, and `√π`. -/
  sqrtGamma : K
  aq : K
  aq_pos : 0 < aq
  nuq : K
  sqrtPiConst : K
  sqrtPiConst_pos : 0 < sqrtPiConst
  /-- Undamped Kelvin dispersion frequency `ω_k` and damped decay rate `γ_k`. -/
  omega : ℕ → K
  gamma : ℕ → K
  /-- **`q`-derivative ladder.** `z D_q (zᵏ) = [k]_q zᵏ`. -/
  zDq_ladder : ∀ k, zDq k = qInt k
  /-- **Laplacian is `-(zD_q)²`.** -/
  laplacian_def : ∀ k, laplacian k = -(zDq k) ^ 2
  /-- **Spectrum with units.** `λ_k = [k]_q² ℏ_q / L_q²`. -/
  spectrum : ∀ k, lam k * Lq ^ 2 = (qInt k) ^ 2 * hbar
  /-- **Undamped dispersion.** `ω_k = Γ_q^{1/2}/(2√π a_q) · [k]_q / L_q`. -/
  dispersion : ∀ k, omega k * (2 * sqrtPiConst * aq * Lq) = sqrtGamma * qInt k
  /-- **Damped decay rate.** `γ_k = ν_q/2 · [k]_q² / L_q²`. -/
  decay : ∀ k, gamma k * (2 * Lq ^ 2) = nuq * (qInt k) ^ 2

/-- **`q`-Laplacian eigenvalue.** `Δ_q(zᵏ) = -[k]_q² zᵏ` — *proved* from the
    `q`-derivative ladder and `Δ_q = -(zD_q)²` ([`prop:kelvin-dispersion-derivation`]). -/
-- Ref: [leitner2026] prop:kelvin-dispersion-derivation
theorem kelvin_dispersion_derivation {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : KelvinDispersionContext K]
    (k : ℕ) :
    ctx.laplacian k = -(ctx.qInt k) ^ 2 := by
  rw [ctx.laplacian_def k, ctx.zDq_ladder k]

/-- **Spectrum with units.** `λ_k = [k]_q² ℏ_q / L_q²`. -/
-- Ref: [leitner2026] prop:kelvin-dispersion-derivation
theorem kelvin_spectrum {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : KelvinDispersionContext K] (k : ℕ) :
    ctx.lam k * ctx.Lq ^ 2 = (ctx.qInt k) ^ 2 * ctx.hbar :=
  ctx.spectrum k

/-- **Undamped Kelvin dispersion.** `ω_k ∝ [k]_q / L_q`. -/
-- Ref: [leitner2026] prop:kelvin-dispersion-derivation
theorem kelvin_undamped_dispersion {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : KelvinDispersionContext K] (k : ℕ) :
    ctx.omega k * (2 * ctx.sqrtPiConst * ctx.aq * ctx.Lq) = ctx.sqrtGamma * ctx.qInt k :=
  ctx.dispersion k

/-- **Damped decay rate.** `γ_k = ν_q/2 · [k]_q² / L_q²`. -/
-- Ref: [leitner2026] prop:kelvin-dispersion-derivation
theorem kelvin_damped_decay {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : KelvinDispersionContext K] (k : ℕ) :
    ctx.gamma k * (2 * ctx.Lq ^ 2) = ctx.nuq * (ctx.qInt k) ^ 2 :=
  ctx.decay k

/-! ### The ladder, derived

The context field `zDq_ladder` is the following identity of the symmetric `q`-derivative
`D_q f(z) = (f(qz) − f(q⁻¹z))/((q − q⁻¹) z)` on a monomial, stated division-free over any
commutative ring with `u` in the slot of `q⁻¹`: the coefficient `[k]_q` is the polynomial
`∑_{j<k} q^j u^{k−1−j}`, which is `(q^k − q^{−k})/(q − q^{−1})` when `u = q⁻¹` and
`q − q⁻¹` is invertible. -/

/-- The `q`-integer as a polynomial in `q` and `u = q⁻¹`: `[k]_q = ∑_{j<k} q^j u^{k−1−j}`. -/
def qIntPoly {R : Type*} [CommRing R] (q u : R) (k : ℕ) : R :=
  ∑ j ∈ Finset.range k, q ^ j * u ^ (k - 1 - j)

/-- **`z D_q (zᵏ) = [k]_q zᵏ`, division-free.** `(qz)ᵏ − (uz)ᵏ = (q − u)·[k]_q·zᵏ`: dividing
by `(q − u)·z` and multiplying by `z` is the ladder `z D_q (zᵏ) = [k]_q zᵏ`. -/
theorem zDq_monomial {R : Type*} [CommRing R] (q u z : R) (k : ℕ) :
    (q * z) ^ k - (u * z) ^ k = (q - u) * (qIntPoly q u k * z ^ k) := by
  rw [mul_pow, mul_pow, ← sub_mul, ← geom_sum₂_mul, qIntPoly]
  ring

/-- **`Δ_q (zᵏ) = −[k]_q² zᵏ` from the ladder.** Applying `z D_q` twice to `zᵏ` multiplies
by `[k]_q` each time, so `−(z D_q)²` has coefficient `−[k]_q²`: with `c = [k]_q`, the
step `(qz)ᵏ − (uz)ᵏ = (q − u)·c·zᵏ` applied to `c·zᵏ` gives `(q − u)·c²·zᵏ`. -/
theorem zDq_monomial_twice {R : Type*} [CommRing R] (q u z : R) (k : ℕ) :
    qIntPoly q u k * ((q * z) ^ k - (u * z) ^ k)
      = (q - u) * ((qIntPoly q u k) ^ 2 * z ^ k) := by
  rw [zDq_monomial]; ring

/-! ### The ladder and the Laplacian as operators on polynomials

The two monomial identities above, promoted to additive operators on `R[X]` over any commutative
ring. `zDqPoly q u` sends `zᵏ ↦ [k]_q zᵏ`; the shift identity `zDqPoly_ladder` says it is the
symmetric `q`-difference operator with the denominator `q − u` cleared, for every polynomial and
not only for one monomial. `qLaplacianPoly q u = −(zDqPoly q u)²` then has `zᵏ` as an
eigenvector with eigenvalue `−[k]_q²` (`qLaplacianPoly_X_pow`): this is the field
`zDq_ladder` together with `laplacian_def` of `KelvinDispersionContext`, derived. -/

open Polynomial in
/-- `z D_q` on `R[X]`: `zᵏ ↦ [k]_q zᵏ`, extended additively. -/
noncomputable def zDqPoly {R : Type*} [CommRing R] (q u : R) (p : R[X]) : R[X] :=
  p.sum fun k a => monomial k (qIntPoly q u k * a)

open Polynomial in
theorem zDqPoly_monomial {R : Type*} [CommRing R] (q u : R) (k : ℕ) (a : R) :
    zDqPoly q u (monomial k a) = monomial k (qIntPoly q u k * a) := by
  rw [zDqPoly, sum_monomial_index]; simp

open Polynomial in
theorem zDqPoly_add {R : Type*} [CommRing R] (q u : R) (p r : R[X]) :
    zDqPoly q u (p + r) = zDqPoly q u p + zDqPoly q u r := by
  rw [zDqPoly, zDqPoly, zDqPoly, sum_add_index] <;> intros <;> simp [mul_add]

open Polynomial in
/-- **The ladder on every polynomial, division-free.** `p(qz) − p(uz) = (q − u)·(z D_q p)(z)`. -/
theorem zDqPoly_ladder {R : Type*} [CommRing R] (q u : R) (p : R[X]) :
    p.comp (C q * X) - p.comp (C u * X) = C (q - u) * zDqPoly q u p := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr =>
    rw [add_comp, add_comp, zDqPoly_add, mul_add, ← hp, ← hr]; ring
  | monomial k a =>
    rw [zDqPoly_monomial, ← C_mul_X_pow_eq_monomial, ← C_mul_X_pow_eq_monomial]
    simp only [mul_comp, C_comp, X_pow_comp, mul_pow, ← C_pow]
    have h : q ^ k - u ^ k = (q - u) * qIntPoly q u k := by
      rw [← geom_sum₂_mul, qIntPoly]; ring
    calc C a * (C (q ^ k) * X ^ k) - C a * (C (u ^ k) * X ^ k)
        = C (a * (q ^ k - u ^ k)) * X ^ k := by simp only [C_mul, C_sub]; ring
      _ = C (q - u) * (C (qIntPoly q u k * a) * X ^ k) := by
        rw [h]; simp only [C_mul]; ring

open Polynomial in
/-- The `q`-Laplacian `Δ_q = −(z D_q)∘(z D_q)` on `R[X]`. -/
noncomputable def qLaplacianPoly {R : Type*} [CommRing R] (q u : R) (p : R[X]) : R[X] :=
  -zDqPoly q u (zDqPoly q u p)

open Polynomial in
theorem qLaplacianPoly_monomial {R : Type*} [CommRing R] (q u : R) (k : ℕ) (a : R) :
    qLaplacianPoly q u (monomial k a) = monomial k (-(qIntPoly q u k) ^ 2 * a) := by
  simp only [qLaplacianPoly, zDqPoly_monomial]
  rw [← monomial_neg]; congr 1; ring

open Polynomial in
/-- **`Δ_q (zᵏ) = −[k]_q² zᵏ`** ([`prop:kelvin-dispersion-derivation`]): the monomial `zᵏ` is
an eigenvector of the `q`-Laplacian with eigenvalue `−[k]_q²`, over any commutative ring. -/
-- Ref: [leitner2026] prop:kelvin-dispersion-derivation
theorem qLaplacianPoly_X_pow {R : Type*} [CommRing R] (q u : R) (k : ℕ) :
    qLaplacianPoly q u (X ^ k) = C (-(qIntPoly q u k) ^ 2) * X ^ k := by
  rw [← monomial_one_right_eq_X_pow, qLaplacianPoly_monomial, C_mul_monomial]

end QOU.FluidDynamics
