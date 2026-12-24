/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerLowerSolutions

set_option autoImplicit false

/-!
# The solutions at `t = ∞` of the generalised q-hypergeometric equation for `|q| > 1`

-- Ref: [garoufalidis-wheeler-modular] §1.4, eqs. (13), (16), (17), with the conventions of the proof of
-- Proposition 3.1 (§3.2): `(x; q⁻¹)_∞ = 1/(q x; q)_∞` and `(q⁻¹; q⁻¹)_∞ = 1/(q; q)_∞` for `|q| < 1`.

`VLow` is the fundamental solution `V` of (13) for `Im τ < 0`. `VLowLocus` is the set of points where it is
given by convergent series, with nonzero theta denominators, and is invertible.
-/

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e
open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b qPochFin phi wronskian)
open MathlibExt.QPochhammerTheta (jacobiTheta)

variable {n : ℕ}

noncomputable section

/-- the constant `A_j` (17) for `|q| > 1` -/
def AconstLow (j : Fin (n + 1)) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let aj := a p j
  pochLow q q ^ 2 / (thetaLow (q⁻¹ * aj) q * ∏ i : Fin n, pochLow (a p (j.succAbove i) / aj) q) *
    ∏ i, pochLow (a p i) q * pochLow (b τ p i / aj) q / pochLow (b τ p i) q

/-- the solution (16) at `t = ∞` for `|q| > 1` -/
def gSolLow (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let aj := a p j
  AconstLow j p τ * thetaLow (q⁻¹ * aj * e z) q / thetaLow (q⁻¹ * e z) q *
    phi (fun i => q * aj / b τ p i) (fun i => q * aj / a p (j.succAbove i)) q
      (q * (∏ i : Fin n, e (p.2 i)) / ((∏ i, a p i) * e z))

/-- the fundamental solution `V` of (13) for `|q| > 1` -/
def VLow : ℂ → Param n → ℂ → Fin (n + 1) → Fin (n + 1) → ℂ := fun z p τ i j => gSolLow j (z + (i : ℕ) * τ) p τ

/-- Where `VLow` is given by its series: `Im τ < 0`, the argument `1/t` of the series in `q⁻¹` is in the unit disc in
every row, the denominators `θ(qⁱ⁻¹ t)` do not vanish, and the solutions are independent. -/
def VLowLocus (z : ℂ) (p : Param n) (τ : ℂ) : Prop :=
  τ.im < 0 ∧ (∀ i : Fin (n + 1), ‖(e (z + (i : ℕ) * τ))⁻¹‖ < 1) ∧
    (∀ i : Fin (n + 1), jacobiTheta ((e τ)⁻¹ * e (z + (i : ℕ) * τ))⁻¹ (e τ)⁻¹ ≠ 0) ∧ IsUnit (Module.End.ofEntries (VLow z p τ))

end

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
