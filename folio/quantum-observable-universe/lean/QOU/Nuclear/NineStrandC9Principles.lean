/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NineStrandConjectureReductions

/-!
# Which principles could force C9-F and C9-H?

Issue #10927, follow-up to #10846 / #10848 / #10880 / #10898. The conjectures themselves are the
compiled classes `NineStrandSaddleFactorises` (C9-F) and `NineStrandHopfQuantum` (C9-H) in
`QOU.Nuclear.NineStrandBetaAmplitude`. This file tests candidate principles that might force them.
The preregistered expectations are in
`computations/probes/nine_strand_c9fh_principles/PREREGISTRATION.md`.

## Results

* **F1, one K-grading on all nine strands, conserved (derived; refutes C9-F's release).** The
  corpus K-weight `kWeight q u n = q^(2u−n)` is a product of one factor per strand. If the same
  grading applies to the lepton strands and the total number of up strands is conserved
  (`1 + 2 = 2 + 1`), the final lepton sector lies in the 1-up weight space of six strands, not in
  the 2-up space of the pre-split sector. The K-weights cancel (`f1_release`), and the release is
  `Λ·(L t_L¹ − L t_Ω²)`. It equals `2Λ·L q` iff `t_L¹ = q²·t_Ω²` (`f1_release_eq_two_log_iff`),
  and that fails for every ordered field and every `q > 1`
  (`cleared_oneUp_gt_sq_mul_twoUp`, `f1_release_ne_two_log`), because
  `u⁶t_L¹ − u²·u⁶t_Ω² = u²(u²−1)(4u⁶−5u⁴+3u²−1)` (`cleared_oneUp_sub_sq_mul_twoUp`).
* **H1, rest energy a function of the sector weight (derived; refutes C9-F ∧ C9-H).** For any
  function `f`, if `E_Ω = f Z_Ω`, `m_e = f Z_L` and C9-F's `Z_L = Z_Ω`, then C9-H fails whenever
  `m_e ≠ 0` (`weight_function_rest_refutes_hopf`). This generalises
  `closure_rest_refutes_hopf` from closure invariants to every function of the weight.
* **H2, GNS vacuum normalisation (negative).** With an injective log and `Λ` a unit, the
  normalised KMS energy vanishes iff the weight equals the vacuum weight
  (`normalised_energy_eq_zero_iff`). The pre-split lepton trace is below 3
  (`six_strand_min_lepton_trace_lt_three_and_norms`) while the identity trace on its 15-dim
  weight space is 15, so `E_Ω ≠ 0` under this normalisation.
* **H3, zero discrete quantum pressure (negative, not formalised here).** Checked on PR #10906
  (`computations/qbeta/c9h_zero_quantum_pressure_probe.py`): the bulk pressure `2 − [2]_q` vanishes
  only at `q = 1`, and zero pressure gives `E_Ω = 0` only for an amplitude constant on each
  component, which is the identity-braid choice of #10880 again.

C9-F and C9-H stay open. What would force them is a principle under which the lepton strands
carry no K-weight, or the pre-split γγ sector carries zero rest energy while the final lepton
sector carries `m_e`; neither is in the corpus. Scope (a) for F1/H2/H3; H1 is a structural
exclusion (b) of the conjunction, from the stated hypotheses.
-/

namespace QOU.Nuclear.NineStrandC9Principles

open QOU.Nuclear.NineStrandBetaAmplitude
open QOU.Nuclear.NineStrandConjectureReductions
open QOU.Nuclear.QBetaSixStrandHaarCatalanSynthesis

/-! ## §1 F1: the lepton trace on the 1-up and 2-up weight spaces -/

section Traces

variable {R : Type*} [CommRing R]

/-- The cost-minimal lepton word `V₀²V₁` on the active `downs = 3` block (dim 4). -/
def minWord3 (u : R) : Matrix (Fin 4) (Fin 4) R := q2V0Down3 u * q2V0Down3 u * q2V1Down3 u

/-- The cost-minimal lepton word `V₀²V₁` on the active `downs = 2` block (dim 6). -/
def minWord2 (u : R) : Matrix (Fin 6) (Fin 6) R := q2V0Down2 u * q2V0Down2 u * q2V1Down2 u

theorem trace_minWord3 (u : R) : (minWord3 u).trace = u ^ 2 - u ^ 4 * (u ^ 2 - 1) ^ 2 := by
  have hv3 : (3 : Fin 4).val = 3 := rfl
  simp only [minWord3, q2V0Down3, q2V1Down3, qAct4Down3S0, qAct4Down3S1Inv, qAct4Down3S1,
    qAct4Down3S2Inv, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.of_apply,
    Fin.sum_univ_four, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two, hv3,
    zero_mul, mul_zero, mul_one, zero_add, add_zero]
  ring

theorem trace_minWord2 (u : R) :
    (minWord2 u).trace = -(u ^ 6) + u ^ 2 - 2 * u ^ 4 * (u ^ 2 - 1) ^ 2 := by
  have hv3 : (3 : Fin 6).val = 3 := rfl
  have hv4 : (4 : Fin 6).val = 4 := rfl
  have hv5 : (5 : Fin 6).val = 5 := rfl
  simp only [minWord2, q2V0Down2, q2V1Down2, qAct4Down2S0, qAct4Down2S1Inv, qAct4Down2S1,
    qAct4Down2S2Inv, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.of_apply,
    Fin.sum_univ_six, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two, hv3, hv4, hv5,
    zero_mul, mul_zero, mul_one, zero_add, add_zero]
  ring

/-- The trace of a 3-vertex word on the 1-up weight space of six strands (dim 6): the two
states with the up strand on a spectator (active block all down, cleared weight `q⁶`) plus the
active `downs = 3` block with both spectators down. Scaled by `q⁻⁶` as in `trWL6MinWord`. -/
def trWL6OneUp (q : Rˣ) (m3 : R → Matrix (Fin 4) (Fin 4) R) : R :=
  (((q⁻¹ : Rˣ) : R)) ^ 6 * (2 * (q : R) ^ 6 + (m3 (q : R)).trace)

/-- Cleared 1-up lepton trace, `u⁶·t_L¹`. -/
def clearedOneUp (u : R) : R := 2 * u ^ 6 + u ^ 2 - u ^ 4 * (u ^ 2 - 1) ^ 2

/-- Cleared 2-up lepton trace, `u⁶·t_Ω²`. -/
def clearedTwoUp (u : R) : R := 3 * u ^ 2 - 4 * u ^ 4 * (u ^ 2 - 1) ^ 2

private theorem inv_pow_six_mul (q : Rˣ) : (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6 = 1 := by
  rw [← mul_pow, Units.mul_inv, one_pow]

theorem oneUp_cleared (q : Rˣ) : (q : R) ^ 6 * trWL6OneUp q minWord3 = clearedOneUp (q : R) := by
  unfold trWL6OneUp clearedOneUp
  rw [trace_minWord3, ← mul_assoc, inv_pow_six_mul, one_mul]
  ring

theorem twoUp_cleared (q : Rˣ) :
    (q : R) ^ 6 * trWL6MinWord q minWord3 minWord2 = clearedTwoUp (q : R) := by
  unfold trWL6MinWord clearedTwoUp
  rw [trace_minWord3, trace_minWord2, ← mul_assoc, inv_pow_six_mul, one_mul]
  ring

/-- **The factorisation behind F1.** -/
theorem cleared_oneUp_sub_sq_mul_twoUp (u : R) :
    clearedOneUp u - u ^ 2 * clearedTwoUp u =
      u ^ 2 * (u ^ 2 - 1) * (4 * u ^ 6 - 5 * u ^ 4 + 3 * u ^ 2 - 1) := by
  unfold clearedOneUp clearedTwoUp
  ring

end Traces

section TracesOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **For `u > 1` the 1-up trace exceeds `u²` times the 2-up trace.** -/
theorem cleared_oneUp_gt_sq_mul_twoUp (u : R) (hu : 1 < u) :
    u ^ 2 * clearedTwoUp u < clearedOneUp u := by
  have hx : 1 < u ^ 2 := by nlinarith
  have h1 : 0 < u ^ 2 - 1 := by linarith
  have h2 : 0 < 4 * u ^ 6 - 5 * u ^ 4 + 3 * u ^ 2 - 1 := by
    have e : 4 * u ^ 6 - 5 * u ^ 4 + 3 * u ^ 2 - 1 =
        (u ^ 2 - 1) * (4 * (u ^ 2) ^ 2 - u ^ 2 + 2) + 1 := by ring
    have h3 : 0 < 4 * (u ^ 2) ^ 2 - u ^ 2 + 2 := by nlinarith
    rw [e]; nlinarith
  have hpos : 0 < u ^ 2 * (u ^ 2 - 1) * (4 * u ^ 6 - 5 * u ^ 4 + 3 * u ^ 2 - 1) := by
    have : 0 < u ^ 2 := by positivity
    positivity
  have := cleared_oneUp_sub_sq_mul_twoUp u
  linarith

end TracesOrdered

/-! ## §2 F1: the release under one conserved K-grading -/

section F1

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **F1 release.** Neutron core `1` up of `3`, pre-split lepton sector `2` ups of `6`; proton
core `2` of `3`, final lepton sector `1` of `6`. Up count and strand count are conserved, so the
K-weights cancel and the release is the lepton trace ratio. -/
theorem f1_release (L : UnitLog R K) (Λ : K) (q κ tc tΩ tL : Rˣ) :
    kmsEnergy L Λ ((kWeight q 1 3 * tc) * (kWeight q 2 6 * tΩ) * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * (kWeight q 1 6 * tL) * κ) =
      Λ * (L tL - L tΩ) :=
  uniform_release_eq_lepton_ratio L Λ q κ tc tΩ tL 1 3 2 6 2 3 1 6 (by norm_num) (by norm_num)

/-- **F1 gives `2Λ·L q` iff `L t_L = L(q²·t_Ω)`.** -/
theorem f1_release_eq_two_log_iff (L : UnitLog R K) (Λ : K) (hΛ : IsUnit Λ) (q κ tc tΩ tL : Rˣ) :
    kmsEnergy L Λ ((kWeight q 1 3 * tc) * (kWeight q 2 6 * tΩ) * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * (kWeight q 1 6 * tL) * κ) = 2 * Λ * L q ↔
      L tL = L (q ^ 2 * tΩ) := by
  rw [f1_release, L.map_mul, L.map_pow]
  push_cast
  constructor
  · intro h
    have h' : Λ * (L tL - L tΩ - 2 * L q) = Λ * 0 := by linear_combination h
    have := hΛ.mul_left_cancel h'
    linear_combination this
  · intro h
    rw [h]; ring

end F1

section F1Ordered

variable {R K : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [CommRing K]

/-- **F1 does not give the C9-F release.** For an injective log, `Λ` a unit and `q > 1`, the
release under one conserved K-grading, with both lepton sectors the cost-minimal word `V₀²V₁`,
is not `2Λ·L q`. -/
theorem f1_release_ne_two_log (L : UnitLog R K) (hinj : Function.Injective L.toFun) (Λ : K)
    (hΛ : IsUnit Λ) (q κ tc tΩ tL : Rˣ) (hq : 1 < (q : R))
    (hΩ : (tΩ : R) = trWL6MinWord q minWord3 minWord2) (hL : (tL : R) = trWL6OneUp q minWord3) :
    kmsEnergy L Λ ((kWeight q 1 3 * tc) * (kWeight q 2 6 * tΩ) * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * (kWeight q 1 6 * tL) * κ) ≠ 2 * Λ * L q := by
  intro h
  have hlog := (f1_release_eq_two_log_iff L Λ hΛ q κ tc tΩ tL).1 h
  have heq : tL = q ^ 2 * tΩ := hinj hlog
  have hR : (tL : R) = (q : R) ^ 2 * (tΩ : R) := by
    rw [heq]; push_cast; ring
  have hc : clearedOneUp (q : R) = (q : R) ^ 2 * clearedTwoUp (q : R) := by
    rw [← oneUp_cleared, ← twoUp_cleared, ← hL, ← hΩ, hR]; ring
  have := cleared_oneUp_gt_sq_mul_twoUp (q : R) hq
  linarith

end F1Ordered

/-! ## §3 H1: a rest energy that is a function of the sector weight -/

section H1

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **H1.** If the rest energy of a lepton sector is any function `f` of its weight, and C9-F's
lepton equality `Z_L = Z_Ω` holds, then C9-H fails whenever `m_e ≠ 0`. -/
theorem weight_function_rest_refutes_hopf (f : Rˣ → K) (ZΩ ZL : Rˣ) (mn mp me EΩ ΔF : K)
    [NineStrandEnergyBalance mn mp me EΩ ΔF] (hΩ : EΩ = f ZΩ) (hL : me = f ZL) (hF : ZL = ZΩ)
    (hme : me ≠ 0) : ¬ NineStrandHopfQuantum mn mp me ΔF :=
  closure_rest_refutes_hopf mn mp me EΩ me ΔF (by rw [hΩ, hL, hF]) rfl hme

end H1

/-! ## §4 H2: GNS vacuum normalisation -/

section H2

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **H2.** The vacuum-normalised KMS energy `−Λ·L(Z·Z_vac⁻¹)` vanishes iff `Z = Z_vac`, for an
injective log and `Λ` a unit. -/
theorem normalised_energy_eq_zero_iff (L : UnitLog R K) (hinj : Function.Injective L.toFun)
    (Λ : K) (hΛ : IsUnit Λ) (Z Zvac : Rˣ) : kmsEnergy L Λ (Z * Zvac⁻¹) = 0 ↔ Z = Zvac := by
  unfold kmsEnergy
  constructor
  · intro h
    have h' : Λ * L (Z * Zvac⁻¹) = Λ * L 1 := by rw [L.map_one]; linear_combination -h
    have h1 : Z * Zvac⁻¹ = 1 := hinj (hΛ.mul_left_cancel h')
    exact mul_inv_eq_one.mp h1
  · intro h
    rw [h, mul_inv_cancel, L.map_one, mul_zero, neg_zero]

end H2

end QOU.Nuclear.NineStrandC9Principles
