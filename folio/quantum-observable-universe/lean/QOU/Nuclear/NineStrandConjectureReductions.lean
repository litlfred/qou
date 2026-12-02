/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NineStrandBetaAmplitude

/-!
# Reductions of the 9-strand conjectures C9-H and C9-F

Issue #10846. Owner, 2026-12-02: "work on conjectures".

## C9-H is a statement about the rest energy of the pre-split lepton sector

Let `E_Ω` be the rest energy of the neutral lepton sector `Ω` before the transition, and suppose
the release `ΔF` is the whole rest-energy drop across `n ⊗ Ω → p ⊗ e⁻ ⊗ ν̄`
(`ΔF = m_n + E_Ω − (m_p + m_e + 0)`, the `ν̄` being the unknot of rest energy `0`). Then:

* `hopf_iff_omega_massless`: C9-H (`m_n − m_p = m_e + ΔF`) holds iff `E_Ω = 0`;
* `logReading_iff_omega_carries_me`: the log-law reading (`m_n − m_p = ΔF`) holds iff
  `E_Ω = m_e`;
* `omega_massless_of_split`: if `Ω` is a split union of two components of rest energy `0`, then
  `E_Ω = 0`.

So C9-H is replaced by one question: does the γγ sector carry rest energy before it splits?
The balance itself is stated as a hypothesis (`NineStrandEnergyBalance`), not proved.

## C9-F: which lepton weight

`NineStrandBetaAmplitude.release_eq_two_log_iff` shows the `2Λ·L q` release needs equal lepton
log-weights. `LeptonClosure` (postulate R1) is the bookkeeping that gives it: each lepton factor
is the full-module quantum trace of its word. `release_of_closure` derives the release from it.
R1 is a postulate, not derived.
-/

namespace QOU.Nuclear.NineStrandConjectureReductions

open QOU.Nuclear.NineStrandBetaAmplitude

section HopfReduction

variable {K : Type*} [CommRing K]

/-- **Hypothesis (energy balance).** The release is the rest-energy drop across the transition. -/
class NineStrandEnergyBalance (mn mp me EΩ ΔF : K) : Prop where
  balance : ΔF = mn + EΩ - (mp + me + 0)

/-- **C9-H iff the γγ sector is massless before it splits.** -/
theorem hopf_iff_omega_massless (mn mp me EΩ ΔF : K) [h : NineStrandEnergyBalance mn mp me EΩ ΔF] :
    NineStrandHopfQuantum mn mp me ΔF ↔ EΩ = 0 := by
  have hb := h.balance
  constructor
  · intro hH
    have := hH.carried
    linear_combination -hb - this
  · intro h0
    exact ⟨by linear_combination -hb - h0⟩

/-- **The log-law reading iff the γγ sector already carries `m_e`.** -/
theorem logReading_iff_omega_carries_me (mn mp me EΩ ΔF : K)
    [h : NineStrandEnergyBalance mn mp me EΩ ΔF] : mn - mp = ΔF ↔ EΩ = me := by
  have hb := h.balance
  constructor
  · intro hl; linear_combination -hb - hl
  · intro he; linear_combination -hb - he

/-- **A split union of two massless components is massless** (rest energy additive over split
components, the same threshold additivity as `kmsEnergy_split`). -/
theorem omega_massless_of_split (EΩ E₁ E₂ : K) (hsplit : EΩ = E₁ + E₂) (h₁ : E₁ = 0)
    (h₂ : E₂ = 0) : EΩ = 0 := by
  rw [hsplit, h₁, h₂, add_zero]

/-- Under the balance and a massless split `Ω`, `Q_β` is the release. -/
theorem qbeta_eq_release_of_massless_split (mn mp me EΩ ΔF E₁ E₂ : K)
    [h : NineStrandEnergyBalance mn mp me EΩ ΔF] (hsplit : EΩ = E₁ + E₂) (h₁ : E₁ = 0)
    (h₂ : E₂ = 0) : qValue mn mp me = ΔF := by
  have h0 := omega_massless_of_split EΩ E₁ E₂ hsplit h₁ h₂
  have hb := h.balance
  unfold qValue
  linear_combination -hb - h0

end HopfReduction

section Closure

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **Postulate R1 (lepton closure).** Both lepton factors are the quantum trace `T` of the
closed lepton word over the whole module, so they are the same unit whatever the charge
sector. Not derived; it does not conserve the K-charge of the weights. -/
class LeptonClosure (ZΩ ZL : Rˣ) : Prop where
  closed : ∃ T : Rˣ, ZΩ = T ∧ ZL = T

/-- **Under R1 the fixed-sector release is `2Λ·L q`.** -/
theorem release_of_closure (L : UnitLog R K) (Λ : K) (q κ tc ZΩ ZL : Rˣ) [h : LeptonClosure ZΩ ZL] :
    kmsEnergy L Λ ((kWeight q 1 3 * tc) * ZΩ * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * ZL * κ) = 2 * Λ * L q := by
  obtain ⟨T, hΩ, hL⟩ := h.closed
  rw [release_decomposition, hΩ, hL]
  ring

end Closure

/-! ## R1 and C9-H pull against each other

The closure of the cost-minimal word `V₀²V₁` is the same link for `Ω` and for `L` (that is what
R1 uses), and that link is not split: it contains a pair with linking number `1`, the Hopf
quantum (computed in `qbeta_nine_strand_kms_amplitude_probe.py`). If the rest energy of the
lepton sector is a function of its closure, then `E_Ω = E_L = m_e`, and the balance gives the
log-law reading, not C9-H. -/

section Tension

variable {K : Type*} [CommRing K]

/-- **Closure-invariant rest energy forces the log-law reading.** -/
theorem closure_rest_forces_log_reading (mn mp me EΩ EL ΔF : K)
    [h : NineStrandEnergyBalance mn mp me EΩ ΔF] (hsame : EΩ = EL) (hL : EL = me) :
    mn - mp = ΔF :=
  (logReading_iff_omega_carries_me mn mp me EΩ ΔF).2 (hsame.trans hL)

/-- **…and then C9-H fails whenever `m_e ≠ 0`.** -/
theorem closure_rest_refutes_hopf (mn mp me EΩ EL ΔF : K)
    [h : NineStrandEnergyBalance mn mp me EΩ ΔF] (hsame : EΩ = EL) (hL : EL = me)
    (hme : me ≠ 0) : ¬ NineStrandHopfQuantum mn mp me ΔF := by
  intro hH
  have h0 := (hopf_iff_omega_massless mn mp me EΩ ΔF).1 hH
  exact hme (hL ▸ hsame ▸ h0)

end Tension

end QOU.Nuclear.NineStrandConjectureReductions
