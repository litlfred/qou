import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.GeomSum

/-!
# QOU.FluidDynamics.kelvin_dispersion_derivation — Kelvin dispersion from the q-Laplacian

The `q`-Laplacian `Δ_q = -(z D_q)∘(z D_q)` acts on the monomial `zᵏ` with
eigenvalue `-[k]_q²` (since `z D_q (zᵏ) = [k]_q zᵏ`); restoring units gives
the spectrum `λ_k = [k]_q² ℏ_q / L_q²`, and the linearised Kelvin-wave
equation yields the undamped dispersion `ω_k = Γ_q^{1/2}/(2√π a_q)·[k]_q/L_q`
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

end QOU.FluidDynamics
