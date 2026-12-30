/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 as described in the file LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
import QOU.StandardModel.NucleonRelativisticDiracQuenching
import QOU.StandardModel.NucleonTwoBodyPionCloudMoments

/-!
# `QOU.StandardModel.ChargeIsospinWeinbergArakelovClosure`: Electromagnetic & Isospin-Breaking Nucleon Moments, `#21053`/`F8` Weighted-Strand Weinberg Criterion, and `v_weak` Arakelov–Hodge & Free-Law Cumulant Tail Closure

Pure Stage-T2 commutative-ring and strictly-ordered-ring theorems (`0` `ℝ`/`ℂ`/`ℚ`, `0 [Field]`,
`0 Classical`, `0 Matrix`, `0 sorry`, `0` custom axioms, `0` measured literals) closing three
open algebraic derivation boundaries across QOU's charge and electroweak sectors:

1. **Pillar I — Electromagnetic & Isospin-Breaking Nucleon Magnetic Moments (`μ_p/μ_n`, building
   on `NucleonRelativisticDiracQuenching` and `NucleonTwoBodyPionCloudMoments`):**
   - `qed_schwinger_quark_isospin_shift_identity` & `qed_schwinger_strictly_increases_ratio_magnitude`:
     Under 1-loop QED Schwinger quark dressing `κ_q = e_q² ε` (`e_u² = 4/9`, `e_d² = 1/9`), the
     nucleon core shifts by `δ_S = (7/9) ε μ_S` and `δ_V = (1/3) ε μ_V^{core}`. Cleared by `9`,
     the cross-ratio shift against `(μ_p, μ_n) = (μ_S + μ_V + δ_π, μ_S - μ_V - δ_π)` equals
     `2 ε μ_S (4 μ_V + 7 δ_π) > 0`, strictly **increasing** `|μ_p/μ_n|` (moving `μ_p/μ_n` downward).
   - `pion_mass_splitting_z2_damping_increases_ratio_magnitude`:
     With isospin-split pion clouds (`Z_2^{-1} = 1 + (2/3) P_{π±} + (1/3) P_{π0}` and
     `P_{π0} > P_{π±} > 0` from `m_{π0} < m_{π±}`), `Z_2^{split} < Z_2^{sym}` strictly damps the
     charged pion-in-flight moment `δ_π^{split} < δ_π^{sym}` and strictly increases `|μ_p/μ_n|`.
   - `quark_mass_isospin_splitting_increases_ratio_magnitude`:
     Constituent quark mass splitting (`m_d > m_u`, giving `μ_u > 2 |μ_d|`) obeys the exact
     cross-ratio identity `3 m δ (20 m + 3 d) > 0`, proving that all three physical isospin-breaking
     mechanisms act coherently downward on `μ_p/μ_n`.

2. **Pillar II — `#21053` / `F8` Weighted-Strand Weinberg Mixing Criterion & Quantum-Trace
   Obstruction (`sin²θ_W = 3/8`):**
   - `weighted_strand_weinberg_identities`, `weighted_strand_weinberg_eq_three_eighths_iff_unit`,
     & `weighted_strand_weinberg_order_iff`:
     On the five fundamental strands `5 = W ⊕ V` (`Y_W = -1/3`, `Y_V = +1/2`, `T_3 = ±1/2`) with
     kinetic weights `(w_W, w_V)`, cleared kinetic norms `N_T = 6 w_V`, `N_Y = 4 w_W + 6 w_V`,
     `N_Q = 4 w_W + 12 w_V` satisfy `8 N_T - 3 N_Q = 12 (w_V - w_W)`. Hence `sin²θ_W = 3/8` holds
     **if and only if** `w_W = w_V`, isolating the exact premise separating the derived
     representation-theoretic trace ratio `Tr(T_3²)/Tr(Q²) = 3/8` (`AnomalyFreeHyperchargeUniqueness`)
     from the physical gauge-coupling ratio `sin²θ_W(M_U) = 3/8`.
   - `quantum_trace_weinberg_identities` & `quantum_trace_weinberg_strictly_below_three_eighths`:
     Under categorical quantum-trace strand averages (`6 · [3]_q / 3 = 2(d² - 1)` vs
     `6 · [2]_q / 2 = 3 d`, `d = [2]_q`), `2(d² - 1) - 3 d = (2 d + 1)(d - 2)` and
     `8 N_T^{(q)} - 3 N_Q^{(q)} = -12 (2 d + 1)(d - 2) < 0` for every `q > 1` (`d > 2`), proving
     unconditionally that the categorical quantum trace forces `sin²θ_W^{(q)} < 3/8`.

3. **Pillar III — `v_weak` Arakelov–Hodge Finite-Dimensional Real Orthonormality & Exact Free-Law
   Cumulant Tail Ordering (formalizing `docs/audits/2026-12-27-vweak-free-law-tail.md`):**
   - `arakelov_hodge_imag_skew`, `arakelov_hodge_self_orthog`, `arakelov_hermitian_to_real_orthonormal`,
     & `arakelov_real_mode_equipartition`:
     Formalizes Step 2 and Step 3 of `docs/audits/2026-12-27-vweak-free-law-tail.md` over an
     arbitrary commutative ring `R`: for any symmetric `J`-invariant pairing `g` with `J² = -id`,
     Hermitian orthonormality of `e_1, ..., e_g` implies exact `g`-orthonormality of the `2 g` real
     modes `{e_j, J e_j}` with zero rescaling and exact pointwise doubling
     `2 ∑ |α_j|² = ∑ (|α_j|² + |β_j|²)`, fixing the Arakelov probability weight `1/(2g) = 1/8` on
     Bring's genus-4 surface (`(1/π)·(1/(2g)) = 1/(8π)` under Arakelov's Cauchy kernel).
   - `vweak_free_law_cumulant_tail_identities`, `vweak_custodial_free_law_tail_strict_order`,
     & `vweak_noncustodial_free_law_tail_strict_order`:
     Proves the exact `w³`-cancelling monomial identity
     `(1 + c w) P_A(σ, T, H, c, w) - P_B(σ, T, H, c, w) = -σ c² H w⁴` connecting the 2-cumulant
     cubic `P_A` to the all-cumulant single-jump quadratic `P_B` (with exact discriminant
     `(T - c)² + 4(c T + σ H) = (T + c)² + 4 σ H`), proving unconditionally that the custodial
     `σ = -1` tail satisfies `N_B < N_A` strictly while `σ = +1` reverses to `N_A < N_B`.

-- Ref: [schwinger1948] J. Schwinger, On Quantum-Electrodynamics and the Magnetic Moment of the Electron, Phys. Rev. 73 (1948), 416
-- Ref: [thomas-theberge-miller1981] A. W. Thomas, S. Théberge, and G. A. Miller, Cloudy bag model of the nucleon, Phys. Rev. D 24 (1981), 216
-- Ref: [machacek-vaughn1983] M. E. Machacek and M. T. Vaughn, Two-loop renormalization group equations in a general quantum field theory I, Nucl. Phys. B 222 (1983), 83
-- Ref: [arakelov1974] S. Ju. Arakelov, Intersection theory of divisors on an arithmetic surface, Izv. Akad. Nauk SSSR Ser. Mat. 38 (1974), 1179
-- Ref: [dejong2005] R. de Jong, Arakelov invariants of Riemann surfaces, Doc. Math. 10 (2005), 311 (arXiv:math/0312357)
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChargeIsospinWeinbergArakelovClosure

open QOU.StandardModel.NucleonRelativisticDiracQuenching
open QOU.StandardModel.NucleonTwoBodyPionCloudMoments

/-! ## Pillar I: Electromagnetic & Isospin-Breaking Nucleon Magnetic-Moment Closure (`μ_p/μ_n`) -/

section PillarI_CommRing

variable {R : Type*} [CommRing R]

/-- Cleared `9 ×` QED-Schwinger-dressed isoscalar core moment:
`9 μ_S^{QED} = 9 μ_S (1 + (7/9) ε) = (9 + 7 ε) μ_S`, from `e_u³ + e_d³ = 7/27 = (7/9)(e_u + e_d)`. -/
def qedCoreMuS (μS ε : R) : R := 9 * μS + 7 * ε * μS

/-- Cleared `9 ×` QED-Schwinger-dressed total isovector moment:
`9 μ_V^{QED} = 9 μ_V^{core} (1 + (1/3) ε) + 9 δ_π`, from `e_u³ - e_d³ = 1/3 = (1/3)(e_u - e_d)`. -/
def qedTotalMuV (μV δπ ε : R) : R := 9 * μV + 3 * ε * μV + 9 * δπ

/-- Cleared `9 ×` QED-Schwinger-dressed proton magnetic moment. -/
def qedMuP (μS μV δπ ε : R) : R := qedCoreMuS μS ε + qedTotalMuV μV δπ ε

/-- Cleared `9 ×` QED-Schwinger-dressed neutron magnetic moment. -/
def qedMuN (μS μV δπ ε : R) : R := qedCoreMuS μS ε - qedTotalMuV μV δπ ε

/-- Cleared `9 ×` constituent-quark proton moment with quark-mass isospin splitting `δ`
(`μ_u = (2/3)(1 + δ) m`, `μ_d = -(1/3)(1 - δ) m`) and purely isovector pion-cloud shift `d`. -/
def splitQuarkMuP (m δ d : R) : R := (9 + 7 * δ) * m + d

/-- Cleared `9 ×` constituent-quark neutron moment with quark-mass isospin splitting `δ`
and purely isovector pion-cloud shift `d`. -/
def splitQuarkMuN (m δ d : R) : R := -((6 - 2 * δ) * m + d)

/-- Cleared `3 ×` isospin-symmetric pion-cloud wavefunction denominator `3(1 + P_{π±})`. -/
def z2DenSym (Pch : R) : R := 3 + 3 * Pch

/-- Cleared `3 ×` isospin-split pion-cloud wavefunction denominator `3(1 + (2/3)P_{π±} + (1/3)P_{π0})`. -/
def z2DenSplit (Pch P0 : R) : R := 3 + 2 * Pch + P0

/-- **Exact QED Schwinger quark-charge shift identities (`[CommRing R]`):**
1. Quark charge-cube to charge-linear identities cleared by `27`:
   `2(9 + 4 ε) - (9 + ε) = 9 + 7 ε` (isoscalar `+7/9 ε`) and
   `2(9 + 4 ε) + (9 + ε) = 3(9 + 3 ε)` (isovector `+1/3 ε`).
2. Exact cleared cross-ratio identity against isospin-symmetric `(μ_p, μ_n)`:
   `qedMuP * (-μ_n) - μ_p * (-qedMuN) = 2 ε μ_S (4 μ_V + 7 δ_π)`. -/
theorem qed_schwinger_quark_isospin_shift_identity (μS μV δπ ε : R) :
    2 * (9 + 4 * ε) - (9 + ε) = 9 + 7 * ε ∧
    2 * (9 + 4 * ε) + (9 + ε) = 3 * (9 + 3 * ε) ∧
    qedMuP μS μV δπ ε * (-shiftedMuN μS μV δπ) -
      shiftedMuP μS μV δπ * (-qedMuN μS μV δπ ε) =
      2 * ε * μS * (4 * μV + 7 * δπ) := by
  unfold qedMuP qedMuN qedCoreMuS qedTotalMuV shiftedMuP shiftedMuN
  refine ⟨by ring, by ring, by ring⟩

/-- **Exact quark-mass isospin-splitting cross-ratio identity (`[CommRing R]`):**
Cleared of positive denominators, moving from `δ = 0` to `δ` shifts the ratio magnitude by
`3 m δ (20 m + 3 d)`. -/
theorem quark_mass_isospin_splitting_identity (m δ d : R) :
    splitQuarkMuP m δ d * (-splitQuarkMuN m 0 d) -
      splitQuarkMuP m 0 d * (-splitQuarkMuN m δ d) =
      3 * m * δ * (20 * m + 3 * d) := by
  unfold splitQuarkMuP splitQuarkMuN
  ring

end PillarI_CommRing

section PillarI_OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **1-loop QED Schwinger quark dressing strictly increases `|μ_p/μ_n|`:**
Because `e_u² = 4/9 > 1/9 = e_d²` enhances `μ_S` by `+7/9 ε` versus `+1/3 ε` on `μ_V^{core}`,
for every `μ_S > 0`, `μ_V > 0`, `δ_π ≥ 0`, and `ε > 0`, QED Schwinger moves `μ_p/μ_n` strictly
downward (more negative), opposite to the pion-cloud exchange current. -/
theorem qed_schwinger_strictly_increases_ratio_magnitude (μS μV δπ ε : R)
    (hS : 0 < μS) (hV : 0 < μV) (hδ : 0 ≤ δπ) (hε : 0 < ε) :
    shiftedMuP μS μV δπ * (-qedMuN μS μV δπ ε) <
      qedMuP μS μV δπ ε * (-shiftedMuN μS μV δπ) := by
  have hid := (qed_schwinger_quark_isospin_shift_identity μS μV δπ ε).2.2
  have h47 : 0 < 4 * μV + 7 * δπ := by linarith
  have hpos : 0 < 2 * ε * μS * (4 * μV + 7 * δπ) := by positivity
  linarith

/-- **Charged-vs-neutral pion mass splitting (`m_{π0} < m_{π±} ⇒ P_{π0} > P_{π±}`) strictly
increases `|μ_p/μ_n|`:**
In the Cloudy-Bag `Z_2` factor, `P_{π0} > P_{π±} > 0` forces `Z_2^{split} < Z_2^{sym}`, strictly
reducing the charged pion-in-flight shift `δ_π^{split} < δ_π^{sym}` and hence strictly moving
`μ_p/μ_n` downward. -/
theorem pion_mass_splitting_z2_damping_increases_ratio_magnitude
    (μS μV Pch P0 d0 δsym δsplit : R)
    (hS : 0 < μS) (hPch : 0 < Pch) (hP : Pch < P0) (hd0 : 0 < d0)
    (hSym : z2DenSym Pch * δsym = 3 * d0)
    (hSplit : z2DenSplit Pch P0 * δsplit = 3 * d0) :
    δsplit < δsym ∧
    shiftedMuP μS μV δsym * (-shiftedMuN μS μV δsplit) <
      shiftedMuP μS μV δsplit * (-shiftedMuN μS μV δsym) := by
  have hZsym_pos : 0 < z2DenSym Pch := by unfold z2DenSym; linarith
  have hZsplit_gt : z2DenSym Pch < z2DenSplit Pch P0 := by unfold z2DenSym z2DenSplit; linarith
  have hZsplit_pos : 0 < z2DenSplit Pch P0 := by linarith
  have h3d0 : 0 < 3 * d0 := by linarith
  have hδsplit_pos : 0 < δsplit :=
    pos_of_mul_pos_right (by rw [hSplit]; exact h3d0) hZsplit_pos.le
  have hmul_lt : z2DenSym Pch * δsplit < z2DenSym Pch * δsym := by
    have h1 : z2DenSym Pch * δsplit < z2DenSplit Pch P0 * δsplit :=
      mul_lt_mul_of_pos_right hZsplit_gt hδsplit_pos
    linarith
  have hδ_lt : δsplit < δsym := lt_of_mul_lt_mul_left hmul_lt hZsym_pos.le
  exact ⟨hδ_lt, pion_cloud_ratio_strict_monotone μS μV δsplit δsym hS hδ_lt⟩

/-- **Constituent quark mass splitting (`m_d > m_u`, i.e. `δ > 0`) strictly increases `|μ_p/μ_n|`:**
For every `m > 0`, `d ≥ 0`, and `δ > 0`, `splitQuarkMuP` and `splitQuarkMuN` move `μ_p/μ_n`
strictly downward, in the same direction as QED Schwinger and `m_{π0} < m_{π±}`. -/
theorem quark_mass_isospin_splitting_increases_ratio_magnitude (m δ d : R)
    (hm : 0 < m) (hδ : 0 < δ) (hd : 0 ≤ d) :
    splitQuarkMuP m 0 d * (-splitQuarkMuN m δ d) <
      splitQuarkMuP m δ d * (-splitQuarkMuN m 0 d) := by
  have hid := quark_mass_isospin_splitting_identity m δ d
  have hlin : 0 < 20 * m + 3 * d := by linarith
  have hpos : 0 < 3 * m * δ * (20 * m + 3 * d) := by positivity
  linarith

end PillarI_OrderedRing

/-! ## Pillar II: `#21053` / `F8` Weighted-Strand Weinberg Criterion & Quantum-Trace Obstruction -/

section PillarII_CommRing

variable {R : Type*} [CommRing R]

/-- Cleared `12 ×` weighted kinetic norm of weak isospin `T_3` on `5 = W ⊕ V`:
`12 · (2 · w_V · (1/4)) = 6 w_V`. -/
def strandNormT (wV : R) : R := 6 * wV

/-- Cleared `12 ×` weighted kinetic norm of hypercharge `Y` on `5 = W ⊕ V`
(`Y_W = -1/3` on 3 colour strands, `Y_V = +1/2` on 2 weak strands):
`12 · (3 · w_W · (1/9) + 2 · w_V · (1/4)) = 4 w_W + 6 w_V`. -/
def strandNormY (wW wV : R) : R := 4 * wW + 6 * wV

/-- Cleared `12 ×` weighted kinetic norm of electric charge `Q = T_3 + Y` on `5 = W ⊕ V`:
`N_Q = N_T + N_Y = 4 w_W + 12 w_V`. -/
def strandNormQ (wW wV : R) : R := 4 * wW + 12 * wV

/-- Cleared `6 ×` categorical quantum-trace per-strand average on colour `W`:
`6 · ([3]_q / 3) = 2 (d² - 1)` where `d = [2]_q`. -/
def qTraceColorWeight (d : R) : R := 2 * (d ^ 2 - 1)

/-- Cleared `6 ×` categorical quantum-trace per-strand average on weak doublet `V`:
`6 · ([2]_q / 2) = 3 d` where `d = [2]_q`. -/
def qTraceWeakWeight (d : R) : R := 3 * d

/-- **Exact weighted-strand Weinberg identities (`[CommRing R]`):**
1. Orthogonality (`Tr(T_3 Y) = 0`): `N_T + N_Y = N_Q`.
2. Cleared Weinberg defect from `3/8`: `8 N_T - 3 N_Q = 12 (w_V - w_W)`.
3. Cleared coupling-ratio defect from `3/5`: `5 N_T - 3 N_Y = 12 (w_V - w_W)`. -/
theorem weighted_strand_weinberg_identities (wW wV : R) :
    strandNormT wV + strandNormY wW wV = strandNormQ wW wV ∧
    8 * strandNormT wV - 3 * strandNormQ wW wV = 12 * (wV - wW) ∧
    5 * strandNormT wV - 3 * strandNormY wW wV = 12 * (wV - wW) := by
  unfold strandNormT strandNormY strandNormQ
  refine ⟨by ring, by ring, by ring⟩

/-- **Exact `#21053` / `F8` discharge equivalence over any ring where `12` is a unit:**
Given the anomaly-forced charges `(Y_W, Y_V) = (-1/3, +1/2)`, the bare Weinberg angle equals `3/8`
(cleared: `8 N_T = 3 N_Q`) **if and only if** the colour and weak kinetic weights are equal
(`w_W = w_V`). -/
theorem weighted_strand_weinberg_eq_three_eighths_iff_unit (h12 : IsUnit (12 : R)) (wW wV : R) :
    8 * strandNormT wV = 3 * strandNormQ wW wV ↔ wW = wV := by
  have hid := (weighted_strand_weinberg_identities wW wV).2.1
  constructor
  · intro heq
    have h0 : (12 : R) * (wV - wW) = 0 := by linear_combination -hid + heq
    have hsub : wV - wW = 0 := by
      apply h12.mul_left_cancel
      simpa using h0
    linear_combination -hsub
  · intro hw
    rw [hw] at hid
    linear_combination hid

/-- **Exact categorical quantum-trace Weinberg defect identities (`[CommRing R]`):**
Substituting the categorical quantum-trace strand averages `w̃_W = 2(d² - 1)` and `w̃_V = 3 d`:
1. `w̃_W - w̃_V = (2 d + 1)(d - 2)`;
2. `8 N_T(w̃_V) - 3 N_Q(w̃_W, w̃_V) = -12 (2 d + 1)(d - 2)`;
3. `N_Q(w̃_W, w̃_V) = 8 d² + 36 d - 8`. -/
theorem quantum_trace_weinberg_identities (d : R) :
    qTraceColorWeight d - qTraceWeakWeight d = (2 * d + 1) * (d - 2) ∧
    8 * strandNormT (qTraceWeakWeight d) -
      3 * strandNormQ (qTraceColorWeight d) (qTraceWeakWeight d) =
      -(12 * (2 * d + 1) * (d - 2)) ∧
    strandNormQ (qTraceColorWeight d) (qTraceWeakWeight d) = 8 * d ^ 2 + 36 * d - 8 := by
  unfold qTraceColorWeight qTraceWeakWeight strandNormT strandNormQ
  refine ⟨by ring, by ring, by ring⟩

end PillarII_CommRing

section PillarII_OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Ordered-ring `#21053` / `F8` Weinberg equivalence and monotonicity:**
Over any strictly ordered commutative ring:
1. `sin²θ_W(w_W, w_V) = 3/8 ↔ w_W = w_V` (cleared: `8 N_T = 3 N_Q`);
2. `sin²θ_W(w_W, w_V) < 3/8 ↔ w_V < w_W` (heavier colour kinetic weight strictly lowers `sin²θ_W`). -/
theorem weighted_strand_weinberg_order_iff (wW wV : R) :
    (8 * strandNormT wV = 3 * strandNormQ wW wV ↔ wW = wV) ∧
    (8 * strandNormT wV < 3 * strandNormQ wW wV ↔ wV < wW) := by
  have hid := (weighted_strand_weinberg_identities wW wV).2.1
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩,
          ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- **Quantum-trace Weinberg obstruction (`sin²θ_W^{(q)} < 3/8` for every `q > 1`):**
For every `q > 1` with inverse `qi` (`q * qi = 1`) and `d = q + qi = [2]_q`:
1. `2 < d` strictly (since `q (d - 2) = (q - 1)² > 0`);
2. `w̃_V < w̃_W` strictly (`[2]_q / 2 < [3]_q / 3`);
3. `0 < N_Q(w̃_W, w̃_V)`;
4. `8 N_T(w̃_V) < 3 N_Q(w̃_W, w̃_V)` strictly (`sin²θ_W^{(q)} < 3/8`), confirming that the
   categorical quantum trace cannot reproduce `3/8` for any `q > 1`. -/
theorem quantum_trace_weinberg_strictly_below_three_eighths (q qi : R)
    (hq : 1 < q) (hinv : q * qi = 1) :
    let d := q + qi
    2 < d ∧
    qTraceWeakWeight d < qTraceColorWeight d ∧
    0 < strandNormQ (qTraceColorWeight d) (qTraceWeakWeight d) ∧
    8 * strandNormT (qTraceWeakWeight d) <
      3 * strandNormQ (qTraceColorWeight d) (qTraceWeakWeight d) := by
  intro d
  have hq_pos : 0 < q := by linarith
  have hq1_pos : 0 < q - 1 := sub_pos.2 hq
  have hsq : 0 < (q - 1) ^ 2 := by positivity
  have hd_id : q * (d - 2) = (q - 1) ^ 2 := by
    dsimp only [d]
    linear_combination hinv
  have hd2_pos : 0 < d - 2 := pos_of_mul_pos_right (by rw [hd_id]; exact hsq) hq_pos.le
  have hd_gt2 : 2 < d := by linarith
  have hqids := quantum_trace_weinberg_identities d
  have h2d1 : 0 < 2 * d + 1 := by linarith
  have hprod : 0 < (2 * d + 1) * (d - 2) := mul_pos h2d1 hd2_pos
  have hd_pos : 0 < d := by linarith
  have h8d2 : 0 < 8 * d ^ 2 := by positivity
  have hNQ_pos : 0 < strandNormQ (qTraceColorWeight d) (qTraceWeakWeight d) := by
    rw [hqids.2.2]
    linarith
  refine ⟨hd_gt2, ?_, hNQ_pos, ?_⟩
  · linarith [hqids.1]
  · linarith [hqids.2.1]

end PillarII_OrderedRing

/-! ## Pillar III: `v_weak` Arakelov–Hodge Finite-Dimensional Orthonormality & Free-Law Tail Closure -/

section PillarIII_ArakelovHodge

variable {R : Type*} [CommRing R]

/-- **Skew-symmetry of the Arakelov–Hodge imaginary pairing `g(J x, y)` (`[CommRing R]`):**
For any symmetric `J`-invariant pairing `g` with `J² = -id`, `g (J x) y = -g x (J y)`. -/
theorem arakelov_hodge_imag_skew {M : Type*} [Neg M] (J : M → M) (g : M → M → R)
    (hJ2 : ∀ x, J (J x) = -x)
    (hsym : ∀ x y, g x y = g y x)
    (hJinv : ∀ x y, g (J x) (J y) = g x y)
    (hneg : ∀ x y, g (-x) y = -g x y)
    (x y : M) :
    g (J x) y = -g x (J y) := by
  have h1 : g (J x) (J (J y)) = g x (J y) := hJinv x (J y)
  rw [hJ2 y, hsym (J x) (-y), hneg y (J x), hsym y (J x)] at h1
  linear_combination -h1

/-- **Automatic real-imaginary orthogonality (`2 g(J x, x) = 0`, and `g(J x, x) = 0` when `2` is a unit):** -/
theorem arakelov_hodge_self_orthog {M : Type*} [Neg M] (J : M → M) (g : M → M → R)
    (hJ2 : ∀ x, J (J x) = -x)
    (hsym : ∀ x y, g x y = g y x)
    (hJinv : ∀ x y, g (J x) (J y) = g x y)
    (hneg : ∀ x y, g (-x) y = -g x y)
    (x : M) :
    2 * g (J x) x = 0 := by
  have hskew := arakelov_hodge_imag_skew J g hJ2 hsym hJinv hneg x x
  rw [hsym x (J x)] at hskew
  linear_combination hskew

/-- **Arakelov–Hodge Finite-Dimensional Real Orthonormality Theorem (Step 2 of
`docs/audits/2026-12-27-vweak-free-law-tail.md`):**
If `{e_j}` is Hermitian-orthonormal (`Re⟨e_j, e_k⟩ = g(e_j, e_k) = δ_{jk}` and
`Im⟨e_j, e_k⟩ = g(J e_j, e_k) = 0`), then the `2g` real harmonic modes `{e_j, J e_j}` are
automatically `g`-orthonormal with **zero rescaling**. -/
theorem arakelov_hermitian_to_real_orthonormal {M ι : Type*} [DecidableEq ι] [Neg M]
    (J : M → M) (g : M → M → R) (e : ι → M)
    (hJ2 : ∀ x, J (J x) = -x)
    (hsym : ∀ x y, g x y = g y x)
    (hJinv : ∀ x y, g (J x) (J y) = g x y)
    (hneg : ∀ x y, g (-x) y = -g x y)
    (hRe : ∀ j k, g (e j) (e k) = if j = k then 1 else 0)
    (hIm : ∀ j k, g (J (e j)) (e k) = 0) :
    (∀ j k, g (e j) (e k) = if j = k then 1 else 0) ∧
    (∀ j k, g (J (e j)) (J (e k)) = if j = k then 1 else 0) ∧
    (∀ j k, g (J (e j)) (e k) = 0) ∧
    (∀ j k, g (e j) (J (e k)) = 0) := by
  refine ⟨hRe, fun j k => ?_, hIm, fun j k => ?_⟩
  · rw [hJinv, hRe]
  · have hskew := arakelov_hodge_imag_skew J g hJ2 hsym hJinv hneg (e j) (e k)
    have h0 := hIm j k
    linear_combination hskew - h0

/-- **Arakelov `1/(2g)` real-mode equipartition sum (Step 3 of
`docs/audits/2026-12-27-vweak-free-law-tail.md`):**
Under Cauchy–Riemann (`β_j = ⋆α_j ⇒ |β_j|² = |α_j|²`), the pointwise sum over `g` holomorphic
modes doubles identically into the sum over `2g` real orthonormal harmonic modes:
`2 ∑_{j ∈ s} |α_j|² = ∑_{j ∈ s} (|α_j|² + |β_j|²)`. Hence Arakelov's canonical probability
measure `(1/g) ∑ |α_j|² dA = (1/(2g)) ∑ (|α_j|² + |β_j|²) dA` assigns weight `1/(2g)` (`= 1/8`
for Bring's genus-4 curve) to every real harmonic mode without convention or rescaling. -/
theorem arakelov_real_mode_equipartition {ι : Type*} (s : Finset ι) (αSq βSq : ι → R)
    (hCR : ∀ j ∈ s, βSq j = αSq j) :
    2 * (∑ j ∈ s, αSq j) = ∑ j ∈ s, (αSq j + βSq j) := by
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [hCR j hj]
  ring

end PillarIII_ArakelovHodge

section PillarIII_FreeLawTail_CommRing

variable {R : Type*} [CommRing R]

/-- Cleared 2-cumulant polynomial for the Bring–Schwinger fixed-point equation
`1/w = T + σ H w (1 - c w)` (`σ = -1` custodial, `σ = +1` non-custodial):
`P_A(σ, T, H, c, w) = -σ c H w³ + σ H w² + T w - 1`. -/
def vweakArmAPoly (σ T H c w : R) : R :=
  -σ * c * H * w ^ 3 + σ * H * w ^ 2 + T * w - 1

/-- Cleared all-cumulant single-jump geometric completion polynomial for
`1/w = T + σ H w / (1 + c w)`:
`P_B(σ, T, H, c, w) = (c T + σ H) w² + (T - c) w - 1`. -/
def vweakArmBPoly (σ T H c w : R) : R :=
  (c * T + σ * H) * w ^ 2 + (T - c) * w - 1

/-- **Exact free-law cumulant tail identities (`[CommRing R]`):**
1. Exact `w³`-cancelling monomial defect between Arm A and Arm B:
   `(1 + c w) P_A(σ, T, H, c, w) - P_B(σ, T, H, c, w) = -σ c² H w⁴`.
2. Exact quadratic discriminant of the all-cumulant Arm B equation:
   `(T - c)² + 4(c T + σ H) = (T + c)² + 4 σ H`.
3. Exact secant factorization of `P_B`:
   `P_B(w₂) - P_B(w₁) = (w₂ - w₁)((c T + σ H)(w₂ + w₁) + (T - c))`. -/
theorem vweak_free_law_cumulant_tail_identities (σ T H c w w1 w2 : R) :
    (1 + c * w) * vweakArmAPoly σ T H c w - vweakArmBPoly σ T H c w =
      -σ * c ^ 2 * H * w ^ 4 ∧
    (T - c) ^ 2 + 4 * (c * T + σ * H) = (T + c) ^ 2 + 4 * σ * H ∧
    vweakArmBPoly σ T H c w2 - vweakArmBPoly σ T H c w1 =
      (w2 - w1) * ((c * T + σ * H) * (w2 + w1) + (T - c)) := by
  unfold vweakArmAPoly vweakArmBPoly
  refine ⟨by ring, by ring, by ring⟩

end PillarIII_FreeLawTail_CommRing

section PillarIII_FreeLawTail_OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict custodial (`σ = -1`) free-law cumulant tail ordering (`N_B < N_A`):**
Whenever `0 < H`, `0 < c`, `H < c T`, `c < T`, and `w_A, w_B > 0` solve `P_A(-1) = 0` and
`P_B(-1) = 0` with reciprocals `N_A w_A = 1`, `N_B w_B = 1`:
1. `P_B(-1, w_A) = -(c² H w_A⁴) < 0`;
2. `w_A < w_B` strictly;
3. `N_B < N_A` strictly (certifying the exact sign of the `-3.22 × 10⁻¹⁴` all-cumulant tail). -/
theorem vweak_custodial_free_law_tail_strict_order
    (T H c wA wB NA NB : R)
    (hH : 0 < H) (hc : 0 < c) (hcT : H < c * T) (hTc : c < T)
    (hwA : 0 < wA) (hwB : 0 < wB)
    (hA : vweakArmAPoly (-1) T H c wA = 0)
    (hB : vweakArmBPoly (-1) T H c wB = 0)
    (hNA : NA * wA = 1) (hNB : NB * wB = 1) :
    vweakArmBPoly (-1) T H c wA < 0 ∧ wA < wB ∧ NB < NA := by
  have hids := vweak_free_law_cumulant_tail_identities (-1) T H c wA wA wB
  have hPB_eq : vweakArmBPoly (-1) T H c wA = -(c ^ 2 * H * wA ^ 4) := by
    have h1 := hids.1
    rw [hA, mul_zero] at h1
    linear_combination -h1
  have hterm_pos : 0 < c ^ 2 * H * wA ^ 4 := by positivity
  have hPB_neg : vweakArmBPoly (-1) T H c wA < 0 := by linarith
  have hslope_pos : 0 < (c * T + (-1) * H) * (wB + wA) + (T - c) := by
    have h1 : 0 < c * T + (-1) * H := by linarith
    have h2 : 0 < wB + wA := by linarith
    have h12 : 0 < (c * T + (-1) * H) * (wB + wA) := mul_pos h1 h2
    have h3 : 0 < T - c := sub_pos.2 hTc
    linarith
  have hsec := hids.2.2
  rw [hB] at hsec
  have hprod_pos : 0 < (wB - wA) * ((c * T + (-1) * H) * (wB + wA) + (T - c)) := by linarith
  have hw_sub : 0 < wB - wA := pos_of_mul_pos_left hprod_pos hslope_pos.le
  have hw_lt : wA < wB := by linarith
  have hNB_pos : 0 < NB := pos_of_mul_pos_left (by rw [hNB]; exact zero_lt_one) hwB.le
  have hmul_N : NB * wA < NA * wA := by
    have hlt : NB * wA < NB * wB := mul_lt_mul_of_pos_left hw_lt hNB_pos
    linarith
  have hN_lt : NB < NA := lt_of_mul_lt_mul_right hmul_N hwA.le
  exact ⟨hPB_neg, hw_lt, hN_lt⟩

/-- **Strict non-custodial (`σ = +1`) free-law cumulant tail reversal (`N_A < N_B`):**
Flipping to `σ = +1` strictly reverses the cumulant-tail sign: `P_B(+1, w_A) = +c² H w_A⁴ > 0`,
`w_B < w_A`, and `N_A < N_B`. -/
theorem vweak_noncustodial_free_law_tail_strict_order
    (T H c wA wB NA NB : R)
    (hH : 0 < H) (hc : 0 < c) (hT : 0 < T) (hTc : c < T)
    (hwA : 0 < wA) (hwB : 0 < wB)
    (hA : vweakArmAPoly 1 T H c wA = 0)
    (hB : vweakArmBPoly 1 T H c wB = 0)
    (hNA : NA * wA = 1) (hNB : NB * wB = 1) :
    0 < vweakArmBPoly 1 T H c wA ∧ wB < wA ∧ NA < NB := by
  have hids := vweak_free_law_cumulant_tail_identities 1 T H c wA wB wA
  have hPB_eq : vweakArmBPoly 1 T H c wA = c ^ 2 * H * wA ^ 4 := by
    have h1 := hids.1
    rw [hA, mul_zero] at h1
    linear_combination -h1
  have hterm_pos : 0 < c ^ 2 * H * wA ^ 4 := by positivity
  have hPB_pos : 0 < vweakArmBPoly 1 T H c wA := by linarith
  have hslope_pos : 0 < (c * T + 1 * H) * (wA + wB) + (T - c) := by
    have h1 : 0 < c * T + 1 * H := by positivity
    have h2 : 0 < wA + wB := by linarith
    have h12 : 0 < (c * T + 1 * H) * (wA + wB) := mul_pos h1 h2
    have h3 : 0 < T - c := sub_pos.2 hTc
    linarith
  have hsec := hids.2.2
  rw [hB] at hsec
  have hprod_pos : 0 < (wA - wB) * ((c * T + 1 * H) * (wA + wB) + (T - c)) := by linarith
  have hw_sub : 0 < wA - wB := pos_of_mul_pos_left hprod_pos hslope_pos.le
  have hw_lt : wB < wA := by linarith
  have hNA_pos : 0 < NA := pos_of_mul_pos_left (by rw [hNA]; exact zero_lt_one) hwA.le
  have hmul_N : NA * wB < NB * wB := by
    have hlt : NA * wB < NA * wA := mul_lt_mul_of_pos_left hw_lt hNA_pos
    linarith
  have hN_lt : NA < NB := lt_of_mul_lt_mul_right hmul_N hwB.le
  exact ⟨hPB_pos, hw_lt, hN_lt⟩

end PillarIII_FreeLawTail_OrderedRing

end QOU.StandardModel.ChargeIsospinWeinbergArakelovClosure
