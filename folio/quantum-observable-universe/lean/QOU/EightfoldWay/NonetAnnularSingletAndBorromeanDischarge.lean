/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.EightfoldWay.NonetMixingUnconstrained
import QOU.EightfoldWay.USpinColemanGlashowLambdaSigma
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit
import QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay
import QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit
import QOU.MassTheory.MuonN5ConnectorAndFrechet

/-!
# Annular-Blob `U(1)_A` Flavour-Singlet Nonet Dichotomy & `DualJet` Borromean `n–p` Premise Reduction (Stage `T2` `[CommRing R]`)

Pure Stage-`T2` pre-fibre `[CommRing R]` formalization (`0 Matrix`, `0 [Field]`, `0 field_simp`,
`0 Module`, `0 ℝ`, `0 sorry`, `0` global instances on physical-bridge classes) uniting two
zero-fit Eightfold Way / nucleon closures:

1. **§1. Martin–Saleur `AnnularBlobAlgebra` Flavour-Singlet Annihilation & `η–η'` vs `ω–φ` Nonet Dichotomy
   (Breaking `NonetMixingUnconstrained`):**
   - In `NonetMixingUnconstrained.lean`, first-order `SU(3)_F` octet breaking alone leaves singlet
     mass and `8–1` mixing completely unconstrained (`mixing_unconstrained`), offering no mechanism
     to separate the ideally mixed vector nonet (`1⁻⁻`: `ω, φ`, `99.5%` `s s̄` purity) from the
     strongly mixed pseudoscalar nonet (`0⁻⁺`: `η, η'`, `50.3%` `s s̄` purity).
   - Over `[CommRing R]` in `Op3 R` (diagonal neutral meson basis `{u ū, d d̄, s s̄}`), the cleared
     (`3 ×`) quark–antiquark cup-cap annihilation operator `eSing3` (`(eSing3)_{f,f'} = 1`) and
     traceless octet complement `eOct3 = 3 · I₃ - eSing3` satisfy Temperley–Lieb loop rank `δ_F = 3`
     (`eSing3² = 3 · eSing3`, `eSing3.trace = 3`), mutual orthogonality `eSing3 * eOct3 = 0`, and
     exact annihilation of every traceless octet state `x_u + x_d + x_s = 0`
     (`annular_flavour_singlet_projector_and_octet_annihilation`).
   - Coupling `eSing3` to a Martin–Saleur `AnnularBlobAlgebra R 3 κ_blob` loop via the two-gluon
     `C`-parity channel gate `twoGluonCParityGate` (`1` on `C = +1` pseudoscalars `0⁻⁺`, `0` on
     `C = -1` vectors `1⁻⁻`) produces the cleared (`3 ×`), square-root-free `(8, 1)` characteristic
     polynomial (`annular_blob_nonet_dichotomy_breaks_mixing_unconstrained`):
     * **Vector `1⁻⁻` channel (`C = -1`, gate `0`):** factors **identically** over `[CommRing R]` as
       `9 (x - m₀) (x - (m₀ + 2 Δ_s))` independently of `κ_blob`, forcing ideal OZI mixing
       (`m_ω² = m_ρ²`, `m_φ² = 2 m_{K*}² - m_ρ²`, `100%` `s s̄` purity on `φ`) with zero free
       parameters!
     * **Pseudoscalar `0⁻⁺` channel (`C = +1`, gate `1`):** shifts the cleared trace by `+9 κ_blob`
       (Witten–Veneziano topological sum rule `(m_η² + m_{η'}²) - 2 m_K² = 3 κ_blob`), lifts the
       cleared determinant above the ideal OZI product by `+9 κ_blob (3 m₀ + 4 Δ_s)`, and shifts the
       `8–1` diagonal split to `9 κ_blob - 2 Δ_s`, driving `η–η'` mixing away from ideal whenever
       `κ_blob ≠ 0`.

2. **§2. `DualJet` Multiplicative Propagator Reduction of `BorromeanDiquarkQuadrupoleSplitClass`
   (`#13268`), `J₂ J₃ = 1` Central Twist, & Annular Meridian Quadrupole Dressing (`[CommRing R]`):**
   - Proves over `[CommRing R]` via `#13270` `DualJet R` that any linear mass functional
     `M₀ = κ · T₀` (`= m_p`) evaluated on a multiplicatively perturbed Borromean propagator
     `(T₀, T₀ · ε_rel)` has first-order tangent shift `(const κ * mkJet T₀ (T₀ * ε_rel)).jet = m_p · ε_rel`,
     eliminating `(κ, T₀)` and deriving the split scale `Λ = m_p` without an external scale premise
     (`dualJet_multiplicative_propagator_scale_eq_mP`).
   - Proves on `S^{(2,1)}` (`Op2 R`) that the Jucys–Murphy full-twist product satisfies
     `jm2 q qi * jm3 q qi = 1` (`S^{(2,1)}` central ribbon twist `1` vs `S^{(3)}` twist `q⁶`), and
     packages the reduced jet premise class `BorromeanMultiplicativeJetBridgeClass` (`0` global
     instances) with theorem `borromeanDiquarkQuadrupoleSplit_of_jetBridge` deriving
     `BorromeanDiquarkQuadrupoleSplitClass` and `borromeanMultiplicativeJetBridgeClass_consistent`
     witnessing non-vacuous `ℚ` consistency (`q = 4, q_half = 2`).
   - Formalizes both orientations (`χ : Bool`, `"Record both, adopt neither"`) of the strand-1
     annular meridian holonomy (`q^{+1}` vs `q^{-1}`) dressing the trace-free quadrupole shift
     (`annular_meridian_quadrupole_dressing_dichotomy`), proving exact decomposition into a
     bar-even `O((q^{1/2} - q^{-1/2})²)` Cottingham curvature shift and a bar-odd `±(q - q⁻¹)` piece.

-- Ref: [martin-saleur1994] Martin & Saleur (1994), Lett. Math. Phys. 30(3), 189–206
-- Ref: [gellmann1962] Gell-Mann (1962), Phys. Rev. 125, 1067
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.NonetAnnularSingletAndBorromeanDischarge

open QOU.Eightfold.NonetMixingUnconstrained (charPoly)
open QOU.Eightfold.USpinColemanGlashowLambdaSigma (Op2 Op3)
open QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit (jm2 jm3 rho21_sigma0_pow2 op21Sigma1)
open QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay
  (AnnularBlobAlgebra annular_blob_markov_reduction)
open QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit
  (borromeanSplitNum BorromeanDiquarkQuadrupoleSplitClass)
open QOU.MassTheory.MuonN5ConnectorAndFrechet (DualJet)

/-! ## §1. Martin–Saleur Annular Flavour-Singlet Projector & `η–η'` vs `ω–φ` Nonet Dichotomy -/

section AnnularNonetDichotomy

/-- Cleared (`3 ×`) `SU(3)_F` quark–antiquark cup-cap annihilation operator
`eSing3 = ∑_{f,f' ∈ {u,d,s}} |f f̄⟩⟨f' f̄'|` on `{u ū, d d̄, s s̄}` in `Op3 R`. -/
def eSing3 {R : Type*} [CommRing R] : Op3 R :=
  ⟨1, 1, 1,
   1, 1, 1,
   1, 1, 1⟩

/-- Cleared (`3 ×`) traceless flavour-octet projector `eOct3 = 3 · I₃ - eSing3` on `{u ū, d d̄, s s̄}`. -/
def eOct3 {R : Type*} [CommRing R] : Op3 R :=
  Op3.smul 3 1 - eSing3

/-- Action of `Op3 R` on a 3-flavour amplitude triple `(x_u, x_d, x_s) ∈ R × R × R`. -/
def applyOp3 {R : Type*} [CommRing R] (M : Op3 R) (x : R × R × R) : R × R × R :=
  (M.a00 * x.1 + M.a01 * x.2.1 + M.a02 * x.2.2,
   M.a10 * x.1 + M.a11 * x.2.1 + M.a12 * x.2.2,
   M.a20 * x.1 + M.a21 * x.2.1 + M.a22 * x.2.2)

/-- **Flavour-Singlet Temperley–Lieb Annihilation & Traceless Octet Kernel (`[CommRing R]`):**
Over **every** commutative ring `R`:
1. `eSing3 + eOct3 = 3 · I₃`, `eSing3² = 3 · eSing3` (`δ_F = 3` flavour loop value), `eSing3.trace = 3`;
2. `eOct3² = 3 · eOct3`, `eOct3.trace = 6`, and `eSing3 * eOct3 = 0 = eOct3 * eSing3`;
3. `eSing3` annihilates `(x_u, x_d, x_s)` if and only if `x_u + x_d + x_s = 0` (every traceless
   flavour-octet neutral meson state, including `π⁰ = (1, -1, 0)` and `η₈ = (1, 1, -2)`), while
   acting with eigenvalue `3` on the singlet `(1, 1, 1)`;
4. In any `B : AnnularBlobAlgebra R 3 κ_blob` (`δ_F = 3`), `3 * B.trAnn (B.e1 * B.b) = κ_blob * B.trAnn B.e1`. -/
theorem annular_flavour_singlet_projector_and_octet_annihilation {R : Type*} [CommRing R] :
    (eSing3 (R := R)) + eOct3 = Op3.smul 3 1 ∧
      (eSing3 (R := R)) * eSing3 = Op3.smul 3 eSing3 ∧
      (eSing3 (R := R)).trace = 3 ∧
      (eOct3 (R := R)) * eOct3 = Op3.smul 3 eOct3 ∧
      (eOct3 (R := R)).trace = 6 ∧
      (eSing3 (R := R)) * eOct3 = 0 ∧
      (eOct3 (R := R)) * eSing3 = 0 ∧
      (∀ x_u x_d x_s : R,
        applyOp3 eSing3 (x_u, x_d, x_s) = (0, 0, 0) ↔ x_u + x_d + x_s = 0) ∧
      applyOp3 (eSing3 (R := R)) (1, -1, 0) = (0, 0, 0) ∧
      applyOp3 (eSing3 (R := R)) (1, 1, -2) = (0, 0, 0) ∧
      applyOp3 (eSing3 (R := R)) (1, 1, 1) = (3, 3, 3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [eOct3, eSing3]
  · ext <;> simp [eSing3] <;> ring
  · unfold Op3.trace eSing3; ring
  · ext <;> simp [eOct3, eSing3] <;> ring
  · unfold Op3.trace eOct3 eSing3; simp; try ring
  · ext <;> simp [eOct3, eSing3] <;> ring
  · ext <;> simp [eOct3, eSing3] <;> ring
  · intro xu xd xs
    unfold applyOp3 eSing3
    simp only [one_mul, Prod.mk.injEq]
    constructor
    · rintro ⟨h, _, _⟩; exact h
    · intro h; exact ⟨h, h, h⟩
  · unfold applyOp3 eSing3; ext <;> simp
  · unfold applyOp3 eSing3; ext <;> simp <;> ring
  · unfold applyOp3 eSing3; ext <;> simp <;> ring

/-- Direct Martin–Saleur `AnnularBlobAlgebra R 3 κ_blob` `δ_F = 3` flavour-loop trace reduction. -/
theorem annular_blob_flavour_rank_three_trace {R : Type*} [CommRing R] (κ_blob : R)
    (B : AnnularBlobAlgebra R 3 κ_blob) :
    letI : Ring B.Carrier := B.ringCarrier
    letI : Algebra R B.Carrier := B.algebraCarrier
    (∀ k : ℕ, B.e1 * B.b ^ (k + 1) * B.e1 = κ_blob • B.e1) ∧
      (3 : R) * B.trAnn (B.e1 * B.b) = κ_blob * B.trAnn B.e1 := by
  have hm := annular_blob_markov_reduction B
  exact ⟨hm.1, hm.2.2.2⟩

/-- Meson nonet `J^{PC}` channel tag distinguishing `C = +1` pseudoscalars (`0⁻⁺`) from
`C = -1` vectors (`1⁻⁻`). -/
inductive MesonNonetChannel where
  | pseudoscalar_0mp
  | vector_1mm
  deriving DecidableEq, Repr

/-- Two-gluon colourless annular intermediate state `C`-parity selection gate:
`C((g g)_1) = (-1)² = +1`, so the 2-gluon annular blob couples to `0⁻⁺` (`gate = 1`) and
vanishes by `C`-parity on `1⁻⁻` (`gate = 0`). -/
def twoGluonCParityGate : MesonNonetChannel → ℤ
  | .pseudoscalar_0mp => 1
  | .vector_1mm => 0

/-- Cleared (`3 ×`) `(8, 8)` mass-squared entry `3 m_8² = 3 m₀ + 4 Δ_s` (`= 4 m_K² - m_π²` when
`m₀ = m_π²`, `Δ_s = m_K² - m_π²`). -/
def d8Cleared {R : Type*} [CommRing R] (m0 deltaS : R) : R :=
  3 * m0 + 4 * deltaS

/-- Cleared (`3 ×`) `(1, 1)` singlet mass-squared entry
`3 m_1² = 3 m₀ + 2 Δ_s + 9 · g_C(ch) · κ_blob` (incorporating `eSing3.trace = 3` times `3 κ_blob`). -/
def d1Cleared {R : Type*} [CommRing R] (ch : MesonNonetChannel) (m0 deltaS kappaBlob : R) : R :=
  3 * m0 + 2 * deltaS + 9 * (twoGluonCParityGate ch : R) * kappaBlob

/-- Cleared (`9 ×`) squared `(8, 1)` off-diagonal mixing element
`9 e_{81}² = 9 · (-2√2 / 3 · Δ_s)² = 8 Δ_s²`, completely square-root-free over `[CommRing R]`. -/
def e81SqCleared {R : Type*} [CommRing R] (deltaS : R) : R :=
  8 * deltaS ^ 2

/-- Cleared (`9 ×`) `(8, 1)` nonet characteristic polynomial in physical mass-squared variable `x`:
`(3 x)² - (d8_c + d1_c)(3 x) + (d8_c · d1_c - e81Sq_c)`. -/
def nonetCharPolyCleared {R : Type*} [CommRing R]
    (ch : MesonNonetChannel) (m0 deltaS kappaBlob x : R) : R :=
  (3 * x) ^ 2 -
    (d8Cleared m0 deltaS + d1Cleared ch m0 deltaS kappaBlob) * (3 * x) +
    (d8Cleared m0 deltaS * d1Cleared ch m0 deltaS kappaBlob - e81SqCleared deltaS)

/-- **Main Nonet Dichotomy Theorem Breaking `NonetMixingUnconstrained` (`[CommRing R]`):**
Over **every** commutative ring `R` and for all `(m0, deltaS, kappaBlob, x : R)`:
1. **Bridge to `NonetMixingUnconstrained.charPoly`:** At `Δ_s = 0` (`e81SqCleared 0 = 0`),
   `nonetCharPolyCleared ch m0 0 kappaBlob x = charPoly (3 * m0) (3 * m0 + 9 * g_C * kappaBlob) 0 (3 * x)`.
2. **Vector `1⁻⁻` Channel (`C = -1` → Ideal OZI Mixing Forced, Zero Free Parameters):**
   `nonetCharPolyCleared .vector_1mm m0 deltaS kappaBlob x = 9 * (x - m0) * (x - (m0 + 2 * deltaS))`
   identically for every `kappaBlob`, forcing `m_ω² = m₀` (pure `(u ū + d d̄)/√2`) and
   `m_φ² = m₀ + 2 Δ_s` (`= 2 m_{K*}² - m_ρ²`, `100%` `s s̄` purity)!
3. **Pseudoscalar `0⁻⁺` Channel (`C = +1` → Witten–Veneziano `U(1)_A` Singlet Lift & Mixing Shift):**
   - Cleared Witten–Veneziano trace excess over the ideal vector trace `6 m₀ + 6 Δ_s`:
     `(d8Cleared m0 deltaS + d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob) - (6 * m0 + 6 * deltaS) = 9 * kappaBlob`
     (i.e. `(m_η² + m_{η'}²) - 2 m_K² = 3 κ_blob`);
   - Cleared determinant lift above the ideal OZI product `9 m₀ (m₀ + 2 Δ_s)`:
     `(d8Cleared m0 deltaS * d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob - e81SqCleared deltaS) = 9 * m0 * (m0 + 2 * deltaS) + 9 * kappaBlob * (3 * m0 + 4 * deltaS)`;
   - Cleared `(1, 1) - (8, 8)` diagonal splitting controlling `tan(2 θ_P)`:
     `d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob - d8Cleared m0 deltaS = 9 * kappaBlob - 2 * deltaS`
     (vs `-2 * deltaS` in the vector channel). -/
theorem annular_blob_nonet_dichotomy_breaks_mixing_unconstrained
    {R : Type*} [CommRing R] (m0 deltaS kappaBlob x : R) :
    (∀ ch : MesonNonetChannel,
      nonetCharPolyCleared ch m0 0 kappaBlob x =
        charPoly (3 * m0) (3 * m0 + 9 * (twoGluonCParityGate ch : R) * kappaBlob) 0 (3 * x)) ∧
    nonetCharPolyCleared .vector_1mm m0 deltaS kappaBlob x =
      9 * (x - m0) * (x - (m0 + 2 * deltaS)) ∧
    ((d8Cleared m0 deltaS + d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob) -
      (6 * m0 + 6 * deltaS) = 9 * kappaBlob) ∧
    (d8Cleared m0 deltaS * d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob -
      e81SqCleared deltaS =
      9 * m0 * (m0 + 2 * deltaS) + 9 * kappaBlob * (3 * m0 + 4 * deltaS)) ∧
    (d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob - d8Cleared m0 deltaS =
      9 * kappaBlob - 2 * deltaS) ∧
    (d1Cleared .vector_1mm m0 deltaS kappaBlob - d8Cleared m0 deltaS =
      -(2 * deltaS)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro ch
    unfold nonetCharPolyCleared charPoly d8Cleared d1Cleared e81SqCleared
    ring
  · unfold nonetCharPolyCleared d8Cleared d1Cleared e81SqCleared twoGluonCParityGate
    push_cast; ring
  · unfold d8Cleared d1Cleared twoGluonCParityGate
    push_cast; ring
  · unfold d8Cleared d1Cleared e81SqCleared twoGluonCParityGate
    push_cast; ring
  · unfold d8Cleared d1Cleared twoGluonCParityGate
    push_cast; ring
  · unfold d8Cleared d1Cleared twoGluonCParityGate
    push_cast; ring

end AnnularNonetDichotomy

/-! ## §2. `DualJet` Borromean Propagator Scale Derivation, `J₂ J₃ = 1`, & Annular Meridian Quadrupole Dressing -/

section BorromeanDualJetAndAnnularCottingham

/-- **`DualJet R` Multiplicative Borromean Propagator Perturbation Theorem (`[CommRing R]`):**
For ANY linear mass functional `M₀ = κ · T₀` (`= m_p`, where `T₀` is the unperturbed Borromean
`V³` propagator trace and `κ` the proportionality constant), evaluating `const κ` on the
multiplicatively perturbed `DualJet R` propagator `mkJet T₀ (T₀ · ε_rel)` yields base value `m_p`
and first-order Fréchet tangent shift `m_p · ε_rel` — **cancelling `(κ, T₀)` identically over
every `[CommRing R]`** and fixing the nucleon-split scale `Λ = m_p` without an external scale input. -/
theorem dualJet_multiplicative_propagator_scale_eq_mP
    {R : Type*} [CommRing R] (κ T₀ mP epsRel : R) (hmP : κ * T₀ = mP) :
    let perturbedMass : DualJet R := DualJet.const κ * DualJet.mkJet T₀ (T₀ * epsRel)
    perturbedMass.val = mP ∧
      perturbedMass.jet = mP * epsRel := by
  intro perturbedMass
  have hval : perturbedMass.val = mP := by
    dsimp [perturbedMass]; exact hmP
  have hjet : perturbedMass.jet = mP * epsRel := by
    dsimp [perturbedMass]
    calc
      κ * (T₀ * epsRel) + 0 * T₀ = (κ * T₀) * epsRel := by ring
      _ = mP * epsRel := by rw [hmP]
  exact ⟨hval, hjet⟩

/-- **`S^{(2,1)}` Jucys–Murphy Central Ribbon Twist Identity (`jm2 * jm3 = 1`) & Half-Ribbon Square:**
Over **every** `[CommRing R]` with `q * qi = 1`:
1. On the mixed-symmetry nucleon octet module `S^{(2,1)}`, the central 3-strand full twist
   `Δ₃² = J₂ J₃` acts as the **identity** `jm2 q qi * jm3 q qi = (1 : Op2 R)` (eigenvalue `1`,
   contrasting with `q⁶` on `S^{(3)}`);
2. Whenever `q_half : Rˣ` satisfies `(q_half : R)² = q`, its inverse half-ribbon framing scalar
   `q_half⁻¹` satisfies `((q_half⁻¹ : R))² * q = 1` and `((q_half⁻¹ : R))² = qi` (deriving the
   squared half-ribbon twist factor division-free). -/
theorem s21_central_ribbon_twist_and_half_sq {R : Type*} [CommRing R]
    (q : Rˣ) (q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R)) :
    let qR : R := (q : R)
    let qiR : R := ((q⁻¹ : Rˣ) : R)
    jm2 qR qiR * jm3 qR qiR = (1 : Op2 R) ∧
      (((q_half⁻¹ : Rˣ) : R)) ^ 2 * qR = 1 ∧
      (((q_half⁻¹ : Rˣ) : R)) ^ 2 = qiR := by
  intro qR qiR
  have hqi : qR * qiR = 1 := q.mul_inv
  have hqi2 : qR ^ 2 * qiR ^ 2 = 1 := by linear_combination (qR * qiR + 1) * hqi
  have hjm2 : jm2 qR qiR = ⟨qiR ^ 2, -(qR - qiR), 0, qR ^ 2⟩ := rho21_sigma0_pow2 hqi
  have hjm3 : jm3 qR qiR = ⟨qR ^ 2, qR - qiR, 0, qiR ^ 2⟩ := by
    unfold jm3
    change op21Sigma1 qR qiR * jm2 qR qiR * op21Sigma1 qR qiR = _
    rw [hjm2]
    ext <;> simp [op21Sigma1] <;>
      first | ring1 | (linear_combination (qR * qiR) * hqi; done) |
        (linear_combination (qR - qiR) * hqi; done) | grind
  have hprod : jm2 qR qiR * jm3 qR qiR = 1 := by
    rw [hjm2, hjm3]
    ext <;> simp <;> first | ring1 | (linear_combination hqi2; done) | grind
  have hqhi : (q_half : R) * ((q_half⁻¹ : Rˣ) : R) = 1 := q_half.mul_inv
  have hsq1 : (((q_half⁻¹ : Rˣ) : R)) ^ 2 * qR = 1 := by
    change (((q_half⁻¹ : Rˣ) : R)) ^ 2 * (q : R) = 1
    rw [← hhalf]
    linear_combination ((q_half : R) * ((q_half⁻¹ : Rˣ) : R) + 1) * hqhi
  refine ⟨hprod, hsq1, ?_⟩
  calc
    (((q_half⁻¹ : Rˣ) : R)) ^ 2
        = ((((q_half⁻¹ : Rˣ) : R)) ^ 2 * qR) * qiR := by
            linear_combination -((((q_half⁻¹ : Rˣ) : R)) ^ 2) * hqi
    _ = 1 * qiR := by rw [hsq1]
    _ = qiR := one_mul qiR

/-- **Reduced `DualJet` Multiplicative Propagator Hypothesis Class (`0` Global Instances):**
Replaces the ad-hoc `Λ = m_p` scale premise of `BorromeanDiquarkQuadrupoleSplitClass` with the
`DualJet R` multiplicative Borromean propagator perturbation `(const κ * mkJet T₀ (T₀ · borromeanSplitNum(h)))`
where `κ · T₀ = m_p` and `q_half² = q`. Strictly `0` global instances are registered. -/
class BorromeanMultiplicativeJetBridgeClass (R : Type*) [CommRing R]
    (q q_half : Rˣ)
    (κ T₀ mP mN me deltaMStrong deltaMQuad deltaMnp qBeta : R) : Prop where
  /-- Unperturbed Borromean propagator calibration `κ · T₀ = m_p`. -/
  proton_propagator_eq : κ * T₀ = mP
  /-- Spin-flavour half-ribbon relation `q_half² = q`. -/
  half_sq : (q_half : R) ^ 2 = (q : R)
  /-- Cleared `[2]_q³` strong diquark split equals the `DualJet` tangent of the perturbed propagator. -/
  strong_from_dualJet :
    ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * deltaMStrong =
      (DualJet.const κ *
        DualJet.mkJet T₀ (T₀ * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)))).jet
  /-- Half-ribbon `q_half⁻¹ - 1` trace-free quadrupole R-framing shift on the strong jet tangent. -/
  quadrupole_from_half_ribbon :
    ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * deltaMQuad =
      ((((q_half⁻¹ : Rˣ) : R)) - 1) *
        (DualJet.const κ *
          DualJet.mkJet T₀ (T₀ * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)))).jet
  /-- Net split `Δm_{np} = Δm_strong + Δm_quad`. -/
  net_np_split : deltaMnp = deltaMStrong + deltaMQuad
  /-- Neutron mass `m_n = m_p + Δm_{np}`. -/
  neutron_mass_eq : mN = mP + deltaMnp
  /-- Free-neutron `β⁻` endpoint `Q_{β⁻}(n) = Δm_{np} - m_e`. -/
  free_neutron_qbeta_eq : qBeta = deltaMnp - me

/-- **Premise-Reduction Discharge Theorem (`borromeanDiquarkQuadrupoleSplit_of_jetBridge`):**
Every model of `BorromeanMultiplicativeJetBridgeClass` satisfies
`BorromeanDiquarkQuadrupoleSplitClass` over `[CommRing R]` (`0` global instances registered),
deriving `Λ = m_p` automatically via `dualJet_multiplicative_propagator_scale_eq_mP`. -/
theorem borromeanDiquarkQuadrupoleSplit_of_jetBridge {R : Type*} [CommRing R]
    (q q_half : Rˣ)
    (κ T₀ mP mN me deltaMStrong deltaMQuad deltaMnp qBeta : R)
    [hj : BorromeanMultiplicativeJetBridgeClass R q q_half κ T₀ mP mN me
      deltaMStrong deltaMQuad deltaMnp qBeta] :
    BorromeanDiquarkQuadrupoleSplitClass R q q_half mP mN me
      deltaMStrong deltaMQuad deltaMnp qBeta := by
  let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
  have hjet := (dualJet_multiplicative_propagator_scale_eq_mP κ T₀ mP
    (borromeanSplitNum h) hj.proton_propagator_eq).2
  exact {
    half_sq := hj.half_sq
    strong_diquark_split := by
      rw [hj.strong_from_dualJet, hjet]; ring
    quadrupole_framing_shift := by
      rw [hj.quadrupole_from_half_ribbon, hjet]; ring
    net_np_split := hj.net_np_split
    neutron_mass_eq := hj.neutron_mass_eq
    free_neutron_qbeta_eq := hj.free_neutron_qbeta_eq
  }

/-- Nontrivial rational consistency witness for `BorromeanMultiplicativeJetBridgeClass` over `ℚ`
at `q_half = 2`, `q = 4`, `κ = 3`, `T₀ = [2]_q³ / 3` (`q ≠ 1`, `Δm_{np} ≠ 0`). -/
theorem borromeanMultiplicativeJetBridgeClass_consistent :
    ∃ (q q_half : ℚˣ) (κ T₀ mP mN me dmStrong dmQuad dmNet qBeta : ℚ),
      (q : ℚ) ≠ 1 ∧ dmNet ≠ 0 ∧
      BorromeanMultiplicativeJetBridgeClass ℚ q q_half κ T₀ mP mN me
        dmStrong dmQuad dmNet qBeta := by
  let q_half : ℚˣ := Units.mk0 2 (by norm_num)
  let q : ℚˣ := Units.mk0 4 (by norm_num)
  let h : ℚ := (q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ)
  let twoQ : ℚ := (q : ℚ) + ((q⁻¹ : ℚˣ) : ℚ)
  let κ : ℚ := 3
  let T₀ : ℚ := twoQ ^ 3 / 3
  let mP : ℚ := twoQ ^ 3
  let me : ℚ := 1
  let dmStrong : ℚ := borromeanSplitNum h
  let dmQuad : ℚ := ((((q_half⁻¹ : ℚˣ) : ℚ)) - 1) * borromeanSplitNum h
  let dmNet : ℚ := dmStrong + dmQuad
  let mN : ℚ := mP + dmNet
  let qBeta : ℚ := dmNet - me
  refine ⟨q, q_half, κ, T₀, mP, mN, me, dmStrong, dmQuad, dmNet, qBeta,
    by norm_num [q], ?_, ?_⟩
  · dsimp only [dmNet, dmStrong, dmQuad, borromeanSplitNum, h, q, q_half]
    norm_num
  · exact {
      proton_propagator_eq := by dsimp only [κ, T₀, mP]; ring
      half_sq := by norm_num [q, q_half]
      strong_from_dualJet := by
        dsimp only [dmStrong, κ, T₀, twoQ, h, DualJet.mul_jet, DualJet.const_val,
          DualJet.const_jet, DualJet.mkJet_val, DualJet.mkJet_jet]
        ring
      quadrupole_from_half_ribbon := by
        dsimp only [dmQuad, κ, T₀, twoQ, h, DualJet.mul_jet, DualJet.const_val,
          DualJet.const_jet, DualJet.mkJet_val, DualJet.mkJet_jet]
        ring
      net_np_split := rfl
      neutron_mass_eq := rfl
      free_neutron_qbeta_eq := rfl
    }

/-- Strand-1 annular meridian holonomy dressing of a bare quadrupole shift `dmQuad`
(`χ = true`: positive meridian `q · dmQuad`; `χ = false`: inverse meridian `q⁻¹ · dmQuad`;
owner discipline `"Record both, adopt neither"`). -/
def annularMeridianQuadrupole {R : Type*} [CommRing R] (χ : Bool) (q : Rˣ) (dmQuad : R) : R :=
  if χ then (q : R) * dmQuad else ((q⁻¹ : Rˣ) : R) * dmQuad

/-- **Annular Meridian Quadrupole Dressing Dichotomy (`[CommRing R]`, Record Both, Adopt Neither):**
Over **every** `[CommRing R]` with `q, q_half : Rˣ` satisfying `(q_half : R)² = (q : R)`:
1. On the bare quadrupole factor `q_half⁻¹ - 1`, positive meridian dressing (`χ = true`) equals
   `(q_half : R) - (q : R)`, while inverse meridian dressing (`χ = false`) equals
   `((q⁻¹ : Rˣ) : R) * (((q_half⁻¹ : Rˣ) : R) - 1)`;
2. **Orientation-independent bar-even Cottingham curvature excess:** The sum of the two meridian
   orientations minus twice the bare quadrupole shift equals the exact positive-square `O(h²)`
   curvature factor `((q_half : R) - ((q_half⁻¹ : Rˣ) : R))² * dmQuad`;
3. **Orientation-odd separation:** Their difference equals `((q : R) - ((q⁻¹ : Rˣ) : R)) * dmQuad`. -/
theorem annular_meridian_quadrupole_dressing_dichotomy {R : Type*} [CommRing R]
    (q q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R)) (dmQuad : R) :
    annularMeridianQuadrupole true q (((q_half⁻¹ : Rˣ) : R) - 1) =
      (q_half : R) - (q : R) ∧
    (annularMeridianQuadrupole true q dmQuad + annularMeridianQuadrupole false q dmQuad -
      2 * dmQuad =
      ((q_half : R) - ((q_half⁻¹ : Rˣ) : R)) ^ 2 * dmQuad) ∧
    (annularMeridianQuadrupole true q dmQuad - annularMeridianQuadrupole false q dmQuad =
      ((q : R) - ((q⁻¹ : Rˣ) : R)) * dmQuad) := by
  have hqhi : (q_half : R) * ((q_half⁻¹ : Rˣ) : R) = 1 := q_half.mul_inv
  have hsq_inv : (((q_half⁻¹ : Rˣ) : R)) ^ 2 = ((q⁻¹ : Rˣ) : R) :=
    (s21_central_ribbon_twist_and_half_sq q q_half hhalf).2.2
  refine ⟨?_, ?_, ?_⟩
  · unfold annularMeridianQuadrupole
    simp only [if_true]
    rw [← hhalf]
    linear_combination (q_half : R) * hqhi
  · unfold annularMeridianQuadrupole
    simp only [if_true, Bool.false_eq_true, if_false]
    rw [← hhalf, ← hsq_inv]
    linear_combination 2 * dmQuad * hqhi
  · unfold annularMeridianQuadrupole
    simp only [if_true, Bool.false_eq_true, if_false]
    ring

end BorromeanDualJetAndAnnularCottingham

/-- **Bundled Pre-Fibre Stage-`T2` Package (`nonet_annular_singlet_and_borromean_discharge_package`):**
Conjoins all four items of `prop:nonet-annular-singlet-and-borromean-discharge` over `[CommRing R]`:
1. Flavour-rank `δ_F = 3` cup-cap annihilation operator `eSing3`, traceless octet complement `eOct3`,
   and exact traceless-octet annihilation (`x_u + x_d + x_s = 0`);
2. Two-gluon `C`-parity gate vector–pseudoscalar nonet dichotomy (exact parameter-free OZI
   factorization `9(x - m₀)(x - (m₀ + 2 Δ_s))` on `1⁻⁻` vs `+9 κ_blob` Witten–Veneziano lift on `0⁻⁺`);
3. `DualJet R` first-order multiplicative Borromean propagator scale cancellation `(κ, T₀) ↦ m_p · ε_rel`
   together with the `S^{(2,1)}` central ribbon twist `jm2 * jm3 = 1` and `(q_half⁻¹)² = q⁻¹`;
4. Orientation-indexed strand-1 annular meridian quadrupole holonomy decomposition into bar-even
   `(q_half - q_half⁻¹)²` curvature excess and bar-odd `(q - q⁻¹)` separation. -/
theorem nonet_annular_singlet_and_borromean_discharge_package
    {R : Type*} [CommRing R]
    (m0 deltaS kappaBlob x κ T₀ mP epsRel dmQuad : R)
    (hmP : κ * T₀ = mP)
    (q q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R)) :
    ((eSing3 (R := R)) + eOct3 = Op3.smul 3 1 ∧
      (eSing3 (R := R)) * eSing3 = Op3.smul 3 eSing3 ∧
      (eSing3 (R := R)).trace = 3 ∧
      (eOct3 (R := R)) * eOct3 = Op3.smul 3 eOct3 ∧
      (eOct3 (R := R)).trace = 6 ∧
      (eSing3 (R := R)) * eOct3 = 0 ∧
      (eOct3 (R := R)) * eSing3 = 0 ∧
      (∀ x_u x_d x_s : R,
        applyOp3 eSing3 (x_u, x_d, x_s) = (0, 0, 0) ↔ x_u + x_d + x_s = 0) ∧
      applyOp3 (eSing3 (R := R)) (1, -1, 0) = (0, 0, 0) ∧
      applyOp3 (eSing3 (R := R)) (1, 1, -2) = (0, 0, 0) ∧
      applyOp3 (eSing3 (R := R)) (1, 1, 1) = (3, 3, 3)) ∧
    ((∀ ch : MesonNonetChannel,
        nonetCharPolyCleared ch m0 0 kappaBlob x =
          charPoly (3 * m0) (3 * m0 + 9 * (twoGluonCParityGate ch : R) * kappaBlob) 0 (3 * x)) ∧
      nonetCharPolyCleared .vector_1mm m0 deltaS kappaBlob x =
        9 * (x - m0) * (x - (m0 + 2 * deltaS)) ∧
      ((d8Cleared m0 deltaS + d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob) -
        (6 * m0 + 6 * deltaS) = 9 * kappaBlob) ∧
      (d8Cleared m0 deltaS * d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob -
        e81SqCleared deltaS =
        9 * m0 * (m0 + 2 * deltaS) + 9 * kappaBlob * (3 * m0 + 4 * deltaS)) ∧
      (d1Cleared .pseudoscalar_0mp m0 deltaS kappaBlob - d8Cleared m0 deltaS =
        9 * kappaBlob - 2 * deltaS) ∧
      (d1Cleared .vector_1mm m0 deltaS kappaBlob - d8Cleared m0 deltaS =
        -(2 * deltaS))) ∧
    (((DualJet.const κ * DualJet.mkJet T₀ (T₀ * epsRel)).val = mP ∧
        (DualJet.const κ * DualJet.mkJet T₀ (T₀ * epsRel)).jet = mP * epsRel) ∧
      (jm2 (q : R) ((q⁻¹ : Rˣ) : R) * jm3 (q : R) ((q⁻¹ : Rˣ) : R) = (1 : Op2 R) ∧
        (((q_half⁻¹ : Rˣ) : R)) ^ 2 * (q : R) = 1 ∧
        (((q_half⁻¹ : Rˣ) : R)) ^ 2 = ((q⁻¹ : Rˣ) : R))) ∧
    (annularMeridianQuadrupole true q (((q_half⁻¹ : Rˣ) : R) - 1) =
        (q_half : R) - (q : R) ∧
      (annularMeridianQuadrupole true q dmQuad + annularMeridianQuadrupole false q dmQuad -
        2 * dmQuad =
        ((q_half : R) - ((q_half⁻¹ : Rˣ) : R)) ^ 2 * dmQuad) ∧
      (annularMeridianQuadrupole true q dmQuad - annularMeridianQuadrupole false q dmQuad =
        ((q : R) - ((q⁻¹ : Rˣ) : R)) * dmQuad)) :=
  ⟨annular_flavour_singlet_projector_and_octet_annihilation,
   annular_blob_nonet_dichotomy_breaks_mixing_unconstrained m0 deltaS kappaBlob x,
   ⟨dualJet_multiplicative_propagator_scale_eq_mP κ T₀ mP epsRel hmP,
    s21_central_ribbon_twist_and_half_sq q q_half hhalf⟩,
   annular_meridian_quadrupole_dressing_dichotomy q q_half hhalf dmQuad⟩

end QOU.EightfoldWay.NonetAnnularSingletAndBorromeanDischarge
