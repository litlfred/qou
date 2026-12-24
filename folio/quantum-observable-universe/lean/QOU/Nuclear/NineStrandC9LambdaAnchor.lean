/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NineStrandBetaAmplitude

/-!
# C9-Λ: a scale can only be forced by an anchor

Issue #10846, round 2. Preregistration: `docs/audits/2026-12-03-c9-lambda-anchor-preregistration.md`.

The KMS state of the nine-strand saddle is fixed by dimensionless data. The scale `Λ` only turns
the free energy `F = −Λ·L(Z)` into an energy. So a principle that fixes `Λ` relative to the
CAL-1 unit `m_e` has to be an **anchor**: an equation `m_e = F_X` for some state `X` read at the
same temperature. This file proves what an anchor does, division-free over a commutative ring.

* `anchor_release_ratio`: with an anchor `m_e = −Λ·L(Z_X)` and the release `Q = 2Λ·L(q)`,
  `Q·L(Z_X) = −2·m_e·L(q)`. So `Q/m_e = −2·L(q)/L(Z_X)` and `Λ` drops out: choosing the anchor
  is the whole content of the scale.
* `two_anchors_same_log`: one temperature with two anchors at the same energy forces
  `L(Z_X) = L(Z_Y)`. Two anchors with different log-weights cannot share one temperature.
* `NineStrandElectronAnchor` (**conjecture C9-Λe**, a class with no instance): the CAL-1 unit is
  the KMS free energy of the electron word at the core's temperature. Under C9-F, C9-H and C9-Λe,
  `qbeta_of_electron_anchor` gives `Q_β·L(Z_e) = −2·m_e·L(q)`.

Numbers (probe `computations/qbeta/qbeta_c9_lambda_anchor_probe.py`, not used here): with `Z_e` the
convention-D Markov state of `σ₁σ₂σ₁`, `Λ/m_e = 2.707` and `Q_β` misses by −63.1 %; the ruled
binding anchor `E₀` gives `Λ/m_e = 8.19`. Under one temperature the two anchors disagree by a
factor of three, so one temperature with both anchors is excluded at scope (a), given the electron
word and convention D. Scope (a).
-/

namespace QOU.Nuclear.NineStrandC9LambdaAnchor

open QOU.Nuclear.NineStrandBetaAmplitude

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **An anchor fixes the ratio, not `Λ`.** If `m_e` is the KMS free energy of a state `Z_X` at
temperature `Λ`, and the release is `2Λ·L(q)`, then `Q·L(Z_X) = −2·m_e·L(q)`. -/
theorem anchor_release_ratio (L : UnitLog R K) (Λ me Q : K) (q ZX : Rˣ)
    (hanchor : me = kmsEnergy L Λ ZX) (hQ : Q = 2 * Λ * L q) :
    Q * L ZX = -(2 * me * L q) := by
  subst hanchor hQ
  unfold kmsEnergy
  ring

/-- **One temperature, two anchors.** If two states both carry the energy `m_e` at the same
temperature `Λ ≠ 0`, their log-weights agree. -/
theorem two_anchors_same_log [IsDomain K] (L : UnitLog R K) (Λ me : K) (ZX ZY : Rˣ)
    (hΛ : Λ ≠ 0) (hX : me = kmsEnergy L Λ ZX) (hY : me = kmsEnergy L Λ ZY) :
    L ZX = L ZY := by
  have h : Λ * (L ZX - L ZY) = 0 := by
    unfold kmsEnergy at hX hY
    linear_combination hX - hY
  rcases mul_eq_zero.mp h with h0 | h0
  · exact absurd h0 hΛ
  · exact sub_eq_zero.mp h0

/-- **Conjecture C9-Λe (electron anchor).** At the temperature `Λ` of the core transition, the
CAL-1 unit `m_e` is the KMS free energy of the electron's weight `Z_e`. No instance: this is the
one-temperature principle extended to the CAL-1 sector, stated so it can be tested, not assumed. -/
class NineStrandElectronAnchor (L : UnitLog R K) (Λ me : K) (Ze : Rˣ) : Prop where
  anchor : me = kmsEnergy L Λ Ze

/-- **Conditional: under C9-F, C9-H and C9-Λe, `Q_β·L(Z_e) = −2·m_e·L(q)`.** The scale `Λ` is gone;
`Q_β/m_e` is a ratio of two logarithms of weights. -/
theorem qbeta_of_electron_anchor (L : UnitLog R K) (Λ : K) (q Ze : Rˣ) (mn mp me ΔF : K)
    [NineStrandSaddleFactorises L Λ q ΔF] [NineStrandHopfQuantum mn mp me ΔF]
    [hA : NineStrandElectronAnchor L Λ me Ze] :
    qValue mn mp me * L Ze = -(2 * me * L q) :=
  anchor_release_ratio L Λ me _ q Ze hA.anchor (qbeta_eq_release L Λ q mn mp me ΔF)

end QOU.Nuclear.NineStrandC9LambdaAnchor
