import Mathlib.Tactic
import QOU.Nuclear.QuartetBondSumHalf

/-!
# The closed quartet's bond share is exactly one half at every `q`

Bean `qou-h1e0`. Audit `docs/audits/2026-12-27-quartet-share-criterion.md` (criterion K1–K3 written before the
comparison). Builds on `QuartetBondSumHalf`.

The cell energy of a closed quartet lives in `End(𝟙)` (`QuartetSingletClosure`), so its share must be a linear
functional of the bond sum on the four-strand vacuum module that does not change when the strands are braided. The
trace `τ f = (f (1,0)).1 + (f (0,1)).2` is such a functional. This file proves:

* `tau_bondSum`: `τ(six bonds) = 6d`, while six full bonds (`6d` times the identity) give `12d`
  (`tau_full`): the share is `½` at every `q` (`share_half`).
* `tau_conj_e1`, `tau_conj_e2`: braiding the strands (conjugating by `σ₁` or `σ₂`) leaves `τ` at `6d`.
* `not_braid_invariant`: the bond sum itself changes under `σ₁`: one entry moves by `−q (q − q⁻¹)²`. So its two
  eigenvalues `3d ± (q − q⁻¹)²` (`QuartetBondSumHalf.six_bond_sum_top`) depend on how the strands are braided, and
  only their mean, `3d`, is a value of the closed quartet.

Pairs of ring elements over a commutative ring with `q * qi = 1`; no matrices, no division, no measured value.
-/

namespace QOU.Nuclear.QuartetCellShareInvariant

open QOU.Nuclear.QuartetBondSumHalf

variable {R : Type*} [CommRing R] (q qi : R)

/-- Trace of a map on coefficient pairs. -/
def tau (f : R × R → R × R) : R := (f (1, 0)).1 + (f (0, 1)).2

theorem tau_bondSum (hq : q * qi = 1) : tau (bondSum q qi) = 6 * d q qi := by
  simp only [tau, six_bond_sum q qi hq]; ring

/-- Six full bonds: `6d` times the identity. -/
theorem tau_full : tau (fun v : R × R => (6 * d q qi * v.1, 6 * d q qi * v.2)) = 12 * d q qi := by
  simp only [tau]; ring

/-- The closed quartet's share: twice the trace of the six bonds is the trace of six full bonds, at every `q`. -/
theorem share_half (hq : q * qi = 1) :
    2 * tau (bondSum q qi) = tau (fun v : R × R => (6 * d q qi * v.1, 6 * d q qi * v.2)) := by
  rw [tau_bondSum q qi hq, tau_full]; ring

theorem tau_conj_e1 (hq : q * qi = 1) :
    tau (fun v => br q (e₁ q qi) (bondSum q qi (bri qi (e₁ q qi) v))) = 6 * d q qi := by
  simp only [tau, six_bond_sum q qi hq, br, bri, e₁, d]
  linear_combination (6 * q + 6 * qi) * hq

theorem tau_conj_e2 (hq : q * qi = 1) :
    tau (fun v => br q (e₂ q qi) (bondSum q qi (bri qi (e₂ q qi) v))) = 6 * d q qi := by
  simp only [tau, six_bond_sum q qi hq, br, bri, e₂, d]
  linear_combination (6 * q + 6 * qi) * hq

/-- Braiding by `σ₁` moves an entry of the bond sum by `−q (q − q⁻¹)²`: the sum is not braid-invariant. -/
theorem not_braid_invariant (hq : q * qi = 1) :
    (br q (e₁ q qi) (bondSum q qi (bri qi (e₁ q qi) (1, 0)))).1 - (bondSum q qi (1, 0)).1
      = -(q * (q - qi) ^ 2) := by
  simp only [six_bond_sum q qi hq, br, bri, e₁, d]
  linear_combination (3 * q + 3 * qi) * hq

end QOU.Nuclear.QuartetCellShareInvariant
