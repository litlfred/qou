/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.MuonLeptonRelation
import QOU.StandardModel.KoideFibreDimension

/-!
# QOU.MassTheory.LeptonTwoRuleReading — the two-rule lepton reading (no instance)

Named reading on the lepton ladder N5 (owner card, 2026-12-15: *"Split now, keep searching"*;
Lean statement chosen by owner card, 2026-12-22). Generation 2 (the muon) is read by the volume
rule `ħ_q² m_μ = Vol(4₁) m_e`, and generation 3 (the tau) is read by the Koide trace on the
rank-two fibre. The class bundles the two rules; it has **no instance**, so everything below is
conditional on it.

The charged-lepton masses are written as squares `m_ℓ = u ℓ ^ 2` of the entries of `u : Fin 3 → K`
(`0` electron, `1` muon, `2` tau), because Koide's `Q` is a statement about `u`. The Koide balance
is the singlet/doublet sector balance at fibre dimension `d = 2` of
`KoideFibreDimension.koide_fibre_two`; it is a hypothesis here, as it is there.

Proved under the reading:
* `muon_rule`: `ħ_q² · m_μ = Vol(4₁) · m_e`;
* `koide_two_thirds`: `Q = (Σ u²) / (Σ u)² = 2/3`;
* `koide_cleared`: `3 Σ u² = 2 (Σ u)²` (no inverses);
* `tau_quadratic`: `u_τ` is a root of `X² − 4(u_e + u_μ) X + (u_e² + u_μ² − 4 u_e u_μ)`, so the
  tau is fixed by the electron and the muon.

Why two rules: `Observations.TauConnectorMonodromy.tau_le_two_mu` shows that one volume rule for
both generations forces `m_τ ≤ 2 m_μ`. Whether a single rule covers both stays open.

Ring-first: any commutative ring, `Ring.inverse` for division. No `sorry`, no axiom, no measured
value.
-/

namespace QOU.MassTheory.LeptonReading

open QOU.MassTheory.MuonRelation
open QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
open QOU.StandardModel.KoideFibreDimension

variable {K : Type*} [CommRing K]

/-- **Named reading (no instance).** The volume rule fixes the muon and the Koide trace on the
rank-two fibre fixes the tau. The masses are `m_ℓ = u ℓ ^ 2`; `v` is `Vol(4₁)`, a period. -/
class LeptonTwoRuleReading (q v : K) (u : Fin 3 → K) : Prop where
  /-- Generation 2: the volume rule `m_μ / m_e = Vol(4₁) / ħ_q²`. -/
  muon : MuonLeptonRelation q v (u 1 ^ 2) (u 0 ^ 2)
  /-- `u_e + u_μ + u_τ` is a unit. -/
  sum_unit : IsUnit (u 0 + u 1 + u 2)
  /-- `2` is a unit. -/
  two_unit : IsUnit (2 : K)
  /-- `3` is a unit. -/
  three_unit : IsUnit (3 : K)
  /-- Generation 3: the Koide sector balance at fibre dimension `2`. -/
  koide_balance : normSq3 (threeDoubletVec u) * ((2 : K) ^ 3 - 2 * 2) =
    normSq3 (threeSingletVec u) * (2 * 2)

variable {q v : K} {u : Fin 3 → K}

/-- **The volume rule for the muon.** `ħ_q² · m_μ = Vol(4₁) · m_e`. -/
theorem muon_rule [h : LeptonTwoRuleReading q v u] :
    hbarQ q ^ 2 * u 1 ^ 2 = v * u 0 ^ 2 :=
  @hbar_sq_mul_mMu K _ q v (u 1 ^ 2) (u 0 ^ 2) h.muon

/-- **Koide for the three generations.** `Q = (Σ u²) / (Σ u)² = 2/3`. -/
theorem koide_two_thirds [h : LeptonTwoRuleReading q v u] :
    normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) = 2 * Ring.inverse 3 :=
  koide_fibre_two h.sum_unit h.three_unit h.two_unit h.koide_balance

/-- **Koide, cleared of inverses.** `3 Σ u² = 2 (Σ u)²`. -/
theorem koide_cleared [h : LeptonTwoRuleReading q v u] :
    3 * normSq3 u = 2 * (u 0 + u 1 + u 2) ^ 2 := by
  have hQ := koide_two_thirds (q := q) (v := v) (u := u)
  have eS := Ring.mul_inverse_cancel _ (h.sum_unit.pow 2)
  have e3 := Ring.mul_inverse_cancel _ h.three_unit
  linear_combination (-3 * normSq3 u) * eS + 3 * (u 0 + u 1 + u 2) ^ 2 * hQ +
    2 * (u 0 + u 1 + u 2) ^ 2 * e3

/-- **The tau is fixed by the electron and the muon.** `u_τ` is a root of
`X² − 4(u_e + u_μ) X + (u_e² + u_μ² − 4 u_e u_μ)`. -/
theorem tau_quadratic [LeptonTwoRuleReading q v u] :
    u 2 ^ 2 - 4 * (u 0 + u 1) * u 2 + (u 0 ^ 2 + u 1 ^ 2 - 4 * u 0 * u 1) = 0 := by
  have hc := koide_cleared (q := q) (v := v) (u := u)
  unfold normSq3 at hc
  linear_combination hc

end QOU.MassTheory.LeptonReading
