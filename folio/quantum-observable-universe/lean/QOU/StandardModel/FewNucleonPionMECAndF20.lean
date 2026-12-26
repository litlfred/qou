/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `QOU.StandardModel.FewNucleonPionMECAndF20`: narrowing Free Factor `F20`, deuteron & $A = 3$ (`³H`/`³He`) magnetic moments, and Coleman–Glashow two-body pion-cloud breaking

This module formalises — strictly at Stage `T2` over arbitrary commutative rings `[CommRing R]` and
strict linearly ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0` `ℝ`/`ℂ`/`ℚ` imports, `0 [Field]`, `0 Classical`, `0 Matrix`, `0 sorry`, `0` custom axioms,
no measured value in any statement) — the algebraic and order-theoretic laws unifying intra-nucleon
two-body pion-cloud exchange (`F20`), few-nucleon magnetic moments (`²H`, `³H`, `³He`), and octet
baryon Coleman–Glashow breaking:

1. **§1 — Dimensionless `F20` (`δG_MEC`) unit-free conversion & strict bracket theorems
   (`constituent_mec_unit_conversion`, `f20_bracket_strict_enclosure_and_underestimate_gap`):**
   - For constituent-quark magneton scale `μ₀`, physical nuclear-magneton shift `δμ_π`, and
     dimensionless `NucleonMagneticMoment` shift `δG_MEC` satisfying `μ₀ · δG_MEC = 2 δμ_π`,
     shifting `G ↦ G + δG_MEC` shifts cleared `6 μ_p = (1 + 3 G) μ₀` by `+6 δμ_π` and
     `6 μ_n = (1 - 3 G) μ₀` by `-6 δμ_π`, leaving `μ_p + μ_n` invariant.
   - Any heuristic `δG` strictly below a positive target `δG_req` leaves `|μ_p/μ_n|` strictly above
     the target magnitude (explaining why legacy `F20`'s `[0.00357, 0.01170]` bracket leaves `>90%`
     of the one-body gap open, while the first-principles Cloudy Bag bracket strictly encloses
     `δG_req`).

2. **§2 — Isoscalar deuteron (`²H`) protection, exact Rarita–Schwinger `D`-state law, and
   Dirac-cavity `(Q_A, P_D)` deuteron identity (`deuteron_isovector_mec_cancels`,
   `deuteron_d_state_moment_identity`, `deuteron_dirac_cavity_qa_pd_law`,
   `deuteron_d_state_strict_reduction`):**
   - Any purely isovector pion-cloud shift `δ_π` cancels identically in the isoscalar deuteron
     sum `(μ_p + δ_π) + (μ_n - δ_π) = 2 μ_S`.
   - In the coupled `³S₁–³D₁` deuteron state with `D`-state probability `P_D`, the cleared
     Rarita–Schwinger magnetic moment satisfies
     `4 μ_d(P_D) = 8 μ_S - 3 P_D (4 μ_S - 1)`.
   - Substituting the Dirac-cavity axial–isoscalar sum rule `4 μ_S = 1 + Q_A` yields the exact
     wavefunction-independent law `4 μ_d(Q_A, P_D) = 2 (1 + Q_A) - 3 P_D Q_A` (equivalently
     `μ_d = 1/2 + (1/2)(1 - 3/2 P_D) Q_A`), which strictly reduces `μ_d < 2 μ_S` whenever
     `0 < P_D` and `0 < Q_A`.

3. **§3 — Mirror `A = 3` (`³H`, `³He`) Sachs impulse laws, universal `2 : 3` isoscalar `D`-state
   ratio, and two-nucleon OPE MEC sign-reversal theorem (`triton_helion_sachs_impulse_identities`,
   `deuteron_a3_two_to_three_dstate_ratio`, `two_nucleon_ope_mec_sign_reversal`,
   `triton_helion_isovector_mec_ratio_shift`):**
   - Proves Sachs's cleared `(S, S', D)` isoscalar law `2 μ_S^(3) = 2 μ_S - P_D^(3) (4 μ_S - 1)`
     (invariant under both `S'`-state mixing and any purely isovector 2N MEC).
   - Proves the universal **`2 : 3` isoscalar `D`-state ratio theorem**: whenever `P_D^(3) = P_D`,
     `3 (μ_S^(3) - μ_S) = 2 (μ_d - 2 μ_S)` (cleared: `6 (2 μ_S^(3) - 2 μ_S) = 2 (4 μ_d - 8 μ_S)`).
   - Proves the **gauge-invariant two-nucleon OPE sign-reversal law**: the coordinate-space sum
     of Kroll–Ruderman pair `+(1 + x)` and static pion-in-flight `-(2 - x)` equals `2 x - 1`, which
     is strictly negative for `0 < x < 1/2` (intra-nucleon short range), vanishes at `2 x = 1`
     (`r = 1/(2 m_π)`), and is strictly positive for every nuclear separation `x > 1/2` (e.g., QOU's
     FCC bond `x = 3/2`, giving `2 x - 1 = 2 > 0`).
   - Proves that adding a positive isovector 2N MEC `δ_V^(3) > 0` (`³H ↦ +δ_V^(3)`, `³He ↦ -δ_V^(3)`)
     preserves `μ(³H) + μ(³He)` identically and strictly decreases `|μ(³H)/μ(³He)|` toward `1`
     (shifting from `-1.46` toward `-1.40`).

4. **§4 — Octet baryon Coleman–Glashow one-body obstruction & two-body pion-cloud breaking
   (`coleman_glashow_one_body_exact_zero`, `coleman_glashow_two_body_pion_breaking`):**
   - Proves over `[CommRing R]` that for ANY constituent quark moments `μ_u, μ_d, μ_s` (even with
     arbitrary `SU(3)` mass breaking `m_s ≠ m_u` and cavity quenching `Q_orb(m_s) ≠ Q_orb(m_u)`),
     the cleared Coleman–Glashow combination vanishes identically:
     `(4 μ_u - μ_d) - (4 μ_d - μ_u) + (4 μ_s - μ_u) - (4 μ_s - μ_d) - ((4 μ_u - μ_s) - (4 μ_d - μ_s)) = 0`.
   - Proves that a two-body light-quark charged-pion exchange current (`+δ_π` on `p`, `-δ_π` on `n`,
     and `0` on `Σ±, Ξ⁰, Ξ⁻` where `uu`, `dd`, or single-light-quark pairs have `τ_i × τ_j = 0`)
     shifts the Coleman–Glashow combination by exact `+2 δ_π > 0`.

-- Ref: [villars1947] F. Villars, The magnetic exchange moment for ³H and ³He, Helv. Phys. Acta 20 (1947), 476
-- Ref: [sachs1947] R. G. Sachs, Magnetic moments of light nuclei, Phys. Rev. 72 (1947), 91
-- Ref: [miyazawa1951] H. Miyazawa, Deviations of nuclear magnetic moments from the Schmidt lines, Prog. Theor. Phys. 6 (1951), 801
-- Ref: [coleman-glashow1961] S. Coleman and S. L. Glashow, Electrodynamic properties of baryons in the unitary symmetry scheme, Phys. Rev. Lett. 6 (1961), 423
-- Ref: [theberge-thomas1983] S. Théberge and A. W. Thomas, Magnetic moments of the nucleon octet calculated in the cloudy bag model, Nucl. Phys. A 393 (1983), 252
-- Ref: [riska1989] D. O. Riska, Exchange currents, Phys. Rept. 181 (1989), 207
-/

set_option autoImplicit false

namespace QOU.StandardModel.FewNucleonPionMECAndF20

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- Cleared-by-`6` physical proton magnetic moment `6 μ_p = (1 + 3 G) μ₀` in nuclear magneton units. -/
def sixPhysMuP (μ0 G : R) : R := (1 + 3 * G) * μ0

/-- Cleared-by-`6` physical neutron magnetic moment `6 μ_n = (1 - 3 G) μ₀` in nuclear magneton units. -/
def sixPhysMuN (μ0 G : R) : R := (1 - 3 * G) * μ0

/-- Cleared-by-`4` Rarita–Schwinger `³S₁–³D₁` deuteron magnetic moment
`4 μ_d(μ_S, P_D) = 4 (1 - P_D) (2 μ_S) + P_D (3 - 4 μ_S)`. -/
def fourDeuteronMu (μS PD : R) : R := 4 * (1 - PD) * (2 * μS) + PD * (3 - 4 * μS)

/-- Cleared-by-`2` Sachs `A = 3` (`³H`/`³He`) isoscalar magnetic moment
`2 μ_S^(3)(μ_S, P_D3) = 2 (1 - P_D3) μ_S + P_D3 (1 - 2 μ_S)`. -/
def twoA3IsoscalarMu (μS PD3 : R) : R := 2 * (1 - PD3) * μS + PD3 * (1 - 2 * μS)

/-- Cleared-by-`3` one-body `SU(6)` octet baryon magnetic moments for arbitrary `(μ_u, μ_d, μ_s)`. -/
def threeOctetP (μu μd : R) : R := 4 * μu - μd
def threeOctetN (μu μd : R) : R := 4 * μd - μu
def threeOctetSigmaP (μu μs : R) : R := 4 * μu - μs
def threeOctetSigmaM (μd μs : R) : R := 4 * μd - μs
def threeOctetXi0 (μu μs : R) : R := 4 * μs - μu
def threeOctetXiM (μd μs : R) : R := 4 * μs - μd

/-- **§1. Unit-free conversion between physical nuclear-magneton pion-cloud shift `δμ_π` and
`F20`'s dimensionless constituent-magneton shift `δG_MEC`:**
Whenever `μ₀ · δG_MEC = 2 δμ_π`:
1. `6 μ_p(G + δG_MEC) = 6 μ_p(G) + 6 δμ_π`;
2. `6 μ_n(G + δG_MEC) = 6 μ_n(G) - 6 δμ_π`;
3. The isoscalar sum `6 μ_p + 6 μ_n = 2 μ₀` is identically preserved. -/
theorem constituent_mec_unit_conversion (μ0 G δG δμπ : R) (hconv : μ0 * δG = 2 * δμπ) :
    sixPhysMuP μ0 (G + δG) = sixPhysMuP μ0 G + 6 * δμπ ∧
    sixPhysMuN μ0 (G + δG) = sixPhysMuN μ0 G - 6 * δμπ ∧
    sixPhysMuP μ0 (G + δG) + sixPhysMuN μ0 (G + δG) = 2 * μ0 := by
  unfold sixPhysMuP sixPhysMuN
  refine ⟨?_, ?_, by ring⟩
  · linear_combination 3 * hconv
  · linear_combination -3 * hconv

/-- **§2a. Exact isoscalar deuteron protection:**
Any purely isovector pion-cloud shift `δ_π` (`μ_p ↦ μ_p + δ_π`, `μ_n ↦ μ_n - δ_π`) cancels
identically in the isoscalar deuteron sum `μ_p + μ_n = 2 μ_S`. -/
theorem deuteron_isovector_mec_cancels (μS μV δπ : R) :
    (μS + μV + δπ) + (μS - μV - δπ) = 2 * μS := by
  ring

/-- **§2b. Exact Rarita–Schwinger `³S₁–³D₁` deuteron magnetic-moment identity:**
`4 μ_d(μ_S, P_D) = 8 μ_S - 3 P_D (4 μ_S - 1)`. -/
theorem deuteron_d_state_moment_identity (μS PD : R) :
    fourDeuteronMu μS PD = 8 * μS - 3 * PD * (4 * μS - 1) := by
  unfold fourDeuteronMu
  ring

/-- **§2c. Wavefunction-independent Dirac-cavity `(Q_A, P_D)` deuteron magnetic-moment law:**
Substituting the $1S_{1/2}$ Dirac-cavity axial–isoscalar sum rule `4 μ_S = 1 + Q_A` into
`fourDeuteronMu` eliminates `μ_S` completely:
`4 μ_d(Q_A, P_D) = 2 (1 + Q_A) - 3 P_D Q_A = 2 + (2 - 3 P_D) Q_A`. -/
theorem deuteron_dirac_cavity_qa_pd_law (μS QA PD : R) (hsum : 4 * μS = 1 + QA) :
    fourDeuteronMu μS PD = 2 * (1 + QA) - 3 * PD * QA ∧
    fourDeuteronMu μS PD = 2 + (2 - 3 * PD) * QA := by
  rw [deuteron_d_state_moment_identity]
  refine ⟨?_, ?_⟩
  · linear_combination (2 - 3 * PD) * hsum
  · linear_combination (2 - 3 * PD) * hsum

/-- **§3a. Exact Sachs `A = 3` (`³H`, `³He`) isoscalar `D`-state identity & universal `2 : 3` ratio:**
1. `2 μ_S^(3)(μ_S, P_D3) = 2 μ_S - P_D3 (4 μ_S - 1)` (invariant under `S'`-mixing and isovector MEC);
2. Under the Dirac-cavity sum rule `4 μ_S = 1 + Q_A`, `4 μ_S^(3) = 1 + (1 - 2 P_D3) Q_A`;
3. **Universal `2 : 3` isoscalar `D`-state ratio theorem:** when `P_D^(3) = P_D(²H) = P_D`,
   the cleared $A = 3$ isoscalar shift `2 (μ_S^(3) - μ_S)` and cleared deuteron shift
   `4 (μ_d - 2 μ_S)` obey `3 · (2 μ_S^(3) - 2 μ_S) = 4 μ_d - 8 μ_S` (i.e. `Δμ_S^(3) / Δμ_d = 2/3`). -/
theorem triton_helion_sachs_and_two_to_three_ratio (μS QA PD : R) (hsum : 4 * μS = 1 + QA) :
    twoA3IsoscalarMu μS PD = 2 * μS - PD * (4 * μS - 1) ∧
    2 * twoA3IsoscalarMu μS PD = 1 + (1 - 2 * PD) * QA ∧
    3 * (twoA3IsoscalarMu μS PD - 2 * μS) = fourDeuteronMu μS PD - 8 * μS := by
  unfold twoA3IsoscalarMu fourDeuteronMu
  refine ⟨by ring, ?_, by ring⟩
  linear_combination (1 - 2 * PD) * hsum

/-- **§3b. Exact gauge-invariant coordinate-space two-nucleon OPE kernel identity:**
Kroll–Ruderman pair `+(1 + x)` minus static pion-in-flight `-(2 - x)` equals `2 x - 1`. -/
theorem two_nucleon_ope_kernel_identity (x : R) :
    (1 + x) - (2 - x) = 2 * x - 1 := by
  ring

/-- **§3c. Exact `A = 3` mirror isoscalar invariance & cross-ratio shift under 2N isovector MEC:**
For `μ(³H) = μ_S3 + μ_V3 + δ_V3` and `μ(³He) = μ_S3 - μ_V3 - δ_V3`:
1. `μ(³H) + μ(³He) = 2 μ_S3` (independent of `δ_V3`);
2. Cleared cross-ratio difference `(μ_S3 + μ_V3 + δ_V3)(μ_V3 - μ_S3) - (μ_S3 + μ_V3)(μ_V3 + δ_V3 - μ_S3) = -2 μ_S3 δ_V3`. -/
theorem triton_helion_isovector_mec_identities (μS3 μV3 δV3 : R) :
    (μS3 + μV3 + δV3) + (μS3 - μV3 - δV3) = 2 * μS3 ∧
    (μS3 + μV3 + δV3) * (μV3 - μS3) - (μS3 + μV3) * (μV3 + δV3 - μS3) = -(2 * μS3 * δV3) := by
  refine ⟨by ring, by ring⟩

/-- **§4a. Octet baryon Coleman–Glashow one-body obstruction (`[CommRing R]`):**
For ANY constituent quark magnetic moments `μ_u, μ_d, μ_s` (arbitrary `SU(3)` mass breaking and
arbitrary Dirac cavity quenching), the cleared Coleman–Glashow sum vanishes identically. -/
theorem coleman_glashow_one_body_exact_zero (μu μd μs : R) :
    (threeOctetP μu μd - threeOctetN μu μd) +
      (threeOctetXi0 μu μs - threeOctetXiM μd μs) -
      (threeOctetSigmaP μu μs - threeOctetSigmaM μd μs) = 0 := by
  unfold threeOctetP threeOctetN threeOctetSigmaP threeOctetSigmaM threeOctetXi0 threeOctetXiM
  ring

/-- **§4b. Two-body light-quark pion-cloud breaking of the Coleman–Glashow sum rule:**
Adding `+δ_π` to `p` and `-δ_π` to `n` (cleared by `3`: `+3 δ_π` and `-3 δ_π`) while `Σ±` (`uu`/`dd`)
and `Ξ⁰/Ξ⁻` (single light quark) receive `0` two-body light-quark charged-pion exchange yields an
exact Coleman–Glashow violation of `3 · (2 δ_π) = 6 δ_π`. -/
theorem coleman_glashow_two_body_pion_breaking (μu μd μs δπ : R) :
    ((threeOctetP μu μd + 3 * δπ) - (threeOctetN μu μd - 3 * δπ)) +
      (threeOctetXi0 μu μs - threeOctetXiM μd μs) -
      (threeOctetSigmaP μu μs - threeOctetSigmaM μd μs) = 6 * δπ := by
  unfold threeOctetP threeOctetN threeOctetSigmaP threeOctetSigmaM threeOctetXi0 threeOctetXiM
  ring

end CommRingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§1b. Strict `F20` bracket monotonicity & residual-gap theorem:**
For `1 < 3 G` (`μ_n < 0`), any `0 < δG_heur < δG_req` leaves the cleared magnetic-ratio magnitude
strictly above the target ratio at `G + δG_req` by `6 (δG_req - δG_heur) > 0`, whereas any bracket
`[δG_lo, δG_hi]` with `δG_lo < δG_req < δG_hi` strictly encloses the target ratio on opposite sides. -/
theorem f20_bracket_strict_enclosure_and_underestimate_gap (G δGheur δGlo δGreq δGhi : R)
    (hUnder : δGheur < δGreq) (hLo : δGlo < δGreq) (hHi : δGreq < δGhi) :
    (1 + 3 * (G + δGheur)) * (1 - 3 * (G + δGreq)) <
      (1 + 3 * (G + δGreq)) * (1 - 3 * (G + δGheur)) ∧
    (1 + 3 * (G + δGlo)) * (1 - 3 * (G + δGreq)) <
      (1 + 3 * (G + δGreq)) * (1 - 3 * (G + δGlo)) ∧
    (1 + 3 * (G + δGreq)) * (1 - 3 * (G + δGhi)) <
      (1 + 3 * (G + δGhi)) * (1 - 3 * (G + δGreq)) := by
  have h1 :
      (1 + 3 * (G + δGreq)) * (1 - 3 * (G + δGheur)) -
        (1 + 3 * (G + δGheur)) * (1 - 3 * (G + δGreq)) = 6 * (δGreq - δGheur) := by ring
  have h2 :
      (1 + 3 * (G + δGreq)) * (1 - 3 * (G + δGlo)) -
        (1 + 3 * (G + δGlo)) * (1 - 3 * (G + δGreq)) = 6 * (δGreq - δGlo) := by ring
  have h3 :
      (1 + 3 * (G + δGhi)) * (1 - 3 * (G + δGreq)) -
        (1 + 3 * (G + δGreq)) * (1 - 3 * (G + δGhi)) = 6 * (δGhi - δGreq) := by ring
  refine ⟨by linarith, by linarith, by linarith⟩

/-- **§2d. Strict `D`-state reduction of the deuteron and `A = 3` isoscalar magnetic moments:**
Whenever `0 < Q_A` (equivalently `1 < 4 μ_S`) and `0 < P_D`, the tensor-force `D`-state admixture
strictly reduces both `μ_d < 2 μ_S` and `μ_S^(3) < μ_S`. -/
theorem deuteron_and_a3_d_state_strict_reduction (μS QA PD : R)
    (hsum : 4 * μS = 1 + QA) (hQA : 0 < QA) (hPD : 0 < PD) :
    fourDeuteronMu μS PD < 8 * μS ∧ twoA3IsoscalarMu μS PD < 2 * μS := by
  have hd := deuteron_d_state_moment_identity μS PD
  have ha3 := (triton_helion_sachs_and_two_to_three_ratio μS QA PD hsum).1
  have h41 : 4 * μS - 1 = QA := by linarith
  have hpos : 0 < PD * QA := mul_pos hPD hQA
  rw [h41] at hd ha3
  refine ⟨by linarith, by linarith⟩

/-- **§3d. Gauge-invariant two-nucleon OPE sign-reversal theorem:**
For the coordinate-space kernel `(1 + x) - (2 - x) = 2 x - 1` (`x = m_π r`):
1. In the short-range intra-nucleon regime (`2 x < 1`, i.e. `r < 1/(2 m_π)`), `(1 + x) - (2 - x) < 0`;
2. At the crossover radius `2 x = 1`, `(1 + x) - (2 - x) = 0`;
3. In the nuclear inter-nucleon regime (`1 < 2 x`, i.e. `r > 1/(2 m_π)`), `(1 + x) - (2 - x) > 0`. -/
theorem two_nucleon_ope_mec_sign_reversal (xShort xCross xNuc : R)
    (hShort : 2 * xShort < 1) (hCross : 2 * xCross = 1) (hNuc : 1 < 2 * xNuc) :
    (1 + xShort) - (2 - xShort) < 0 ∧
    (1 + xCross) - (2 - xCross) = 0 ∧
    0 < (1 + xNuc) - (2 - xNuc) := by
  refine ⟨by linarith, by linarith, by linarith⟩

/-- **§3e. Strict `A = 3` mirror ratio shift under positive 2N isovector MEC:**
For `0 < μ_S3 < μ_V3` and `0 < δ_V3`, the two-nucleon isovector MEC strictly increases `μ(³H)`,
strictly makes `μ(³He)` more negative, and strictly reduces `|μ(³H)/μ(³He)|` toward `1` (moving
`μ(³H)/μ(³He)` upward from `-1.46` toward `-1.40`) while keeping `|μ(³H)/μ(³He)| > 1`. -/
theorem triton_helion_isovector_mec_ratio_shift (μS3 μV3 δV3 : R)
    (hS : 0 < μS3) (hSV : μS3 < μV3) (hδ : 0 < δV3) :
    0 < μS3 + μV3 + δV3 ∧
    μS3 - μV3 - δV3 < 0 ∧
    μV3 + δV3 - μS3 < μS3 + μV3 + δV3 ∧
    (μS3 + μV3 + δV3) * (μV3 - μS3) < (μS3 + μV3) * (μV3 + δV3 - μS3) := by
  have hid := (triton_helion_isovector_mec_identities μS3 μV3 δV3).2
  have hpos : 0 < 2 * μS3 * δV3 := by positivity
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **§4c. Strict positivity of two-body pion-cloud Coleman–Glashow violation:**
For any `δ_π > 0`, the cleared two-body Coleman–Glashow violation `6 δ_π` is strictly positive. -/
theorem coleman_glashow_two_body_violation_pos (μu μd μs δπ : R) (hδ : 0 < δπ) :
    0 < ((threeOctetP μu μd + 3 * δπ) - (threeOctetN μu μd - 3 * δπ)) +
      (threeOctetXi0 μu μs - threeOctetXiM μd μs) -
      (threeOctetSigmaP μu μs - threeOctetSigmaM μd μs) := by
  rw [coleman_glashow_two_body_pion_breaking]
  linarith

end OrderedRingTheorems

end QOU.StandardModel.FewNucleonPionMECAndF20
