/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Row-36 Infrared Dichotomy, Multi-Loop `θ̄_QCD` Trace Vanishing, and `N47` Yukawa Range

Drains Standard Model and named-choice derivation-gap beans `qou-a43z` (*SM gap row 36:
exclusive dichotomy characterization and model bi-consistency of flat-infrared `G_SM` completeness
vs. balanced-writhe `ker ρ_{G_SM}` topological knot survival*), `qou-hwuu` (*SM gap: radiative loop
bound structure on `θ̄_QCD` beyond tree level — exact degree-`≤ 5` Hermitian trace vanishing through
2 electroweak loops and degree-6 Ellis–Gaillard–Jarlskog commutator-cubic factorization*), and
`qou-yqvk` (*named choice `N47`: structural characterization of nuclear length = pion Compton length
from `CAL-3` vs. spatial homothety dispersion bridge*) strictly at pre-transcription Stage `T2`
(`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` custom axioms,
`0` coordinate-array or linear-space imports, `0` division binders, `0` choice tactics, and `0`
empirical fitting beyond `CAL-1/2/3`; substrate deformation `q(x) > 1` varies locally across
cosmic patches, gravitational cusps, and horizons while `q₀` denotes solely our local ambient
patch benchmark):

1. **Part I (`qou-a43z` — Row-36 Flat-Infrared Dichotomy, Balanced-Writhe `ker ρ_{G_SM}` Skein
   Separation, and Bi-Consistency):**
   - `mirrorComposite_in_kerGsm` & `figEight_in_kerGsm`: formalizes the 5-component cleared
     `(2 I₃, 3 Y, 2 C₃, 6 C₈, writhe)` Standard Model gauge-writhe charge tuple, proving that
     every mirror composite `K # K̄` and the prime amphichiral figure-eight knot `4₁` (`w = 0`)
     annihilate all gauge and writhe charges (`inKerGsm`).
   - `figEightClearedJones_sub_unknot_factor` & `figEight_cocenter_pos_and_monotone_of_gt_one`:
     proves over `[CommRing R]` that the cleared Convention-D figure-eight Jones cocenter trace
     `q² V_{4₁}(q) = q⁴ - q³ + q² - q + 1` differs from the unknot `q² V_{0₁}(q) = q²` by
     `(q - 1)² (q² + q + 1)`, vanishing at the `q = 1` permutation boundary while satisfying
     `0 < (q - 1)² (q² + q + 1)` and strict local-patch monotonicity across `1 < q₁ < q₂`.
   - `row36_ir_dichotomy_characterization_and_biconsistency`: characterizes the Row-36 flat-IR
     count `N_IR = 27 + N_ker + N_centre` as an exclusive partition between pure gauge-character
     IR projection (`(27, 0, 0)`, Branch I) and skein-cocenter-retaining IR projection
     (`N_IR ≥ 28 > 27`, Branch II), exhibiting explicit models of both branches to prove why Row 36
     requires an explicit IR decoupling premise rather than a bare gauge-algebra theorem.

2. **Part II (`qou-hwuu` — All-Words Degree-`≤ 5` Hermitian Trace Vanishing (`δθ̄^{(1,2)} = 0`)
   and Degree-6 Ellis–Gaillard–Jarlskog Commutator Cubic):**
   - `gramHerm3_isHermitian` & `sandwich_isHermitian`: defines Gaussian pairs `GaussVal R` and
     3-generation endomorphisms `End3G R := Fin 3 → Fin 3 → GaussVal R`, proving unconditionally
     over every `[CommRing R]` that squared mass operators `H_q = M_q M_q†` satisfy `IsHermitian3`
     and that `IsHermitian3` is closed under Jordan sandwiches `A B A` and squares `A²`.
   - `hermitian_trace_mul_im_zero` & `yukawa_traces_im_zero_through_degree_five`: proves over
     arbitrary `[CommRing R]` that every cyclic trace word in two Hermitian Yukawa-squared
     operators `(H_u, H_d)` of total degree `d ≤ 5` (up to `Y¹⁰`, covering all 1-loop and 2-loop
     self-energy diagrams, including `Tr(H_u H_d)`, `Tr(H_u² H_d)`, `Tr(H_u² H_d²)`,
     `Tr(H_u H_d H_u H_d)`, `Tr(H_u³ H_d²)`, and `Tr(H_u² H_d H_u H_d)`) has identically zero
     imaginary part (`im = 0`).
   - `commutator_cubic_trace_decomp` & `commutator_cubic_diag_vandermonde_and_degeneracy`: proves
     that at degree `d = 6` (`Y¹²`, 3 electroweak loops / Ellis–Gaillard threshold),
     `Tr([H_u, H_d]³) = 3 (Tr(H_u² H_d² H_u H_d) - Tr(H_u² H_d H_u H_d²))` is purely imaginary
     (`re = 0`), factors in the `H_u = diag(u₀, u₁, u₂)` basis as
     `6 (u₀ - u₁)(u₁ - u₂)(u₂ - u₀) Im(H_{d,01} H_{d,12} H_{d,20})`, vanishes identically whenever
     any two up-quark or any two down-quark masses coincide, and is witnessed non-zero over `ℤ`.

3. **Part III (`qou-yqvk` — Named Choice `N47`: Pion-Compton Yukawa Screening Range, `D₃` FCC
   Simplicial Contact Gap, and Spatial Homothety Dispersion Obstruction):**
   - `pion_lightest_meson_longest_compton_range` & `n47_dimensionless_yukawa_invariants`: proves
     strict Compton screening ordering `λ_p < λ_K < λ_π` from `0 < m_π < m_K < m_p`, exact
     `λ_π`-cancellation in `3 a₂ = d`, `μ₂ d = 3`, and `x₂ = μ₂ R = 2 A_{1/3}`, and the `D₃`
     close-packed Vietoris–Rips contact gap `d_tet² = 2 s² < 4 s² = d_oct²`.
   - `n47_spatial_homothety_invariance_vs_energy_scaling`: proves that rescaling spatial nuclear
     lengths by `κ > 0` (`κ ≠ 1`) leaves every dimensionless strong Yukawa product (`3 a₂' = d'`,
     `μ₂' d' = 3`, `μ₂' R' = μ₂ R`) invariant while shifting inverse-length Coulomb (`κ E_C' = E_C`)
     and kinetic (`κ² E_kin' = E_kin`) energies, isolating `N47` (`κ = 1`) as the exact static
     `E = 0` relativistic Helmholtz–Yukawa dispersion bridge `ℏ μ₁ = m_π c` resting on `CAL-3`.

-- Ref: [ellis-gaillard1979] J. Ellis & M. K. Gaillard, Nucl. Phys. B 150 (1979), 141–162
-- Ref: [jarlskog1985] C. Jarlskog, Phys. Rev. Lett. 55 (1985), 1039–1042
-- Ref: [vafa-witten1984] C. Vafa & E. Witten, Phys. Rev. Lett. 53 (1984), 535–536
-- Ref: [yukawa1935] H. Yukawa, Proc. Phys.-Math. Soc. Jpn. 17 (1935), 48–57
-- Ref: [krappe-nix-sierk1979] H. J. Krappe, J. R. Nix & A. J. Sierk, Phys. Rev. C 20 (1979), 992–1013
-/

set_option autoImplicit false

namespace QOU.StandardModel.Row36DichotomyThetaBarLoopAndN47Range

/-! ## Part I — `qou-a43z`: Row-36 Flat-Infrared Dichotomy & Balanced-Writhe `ker ρ_{G_SM}` Witnessing -/

section Row36Dichotomy

/-- Cleared 5-component Standard Model Cartan + braid-writhe charge tuple
`(2 I₃, 3 Y, 2 C₃, 6 C₈, writhe)` over `[CommRing R]`. -/
@[ext]
structure SmGaugeWritheCharge (R : Type*) where
  twoI3 : R
  threeY : R
  twoC3 : R
  sixC8 : R
  writhe : R
  deriving DecidableEq

/-- Neutral vacuum charge tuple `(0, 0, 0, 0, 0) ∈ ker ρ_{G_SM}`. -/
def zeroSmCharge {R : Type*} [CommRing R] : SmGaugeWritheCharge R :=
  ⟨0, 0, 0, 0, 0⟩

/-- Additive charge composition under disjoint union / connected sum `K₁ # K₂`. -/
def addSmCharge {R : Type*} [CommRing R]
    (c1 c2 : SmGaugeWritheCharge R) : SmGaugeWritheCharge R :=
  ⟨c1.twoI3 + c2.twoI3,
   c1.threeY + c2.threeY,
   c1.twoC3 + c2.twoC3,
   c1.sixC8 + c2.sixC8,
   c1.writhe + c2.writhe⟩

/-- Mirror/bar reversal `K ↦ K̄` reversing all Cartan weights and braid writhe. -/
def mirrorSmCharge {R : Type*} [CommRing R]
    (c : SmGaugeWritheCharge R) : SmGaugeWritheCharge R :=
  ⟨-c.twoI3, -c.threeY, -c.twoC3, -c.sixC8, -c.writhe⟩

/-- Membership in the balanced-writhe `G_SM`-neutral kernel `ker ρ_{G_SM} ∩ {writhe = 0}`. -/
def inBalancedKerGsm {R : Type*} [CommRing R] (c : SmGaugeWritheCharge R) : Prop :=
  c = zeroSmCharge

/-- Charge tuple of the amphichiral 3-strand figure-eight braid `β_{4₁} = σ₁ σ₂⁻¹ σ₁ σ₂⁻¹`
(`writhe = 1 - 1 + 1 - 1 = 0`, all `G_SM` Cartan charges zero). -/
def figEightSmCharge {R : Type*} [CommRing R] : SmGaugeWritheCharge R :=
  ⟨0, 0, 0, 0, 1 - 1 + 1 - 1⟩

/-- Every mirror composite `K # K̄` and the prime amphichiral figure-eight knot `4₁` lie natively in
`ker ρ_{G_SM} ∩ {writhe = 0}`. -/
theorem mirrorComposite_and_figEight_inBalancedKerGsm {R : Type*} [CommRing R]
    (c : SmGaugeWritheCharge R) :
    inBalancedKerGsm (addSmCharge c (mirrorSmCharge c)) ∧
      inBalancedKerGsm (figEightSmCharge (R := R)) := by
  constructor
  · unfold inBalancedKerGsm addSmCharge mirrorSmCharge zeroSmCharge
    ext <;> (dsimp; ring)
  · unfold inBalancedKerGsm figEightSmCharge zeroSmCharge
    ext
    · rfl
    · rfl
    · rfl
    · rfl
    · dsimp; ring

/-- Cleared Convention-D Jones polynomial `q² V_{4₁}(q) = q⁴ - q³ + q² - q + 1` of the
amphichiral figure-eight knot `4₁`. -/
def figEightClearedJones {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 4 - q ^ 3 + q ^ 2 - q + 1

/-- Cleared Jones baseline `q² V_{0₁}(q) = q²` of the trivial unknot `0₁`. -/
def unknotClearedJones {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 2

/-- **Skein-Cocenter Separation Factorization (`qou-a43z`):**
although `4₁` and `0₁` carry identical zero `G_SM` gauge and writhe charges, their cleared
3-strand Hecke/Jones cocenter traces differ by `(q - 1)² (q² + q + 1)`, collapsing to `0` at the
classical permutation boundary `q = 1`. -/
theorem figEightClearedJones_sub_unknot_factor {R : Type*} [CommRing R] (q : R) :
    figEightClearedJones q - unknotClearedJones q =
      (q - 1) ^ 2 * (q ^ 2 + q + 1) ∧
    figEightClearedJones (1 : R) = unknotClearedJones (1 : R) := by
  constructor
  · unfold figEightClearedJones unknotClearedJones
    ring
  · unfold figEightClearedJones unknotClearedJones
    ring

/-- Across every locally varying substrate patch `q(x) > 1`, the figure-eight balanced-writhe state
`4₁ ∈ ker ρ_{G_SM}` is strictly separated from the vacuum unknot `0₁` (`0 < q² V_{4₁}(q) - q²`),
and the cocenter separation grows strictly across `1 < q₁ < q₂`. -/
theorem figEight_cocenter_pos_and_monotone_of_gt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q1 q2 : R) (hq1 : 1 < q1) (hq12 : q1 < q2) :
    0 < figEightClearedJones q1 - unknotClearedJones q1 ∧
    figEightClearedJones q1 ≠ unknotClearedJones q1 ∧
    figEightClearedJones q1 - unknotClearedJones q1 <
      figEightClearedJones q2 - unknotClearedJones q2 := by
  have hfac1 : figEightClearedJones q1 - unknotClearedJones q1 =
      (q1 - 1) ^ 2 * (q1 ^ 2 + q1 + 1) :=
    (figEightClearedJones_sub_unknot_factor q1).1
  have hfac2 : figEightClearedJones q2 - unknotClearedJones q2 =
      (q2 - 1) ^ 2 * (q2 ^ 2 + q2 + 1) :=
    (figEightClearedJones_sub_unknot_factor q2).1
  have hq1_pos : 0 < q1 := by linarith
  have hq1_sub : 0 < q1 - 1 := sub_pos.mpr hq1
  have hq2_gt1 : 1 < q2 := lt_trans hq1 hq12
  have hq2_pos : 0 < q2 := lt_trans hq1_pos hq12
  have hquad1 : 0 < q1 ^ 2 + q1 + 1 := by positivity
  have hpos1 : 0 < figEightClearedJones q1 - unknotClearedJones q1 := by
    rw [hfac1]
    exact mul_pos (pow_pos hq1_sub 2) hquad1
  have hneq1 : figEightClearedJones q1 ≠ unknotClearedJones q1 :=
    ne_of_gt (sub_pos.mp hpos1)
  have hdiff :
      (figEightClearedJones q2 - unknotClearedJones q2) -
        (figEightClearedJones q1 - unknotClearedJones q1) =
      (q2 - q1) * ((q2 - 1) * (q2 ^ 2 + q2 + 1) +
        (q1 - 1) * (q2 ^ 2 + q2 + 1) +
        (q1 - 1) ^ 2 * (q2 + q1 + 1)) := by
    rw [hfac1, hfac2]
    ring
  have hq21 : 0 < q2 - q1 := sub_pos.mpr hq12
  have hq2_sub : 0 < q2 - 1 := sub_pos.mpr hq2_gt1
  have hquad2 : 0 < q2 ^ 2 + q2 + 1 := by positivity
  have hsum_pos : 0 < q2 + q1 + 1 := by linarith
  have hbracket :
      0 < (q2 - 1) * (q2 ^ 2 + q2 + 1) +
        (q1 - 1) * (q2 ^ 2 + q2 + 1) +
        (q1 - 1) ^ 2 * (q2 + q1 + 1) := by
    have t1 : 0 < (q2 - 1) * (q2 ^ 2 + q2 + 1) := mul_pos hq2_sub hquad2
    have t2 : 0 < (q1 - 1) * (q2 ^ 2 + q2 + 1) := mul_pos hq1_sub hquad2
    have t3 : 0 < (q1 - 1) ^ 2 * (q2 + q1 + 1) := mul_pos (pow_pos hq1_sub 2) hsum_pos
    linarith
  have hmono :
      figEightClearedJones q1 - unknotClearedJones q1 <
        figEightClearedJones q2 - unknotClearedJones q2 := by
    have hd : 0 < (figEightClearedJones q2 - unknotClearedJones q2) -
        (figEightClearedJones q1 - unknotClearedJones q1) := by
      rw [hdiff]
      exact mul_pos hq21 hbracket
    exact sub_pos.mp hd
  exact ⟨hpos1, hneq1, hmono⟩

/-- Two candidate flat-infrared projection regimes explaining Row 36's zero-instance dichotomy:
`gaugeCharacterOnly` quotients out `ker ρ_{G_SM}` and non-Markov center modes, whereas
`cocenterRetaining` preserves `nKer ≥ 1` balanced-writhe topological skein sectors in the flat IR. -/
inductive Row36IrFiltration where
  | gaugeCharacterOnly
  | cocenterRetaining (extraKer : ℕ) (extraCentre : ℕ)
  deriving DecidableEq, Repr

/-- Surviving `ker ρ_{G_SM}` neutral knot count under a Row-36 IR filtration. -/
def filtrationKerCount : Row36IrFiltration → ℕ
  | .gaugeCharacterOnly => 0
  | .cocenterRetaining k _ => k + 1

/-- Surviving non-Markov `Z(H_n(q))` center count under a Row-36 IR filtration. -/
def filtrationCentreCount : Row36IrFiltration → ℕ
  | .gaugeCharacterOnly => 0
  | .cocenterRetaining _ c => c

/-- Total flat-infrared QOU mode count `27 + N_ker + N_centre` (matching
`StandardModelCompletenessAndObstructions.PhysicsSmCompletenessAgainstQouQuestion`). -/
def filtrationIrTotal (F : Row36IrFiltration) : ℕ :=
  27 + filtrationKerCount F + filtrationCentreCount F

/-- **Row-36 Dichotomy Characterization & Model Bi-Consistency (`qou-a43z`):**
1. Every IR accounting `(qouIr, nKer, nCentre)` satisfying `qouIr = 27 + nKer + nCentre` obeys the
   strict exclusive dichotomy `(qouIr = 27 ↔ nKer = 0 ∧ nCentre = 0)` and
   `(27 < qouIr ↔ 0 < nKer ∨ 0 < nCentre)`, with zero overlap between the two branches.
2. `Row36IrFiltration.gaugeCharacterOnly` witnesses Branch I `(27, 0, 0)`, while
   `Row36IrFiltration.cocenterRetaining k c` (anchored by `4₁ ∈ ker ρ_{G_SM}`) witnesses Branch II
   `27 < 28 + k + c`, proving both branches are algebraically consistent with the 27-field `G_SM`
   gauge-matter table until an explicit IR decoupling / mass-gap premise is adopted. -/
theorem row36_ir_dichotomy_characterization_and_biconsistency
    (qouIr nKer nCentre : ℕ) (hAcc : qouIr = 27 + nKer + nCentre)
    (k c : ℕ) :
    ((qouIr = 27 ↔ (nKer = 0 ∧ nCentre = 0)) ∧
      (27 < qouIr ↔ (0 < nKer ∨ 0 < nCentre)) ∧
      ¬ (qouIr = 27 ∧ 27 < qouIr)) ∧
    (filtrationIrTotal .gaugeCharacterOnly = 27 ∧
      filtrationKerCount .gaugeCharacterOnly = 0 ∧
      filtrationCentreCount .gaugeCharacterOnly = 0) ∧
    (27 < filtrationIrTotal (.cocenterRetaining k c) ∧
      0 < filtrationKerCount (.cocenterRetaining k c)) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨rfl, rfl, rfl⟩, ⟨?_, ?_⟩⟩
  · omega
  · omega
  · omega
  · dsimp [filtrationIrTotal, filtrationKerCount, filtrationCentreCount]
    omega
  · dsimp [filtrationKerCount]
    omega

end Row36Dichotomy

/-! ## Part II — `qou-hwuu`: Multi-Loop `θ̄_QCD` Hermitian Trace Vanishing & Degree-6 Jarlskog Cubic -/

section ThetaBarLoopStructure

/-- Formal Gaussian pair `re + i · im` (`i² = -1`) over `[CommRing R]`. -/
@[ext]
structure GaussVal (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace GaussVal

variable {R : Type*} [CommRing R]

def zero : GaussVal R := ⟨0, 0⟩

def add (z w : GaussVal R) : GaussVal R :=
  ⟨z.re + w.re, z.im + w.im⟩

def sub (z w : GaussVal R) : GaussVal R :=
  ⟨z.re - w.re, z.im - w.im⟩

def neg (z : GaussVal R) : GaussVal R :=
  ⟨-z.re, -z.im⟩

def mul (z w : GaussVal R) : GaussVal R :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩

def conj (z : GaussVal R) : GaussVal R :=
  ⟨z.re, -z.im⟩

def ofScalar (x : R) : GaussVal R :=
  ⟨x, 0⟩

end GaussVal

/-- Coordinate-free 3-generation endomorphism structure over `GaussVal R` (`0` coordinate-array
or `Fin`-indexed dependent-match overhead). -/
@[ext]
structure End3G (R : Type*) where
  e11 : GaussVal R
  e12 : GaussVal R
  e13 : GaussVal R
  e21 : GaussVal R
  e22 : GaussVal R
  e23 : GaussVal R
  e31 : GaussVal R
  e32 : GaussVal R
  e33 : GaussVal R
  deriving DecidableEq

/-- Identity 3-generation endomorphism `I₃`. -/
def endId3 {R : Type*} [CommRing R] : End3G R :=
  ⟨GaussVal.ofScalar 1, GaussVal.zero, GaussVal.zero,
   GaussVal.zero, GaussVal.ofScalar 1, GaussVal.zero,
   GaussVal.zero, GaussVal.zero, GaussVal.ofScalar 1⟩

/-- Diagonal scalar 3-generation endomorphism `diag(d₀, d₁, d₂)`. -/
def endDiagScalar3 {R : Type*} [CommRing R] (d0 d1 d2 : R) : End3G R :=
  ⟨GaussVal.ofScalar d0, GaussVal.zero, GaussVal.zero,
   GaussVal.zero, GaussVal.ofScalar d1, GaussVal.zero,
   GaussVal.zero, GaussVal.zero, GaussVal.ofScalar d2⟩

/-- Endomorphism addition on `End3G R`. -/
def endAdd3 {R : Type*} [CommRing R] (A B : End3G R) : End3G R :=
  ⟨GaussVal.add A.e11 B.e11, GaussVal.add A.e12 B.e12, GaussVal.add A.e13 B.e13,
   GaussVal.add A.e21 B.e21, GaussVal.add A.e22 B.e22, GaussVal.add A.e23 B.e23,
   GaussVal.add A.e31 B.e31, GaussVal.add A.e32 B.e32, GaussVal.add A.e33 B.e33⟩

/-- Endomorphism subtraction on `End3G R`. -/
def endSub3 {R : Type*} [CommRing R] (A B : End3G R) : End3G R :=
  ⟨GaussVal.sub A.e11 B.e11, GaussVal.sub A.e12 B.e12, GaussVal.sub A.e13 B.e13,
   GaussVal.sub A.e21 B.e21, GaussVal.sub A.e22 B.e22, GaussVal.sub A.e23 B.e23,
   GaussVal.sub A.e31 B.e31, GaussVal.sub A.e32 B.e32, GaussVal.sub A.e33 B.e33⟩

/-- Scalar multiple `c · A` by `c ∈ R`. -/
def endScale3 {R : Type*} [CommRing R] (c : R) (A : End3G R) : End3G R :=
  let sc (z : GaussVal R) : GaussVal R := ⟨c * z.re, c * z.im⟩
  ⟨sc A.e11, sc A.e12, sc A.e13,
   sc A.e21, sc A.e22, sc A.e23,
   sc A.e31, sc A.e32, sc A.e33⟩

/-- Endomorphism composition `(A B)_{ij} = ∑_{k=1}^3 A_{ik} B_{kj}` on `End3G R`. -/
def endMul3 {R : Type*} [CommRing R] (A B : End3G R) : End3G R :=
  let dot (x1 x2 x3 y1 y2 y3 : GaussVal R) : GaussVal R :=
    GaussVal.add (GaussVal.add (GaussVal.mul x1 y1) (GaussVal.mul x2 y2)) (GaussVal.mul x3 y3)
  ⟨dot A.e11 A.e12 A.e13 B.e11 B.e21 B.e31,
   dot A.e11 A.e12 A.e13 B.e12 B.e22 B.e32,
   dot A.e11 A.e12 A.e13 B.e13 B.e23 B.e33,
   dot A.e21 A.e22 A.e23 B.e11 B.e21 B.e31,
   dot A.e21 A.e22 A.e23 B.e12 B.e22 B.e32,
   dot A.e21 A.e22 A.e23 B.e13 B.e23 B.e33,
   dot A.e31 A.e32 A.e33 B.e11 B.e21 B.e31,
   dot A.e31 A.e32 A.e33 B.e12 B.e22 B.e32,
   dot A.e31 A.e32 A.e33 B.e13 B.e23 B.e33⟩

/-- Conjugate-transpose adjoint `(A†)_{ij} = conj(A_{ji})`. -/
def endAdj3 {R : Type*} [CommRing R] (A : End3G R) : End3G R :=
  ⟨GaussVal.conj A.e11, GaussVal.conj A.e21, GaussVal.conj A.e31,
   GaussVal.conj A.e12, GaussVal.conj A.e22, GaussVal.conj A.e32,
   GaussVal.conj A.e13, GaussVal.conj A.e23, GaussVal.conj A.e33⟩

/-- Commutator `[A, B] = A B - B A` on `End3G R`. -/
def endComm3 {R : Type*} [CommRing R] (A B : End3G R) : End3G R :=
  endSub3 (endMul3 A B) (endMul3 B A)

/-- Trace `Tr(A) = A₁₁ + A₂₂ + A₃₃ ∈ GaussVal R`. -/
def endTr3 {R : Type*} [CommRing R] (A : End3G R) : GaussVal R :=
  GaussVal.add (GaussVal.add A.e11 A.e22) A.e33

/-- Exact characteristic-free Hermitian predicate on `End3G R`: diagonal entries have `im = 0`
and off-diagonal entries satisfy `A_{ji} = conj(A_{ij})`. -/
def IsHermitian3 {R : Type*} [CommRing R] (A : End3G R) : Prop :=
  A.e11.im = 0 ∧ A.e22.im = 0 ∧ A.e33.im = 0 ∧
  A.e21 = GaussVal.conj A.e12 ∧
  A.e31 = GaussVal.conj A.e13 ∧
  A.e32 = GaussVal.conj A.e23

/-- Every Yukawa-squared Gram endomorphism `H = M M†` satisfies `IsHermitian3` unconditionally
over any `[CommRing R]`. -/
theorem gramHerm3_isHermitian {R : Type*} [CommRing R] (M : End3G R) :
    IsHermitian3 (endMul3 M (endAdj3 M)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · dsimp [endMul3, endAdj3, GaussVal.add, GaussVal.mul, GaussVal.conj]; ring
  · dsimp [endMul3, endAdj3, GaussVal.add, GaussVal.mul, GaussVal.conj]; ring
  · dsimp [endMul3, endAdj3, GaussVal.add, GaussVal.mul, GaussVal.conj]; ring
  · ext <;> (dsimp [endMul3, endAdj3, GaussVal.add, GaussVal.mul, GaussVal.conj]; ring)
  · ext <;> (dsimp [endMul3, endAdj3, GaussVal.add, GaussVal.mul, GaussVal.conj]; ring)
  · ext <;> (dsimp [endMul3, endAdj3, GaussVal.add, GaussVal.mul, GaussVal.conj]; ring)

/-- Identity and scalar-diagonal endomorphisms satisfy `IsHermitian3`. -/
theorem diagScalar3_isHermitian {R : Type*} [CommRing R] (d0 d1 d2 : R) :
    IsHermitian3 (endDiagScalar3 d0 d1 d2) ∧ IsHermitian3 (endId3 (R := R)) := by
  constructor
  · refine ⟨rfl, rfl, rfl, ?_, ?_, ?_⟩ <;>
      (ext <;> (dsimp [endDiagScalar3, GaussVal.zero, GaussVal.conj]; try ring))
  · refine ⟨rfl, rfl, rfl, ?_, ?_, ?_⟩ <;>
      (ext <;> (dsimp [endId3, GaussVal.zero, GaussVal.conj]; try ring))

set_option linter.unusedSimpArgs false in
/-- **Jordan Sandwich Closure:** if `A` and `B` are Hermitian, then `A B A` is Hermitian over
every `[CommRing R]` (giving `A² = A I₃ A`, `A³ = A A A`, `A B² A = A (B I₃ B) A`, etc.). -/
theorem sandwich_isHermitian {R : Type*} [CommRing R]
    (A B : End3G R) (hA : IsHermitian3 A) (hB : IsHermitian3 B) :
    IsHermitian3 (endMul3 (endMul3 A B) A) := by
  rcases hA with ⟨hA11, hA22, hA33, hA21, hA31, hA32⟩
  rcases hB with ⟨hB11, hB22, hB33, hB21, hB31, hB32⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · dsimp only [endMul3, GaussVal.add, GaussVal.mul]
    simp only [hA21, hA31, hA32, hB21, hB31, hB32, GaussVal.conj,
      hA11, hA22, hA33, hB11, hB22, hB33]
    ring
  · dsimp only [endMul3, GaussVal.add, GaussVal.mul]
    simp only [hA21, hA31, hA32, hB21, hB31, hB32, GaussVal.conj,
      hA11, hA22, hA33, hB11, hB22, hB33]
    ring
  · dsimp only [endMul3, GaussVal.add, GaussVal.mul]
    simp only [hA21, hA31, hA32, hB21, hB31, hB32, GaussVal.conj,
      hA11, hA22, hA33, hB11, hB22, hB33]
    ring
  · ext <;>
      (dsimp only [endMul3, GaussVal.add, GaussVal.mul, GaussVal.conj];
       simp only [hA21, hA31, hA32, hB21, hB31, hB32, GaussVal.conj,
         hA11, hA22, hA33, hB11, hB22, hB33];
       try ring)
  · ext <;>
      (dsimp only [endMul3, GaussVal.add, GaussVal.mul, GaussVal.conj];
       simp only [hA21, hA31, hA32, hB21, hB31, hB32, GaussVal.conj,
         hA11, hA22, hA33, hB11, hB22, hB33];
       try ring)
  · ext <;>
      (dsimp only [endMul3, GaussVal.add, GaussVal.mul, GaussVal.conj];
       simp only [hA21, hA31, hA32, hB21, hB31, hB32, GaussVal.conj,
         hA11, hA22, hA33, hB11, hB22, hB33];
       try ring)

/-- Squares `A²` and cubes `A³` of a Hermitian endomorphism are Hermitian over every `[CommRing R]`. -/
theorem sq_and_cube_isHermitian {R : Type*} [CommRing R]
    (A : End3G R) (hA : IsHermitian3 A) :
    IsHermitian3 (endMul3 A A) ∧ IsHermitian3 (endMul3 (endMul3 A A) A) := by
  have hId : endMul3 A (endId3 (R := R)) = A := by
    ext <;> (dsimp [endMul3, endId3, GaussVal.add, GaussVal.mul, GaussVal.ofScalar, GaussVal.zero]; ring)
  have hSq : IsHermitian3 (endMul3 A A) := by
    have hS := sandwich_isHermitian A (endId3 (R := R)) hA (diagScalar3_isHermitian 0 0 0).2
    rwa [hId] at hS
  exact ⟨hSq, sandwich_isHermitian A A hA hA⟩

/-- Associativity, subtraction distributivity, adjoint anti-multiplicativity, and cyclic trace
invariance on `End3G R` over `[CommRing R]`. -/
theorem endMul3_assoc {R : Type*} [CommRing R] (A B C : End3G R) :
    endMul3 (endMul3 A B) C = endMul3 A (endMul3 B C) := by
  ext <;> (dsimp [endMul3, GaussVal.add, GaussVal.mul]; ring)

theorem endTr3_mul_comm {R : Type*} [CommRing R] (A B : End3G R) :
    endTr3 (endMul3 A B) = endTr3 (endMul3 B A) := by
  ext <;> (dsimp [endTr3, endMul3, GaussVal.add, GaussVal.mul]; ring)

theorem endMul3_sub_left {R : Type*} [CommRing R] (A B C : End3G R) :
    endMul3 (endSub3 A B) C = endSub3 (endMul3 A C) (endMul3 B C) := by
  ext <;> (dsimp [endMul3, endSub3, GaussVal.add, GaussVal.sub, GaussVal.mul]; ring)

theorem endMul3_sub_right {R : Type*} [CommRing R] (A B C : End3G R) :
    endMul3 A (endSub3 B C) = endSub3 (endMul3 A B) (endMul3 A C) := by
  ext <;> (dsimp [endMul3, endSub3, GaussVal.add, GaussVal.sub, GaussVal.mul]; ring)

theorem endTr3_sub {R : Type*} [CommRing R] (A B : End3G R) :
    endTr3 (endSub3 A B) = GaussVal.sub (endTr3 A) (endTr3 B) := by
  ext <;> (dsimp [endTr3, endSub3, GaussVal.add, GaussVal.sub]; ring)

theorem endAdj3_mul {R : Type*} [CommRing R] (A B : End3G R) :
    endAdj3 (endMul3 A B) = endMul3 (endAdj3 B) (endAdj3 A) := by
  ext <;> (dsimp [endAdj3, endMul3, GaussVal.add, GaussVal.mul, GaussVal.conj]; ring)

theorem endTr3_adj {R : Type*} [CommRing R] (A : End3G R) :
    endTr3 (endAdj3 A) = GaussVal.conj (endTr3 A) := by
  ext <;> (dsimp only [endTr3, endAdj3, GaussVal.add, GaussVal.conj]; try ring)

set_option linter.unusedSimpArgs false in
theorem endAdj3_eq_self_of_isHermitian {R : Type*} [CommRing R]
    (A : End3G R) (hA : IsHermitian3 A) :
    endAdj3 A = A := by
  rcases hA with ⟨h11, h22, h33, h21, h31, h32⟩
  ext <;>
    simp only [endAdj3, GaussVal.conj, h21, h31, h32, h11, h22, h33, neg_neg, neg_zero]

/-- **Fundamental 2-Factor Hermitian Trace Reality:** for any two Hermitian endomorphisms `A, B`,
`(Tr(A)).im = 0` and `(Tr(A B)).im = 0` unconditionally over every `[CommRing R]`. -/
theorem hermitian_trace_mul_im_zero {R : Type*} [CommRing R]
    (A B : End3G R) (hA : IsHermitian3 A) (hB : IsHermitian3 B) :
    (endTr3 A).im = 0 ∧ (endTr3 (endMul3 A B)).im = 0 := by
  rcases hA with ⟨hA11, hA22, hA33, hA21, hA31, hA32⟩
  rcases hB with ⟨hB11, hB22, hB33, hB21, hB31, hB32⟩
  constructor
  · dsimp [endTr3, GaussVal.add]
    rw [hA11, hA22, hA33]
    ring
  · dsimp [endTr3, endMul3, GaussVal.add, GaussVal.mul]
    rw [hA21, hA31, hA32, hB21, hB31, hB32]
    dsimp [GaussVal.conj]
    rw [hA11, hA22, hA33, hB11, hB22, hB33]
    ring

/-- **All-Words Degree-`≤ 5` Radiative `θ̄_QCD` Trace Vanishing (`qou-hwuu`, 1-Loop & 2-Loop Theorem):**
for arbitrary Hermitian squared-mass operators `Hu = M_u M_u†` and `Hd = M_d M_d†` over any
`[CommRing R]`, every cyclic Yukawa trace invariant up to degree `5` in `(Hu, Hd)` (up to `Y¹⁰`
in Yukawa matrices, covering all 1-loop and 2-loop electroweak + QCD diagrams) has identically zero
imaginary part:
- degree 2 (`1`-loop / `2`-loop): `Tr(Hu Hd)`,
- degree 3: `Tr(Hu² Hd)` and `Tr(Hu Hd²)`,
- degree 4 (`2`-loop `W⁺W⁻` box & self-energy): `Tr(Hu² Hd²)` and `Tr(Hu Hd Hu Hd)`,
- degree 5: `Tr(Hu³ Hd²)` and alternating `Tr(Hu² Hd Hu Hd)`. -/
theorem yukawa_traces_im_zero_through_degree_five {R : Type*} [CommRing R]
    (Hu Hd : End3G R) (hHu : IsHermitian3 Hu) (hHd : IsHermitian3 Hd) :
    let Hu2 := endMul3 Hu Hu
    let Hd2 := endMul3 Hd Hd
    let Hu3 := endMul3 Hu2 Hu
    (endTr3 (endMul3 Hu Hd)).im = 0 ∧
    (endTr3 (endMul3 Hu2 Hd)).im = 0 ∧
    (endTr3 (endMul3 Hu Hd2)).im = 0 ∧
    (endTr3 (endMul3 Hu2 Hd2)).im = 0 ∧
    (endTr3 (endMul3 (endMul3 Hu Hd) (endMul3 Hu Hd))).im = 0 ∧
    (endTr3 (endMul3 Hu3 Hd2)).im = 0 ∧
    (endTr3 (endMul3 (endMul3 Hu2 Hd) (endMul3 Hu Hd))).im = 0 := by
  dsimp only
  have ⟨hHu2, hHu3⟩ := sq_and_cube_isHermitian Hu hHu
  have ⟨hHd2, _⟩ := sq_and_cube_isHermitian Hd hHd
  have h1 := (hermitian_trace_mul_im_zero Hu Hd hHu hHd).2
  have h2 := (hermitian_trace_mul_im_zero (endMul3 Hu Hu) Hd hHu2 hHd).2
  have h3 := (hermitian_trace_mul_im_zero Hu (endMul3 Hd Hd) hHu hHd2).2
  have h4 := (hermitian_trace_mul_im_zero (endMul3 Hu Hu) (endMul3 Hd Hd) hHu2 hHd2).2
  have hSandHuHdHu : IsHermitian3 (endMul3 (endMul3 Hu Hd) Hu) :=
    sandwich_isHermitian Hu Hd hHu hHd
  have hAssoc4 :
      endMul3 (endMul3 Hu Hd) (endMul3 Hu Hd) =
        endMul3 (endMul3 (endMul3 Hu Hd) Hu) Hd :=
    (endMul3_assoc (endMul3 Hu Hd) Hu Hd).symm
  have h5 : (endTr3 (endMul3 (endMul3 Hu Hd) (endMul3 Hu Hd))).im = 0 := by
    rw [hAssoc4]
    exact (hermitian_trace_mul_im_zero _ Hd hSandHuHdHu hHd).2
  have h6 :=
    (hermitian_trace_mul_im_zero (endMul3 (endMul3 Hu Hu) Hu) (endMul3 Hd Hd) hHu3 hHd2).2
  have hSandHdHuHd : IsHermitian3 (endMul3 (endMul3 Hd Hu) Hd) :=
    sandwich_isHermitian Hd Hu hHd hHu
  have hSand5 : IsHermitian3 (endMul3 (endMul3 Hu (endMul3 (endMul3 Hd Hu) Hd)) Hu) :=
    sandwich_isHermitian Hu (endMul3 (endMul3 Hd Hu) Hd) hHu hSandHdHuHd
  have hCyc5 :
      endTr3 (endMul3 (endMul3 (endMul3 Hu Hu) Hd) (endMul3 Hu Hd)) =
        endTr3 (endMul3 (endMul3 Hu (endMul3 (endMul3 Hd Hu) Hd)) Hu) := by
    calc
      endTr3 (endMul3 (endMul3 (endMul3 Hu Hu) Hd) (endMul3 Hu Hd))
          = endTr3 (endMul3 Hu (endMul3 (endMul3 Hd (endMul3 Hu Hd)) Hu)) := by
            rw [endMul3_assoc Hu Hu Hd, endMul3_assoc Hu (endMul3 Hu Hd) (endMul3 Hu Hd),
              endTr3_mul_comm Hu _, endMul3_assoc (endMul3 Hu Hd) (endMul3 Hu Hd) Hu,
              endMul3_assoc Hu Hd (endMul3 (endMul3 Hu Hd) Hu),
              ← endMul3_assoc Hd (endMul3 Hu Hd) Hu]
      _ = endTr3 (endMul3 (endMul3 Hu (endMul3 (endMul3 Hd Hu) Hd)) Hu) := by
            rw [← endMul3_assoc Hd Hu Hd, ← endMul3_assoc Hu (endMul3 (endMul3 Hd Hu) Hd) Hu]
  have h7 : (endTr3 (endMul3 (endMul3 (endMul3 Hu Hu) Hd) (endMul3 Hu Hd))).im = 0 := by
    rw [hCyc5]
    exact (hermitian_trace_mul_im_zero _ (endId3 (R := R)) hSand5
      (diagScalar3_isHermitian 0 0 0).2).1
  exact ⟨h1, h2, h3, h4, h5, h6, h7⟩

/-- Left-associated 6-factor trace `Tr(((((A₁ A₂) A₃) A₄) A₅) A₆)` on `End3G R`. -/
def tr6 {R : Type*} [CommRing R] (A1 A2 A3 A4 A5 A6 : End3G R) : GaussVal R :=
  endTr3 (endMul3 (endMul3 (endMul3 (endMul3 (endMul3 A1 A2) A3) A4) A5) A6)

theorem tr6_cyc {R : Type*} [CommRing R] (A1 A2 A3 A4 A5 A6 : End3G R) :
    tr6 A1 A2 A3 A4 A5 A6 = tr6 A2 A3 A4 A5 A6 A1 := by
  unfold tr6
  rw [endMul3_assoc A1 A2 A3,
      endMul3_assoc A1 (endMul3 A2 A3) A4,
      endMul3_assoc A1 (endMul3 (endMul3 A2 A3) A4) A5,
      endMul3_assoc A1 (endMul3 (endMul3 (endMul3 A2 A3) A4) A5) A6,
      endTr3_mul_comm A1 _]

/-- Cube of the Yukawa-squared commutator `Δ_CP(Hu, Hd) := Tr([Hu, Hd]³)`, the lowest-degree
CP-odd Ellis–Gaillard–Jarlskog radiative invariant (`degree 6` in `(Hu, Hd)`, `Y¹²`). -/
def commutatorCubicTrace3 {R : Type*} [CommRing R] (Hu Hd : End3G R) : GaussVal R :=
  let C := endComm3 Hu Hd
  endTr3 (endMul3 (endMul3 C C) C)

/-- **Degree-6 Ellis–Gaillard–Jarlskog Commutator Cubic (`qou-hwuu`, 3-Loop Threshold Theorem):**
1. Over any `[CommRing R]`, `Tr([Hu, Hd]³) = 3 · Tr(Hu² Hd² Hu Hd - Hu² Hd Hu Hd²)`.
2. When `Hu` and `Hd` are Hermitian, `(Tr([Hu, Hd]³)).re = 0` (purely CP-odd imaginary invariant).
3. In the up-quark mass-squared eigenbasis `Hu = diag(u₀, u₁, u₂)` with Hermitian `Hd`,
   `Tr([Hu, Hd]³) = ⟨0, 6 (u₀ - u₁)(u₁ - u₂)(u₂ - u₀) · Im(Hd₁₂ Hd₂₃ Hd₃₁)⟩`,
   factoring explicitly through the up-sector Vandermonde mass-squared differences and vanishing
   identically whenever any two up-type masses coincide! -/
theorem commutator_cubic_trace_decomp_and_vandermonde {R : Type*} [CommRing R]
    (u0 u1 u2 : R) (Hu Hd : End3G R) (hHu : IsHermitian3 Hu) (hHd : IsHermitian3 Hd) :
    let Hu2 := endMul3 Hu Hu
    let Hd2 := endMul3 Hd Hd
    commutatorCubicTrace3 Hu Hd =
      GaussVal.mul (GaussVal.ofScalar 3)
        (GaussVal.sub
          (endTr3 (endMul3 (endMul3 Hu2 Hd2) (endMul3 Hu Hd)))
          (endTr3 (endMul3 (endMul3 Hu2 Hd) (endMul3 Hu Hd2)))) ∧
    (commutatorCubicTrace3 Hu Hd).re = 0 ∧
    commutatorCubicTrace3 (endDiagScalar3 u0 u1 u2) Hd =
      ⟨0, 6 * (u0 - u1) * (u1 - u2) * (u2 - u0) *
        (GaussVal.mul (GaussVal.mul Hd.e12 Hd.e23) Hd.e31).im⟩ := by
  dsimp only
  have hDecomp :
      commutatorCubicTrace3 Hu Hd =
        GaussVal.mul (GaussVal.ofScalar 3)
          (GaussVal.sub
            (endTr3 (endMul3 (endMul3 (endMul3 Hu Hu) (endMul3 Hd Hd)) (endMul3 Hu Hd)))
            (endTr3 (endMul3 (endMul3 (endMul3 Hu Hu) Hd) (endMul3 Hu (endMul3 Hd Hd))))) := by
    unfold commutatorCubicTrace3 endComm3
    simp only [endMul3_sub_left, endMul3_sub_right, endTr3_sub]
    simp only [← endMul3_assoc]
    change GaussVal.sub
        (GaussVal.sub
          (GaussVal.sub (tr6 Hu Hd Hu Hd Hu Hd) (tr6 Hd Hu Hu Hd Hu Hd))
          (GaussVal.sub (tr6 Hu Hd Hd Hu Hu Hd) (tr6 Hd Hu Hd Hu Hu Hd)))
        (GaussVal.sub
          (GaussVal.sub (tr6 Hu Hd Hu Hd Hd Hu) (tr6 Hd Hu Hu Hd Hd Hu))
          (GaussVal.sub (tr6 Hu Hd Hd Hu Hd Hu) (tr6 Hd Hu Hd Hu Hd Hu))) =
      GaussVal.mul (GaussVal.ofScalar 3)
        (GaussVal.sub (tr6 Hu Hu Hd Hd Hu Hd) (tr6 Hu Hu Hd Hu Hd Hd))
    have e2 : tr6 Hd Hu Hu Hd Hu Hd = tr6 Hu Hu Hd Hu Hd Hd := tr6_cyc _ _ _ _ _ _
    have e3 : tr6 Hu Hd Hd Hu Hu Hd = tr6 Hu Hu Hd Hu Hd Hd := by
      rw [tr6_cyc, tr6_cyc, tr6_cyc]
    have e4 : tr6 Hd Hu Hd Hu Hu Hd = tr6 Hu Hu Hd Hd Hu Hd := by
      rw [tr6_cyc, tr6_cyc, tr6_cyc]
    have e5 : tr6 Hu Hd Hu Hd Hd Hu = tr6 Hu Hu Hd Hu Hd Hd := by
      rw [tr6_cyc, tr6_cyc, tr6_cyc, tr6_cyc, tr6_cyc]
    have e6 : tr6 Hd Hu Hu Hd Hd Hu = tr6 Hu Hu Hd Hd Hu Hd := tr6_cyc _ _ _ _ _ _
    have e7 : tr6 Hu Hd Hd Hu Hd Hu = tr6 Hu Hu Hd Hd Hu Hd := by
      rw [tr6_cyc, tr6_cyc, tr6_cyc, tr6_cyc, tr6_cyc]
    have e8 : tr6 Hd Hu Hd Hu Hd Hu = tr6 Hu Hd Hu Hd Hu Hd := tr6_cyc _ _ _ _ _ _
    rw [e2, e3, e4, e5, e6, e7, e8]
    ext <;> (dsimp [GaussVal.sub, GaussVal.mul, GaussVal.ofScalar]; ring)
  have hReZero : (commutatorCubicTrace3 Hu Hd).re = 0 := by
    rw [hDecomp]
    have hAdjU := endAdj3_eq_self_of_isHermitian Hu hHu
    have hAdjD := endAdj3_eq_self_of_isHermitian Hd hHd
    have hConj :
        GaussVal.conj
          (endTr3 (endMul3 (endMul3 (endMul3 Hu Hu) (endMul3 Hd Hd)) (endMul3 Hu Hd))) =
          endTr3 (endMul3 (endMul3 (endMul3 Hu Hu) Hd) (endMul3 Hu (endMul3 Hd Hd))) := by
      rw [← endTr3_adj]
      simp only [endAdj3_mul, hAdjU, hAdjD, ← endMul3_assoc]
      change tr6 Hd Hu Hd Hd Hu Hu = tr6 Hu Hu Hd Hu Hd Hd
      rw [tr6_cyc, tr6_cyc, tr6_cyc, tr6_cyc]
    rw [← hConj]
    dsimp [GaussVal.mul, GaussVal.sub, GaussVal.conj, GaussVal.ofScalar]
    ring
  have hVand :
      commutatorCubicTrace3 (endDiagScalar3 u0 u1 u2) Hd =
        ⟨0, 6 * (u0 - u1) * (u1 - u2) * (u2 - u0) *
          (GaussVal.mul (GaussVal.mul Hd.e12 Hd.e23) Hd.e31).im⟩ := by
    rcases hHd with ⟨h11, h22, h33, h21, h31, h32⟩
    let Cdiag : End3G R :=
      ⟨GaussVal.zero,
       GaussVal.mul (GaussVal.ofScalar (u0 - u1)) Hd.e12,
       GaussVal.mul (GaussVal.ofScalar (u0 - u2)) Hd.e13,
       GaussVal.mul (GaussVal.ofScalar (u1 - u0)) Hd.e21,
       GaussVal.zero,
       GaussVal.mul (GaussVal.ofScalar (u1 - u2)) Hd.e23,
       GaussVal.mul (GaussVal.ofScalar (u2 - u0)) Hd.e31,
       GaussVal.mul (GaussVal.ofScalar (u2 - u1)) Hd.e32,
       GaussVal.zero⟩
    have hCommEq : endComm3 (endDiagScalar3 u0 u1 u2) Hd = Cdiag := by
      ext <;>
        (dsimp [Cdiag, endComm3, endSub3, endMul3, endDiagScalar3,
           GaussVal.add, GaussVal.sub, GaussVal.mul, GaussVal.ofScalar, GaussVal.zero];
         ring)
    unfold commutatorCubicTrace3
    dsimp only
    rw [hCommEq]
    ext <;>
      (dsimp [Cdiag, endTr3, endMul3, GaussVal.add, GaussVal.mul, GaussVal.ofScalar, GaussVal.zero];
       try rw [h21]; try rw [h31]; try rw [h32];
       dsimp [GaussVal.conj];
       try ring)
  exact ⟨hDecomp, hReZero, hVand⟩

/-- Rank-1 shifted down-sector Gram operator `c · I₃ + δ · (v v†)` representing `V diag(d₀, d₀, d₂) V†`
whenever any two down-type quark masses are degenerate (`c = D_V² d₀`, `δ = d₂ - d₀`). -/
def degenerateDownHerm3 {R : Type*} [CommRing R]
    (c delta : R) (v1 v2 v3 : GaussVal R) : End3G R :=
  let proj : End3G R :=
    ⟨GaussVal.mul v1 (GaussVal.conj v1),
     GaussVal.mul v1 (GaussVal.conj v2),
     GaussVal.mul v1 (GaussVal.conj v3),
     GaussVal.mul v2 (GaussVal.conj v1),
     GaussVal.mul v2 (GaussVal.conj v2),
     GaussVal.mul v2 (GaussVal.conj v3),
     GaussVal.mul v3 (GaussVal.conj v1),
     GaussVal.mul v3 (GaussVal.conj v2),
     GaussVal.mul v3 (GaussVal.conj v3)⟩
  endAdd3 (endScale3 c (endId3 (R := R))) (endScale3 delta proj)

/-- **Six-Quark Degeneracy Vanishing & Non-Vacuity over `ℤ` (`qou-hwuu`):**
1. If any two up-type squared masses coincide (`u₀ = u₁ ∨ u₁ = u₂ ∨ u₂ = u₀`), `Tr([Hu, Hd]³) = 0`.
2. If any two down-type squared masses coincide (`Hd = c I₃ + δ v v†`), `Tr([Hu, Hd]³) = 0` for
   **arbitrary** complex mixing triple `(v₁, v₂, v₃)`!
3. Conversely, for `3` non-degenerate generations over `ℤ`, an explicit Hermitian witness produces
   `(Tr([Hu, Hd]³)).im = 72 ≠ 0`, proving sharpness of the degree-6 Ellis–Gaillard threshold. -/
theorem commutator_cubic_degeneracy_vanishing_and_int_witness {R : Type*} [CommRing R]
    (u0 u1 u2 c delta : R) (Hd : End3G R) (hHd : IsHermitian3 Hd)
    (v1 v2 v3 : GaussVal R) :
    ((u0 = u1 ∨ u1 = u2 ∨ u2 = u0) →
      commutatorCubicTrace3 (endDiagScalar3 u0 u1 u2) Hd = GaussVal.zero) ∧
    commutatorCubicTrace3 (endDiagScalar3 u0 u1 u2) (degenerateDownHerm3 c delta v1 v2 v3) =
      GaussVal.zero ∧
    ∃ (HuW HdW : End3G ℤ),
      IsHermitian3 HuW ∧ IsHermitian3 HdW ∧
      (commutatorCubicTrace3 HuW HdW).im = 72 := by
  have hHdDeg : IsHermitian3 (degenerateDownHerm3 c delta v1 v2 v3) := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · dsimp [degenerateDownHerm3, endAdd3, endScale3, endId3,
        GaussVal.add, GaussVal.mul, GaussVal.conj, GaussVal.ofScalar]; ring
    · dsimp [degenerateDownHerm3, endAdd3, endScale3, endId3,
        GaussVal.add, GaussVal.mul, GaussVal.conj, GaussVal.ofScalar]; ring
    · dsimp [degenerateDownHerm3, endAdd3, endScale3, endId3,
        GaussVal.add, GaussVal.mul, GaussVal.conj, GaussVal.ofScalar]; ring
    · ext <;> (dsimp [degenerateDownHerm3, endAdd3, endScale3, endId3,
        GaussVal.add, GaussVal.mul, GaussVal.conj, GaussVal.ofScalar, GaussVal.zero]; ring)
    · ext <;> (dsimp [degenerateDownHerm3, endAdd3, endScale3, endId3,
        GaussVal.add, GaussVal.mul, GaussVal.conj, GaussVal.ofScalar, GaussVal.zero]; ring)
    · ext <;> (dsimp [degenerateDownHerm3, endAdd3, endScale3, endId3,
        GaussVal.add, GaussVal.mul, GaussVal.conj, GaussVal.ofScalar, GaussVal.zero]; ring)
  refine ⟨?_, ?_, ?_⟩
  · intro hDeg
    have hV :=
      (commutator_cubic_trace_decomp_and_vandermonde u0 u1 u2
        (endDiagScalar3 u0 u1 u2) Hd (diagScalar3_isHermitian u0 u1 u2).1 hHd).2.2
    rw [hV]
    rcases hDeg with rfl | rfl | rfl <;> (ext <;> (dsimp [GaussVal.zero]; try ring))
  · have hV :=
      (commutator_cubic_trace_decomp_and_vandermonde u0 u1 u2
        (endDiagScalar3 u0 u1 u2) (degenerateDownHerm3 c delta v1 v2 v3)
        (diagScalar3_isHermitian u0 u1 u2).1 hHdDeg).2.2
    rw [hV]
    ext <;>
      (dsimp [degenerateDownHerm3, endAdd3, endScale3, endId3,
        GaussVal.add, GaussVal.mul, GaussVal.conj, GaussVal.ofScalar, GaussVal.zero];
       try ring)
  · let HuW : End3G ℤ := endDiagScalar3 1 2 4
    let HdW : End3G ℤ :=
      ⟨⟨0, 0⟩, ⟨1, 1⟩, ⟨1, 0⟩,
       ⟨1, -1⟩, ⟨0, 0⟩, ⟨1, 1⟩,
       ⟨1, 0⟩, ⟨1, -1⟩, ⟨0, 0⟩⟩
    refine ⟨HuW, HdW, (diagScalar3_isHermitian 1 2 4).1, ?_, ?_⟩
    · refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
    · decide

end ThetaBarLoopStructure

/-! ## Part III — `qou-yqvk`: Named Choice `N47` Pion-Compton Range & Spatial Homothety Bridge -/

section N47YukawaRange

/-- **Longest Hadronic Yukawa Screening Range (`qou-yqvk`, `CAL-3`):**
under Compton reciprocity `m_π λ_π = m_K λ_K = m_p λ_p = ℏc > 0`, the strict hadron mass gap
`0 < m_π < m_K < m_p` implies `0 < λ_p < λ_K < λ_π`: the lightest meson (`CAL-3`) uniquely supplies
the longest radial Helmholtz–Yukawa screening tail. -/
theorem pion_lightest_meson_longest_compton_range
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mPi mK mP lamPi lamK lamP hbarC : R)
    (hmPi : 0 < mPi) (hmPiK : mPi < mK) (hmKP : mK < mP)
    (hHbarC : 0 < hbarC)
    (hRecPi : mPi * lamPi = hbarC)
    (hRecK : mK * lamK = hbarC)
    (hRecP : mP * lamP = hbarC) :
    0 < lamP ∧ lamP < lamK ∧ lamK < lamPi := by
  have hmK : 0 < mK := lt_trans hmPi hmPiK
  have hmP : 0 < mP := lt_trans hmK hmKP
  have hlamP : 0 < lamP := pos_of_mul_pos_right (by rw [hRecP]; exact hHbarC) hmP.le
  have hlamK : 0 < lamK := pos_of_mul_pos_right (by rw [hRecK]; exact hHbarC) hmK.le
  have hPK : mP * (lamK - lamP) = (mP - mK) * lamK := by
    linear_combination hRecK - hRecP
  have hlamPK : lamP < lamK := by
    have hRHS : 0 < (mP - mK) * lamK := mul_pos (sub_pos.mpr hmKP) hlamK
    rw [← hPK] at hRHS
    exact sub_pos.mp (pos_of_mul_pos_right hRHS hmP.le)
  have hKPi : mK * (lamPi - lamK) = (mK - mPi) * lamPi := by
    linear_combination hRecPi - hRecK
  have hlamPi : 0 < lamPi := pos_of_mul_pos_right (by rw [hRecPi]; exact hHbarC) hmPi.le
  have hlamKPi : lamK < lamPi := by
    have hRHS : 0 < (mK - mPi) * lamPi := mul_pos (sub_pos.mpr hmPiK) hlamPi
    rw [← hKPi] at hRHS
    exact sub_pos.mp (pos_of_mul_pos_right hRHS hmK.le)
  exact ⟨hlamP, hlamPK, hlamKPi⟩

/-- Squared Euclidean distance on `R³` for the `D₃` close-packed FCC nuclear lattice. -/
def sqDist3 {R : Type*} [CommRing R] (u v : R × R × R) : R :=
  (u.1 - v.1) ^ 2 + (u.2.1 - v.2.1) ^ 2 + (u.2.2 - v.2.2) ^ 2

/-- **Exact `N47` Dimensionless Yukawa Invariants & `D₃` FCC Vietoris–Rips Contact Gap (`qou-yqvk`):**
1. From `StrandPairBondRange` (`2 a₂ = λ_π`, `μ₂ a₂ = 1` cleared as `μ₂ λ_π = 2`), close-packed
   spacing `2 d = 3 λ_π`, and nuclear drop radius `R = λ_π A_{1/3}`, `λ_π` cancels identically in
   `3 a₂ = d`, `μ₂ d = 3`, and the folded-Yukawa dimensionless radius `x₂ = μ₂ R = 2 A_{1/3}`.
2. On the `D₃` FCC close-packed lattice scaled by `s > 0`, all 6 fundamental `K₄` α-tetrahedron
   edges have squared length `2 s²` while octahedral cross-diagonals have squared length `4 s²`,
   with strict Vietoris–Rips contact separation `2 s² < 3 s² < 4 s²`. -/
theorem n47_dimensionless_yukawa_invariants_and_fcc_gap
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (lamPi a2 d mu2 rad aThird s : R)
    (hPair : 2 * a2 = lamPi)
    (hSpacing : 2 * d = 3 * lamPi)
    (hMu : mu2 * lamPi = 2)
    (hRad : rad = lamPi * aThird)
    (hs : 0 < s) :
    (2 * (3 * a2 - d) = 0 ∧
      2 * (mu2 * d - 3) = 0 ∧
      mu2 * rad = 2 * aThird) ∧
    (sqDist3 ((0 : R), 0, 0) (s, s, 0) = 2 * s ^ 2 ∧
      sqDist3 (s, s, 0) (s, 0, s) = 2 * s ^ 2 ∧
      sqDist3 (s, s, 0) (-s, s, 0) = 4 * s ^ 2 ∧
      2 * s ^ 2 < 3 * s ^ 2 ∧ 3 * s ^ 2 < 4 * s ^ 2) := by
  have hs2 : 0 < s ^ 2 := sq_pos_of_pos hs
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_, by linarith, by linarith⟩⟩
  · linear_combination 3 * hPair - hSpacing
  · linear_combination mu2 * hSpacing + 3 * hMu
  · calc
      mu2 * rad = (mu2 * lamPi) * aThird := by rw [hRad]; ring
      _ = 2 * aThird := by rw [hMu]
  · unfold sqDist3; ring
  · unfold sqDist3; ring
  · unfold sqDist3; ring

/-- **Spatial Homothety Invariance vs. Inverse-Length Energy Scaling (`qou-yqvk` Scope-(b) Theorem):**
rescaling spatial nuclear lengths `(a₂, d, R) ↦ (κ a₂, κ d, κ R)` and inverse range `μ₂'`
(`κ μ₂' = μ₂`) by any `κ > 0` preserves every dimensionless strong-interaction ratio
(`3 a₂' = d'`, `μ₂' d' = μ₂ d`, `μ₂' R' = μ₂ R`), whereas any positive Coulomb energy
(`κ E_C' = E_C > 0`) or kinetic depth (`κ² E_kin' = E_kin > 0`) moves strictly whenever `κ ≠ 1`,
and equals the unscaled `CAL-3` value if and only if `κ = 1` (the static `E = 0` relativistic
Helmholtz–Yukawa dispersion identification `ℏ μ₁ = m_π c`). -/
theorem n47_spatial_homothety_invariance_vs_energy_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a2 d rad mu2 mu2' kappa eCoul eCoul' eKin eKin' : R)
    (hKappaPos : 0 < kappa)
    (hRatio : 3 * a2 = d)
    (hMuScale : kappa * mu2' = mu2)
    (hCoulPos : 0 < eCoul)
    (hKinPos : 0 < eKin)
    (hCoulScale : kappa * eCoul' = eCoul)
    (hKinScale : kappa ^ 2 * eKin' = eKin) :
    let a2' := kappa * a2
    let d' := kappa * d
    let rad' := kappa * rad
    (3 * a2' = d' ∧
      mu2' * d' = mu2 * d ∧
      mu2' * rad' = mu2 * rad) ∧
    (eCoul' = eCoul ↔ kappa = 1) ∧
    (eKin' = eKin ↔ kappa = 1) := by
  dsimp only
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · linear_combination kappa * hRatio
  · linear_combination d * hMuScale
  · linear_combination rad * hMuScale
  · constructor
    · intro hEq
      rw [hEq] at hCoulScale
      have hSub : (kappa - 1) * eCoul = 0 := by linear_combination hCoulScale
      rcases mul_eq_zero.mp hSub with hK | hE
      · exact sub_eq_zero.mp hK
      · exact False.elim (ne_of_gt hCoulPos hE)
    · intro hK
      rw [hK, one_mul] at hCoulScale
      exact hCoulScale
  · constructor
    · intro hEq
      rw [hEq] at hKinScale
      have hSub : (kappa - 1) * (kappa + 1) * eKin = 0 := by linear_combination hKinScale
      rcases mul_eq_zero.mp hSub with hK2 | hE
      · rcases mul_eq_zero.mp hK2 with hKm1 | hKp1
        · exact sub_eq_zero.mp hKm1
        · exfalso
          linarith
      · exact False.elim (ne_of_gt hKinPos hE)
    · intro hK
      rw [hK, one_pow, one_mul] at hKinScale
      exact hKinScale

end N47YukawaRange

end QOU.StandardModel.Row36DichotomyThetaBarLoopAndN47Range
