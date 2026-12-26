/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric
import MathlibExt.EndEntries

set_option autoImplicit false

/-!
# The solutions of the generalised q-hypergeometric equation for `|q| > 1`

-- Ref: [garoufalidis-wheeler-modular] §1.4, eqs. (13)–(15), with the conventions of the proof of
-- Proposition 3.1 (§3.2): `(x; q⁻¹)_∞ = 1/(q x; q)_∞` and `(q⁻¹; q⁻¹)_∞ = 1/(q; q)_∞` for `|q| < 1`.

`ULow` is the fundamental solution `U` of (13) with `(x; q)_∞` and `θ(t; q)` read by these conventions, for
`Im τ < 0`. `ULowLocus` is the set of points where it is given by convergent series and is invertible.
-/
open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e
open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b phi wronskian)

noncomputable section

variable {n : ℕ}

/-- `(x; q)_∞` for `|q| > 1`, by the conventions of the source: `(x; q)_∞ = (q⁻¹ x; q⁻¹)_∞⁻¹`, and
`(q; q)_∞ = (q⁻¹; q⁻¹)_∞⁻¹` when `x = q`. -/
def pochLow (x q : ℂ) : ℂ := if x = q then (qPochInf q⁻¹ q⁻¹)⁻¹ else (qPochInf (q⁻¹ * x) q⁻¹)⁻¹

/-- `θ(t; q) = (q t; q)_∞ (t⁻¹; q)_∞ (q; q)_∞` for `|q| > 1`: with these conventions it is `θ(t⁻¹; q⁻¹)⁻¹`. -/
def thetaLow (t q : ℂ) : ℂ := (jacobiTheta t⁻¹ q⁻¹)⁻¹

/-- the constant `B_j` (15) for `|q| > 1` -/
def BconstLow (j : Fin (n + 1)) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let bj := b τ p j
  if j = 0 then 1 else
    (∏ i, pochLow (a p i) q * pochLow (q * b τ p i / bj) q / (pochLow (q * a p i / bj) q * pochLow (b τ p i) q)) *
      pochLow q q ^ 3 / thetaLow (q⁻¹ * bj) q

/-- the solution (14) at `t = 0` for `|q| > 1` -/
def fSolLow (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let bj := b τ p j
  BconstLow j p τ * thetaLow (q⁻¹ * bj * e z) q / thetaLow (e z) q *
    phi (fun i => q * a p i / bj) (fun i => q * b τ p (j.succAbove i) / bj) q (e z)

/-- the fundamental solution (13) for `|q| > 1` -/
def ULow : ℂ → Param n → ℂ → Fin (n + 1) → Fin (n + 1) → ℂ := fun z p τ i j => fSolLow j (z + (i : ℕ) * τ) p τ

/-- Where `ULow` is given by its series: `Im τ < 0`, the argument `t a₁⋯a_r/(b₀⋯b_{r-1})` of the series in `q⁻¹` is in the unit disc in
every row, the denominators `θ(qⁱ t)` do not vanish, and the solutions are independent. -/
def ULowLocus (z : ℂ) (p : Param n) (τ : ℂ) : Prop :=
  τ.im < 0 ∧ (∀ i : Fin (n + 1), ‖e (z + (i : ℕ) * τ) * ∏ k, a p k / b τ p k‖ < 1) ∧
    (∀ i : Fin (n + 1), jacobiTheta (e (z + (i : ℕ) * τ))⁻¹ (e τ)⁻¹ ≠ 0) ∧ IsUnit (Module.End.ofEntries (ULow z p τ))

end

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
