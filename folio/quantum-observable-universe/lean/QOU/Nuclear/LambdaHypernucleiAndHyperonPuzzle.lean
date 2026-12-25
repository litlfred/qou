/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Wave-9: Lambda Hypernuclei Spectroscopy, SU(6) Tensor Spin-Orbit Cancellation & Neutron-Star Hyperon-Puzzle Threshold

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`lambda_hypernuclei_and_hyperon_puzzle_probe.py`:

1. **§1 — Exact SU(3) / Quark-Counting `R_ω = 2/3` Lambda-Nucleus RMF Potential Algebra:**
   - Exact cleared-denominator potential `3 U_Λ = 3 R_σ U_S^N + 2 U_V^N` arising from the
     conserved vector quark-counting ratio `R_ω = g_{ωΛ} / g_{ωN} = 2/3` (`Λ = uds` carries
     two non-strange quarks out of three).
   - Exact naive pure quark-counting specialization `R_σ = R_ω = 2/3 -> 3 U_Λ = 2 (U_S^N + U_V^N)`
     and exact scalar-breaking defect `(3 R_σ - 2) U_S^N` explaining why non-conserved scalar
     suppression `R_σ < 2/3` removes the classic Rufa et al. (1990) overbinding.
   - Exact bound-hypernucleus threshold `U_Λ < 0 <-> 2 V_N < 3 R_σ S_N` and strict monotonicity
     in `R_σ`.

2. **§2 — Exact SU(6) Tensor Spin-Orbit Cancellation Theorem:**
   - Relativistic Dirac-Pauli spin-orbit effective potential cleared by `M_Λ`:
     `M_Λ W_SO^Λ(α_T) = M_Λ (U_V^Λ - U_S^Λ) + 2 (M_Λ + U_S^Λ) α_T U_V^Λ`
     where `M_Λ* = M_Λ + U_S^Λ` and `α_T = f_{ωΛΛ} / g_{ωΛΛ}`.
   - Proves the exact SU(6) tensor cancellation identity at `α_T = -1` (`f_{ωΛΛ} = -g_{ωΛΛ}`,
     equivalently vanishing ω-meson magnetic moment `g_{ωΛ} + f_{ωΛ} = 0`):
     `M_Λ W_SO^Λ(-1) = -M_Λ (U_V^Λ + U_S^Λ) - 2 U_S^Λ U_V^Λ`.
     Whereas nucleons (`α_T ≈ 0`) add `U_V^N` and `-U_S^N` constructively (`W_SO^N ≈ 796 MeV`),
     the SU(6) tensor coupling flips `+U_V^Λ` to `-U_V^Λ`, collapsing the linear Dirac term
     to the tiny central binding `-M_Λ U_Λ` plus the relativistic quadratic remainder.
   - Proves strict spin-orbit suppression `W_SO^Λ(-1) < W_SO^Λ(0)`, strict normal-ordering
     positivity `0 < W_SO^Λ(-1)` for bound `Λ`, and double suppression of `V_ls^Λ / V_ls^N`
     from both `W_SO^Λ < W_SO^N` and `M_N* < M_Λ*`.

3. **§3 — Exact `A^{-2/3}` Hypernuclear Binding Saturation Scaling:**
   - Proves strict sub-saturation (`B_Λ(A) < D_Λ`), strict monotonic growth in mass number `A`
     (`B_Λ(A_1) < B_Λ(A_2)` for `A_1 < A_2`), and strict orbital shell ordering (`1s > 1p > 1d > 1f`).

4. **§4 — Exact Neutron-Star Hyperon-Puzzle Onset Monotonicity:**
   - Proves that for any strictly increasing neutron chemical potential `μ_n(n_B)`, making the
     `Λ` single-particle potential `U_Λ` more repulsive (or raising `M_Λ`) strictly increases
     the hyperon onset density `n_Λ^onset` (`∂n_Λ^onset / ∂U_Λ > 0`).

5. **§5 — Exact `φ`-Meson Hidden-Strangeness Vector Stabilization & `npeμΛ` Euler Identity:**
   - Proves the exact maximally stiff causal vector identity `P_φ = ε_φ = (1/2) a_φ V_φ²`,
     exact `φ`-meson Euler contribution `P_φ + ε_φ = ρ_Λ V_φ`, full 5-species `npeμΛ`
     beta-equilibrium Euler identity `∑ ρ_i μ_i = ρ_B μ_n`, and strict pressure / chemical-potential
     stiffening from hidden-strangeness `φ`-meson repulsion.

-- Ref: [noble1980] J. V. Noble, Phys. Lett. B 89 (1980) 325–327
-- Ref: [millener1988] D. J. Millener, C. B. Dover, A. Gal, Phys. Rev. C 38 (1988) 2700–2708
-- Ref: [jennings1990] B. K. Jennings, Phys. Lett. B 246 (1990) 325–328
-- Ref: [rufa1990] M. Rufa, J. Schaffner, J. Maruhn, H. Stöcker, W. Greiner, P.-G. Reinhard,
--   Phys. Rev. C 42 (1990) 2469–2478
-- Ref: [glendenning1991] N. K. Glendenning, S. A. Moszkowski, Phys. Rev. Lett. 67 (1991) 2414
-- Ref: [mares1994] J. Mareš, B. K. Jennings, Phys. Rev. C 49 (1994) 2472–2478
-- Ref: [ajimura2001] S. Ajimura et al., Phys. Rev. Lett. 86 (2001) 4255–4258
-- Ref: [hashimoto2006] O. Hashimoto, H. Tamura, Prog. Part. Nucl. Phys. 57 (2006) 564–653
-- Ref: [weissenborn2012] S. Weissenborn, D. Chatterjee, J. Schaffner-Bielich,
--   Nucl. Phys. A 881 (2012) 62–77
-- Ref: [gal2016] A. Gal, E. V. Hungerford, D. J. Millener, Rev. Mod. Phys. 88 (2016) 035004
-- Ref: [fonseca2021] E. Fonseca et al., Astrophys. J. Lett. 915 (2021) L12
-/

set_option autoImplicit false

namespace QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle

/-! ## §1. Exact SU(3) / Quark-Counting `R_ω = 2/3` Lambda-Nucleus RMF Potential -/

section QuarkCountingPotential

variable {R : Type*} [CommRing R]

/-- Cleared-denominator quark-counting Lambda single-particle potential:
`3 U_Λ = 3 R_σ U_S^N + 2 U_V^N`, encoding exact vector quark counting `R_ω = 2/3`. -/
def threeULambda (rS uSN uVN : R) : R :=
  3 * rS * uSN + 2 * uVN

/-- Exact naive pure quark-counting specialization (`3 R_σ = 2`, i.e. `R_σ = R_ω = 2/3`):
the central Lambda potential is exactly `2/3` of the nucleon central potential `U_S^N + U_V^N`. -/
theorem threeULambda_pure_quark_counting (rS uSN uVN : R)
    (hRs : 3 * rS = 2) :
    threeULambda rS uSN uVN = 2 * (uSN + uVN) := by
  unfold threeULambda
  linear_combination uSN * hRs

/-- Exact scalar-coupling defect identity measuring the shift from naive `R_σ = 2/3`
quark counting to arbitrary scalar ratio `R_σ`. -/
theorem threeULambda_scalar_defect_identity (rS uSN uVN : R) :
    threeULambda rS uSN uVN - 2 * (uSN + uVN) = (3 * rS - 2) * uSN := by
  unfold threeULambda
  ring

/-- Exact attractive-scalar / repulsive-vector sign form `3 U_Λ = 2 V_N - 3 R_σ S_N`
with `U_S^N = -S_N` and `U_V^N = V_N`. -/
theorem threeULambda_binding_decomposition (rS sN vN : R) :
    threeULambda rS (-sN) vN = 2 * vN - 3 * rS * sN := by
  unfold threeULambda
  ring

end QuarkCountingPotential

section QuarkCountingOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Necessary and sufficient algebraic bound-state criterion for a bound Lambda hypernucleus
(`3 U_Λ < 0 <-> 2 V_N < 3 R_σ S_N`). -/
theorem threeULambda_strict_bound_iff (rS sN vN : R) :
    threeULambda rS (-sN) vN < 0 ↔ 2 * vN < 3 * rS * sN := by
  rw [threeULambda_binding_decomposition]
  constructor <;> intro h <;> linarith

/-- Increasing the scalar coupling ratio `R_σ` strictly deepens the Lambda potential
whenever the nucleon scalar potential is attractive (`S_N > 0`). -/
theorem threeULambda_strict_antitone_in_rS (rS1 rS2 sN vN : R)
    (hS : 0 < sN) (hR : rS1 < rS2) :
    threeULambda rS2 (-sN) vN < threeULambda rS1 (-sN) vN := by
  rw [threeULambda_binding_decomposition, threeULambda_binding_decomposition]
  have hmul : 3 * (rS2 - rS1) * sN > 0 := by
    have h1 : (0 : R) < rS2 - rS1 := sub_pos.mpr hR
    have h2 : (0 : R) < 3 * (rS2 - rS1) := by linarith
    exact mul_pos h2 hS
  linarith

/-- Suppressing `R_σ` below naive quark counting (`3 R_σ < 2`) strictly reduces overbinding
(raises `U_Λ` toward less negative values) for attractive scalar fields `S_N > 0`. -/
theorem threeULambda_scalar_suppression_reduces_overbinding (rS sN vN : R)
    (hS : 0 < sN) (hSup : 3 * rS < 2) :
    2 * (-sN + vN) < threeULambda rS (-sN) vN := by
  have hdiff : threeULambda rS (-sN) vN - 2 * (-sN + vN) = (2 - 3 * rS) * sN := by
    unfold threeULambda
    ring
  have hpos : (0 : R) < (2 - 3 * rS) * sN := mul_pos (sub_pos.mpr hSup) hS
  linarith

end QuarkCountingOrder

/-! ## §2. Exact SU(6) Tensor Spin-Orbit Cancellation Theorem -/

section TensorSpinOrbitAlgebra

variable {R : Type*} [CommRing R]

/-- Cleared Dirac spin-orbit strength without tensor coupling (`α_T = 0`):
`M_Λ W_SO^{Dirac} = M_Λ (U_V^Λ - U_S^Λ)`. -/
def mLamWsoDirac (mLam uSL uVL : R) : R :=
  mLam * (uVL - uSL)

/-- Cleared relativistic Dirac-Pauli spin-orbit strength with ω-meson tensor coupling
`α_T = f_{ωΛΛ} / g_{ωΛΛ}` and Dirac effective mass `M_Λ* = M_Λ + U_S^Λ`:
`M_Λ W_SO^Λ(α_T) = M_Λ (U_V^Λ - U_S^Λ) + 2 (M_Λ + U_S^Λ) α_T U_V^Λ`. -/
def mLamWsoTensor (mLam uSL uVL alphaT : R) : R :=
  mLam * (uVL - uSL) + 2 * (mLam + uSL) * alphaT * uVL

/-- Vanishing tensor coupling recovers the pure Dirac RMF spin-orbit strength identically. -/
theorem mLamWsoTensor_zero_eq_dirac (mLam uSL uVL : R) :
    mLamWsoTensor mLam uSL uVL 0 = mLamWsoDirac mLam uSL uVL := by
  unfold mLamWsoTensor mLamWsoDirac
  ring

/-- **Flagship Exact SU(6) Tensor Spin-Orbit Cancellation Theorem:**
At exact SU(6) quark-model tensor coupling `α_T = -1` (`f_{ωΛΛ} = -g_{ωΛΛ}`),
the leading Dirac vector term `+M_Λ U_V^Λ` is flipped to `-M_Λ U_V^Λ` so that vector and
scalar potentials cancel destructively into the small central depth `-M_Λ (U_V^Λ + U_S^Λ)`
plus the purely relativistic quadratic remainder `-2 U_S^Λ U_V^Λ`. -/
theorem su6_tensor_vector_cancellation (mLam uSL uVL : R) :
    mLamWsoTensor mLam uSL uVL (-1) = -mLam * (uVL + uSL) - 2 * uSL * uVL := by
  unfold mLamWsoTensor
  ring

/-- In the exact central-cancellation limit `U_S^Λ + U_V^Λ = 0`, the entire linear
`O(M_Λ)` spin-orbit term vanishes identically at `α_T = -1`, leaving solely the
quadratic relativistic remainder `-2 U_S^Λ U_V^Λ`. -/
theorem su6_tensor_linear_term_vanishes_at_zero_central (mLam uSL uVL : R)
    (hZero : uVL + uSL = 0) :
    mLamWsoTensor mLam uSL uVL (-1) = -2 * uSL * uVL := by
  rw [su6_tensor_vector_cancellation, hZero]
  ring

/-- Microscopic SU(6) quark-spin condition: the ω-meson total magnetic moment
`μ_ω^Λ ∝ g_{ωΛ} + f_{ωΛ}` vanishes identically iff `f_{ωΛ} = -g_{ωΛ}`. -/
theorem su6_omega_magnetic_moment_zero_iff (gW fW : R) :
    gW + fW = 0 ↔ fW = -gW := by
  constructor <;> intro h
  · linear_combination h
  · linear_combination h

/-- Exact algebraic reduction between pure-Dirac (`α_T = 0`) and SU(6)-tensor (`α_T = -1`)
cleared spin-orbit strengths equals `2 M_Λ* U_V^Λ`. -/
theorem su6_tensor_exact_suppression_gap (mLam uSL uVL : R) :
    mLamWsoDirac mLam uSL uVL - mLamWsoTensor mLam uSL uVL (-1) =
      2 * (mLam + uSL) * uVL := by
  unfold mLamWsoDirac mLamWsoTensor
  ring

end TensorSpinOrbitAlgebra

section TensorSpinOrbitOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict spin-orbit suppression by SU(6) tensor coupling: whenever `M_Λ* = M_Λ + U_S^Λ > 0`
and `U_V^Λ > 0`, exact SU(6) tensor coupling (`α_T = -1`) strictly reduces the spin-orbit
strength below the pure Dirac value (`α_T = 0`). -/
theorem su6_tensor_strictly_suppresses_wso (mLam uSL uVL : R)
    (hMs : 0 < mLam + uSL) (hV : 0 < uVL) :
    mLamWsoTensor mLam uSL uVL (-1) < mLamWsoDirac mLam uSL uVL := by
  have hgap := su6_tensor_exact_suppression_gap mLam uSL uVL
  have hpos : (0 : R) < 2 * (mLam + uSL) * uVL := by
    have h1 : (0 : R) < 2 * (mLam + uSL) := by linarith
    exact mul_pos h1 hV
  linarith

/-- Normal-ordering positivity of the tiny residual Lambda spin-orbit splitting:
whenever `M_Λ > 0`, `U_S^Λ < 0` (attractive scalar), `U_V^Λ > 0` (repulsive vector),
and `U_V^Λ + U_S^Λ < 0` (bound Lambda), the SU(6)-cancelled spin-orbit strength remains
strictly positive (`1p_{3/2}` lies below `1p_{1/2}`, matching `^{13}_Λ C`). -/
theorem su6_tensor_residual_positive_for_bound_lambda (mLam uSL uVL : R)
    (hM : 0 < mLam) (hS : uSL < 0) (hV : 0 < uVL) (hBound : uVL + uSL < 0) :
    0 < mLamWsoTensor mLam uSL uVL (-1) := by
  rw [su6_tensor_vector_cancellation]
  have h1 : (0 : R) < mLam * (-(uVL + uSL)) := mul_pos hM (neg_pos.mpr hBound)
  have h2 : (0 : R) < (-uSL) * uVL := mul_pos (neg_pos.mpr hS) hV
  linarith

/-- **Double Suppression Theorem for `V_ls^Λ / V_ls^N`:**
Cross-multiplied ratio comparison `(W_SO^Λ / M_Λ*²) < (W_SO^N / M_N*²)`:
when both `0 < W_SO^Λ < W_SO^N` (SU(6) tensor cancellation) AND `0 < M_N* < M_Λ*`
(heavier strange baryon + weaker scalar coupling), the spin-orbit coupling ratio is
doubly suppressed relative to nucleons. -/
theorem spin_orbit_ratio_double_suppression (wL wN msL msN : R)
    (hwL : 0 < wL) (hwLt : wL < wN) (hmsN : 0 < msN) (hmsLt : msN < msL) :
    wL * msN ^ 2 < wN * msL ^ 2 := by
  have hsq : msN ^ 2 < msL ^ 2 := by
    have hdiff : msL ^ 2 - msN ^ 2 = (msL - msN) * (msL + msN) := by ring
    have hpos : (0 : R) < (msL - msN) * (msL + msN) :=
      mul_pos (sub_pos.mpr hmsLt) (by linarith)
    linarith
  have h1 : wL * msN ^ 2 < wL * msL ^ 2 := mul_lt_mul_of_pos_left hsq hwL
  have hmsL2 : (0 : R) < msL ^ 2 := by
    have hmsL : (0 : R) < msL := lt_trans hmsN hmsLt
    rw [sq]
    exact mul_pos hmsL hmsL
  have h2 : wL * msL ^ 2 < wN * msL ^ 2 := mul_lt_mul_of_pos_right hwLt hmsL2
  exact lt_trans h1 h2

end TensorSpinOrbitOrder

/-! ## §3. Exact `A^{-2/3}` Hypernuclear Binding Saturation Scaling -/

section HypernuclearSaturation

variable {R : Type*} [CommRing R]

/-- Hypernuclear `A^{-2/3}` binding saturation law `B_Λ(A) = D_Λ - c_kin * x_A`
where `D_Λ = -U_Λ(ρ_0)` is the bulk well depth and `x_A = A^{-2/3}`. -/
def hypernuclearBinding (dLam cKin xA : R) : R :=
  dLam - cKin * xA

/-- Exact finite-size kinetic defect `D_Λ - B_Λ(A) = c_kin * A^{-2/3}`. -/
theorem hypernuclearBinding_finite_size_defect (dLam cKin xA : R) :
    dLam - hypernuclearBinding dLam cKin xA = cKin * xA := by
  unfold hypernuclearBinding
  ring

/-- Exact binding energy difference between two mass numbers `A_1, A_2`. -/
theorem hypernuclearBinding_mass_diff (dLam cKin x1 x2 : R) :
    hypernuclearBinding dLam cKin x2 - hypernuclearBinding dLam cKin x1 =
      cKin * (x1 - x2) := by
  unfold hypernuclearBinding
  ring

end HypernuclearSaturation

section HypernuclearSaturationOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Every finite hypernucleus (`A^{-2/3} > 0`, `c_kin > 0`) has binding strictly below the
infinite nuclear-matter saturation depth `D_Λ`. -/
theorem hypernuclearBinding_strict_below_depth (dLam cKin xA : R)
    (hC : 0 < cKin) (hX : 0 < xA) :
    hypernuclearBinding dLam cKin xA < dLam := by
  have hd := hypernuclearBinding_finite_size_defect dLam cKin xA
  have hpos : (0 : R) < cKin * xA := mul_pos hC hX
  linarith

/-- Strict monotonic saturation in mass number `A`: increasing `A` (`x_2 = A_2^{-2/3} < x_1 = A_1^{-2/3}`)
strictly increases `B_Λ(A)` toward `D_Λ`. -/
theorem hypernuclearBinding_strict_monotone_in_A (dLam cKin x1 x2 : R)
    (hC : 0 < cKin) (hX : x2 < x1) :
    hypernuclearBinding dLam cKin x1 < hypernuclearBinding dLam cKin x2 := by
  have hd := hypernuclearBinding_mass_diff dLam cKin x1 x2
  have hpos : (0 : R) < cKin * (x1 - x2) := mul_pos hC (sub_pos.mpr hX)
  linarith

/-- Strict orbital shell hierarchy (`1s` more bound than `1p`, `1p` more bound than `1d`, etc.):
higher centrifugal kinetic coefficient `c_1 < c_2` strictly lowers `B_Λ` at fixed `A^{-2/3} > 0`. -/
theorem hypernuclear_shell_ordering (dLam c1 c2 xA : R)
    (hX : 0 < xA) (hC : c1 < c2) :
    hypernuclearBinding dLam c2 xA < hypernuclearBinding dLam c1 xA := by
  unfold hypernuclearBinding
  have hpos : (0 : R) < (c2 - c1) * xA := mul_pos (sub_pos.mpr hC) hX
  linarith

end HypernuclearSaturationOrder

/-! ## §4. Exact Neutron-Star Hyperon-Puzzle Threshold Monotonicity -/

section HyperonOnsetMonotonicity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Hyperon-onset chemical-potential excess `Δ_onset = μ_n - (M_Λ + U_Λ)`.
Lambda hyperons populate neutron-star matter iff `Δ_onset > 0`. -/
def hyperonOnsetExcess (muN mLam uLam : R) : R :=
  muN - (mLam + uLam)

/-- **Exact Hyperon-Threshold Monotonicity (`∂n_Λ^onset / ∂U_Λ > 0`):**
For any strictly increasing neutron chemical potential `μ_n(n_B)`, making the Lambda
potential strictly more repulsive (`U_{Λ,1} < U_{Λ,2}`) strictly raises the onset
density (`n_1 < n_2`), delaying hyperon softening in neutron stars. -/
theorem hyperon_threshold_strict_monotone_in_uLam
    (muN : R → R) (hStrictMono : ∀ a b : R, a < b → muN a < muN b)
    (mLam uL1 uL2 n1 n2 : R)
    (hOn1 : hyperonOnsetExcess (muN n1) mLam uL1 = 0)
    (hOn2 : hyperonOnsetExcess (muN n2) mLam uL2 = 0)
    (hUL : uL1 < uL2) :
    n1 < n2 := by
  unfold hyperonOnsetExcess at hOn1 hOn2
  have hmu : muN n1 < muN n2 := by linarith
  by_contra hnot
  have hle : n2 ≤ n1 := not_lt.mp hnot
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact not_lt.mpr (le_of_lt hmu) (hStrictMono n2 n1 hlt)
  · rw [heq] at hmu
    exact lt_irrefl _ hmu

/-- Higher Lambda rest mass (`M_{Λ,1} < M_{Λ,2}`) at fixed potential `U_Λ` strictly raises
the hyperon onset density (`n_1 < n_2`). -/
theorem hyperon_threshold_strict_monotone_in_mass
    (muN : R → R) (hStrictMono : ∀ a b : R, a < b → muN a < muN b)
    (mL1 mL2 uLam n1 n2 : R)
    (hOn1 : hyperonOnsetExcess (muN n1) mL1 uLam = 0)
    (hOn2 : hyperonOnsetExcess (muN n2) mL2 uLam = 0)
    (hM : mL1 < mL2) :
    n1 < n2 := by
  unfold hyperonOnsetExcess at hOn1 hOn2
  have hmu : muN n1 < muN n2 := by linarith
  by_contra hnot
  have hle : n2 ≤ n1 := not_lt.mp hnot
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact not_lt.mpr (le_of_lt hmu) (hStrictMono n2 n1 hlt)
  · rw [heq] at hmu
    exact lt_irrefl _ hmu

end HyperonOnsetMonotonicity

/-! ## §5. Exact `φ`-Meson Hidden-Strangeness Vector Stabilization & `npeμΛ` Euler Identity -/

section PhiMesonStabilization

variable {R : Type*} [CommRing R]

/-- Twice the hidden-strangeness `φ`-meson vector energy density `2 ε_φ = a_φ V_φ²`. -/
def twoEPhi (aPhi vPhi : R) : R :=
  aPhi * vPhi ^ 2

/-- Twice the hidden-strangeness `φ`-meson vector pressure `2 P_φ = a_φ V_φ²`. -/
def twoPPhi (aPhi vPhi : R) : R :=
  aPhi * vPhi ^ 2

/-- Exact maximally stiff causal EOS identity `P_φ = ε_φ` (`c_{s,φ}² = 1`) for the
hidden-strangeness `φ` vector meson. -/
theorem phi_meson_stiff_eos_identity (aPhi vPhi : R) :
    twoPPhi aPhi vPhi = twoEPhi aPhi vPhi := rfl

/-- Exact `φ`-meson Euler thermodynamic contribution under the vector field equation
`a_φ V_φ = ρ_Λ`: `2 (P_φ + ε_φ) = 4 ρ_Λ V_φ`, i.e. `P_φ + ε_φ = ρ_Λ V_φ`. -/
theorem phi_meson_euler_identity (aPhi vPhi rhoL : R)
    (hField : aPhi * vPhi = rhoL) :
    twoPPhi aPhi vPhi + twoEPhi aPhi vPhi = 2 * rhoL * vPhi := by
  unfold twoPPhi twoEPhi
  linear_combination 2 * vPhi * hField

/-- **Exact 5-Species `npeμΛ` Beta-Equilibrium Euler Identity:**
Under weak chemical equilibrium (`μ_p + μ_e = μ_n`, `μ_μ = μ_e`, `μ_Λ = μ_n`),
local electric charge neutrality (`ρ_p = ρ_e + ρ_μ`), and baryon conservation
(`ρ_B = ρ_n + ρ_p + ρ_Λ`), the Gibbs-Duhem sum `∑ ρ_i μ_i` collapses identically
to `ρ_B μ_n`. -/
theorem npeul_full_euler_identity
    (rhoN rhoP rhoE rhoMu rhoL rhoB muN muP muE muMu muL : R)
    (hBetaP : muP + muE = muN)
    (hBetaMu : muMu = muE)
    (hBetaL : muL = muN)
    (hCharge : rhoP = rhoE + rhoMu)
    (hBaryon : rhoB = rhoN + rhoP + rhoL) :
    rhoN * muN + rhoP * muP + rhoE * muE + rhoMu * muMu + rhoL * muL = rhoB * muN := by
  linear_combination
    rhoP * hBetaP + rhoMu * hBetaMu + rhoL * hBetaL - muE * hCharge - muN * hBaryon

end PhiMesonStabilization

section PhiMesonOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Hidden-strangeness `φ`-meson vector repulsion strictly increases both pressure (`P_φ > 0`)
and the Lambda chemical potential (`μ_Λ^base < μ_Λ^base + V_φ`) whenever `a_φ > 0` and `V_φ > 0`,
simultaneously suppressing hyperon population and stiffening the neutron-star EOS. -/
theorem phi_meson_strictly_stiffens_eos (aPhi vPhi muLBase : R)
    (hA : 0 < aPhi) (hV : 0 < vPhi) :
    0 < twoPPhi aPhi vPhi ∧ muLBase < muLBase + vPhi := by
  constructor
  · unfold twoPPhi
    rw [sq]
    exact mul_pos hA (mul_pos hV hV)
  · linarith

end PhiMesonOrder

end QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle
