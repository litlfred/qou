import QOU.StandardModel.HiggsFrobeniusNakayama

/-!
# The neutral sector of `End(V)`: unit, neutral adjoint, and the photon idempotents

Preregistered in `docs/audits/2026-12-13-higgs-braided-properties.md` (tests M1–M3).

With the Frobenius pairing `⟨x, y⟩ = τ(x y)` on `End(V)`, `rank V = 2`:

* `pair_unit_neutral`, `pair_unit_unit`, `pair_neutral_neutral` (M1): the unit `1` and the
  neutral adjoint direction `n = diag(qi, -q)` are orthogonal with equal norms `[2]`.
* `photon_upper`, `photon_lower` (M2): `[2] · diag(1, 0) = q · 1 + n` and
  `[2] · diag(0, 1) = qi · 1 - n`.
  M3 (the tree angle `tan θ = 1/q` or `q`) is read off M1 and M2 in the audit; it is not a
  separate theorem.

Reading (identification, not a ruling): `1` is the hypercharge slot B, `n` the `W³` slot, and the
photon is the idempotent fixing the vacuum component; the tree mixing then has
`tan θ = 1/q` or `q`. Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.EWNeutralMixing

open QOU.StandardModel.HiggsFrobeniusNakayama

variable {R : Type*} [CommRing R]

/-- The neutral adjoint direction `n = diag(qi, -q)`. -/
def neutral (q qi : R) : E2 R := E2.diag qi (-q)

/-- The Frobenius pairing `⟨x, y⟩ = τ(x y)`. -/
def pair (q qi : R) (x y : E2 R) : R := tau q qi (E2.mul x y)

/-- M1: the unit and the neutral direction are orthogonal. -/
theorem pair_unit_neutral (q qi : R) :
    pair q qi E2.one (neutral q qi) = 0 := by
  simp only [pair, tau, E2.mul, E2.one, neutral, E2.diag]; ring

/-- M1: the unit has norm `[2]`. -/
theorem pair_unit_unit (q qi : R) : pair q qi E2.one E2.one = q + qi := by
  simp only [pair, tau, E2.mul, E2.one]; ring

/-- M1: the neutral direction has norm `[2]`. -/
theorem pair_neutral_neutral (q qi : R) (hq : q * qi = 1) :
    pair q qi (neutral q qi) (neutral q qi) = q + qi := by
  simp only [pair, tau, E2.mul, neutral, E2.diag]
  linear_combination (qi + q) * hq

/-- M2: `[2] · diag(1, 0) = q · 1 + n`, entrywise. -/
theorem photon_upper (q qi : R) :
    E2.diag ((q + qi) * 1) ((q + qi) * 0)
      = E2.diag (q * 1 + qi) (q * 1 + -q) := by
  ext <;> simp [E2.diag]

/-- M2: `[2] · diag(0, 1) = qi · 1 - n`, entrywise. -/
theorem photon_lower (q qi : R) :
    E2.diag ((q + qi) * 0) ((q + qi) * 1)
      = E2.diag (qi * 1 - qi) (qi * 1 - -q) := by
  ext <;> simp [E2.diag] <;> ring

end QOU.StandardModel.EWNeutralMixing
