import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Discrete Plaquette Wilson Area Law, Three-Level Character Ratios, and `τ`-Lepton `lk = 3` Grading (`Stage T2`)

Division-free commutative-ring, strict-ordered-ring, and finite-permutation theorems addressing
three Wave-7 Eightfold Way (`qou-8lxd`) and multi-level binding (`qou-10v9`) gaps while strictly
enforcing `NO FITTING, EXCEPT CAL-1/2/3`:

1. **Section 1 — `qou-1jqd`: Discrete Plaquette Wilson Loop & Area-Law String-Tension Object.**
   * Formalises over `[CommRing R]` the rectangular `R_t × R_x` plaquette-tiling Wilson-loop
     expectation under character-orthogonality internal-link sewing
     (`wilsonRectAreaExpectation_eq_pow_area`: `W(R_t, R_x) = u_plaq^(R_t * R_x)`), proving both
     horizontal/vertical strip-sewing multiplicativity and the cleared Creutz-ratio identity
     (`creutz_ratio_cleared_isolates_uPlaq`) cancelling arbitrary perimeter (`v^(2(R_t + R_x))`)
     and corner (`c_corner`) dressing factors.
   * Contrasts pure perimeter scaling (`u_plaq = 1`, where the Creutz determinant vanishes
     identically under adjoint/matter string-breaking) against strict area decay (`0 < u_plaq < 1`).
   * Connects the single-plaquette character ratio to local `q(x)`-pressure
     `P_press(q) = (q - 1)(1 - q⁻¹)` where `q(x) > 1` varies locally across spacetime patches
     (with `q_0` serving as our local ambient patch benchmark), proving `(q + q⁻¹)(1 - u_D) = P_press(q)`
     for `u_D = 2 / [2]_q` as well as Casimir-resolvent ordering (`0 < u_adj < u_fund < 1`), and
     isolates the zero-instance `PhysicalStringTensionScalePremise` (`selected = "none"`).

2. **Section 2 — `qou-gpb5`: Three-Level Quark `×` Nucleon `×` Nuclear-Jet Character Ratio.**
   * Proves cleared multiplicative telescoping (`three_level_character_ratio_telescopes`) of
     `(tr_jet / tr_nuc) * (tr_nuc / tr_quark) * (tr_quark / tr_free) = tr_jet / tr_free` whenever
     all three levels are evaluated under one common trace functional, and strict downward shift
     `0 < r_jet * r_nuc * r_quark < r_nuc < 1` for sub-unity ratios
     (`three_level_sub_unity_drives_product_down`).
   * Evaluates via coordinate-free `2 × 2` Hecke endomorphisms (`H3StdEnd2`, zero linear-algebra
     array types) the exact Convention-D `H_3(R, q)` Markov-trace ratio of the Borromean quark
     closure `(σ₀ σ₁⁻¹)³` relative to `tr_M(1) = 1`:
     `[2]_q² (1 - R_quark) = (q - q⁻¹)⁴ [3]_q` and `q⁴ (q² + 1)² R_quark = -P₁₂(q)`, proving
     `0 < R_quark < 1` for every `1 < q` with `q² < q + 1`.
   * Formalises the nuclear-jet `(q - q⁻¹)^(2k)` even-skein cumulant series, the `O((q - q⁻¹)²)`
     Wedderburn weight-sum deficit on `H_3(R, q)`, and the exact Markov-vs-Wedderburn `pn`-interface
     cancellation dichotomy (`wedderburn_vs_markov_pn_dichotomy`).

3. **Section 3 — `qou-dsmi`: `τ`-Lepton `lk = 3` Grading, `K5`/`K7` Survivors & Gauge Blindness.**
   * Formalises the 3-strand linking-number generation grading `lk(β) = g ∈ {1, 2, 3}` with the
     universal writhe split `wordWrithe w = twiceLinkingNumber w + selfCrossingWrithe w`
     (`w = 2 * lk + s`), certifying `lk(e) = 1`, `lk(μ) = 2`, `lk(K5) = lk(K7) = 3`, and
     algebraically excluding legacy Whitehead `C0` (`σ₀² σ₁⁻¹ σ₀ σ₁⁻¹`, `w = 1`, `lk = 0 ≠ 3`) and
     any linear `charge ~ writhe` law (`charge_not_linear_in_writhe`).
   * Proves over `[CommRing R]` (`q * qi = 1`) that `K5` (`σ₀⁶ σ₁⁻¹`, `w = 5, s = -1`) and `K7`
     (`σ₀⁵ σ₁ σ₀`, `w = 7, s = +1`) evaluate to the exact same `T(2, 6)` Markov-class ring mass
     `q¹⁸ m_q(K5) = (q² + 1)(q⁴ + 1)(q⁸ - q² + 1) = q¹⁸ m_q(K7)`.
   * Proves generation-blindness of strand-fibre `(γ, Z_L, Z_R, W^± → ν_ℓ)` gauge couplings across
     `(e, μ, K5, K7)` (`lepton_gauge_couplings_generation_blind`) and isolates the zero-instance
     `TauWordK5VsK7SelectionPremise` (`selected = "none"`).
-/

namespace QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading

/-! ## Section 1: `qou-1jqd` — Discrete Plaquette Wilson Loop & Area-Law String Tension -/

/-- Number of elementary plaquettes tiling a rectangular `R_t × R_x` Wilson contour. -/
def rectArea (Rt Rx : Nat) : Nat :=
  Rt * Rx

/-- Perimeter link count `2 (R_t + R_x)` of a rectangular `R_t × R_x` Wilson contour. -/
def rectPerimeter (Rt Rx : Nat) : Nat :=
  2 * (Rt + Rx)

/-- Two-plaquette character-orthogonality internal-link contraction over `[CommRing R]`:
when shared-link Haar/Schur orthogonality projects diagonal representation channels with weight `1`
on `(fund, fund)` and `0` on mixed `(fund, triv)` / `(triv, fund)` channels, sewing two elementary
plaquettes of reduced character ratio `uPlaq` yields `uPlaq * uPlaq`. -/
def sewTwoPlaquettes {R : Type*} [CommRing R] (uPlaq crossOverlap : R) : R :=
  uPlaq * 1 * uPlaq + uPlaq * crossOverlap * 1 + 1 * crossOverlap * uPlaq

/-- Under character orthogonality (`crossOverlap = 0`), sewing two adjacent elementary plaquettes
multiplies their reduced character ratios (`uPlaq ^ 2`). -/
theorem character_orthogonality_two_plaquette_sewing
    {R : Type*} [CommRing R] (uPlaq : R) :
    sewTwoPlaquettes uPlaq 0 = uPlaq ^ 2 := by
  unfold sewTwoPlaquettes
  ring

/-- Single time-slice strip of `R_x` elementary plaquettes sewn along `R_x - 1` spatial links. -/
def wilsonStrip {R : Type*} [CommRing R] (uPlaq : R) : Nat → R
  | 0 => 1
  | Rx + 1 => uPlaq * wilsonStrip uPlaq Rx

/-- Inductive rectangular `R_t × R_x` Wilson-loop expectation formed by sewing `R_t` time-slice
strips of width `R_x`. -/
def wilsonRectAreaExpectation {R : Type*} [CommRing R] (uPlaq : R) : Nat → Nat → R
  | 0, _ => 1
  | Rt + 1, Rx => wilsonStrip uPlaq Rx * wilsonRectAreaExpectation uPlaq Rt Rx

/-- A single time-slice strip of width `R_x` evaluates to `uPlaq ^ R_x`. -/
theorem wilsonStrip_eq_pow {R : Type*} [CommRing R] (uPlaq : R) (Rx : Nat) :
    wilsonStrip uPlaq Rx = uPlaq ^ Rx := by
  induction Rx with
  | zero => simp [wilsonStrip]
  | succ n ih =>
    simp only [wilsonStrip, ih, pow_succ']

/-- **Discrete Rectangular Plaquette Area Law (`qou-1jqd`).**
Over any commutative ring `R`, character-orthogonality plaquette tiling of an `R_t × R_x` contour
evaluates exactly to `uPlaq ^ (R_t * R_x) = uPlaq ^ rectArea Rt Rx` and composes multiplicatively
under both temporal (`R_{t,1} + R_{t,2}`) and spatial (`R_{x,1} + R_{x,2}`) contour concatenation. -/
theorem wilsonRectAreaExpectation_eq_pow_area
    {R : Type*} [CommRing R] (uPlaq : R) (Rt Rx : Nat) :
    wilsonRectAreaExpectation uPlaq Rt Rx = uPlaq ^ rectArea Rt Rx := by
  induction Rt with
  | zero =>
    simp [wilsonRectAreaExpectation, rectArea]
  | succ t ih =>
    simp only [wilsonRectAreaExpectation, wilsonStrip_eq_pow, ih, rectArea]
    rw [Nat.succ_mul, pow_add, mul_comm]

/-- Temporal-concatenation multiplicativity of the plaquette-tiled Wilson loop. -/
theorem wilsonRectAreaExpectation_add_time
    {R : Type*} [CommRing R] (uPlaq : R) (Rt1 Rt2 Rx : Nat) :
    wilsonRectAreaExpectation uPlaq (Rt1 + Rt2) Rx =
      wilsonRectAreaExpectation uPlaq Rt1 Rx * wilsonRectAreaExpectation uPlaq Rt2 Rx := by
  simp only [wilsonRectAreaExpectation_eq_pow_area, rectArea, Nat.add_mul, pow_add]

/-- Spatial-concatenation multiplicativity of the plaquette-tiled Wilson loop. -/
theorem wilsonRectAreaExpectation_add_space
    {R : Type*} [CommRing R] (uPlaq : R) (Rt Rx1 Rx2 : Nat) :
    wilsonRectAreaExpectation uPlaq Rt (Rx1 + Rx2) =
      wilsonRectAreaExpectation uPlaq Rt Rx1 * wilsonRectAreaExpectation uPlaq Rt Rx2 := by
  simp only [wilsonRectAreaExpectation_eq_pow_area, rectArea, Nat.mul_add, pow_add]

/-- Rectangular Wilson loop dressed by perimeter self-energy `vPerim ^ (2 (R_t + R_x))` and corner
renormalisation `cCorner`. Setting `uPlaq = 1` recovers pure perimeter scaling under screening. -/
def wilsonDressedLoop
    {R : Type*} [CommRing R] (uPlaq vPerim cCorner : R) (Rt Rx : Nat) : R :=
  cCorner * vPerim ^ rectPerimeter Rt Rx * wilsonRectAreaExpectation uPlaq Rt Rx

/-- **Cleared Creutz-Ratio String-Tension Isolation (`qou-1jqd`, Creutz 1980).**
For every rectangular loop size `(R_t, R_x)` and arbitrary perimeter (`vPerim`) and corner
(`cCorner`) factors, the `2 × 2` Creutz product `W(R_t + 1, R_x + 1) · W(R_t, R_x)` isolates the
single-plaquette area factor `uPlaq` identically, whereas pure perimeter scaling (`uPlaq = 1`) has
vanishing Creutz determinant. -/
theorem creutz_ratio_cleared_isolates_uPlaq
    {R : Type*} [CommRing R] (uPlaq vPerim cCorner : R) (Rt Rx : Nat) :
    wilsonDressedLoop uPlaq vPerim cCorner (Rt + 1) (Rx + 1) *
        wilsonDressedLoop uPlaq vPerim cCorner Rt Rx =
      uPlaq *
        (wilsonDressedLoop uPlaq vPerim cCorner (Rt + 1) Rx *
          wilsonDressedLoop uPlaq vPerim cCorner Rt (Rx + 1)) ∧
    wilsonDressedLoop 1 vPerim cCorner (Rt + 1) (Rx + 1) *
        wilsonDressedLoop 1 vPerim cCorner Rt Rx -
      wilsonDressedLoop 1 vPerim cCorner (Rt + 1) Rx *
        wilsonDressedLoop 1 vPerim cCorner Rt (Rx + 1) = 0 := by
  have hperim :
      rectPerimeter (Rt + 1) (Rx + 1) + rectPerimeter Rt Rx =
        rectPerimeter (Rt + 1) Rx + rectPerimeter Rt (Rx + 1) := by
    unfold rectPerimeter
    omega
  have harea :
      rectArea (Rt + 1) (Rx + 1) + rectArea Rt Rx =
        rectArea (Rt + 1) Rx + rectArea Rt (Rx + 1) + 1 := by
    unfold rectArea
    ring
  constructor
  · simp only [wilsonDressedLoop, wilsonRectAreaExpectation_eq_pow_area]
    calc
      (cCorner * vPerim ^ rectPerimeter (Rt + 1) (Rx + 1) * uPlaq ^ rectArea (Rt + 1) (Rx + 1)) *
          (cCorner * vPerim ^ rectPerimeter Rt Rx * uPlaq ^ rectArea Rt Rx)
        = cCorner ^ 2 * vPerim ^ (rectPerimeter (Rt + 1) (Rx + 1) + rectPerimeter Rt Rx) *
            uPlaq ^ (rectArea (Rt + 1) (Rx + 1) + rectArea Rt Rx) := by
          simp only [pow_add]
          ring
      _ = cCorner ^ 2 * vPerim ^ (rectPerimeter (Rt + 1) Rx + rectPerimeter Rt (Rx + 1)) *
            uPlaq ^ (rectArea (Rt + 1) Rx + rectArea Rt (Rx + 1) + 1) := by
          rw [hperim, harea]
      _ = uPlaq *
            ((cCorner * vPerim ^ rectPerimeter (Rt + 1) Rx * uPlaq ^ rectArea (Rt + 1) Rx) *
              (cCorner * vPerim ^ rectPerimeter Rt (Rx + 1) * uPlaq ^ rectArea Rt (Rx + 1))) := by
          simp only [pow_add, pow_one]
          ring
  · simp only [wilsonDressedLoop, wilsonRectAreaExpectation_eq_pow_area, one_pow, mul_one]
    have hv :
        vPerim ^ rectPerimeter (Rt + 1) (Rx + 1) * vPerim ^ rectPerimeter Rt Rx =
          vPerim ^ rectPerimeter (Rt + 1) Rx * vPerim ^ rectPerimeter Rt (Rx + 1) := by
      rw [← pow_add, ← pow_add, hperim]
    calc
      (cCorner * vPerim ^ rectPerimeter (Rt + 1) (Rx + 1)) * (cCorner * vPerim ^ rectPerimeter Rt Rx) -
          (cCorner * vPerim ^ rectPerimeter (Rt + 1) Rx) * (cCorner * vPerim ^ rectPerimeter Rt (Rx + 1))
        = cCorner ^ 2 *
            (vPerim ^ rectPerimeter (Rt + 1) (Rx + 1) * vPerim ^ rectPerimeter Rt Rx -
              vPerim ^ rectPerimeter (Rt + 1) Rx * vPerim ^ rectPerimeter Rt (Rx + 1)) := by ring
      _ = 0 := by rw [hv, sub_self, mul_zero]

/-- Strict Creutz area-decay inequality over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
whenever `0 < uPlaq < 1`, `0 < vPerim`, and `0 < cCorner`, the Creutz numerator is strictly positive
and strictly smaller than the Creutz denominator on every `(R_t, R_x)`. -/
theorem creutz_ratio_strict_area_decay
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {uPlaq vPerim cCorner : R}
    (hu_pos : 0 < uPlaq) (hu_lt : uPlaq < 1)
    (hv_pos : 0 < vPerim) (hc_pos : 0 < cCorner) (Rt Rx : Nat) :
    0 < wilsonDressedLoop uPlaq vPerim cCorner (Rt + 1) (Rx + 1) *
          wilsonDressedLoop uPlaq vPerim cCorner Rt Rx ∧
      wilsonDressedLoop uPlaq vPerim cCorner (Rt + 1) (Rx + 1) *
          wilsonDressedLoop uPlaq vPerim cCorner Rt Rx <
        wilsonDressedLoop uPlaq vPerim cCorner (Rt + 1) Rx *
          wilsonDressedLoop uPlaq vPerim cCorner Rt (Rx + 1) := by
  have hd_pos :
      0 < wilsonDressedLoop uPlaq vPerim cCorner (Rt + 1) Rx *
            wilsonDressedLoop uPlaq vPerim cCorner Rt (Rx + 1) := by
    simp only [wilsonDressedLoop, wilsonRectAreaExpectation_eq_pow_area]
    exact mul_pos
      (mul_pos (mul_pos hc_pos (pow_pos hv_pos _)) (pow_pos hu_pos _))
      (mul_pos (mul_pos hc_pos (pow_pos hv_pos _)) (pow_pos hu_pos _))
  have hcreutz := (creutz_ratio_cleared_isolates_uPlaq uPlaq vPerim cCorner Rt Rx).1
  refine ⟨?_, ?_⟩
  · rw [hcreutz]
    exact mul_pos hu_pos hd_pos
  · rw [hcreutz]
    have hlt := mul_lt_mul_of_pos_right hu_lt hd_pos
    simpa only [one_mul] using hlt

/-- Local `q(x)`-pressure `P_press(q) = (q - 1)(1 - q⁻¹)` over `[CommRing R]`, where `q(x) > 1`
varies locally across spacetime patches. -/
def qPressure {R : Type*} [CommRing R] (q qi : R) : R :=
  (q - 1) * (1 - qi)

/-- Algebraic equivalences connecting `P_press(q) = (q - 1)(1 - q⁻¹)` to `[2]_q - 2`, `q⁻¹(q - 1)²`,
and the Hecke skein curvature `(q - q⁻¹)²`. -/
theorem qPressure_algebraic_identities
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    qPressure q qi = q + qi - 2 ∧
      q * qPressure q qi = (q - 1) ^ 2 ∧
      (q + qi + 2) * qPressure q qi = (q - qi) ^ 2 := by
  unfold qPressure
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -hq
  · linear_combination (1 - q) * hq
  · linear_combination (-q - qi + 2) * hq

/-- **Convention-D Strand-to-Loop Plaquette Bridge (`qou-1jqd`).**
For any local patch value `q(x) > 1` (`q · q⁻¹ = 1`), the cleared strand-to-loop plaquette ratio
`(q + q⁻¹) · uPlaq = 2` satisfies `(q + q⁻¹)(1 - uPlaq) = P_press(q)`, `0 < P_press(q)`, and
`0 < uPlaq < 1` (with `uPlaq = 1` if and only if `q = 1`, where `P_press(1) = 0`). -/
theorem hecke_loop_plaquette_strict_unit_interval
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi uPlaq : R} (hq : q * qi = 1) (hq_gt1 : 1 < q)
    (hu : (q + qi) * uPlaq = 2) :
    (q + qi) * (1 - uPlaq) = qPressure q qi ∧
      0 < qPressure q qi ∧
      0 < uPlaq ∧
      uPlaq < 1 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_mul_pos_right (by rw [hq]; exact h1) hq_pos.le
  have hd_pos : 0 < q + qi := add_pos hq_pos hqi_pos
  have hids := qPressure_algebraic_identities q qi hq
  have hbridge : (q + qi) * (1 - uPlaq) = qPressure q qi := by
    rw [hids.1]
    linear_combination -hu
  have hpress_pos : 0 < qPressure q qi := by
    refine pos_of_mul_pos_right ?_ hq_pos.le
    rw [hids.2.1]
    exact pow_pos (sub_pos.mpr hq_gt1) 2
  have hu_pos : 0 < uPlaq :=
    pos_of_mul_pos_right (by rw [hu]; linarith) hd_pos.le
  have h1_sub_pos : 0 < 1 - uPlaq :=
    pos_of_mul_pos_right (by rw [hbridge]; exact hpress_pos) hd_pos.le
  exact ⟨hbridge, hpress_pos, hu_pos, sub_pos.mp h1_sub_pos⟩

/-- **Casimir-Resolvent Plaquette Ordering (`qou-1jqd`).**
For any local patch with `1 < q` (`q · q⁻¹ = 1`) and positive quadratic Casimir weights
`0 < cFund < cAdj` (such as `SU(3)_c` fundamental `4/3` vs adjoint `3`, satisfying `9 cFund = 4 cAdj`),
cleared resolvent plaquette ratios `(1 + cFund P_press) uFund = 1` and `(1 + cAdj P_press) uAdj = 1`
satisfy `0 < uAdj < uFund < 1`. -/
theorem casimir_resolvent_plaquette_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi cFund cAdj uFund uAdj : R}
    (hq : q * qi = 1) (hq_gt1 : 1 < q)
    (hcFund : 0 < cFund) (hc_lt : cFund < cAdj)
    (huFund : (1 + cFund * qPressure q qi) * uFund = 1)
    (huAdj : (1 + cAdj * qPressure q qi) * uAdj = 1) :
    0 < uAdj ∧ uAdj < uFund ∧ uFund < 1 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hpress_pos : 0 < qPressure q qi := by
    refine pos_of_mul_pos_right ?_ hq_pos.le
    rw [(qPressure_algebraic_identities q qi hq).2.1]
    exact pow_pos (sub_pos.mpr hq_gt1) 2
  have hcAdj : 0 < cAdj := lt_trans hcFund hc_lt
  have hdenF : 0 < 1 + cFund * qPressure q qi := add_pos h1 (mul_pos hcFund hpress_pos)
  have hdenA : 0 < 1 + cAdj * qPressure q qi := add_pos h1 (mul_pos hcAdj hpress_pos)
  have huF_pos : 0 < uFund := pos_of_mul_pos_right (by rw [huFund]; exact h1) hdenF.le
  have huA_pos : 0 < uAdj := pos_of_mul_pos_right (by rw [huAdj]; exact h1) hdenA.le
  have huF_lt1 : uFund < 1 := by
    have hsub : (1 + cFund * qPressure q qi) * (1 - uFund) = cFund * qPressure q qi := by
      linear_combination -huFund
    have hpos : 0 < 1 - uFund :=
      pos_of_mul_pos_right (by rw [hsub]; exact mul_pos hcFund hpress_pos) hdenF.le
    exact sub_pos.mp hpos
  have hdiff :
      (1 + cFund * qPressure q qi) * (1 + cAdj * qPressure q qi) * (uFund - uAdj) =
        (cAdj - cFund) * qPressure q qi := by
    linear_combination (1 + cAdj * qPressure q qi) * huFund -
      (1 + cFund * qPressure q qi) * huAdj
  have huA_lt_uF : uAdj < uFund := by
    have hpos : 0 < uFund - uAdj :=
      pos_of_mul_pos_right (by rw [hdiff]; exact mul_pos (sub_pos.mpr hc_lt) hpress_pos) (le_of_lt (mul_pos hdenF hdenA))
    exact sub_pos.mp hpos
  exact ⟨huA_pos, huA_lt_uF, huF_lt1⟩

/-- Zero-instance open physical scale premise for converting the dimensionless single-plaquette
string tension `-ln u_plaq(q)` into a physical `GeV²` string tension `σ_phys` without empirical
fitting (`qou-1jqd`, `NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`). -/
structure PhysicalStringTensionScalePremise (R : Type*) [CommRing R] where
  uPlaqOfQ : R → R → R
  aFluxSquaredInv : R
  uPlaq_at_one : uPlaqOfQ 1 1 = 1

/-! ## Section 2: `qou-gpb5` — Three-Level Quark `×` Nucleon `×` Nuclear-Jet Character Ratio -/

/-- **Three-Level Multiplicative Character-Ratio Telescoping (`qou-gpb5`).**
Whenever the quark (`trFree · rQuark = trQuark`), nucleon (`trQuark · rNucleon = trNucleon`), and
nuclear-jet (`trNucleon · rJet = trJet`) character ratios are ratios of one common trace functional
with regular intermediate normaliser `trQuark · trNucleon`, their product equals the total departure
`trFree · (rJet · rNucleon · rQuark) = trJet` with zero leftover constituent factors. -/
theorem three_level_character_ratio_telescopes
    {R : Type*} [CommRing R]
    {trFree trQuark trNucleon trJet rQuark rNucleon rJet : R}
    (hqk : trFree * rQuark = trQuark)
    (hnuc : trQuark * rNucleon = trNucleon)
    (hjet : trNucleon * rJet = trJet) :
    (trFree * trQuark * trNucleon) * (rJet * rNucleon * rQuark) =
        (trQuark * trNucleon) * trJet ∧
      ((∀ x : R, (trQuark * trNucleon) * x = 0 → x = 0) →
        trFree * (rJet * rNucleon * rQuark) = trJet) := by
  have hmul :
      (trFree * trQuark * trNucleon) * (rJet * rNucleon * rQuark) =
        (trQuark * trNucleon) * trJet := by
    linear_combination
      (trQuark * trNucleon * rJet * rNucleon) * hqk +
        (trQuark * trNucleon * rJet) * hnuc +
        (trQuark * trNucleon) * hjet
  refine ⟨hmul, fun hreg => ?_⟩
  have hzero : (trQuark * trNucleon) * (trFree * (rJet * rNucleon * rQuark) - trJet) = 0 := by
    linear_combination hmul
  exact sub_eq_zero.mp (hreg _ hzero)

/-- Directional monotonicity of multi-level character multiplication (`qou-gpb5`):
when `0 < rQuark < 1`, `0 < rNucleon < 1`, and `0 < rJet ≤ 1`, multiplying in the quark and
nuclear-jet ratios strictly lowers the total character ratio `0 < rJet · rNucleon · rQuark < rNucleon < 1`
(driving `-ln R_tot` strictly upward). -/
theorem three_level_sub_unity_drives_product_down
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rQuark rNucleon rJet : R}
    (hq_pos : 0 < rQuark) (hq_lt : rQuark < 1)
    (hn_pos : 0 < rNucleon) (hn_lt : rNucleon < 1)
    (hj_pos : 0 < rJet) (hj_le : rJet ≤ 1) :
    0 < rJet * rNucleon * rQuark ∧
      rJet * rNucleon * rQuark < rNucleon ∧
      rNucleon < 1 := by
  have hprod_pos : 0 < rJet * rNucleon * rQuark :=
    mul_pos (mul_pos hj_pos hn_pos) hq_pos
  have hj_nuc_le : rJet * rNucleon ≤ rNucleon := by
    have hm := mul_le_mul_of_nonneg_right hj_le (le_of_lt hn_pos)
    simpa only [one_mul] using hm
  have hj_nuc_pos : 0 < rJet * rNucleon := mul_pos hj_pos hn_pos
  have hstep1 : (rJet * rNucleon) * rQuark < (rJet * rNucleon) * 1 :=
    mul_lt_mul_of_pos_left hq_lt hj_nuc_pos
  rw [mul_one] at hstep1
  exact ⟨hprod_pos, lt_of_lt_of_le hstep1 hj_nuc_le, hn_lt⟩

/-- Coordinate-free `2 × 2` endomorphism entries for the standard `(2, 1)` representation of
`H_3(R, q)` over `[CommRing R]` (zero linear-algebra array imports). -/
structure H3StdEnd2 (R : Type*) where
  a00 : R
  a01 : R
  a10 : R
  a11 : R

namespace H3StdEnd2

def one {R : Type*} [CommRing R] : H3StdEnd2 R :=
  ⟨1, 0, 0, 1⟩

def mul {R : Type*} [CommRing R] (A B : H3StdEnd2 R) : H3StdEnd2 R :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10,
   A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10,
   A.a10 * B.a01 + A.a11 * B.a11⟩

def tr {R : Type*} [CommRing R] (A : H3StdEnd2 R) : R :=
  A.a00 + A.a11

def det {R : Type*} [CommRing R] (A : H3StdEnd2 R) : R :=
  A.a00 * A.a11 - A.a01 * A.a10

theorem tr_cube {R : Type*} [CommRing R] (A : H3StdEnd2 R) :
    (A.mul (A.mul A)).tr = A.tr ^ 3 - 3 * A.det * A.tr := by
  simp only [mul, tr, det]
  ring

end H3StdEnd2

/-- Three-strand braid letters `σ₀, σ₀⁻¹, σ₁, σ₁⁻¹`. -/
inductive B3Letter
  | s0
  | s0i
  | s1
  | s1i
  deriving DecidableEq, Repr

/-- Standard `(2, 1)` generator images of `B3Letter` over `[CommRing R]`. -/
def letterStdEnd2 {R : Type*} [CommRing R] (q qi : R) : B3Letter → H3StdEnd2 R
  | .s0 => ⟨q, 1, 0, -qi⟩
  | .s0i => ⟨qi, 1, 0, -q⟩
  | .s1 => ⟨-qi, 0, 1, q⟩
  | .s1i => ⟨-q, 0, 1, qi⟩

/-- Evaluate a `B_3` word in the 2-dimensional `(2, 1)` representation of `H_3(R, q)`. -/
def evalWordStd {R : Type*} [CommRing R] (q qi : R) : List B3Letter → H3StdEnd2 R
  | [] => H3StdEnd2.one
  | l :: rest => (letterStdEnd2 q qi l).mul (evalWordStd q qi rest)

/-- Verification of inverse and Artin braid relations on `letterStdEnd2` over `[CommRing R]`. -/
theorem h3StdEnd2_inv_and_braid_relations
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (letterStdEnd2 q qi .s0).mul (letterStdEnd2 q qi .s0i) = H3StdEnd2.one ∧
      (letterStdEnd2 q qi .s1).mul (letterStdEnd2 q qi .s1i) = H3StdEnd2.one ∧
      ((letterStdEnd2 q qi .s0).mul (letterStdEnd2 q qi .s1)).mul (letterStdEnd2 q qi .s0) =
        ((letterStdEnd2 q qi .s1).mul (letterStdEnd2 q qi .s0)).mul (letterStdEnd2 q qi .s1) := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [letterStdEnd2, H3StdEnd2.mul, H3StdEnd2.one, H3StdEnd2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [letterStdEnd2, H3StdEnd2.mul, H3StdEnd2.one, H3StdEnd2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [letterStdEnd2, H3StdEnd2.mul, H3StdEnd2.mk.injEq]
    exact ⟨by linear_combination (-q - qi) * hq,
      by linear_combination (-1) * hq,
      by linear_combination hq,
      by linear_combination (q + qi) * hq⟩

/-- Borromean 3-quark word `β_Bor = (σ₀ σ₁⁻¹)³`. -/
def borromeanWord : List B3Letter :=
  [.s0, .s1i, .s0, .s1i, .s0, .s1i]

/-- Palindromic degree-`12` Borromean Markov polynomial `P₁₂(q)`. -/
def borromeanP12 {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1

/-- Cleared Convention-D Markov trace `[2]_q² · tr_M(β_Bor) = (q² + q⁻²) · 1 + 1 · χ_{(2,1)}(β_Bor)`
on `H_3(R, q)`, where `y_{(3)} = (q² + q⁻²) / [2]_q²`, `y_{(2,1)} = 1 / [2]_q²`, `y_{(1,1,1)} = 0`,
and `[2]_q² · tr_M(1) = (q² + q⁻²) · 1 + 1 · 2 + 0 · 1 = (q + q⁻¹)²`. -/
def borromeanMarkovClearedD2 {R : Type*} [CommRing R] (q qi : R) : R :=
  (q ^ 2 + qi ^ 2) + (evalWordStd q qi borromeanWord).tr

/-- **Exact `H_3(R, q)` Borromean Quark-Level Markov-Trace Ratio (`qou-gpb5`).**
Over any commutative ring `R` with `q · q⁻¹ = 1`:
1. Normalisation: `1 · (q² + q⁻²) + 2 · 1 + 1 · 0 = (q + q⁻¹)²` (`tr_M(1) = 1`);
2. Brunnian fourth-order skein identity:
   `(q + q⁻¹)² - borromeanMarkovClearedD2 q qi = (q - q⁻¹)⁴ (q² + 1 + q⁻²)`
   (i.e. `1 - tr_M(β_Bor) / tr_M(1) = (q - q⁻¹)⁴ [3]_q / [2]_q²`);
3. Cleared polynomial ratio: `q⁶ · borromeanMarkovClearedD2 q qi = -borromeanP12 q`
   (i.e. `tr_M(β_Bor) / tr_M(1) = -P₁₂(q) / (q⁴ (q² + 1)²)`). -/
theorem borromean_quark_markov_ratio_exact
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (q ^ 2 + qi ^ 2) + 2 * 1 + 1 * 0 = (q + qi) ^ 2 ∧
      (q + qi) ^ 2 - borromeanMarkovClearedD2 q qi =
        (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2) ∧
      q ^ 6 * borromeanMarkovClearedD2 q qi = -borromeanP12 q := by
  have hnorm : (q ^ 2 + qi ^ 2) + 2 * 1 + 1 * 0 = (q + qi) ^ 2 := by
    linear_combination -2 * hq
  let step := (letterStdEnd2 q qi .s0).mul (letterStdEnd2 q qi .s1i)
  have hword :
      evalWordStd q qi borromeanWord = step.mul (step.mul step) := by
    simp only [borromeanWord, evalWordStd, H3StdEnd2.one, step, letterStdEnd2,
      H3StdEnd2.mul, H3StdEnd2.mk.injEq]
    exact ⟨by ring, by ring, by ring, by ring⟩
  have hstep_tr : step.tr = 1 - q ^ 2 - qi ^ 2 := by
    simp only [step, letterStdEnd2, H3StdEnd2.mul, H3StdEnd2.tr]
    ring
  have hstep_det : step.det = 1 := by
    simp only [step, letterStdEnd2, H3StdEnd2.mul, H3StdEnd2.det]
    linear_combination (q * qi + 1) * hq
  have hchi21 :
      (evalWordStd q qi borromeanWord).tr =
        (1 - q ^ 2 - qi ^ 2) ^ 3 - 3 * (1 - q ^ 2 - qi ^ 2) := by
    rw [hword, H3StdEnd2.tr_cube, hstep_tr, hstep_det]
    ring
  refine ⟨hnorm, ?_, ?_⟩
  · unfold borromeanMarkovClearedD2
    rw [hchi21]
    have h_u : 1 - q ^ 2 - qi ^ 2 = -((q - qi) ^ 2 + 1) := by
      linear_combination -2 * hq
    have h_d2 : (q + qi) ^ 2 = (q - qi) ^ 2 + 4 := by
      linear_combination 4 * hq
    have h_q2 : q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 := by
      linear_combination 2 * hq
    have h_d3 : q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 3 := by
      linear_combination 2 * hq
    rw [h_u, h_d2, h_q2, h_d3]
    ring
  · unfold borromeanMarkovClearedD2 borromeanP12
    rw [hchi21]
    have h1 : q ^ 2 * (1 - q ^ 2 - qi ^ 2) = q ^ 2 - q ^ 4 - 1 := by
      linear_combination -(q * qi + 1) * hq
    have h2 : q ^ 6 * (q ^ 2 + qi ^ 2) = q ^ 8 + q ^ 4 := by
      linear_combination q ^ 4 * (q * qi + 1) * hq
    calc
      q ^ 6 * ((q ^ 2 + qi ^ 2) + ((1 - q ^ 2 - qi ^ 2) ^ 3 - 3 * (1 - q ^ 2 - qi ^ 2)))
        = q ^ 6 * (q ^ 2 + qi ^ 2) +
            ((q ^ 2 * (1 - q ^ 2 - qi ^ 2)) ^ 3 -
              3 * q ^ 4 * (q ^ 2 * (1 - q ^ 2 - qi ^ 2))) := by ring
      _ = -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) := by
        rw [h1, h2]
        ring

/-- Strict sub-unity bound `0 < tr_M(β_Bor) < tr_M(1)` for every `1 < q` with `q² < q + 1`
(which includes our local ambient patch benchmark `q_0 ≈ 1.11 < (1 + √5)/2`). -/
theorem borromean_quark_markov_ratio_strict_unit_interval
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) (hq_golden : q ^ 2 < q + 1) :
    0 < borromeanMarkovClearedD2 q qi ∧
      borromeanMarkovClearedD2 q qi < (q + qi) ^ 2 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_mul_pos_right (by rw [hq]; exact h1) hq_pos.le
  have hh_fac : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
  have hh_pos : 0 < q - qi := by
    refine pos_of_mul_pos_right ?_ hq_pos.le
    rw [hh_fac]
    have hq2 : 1 < q ^ 2 := by
      have hm : 1 * 1 < q * q := mul_lt_mul hq_gt1 (le_of_lt hq_gt1) h1 (le_of_lt hq_pos)
      simpa only [mul_one, sq] using hm
    linarith
  have hh_lt1 : q - qi < 1 := by
    have hsub : q * (1 - (q - qi)) = q + 1 - q ^ 2 := by linear_combination hq
    have hpos : 0 < 1 - (q - qi) :=
      pos_of_mul_pos_right (by rw [hsub]; linarith) hq_pos.le
    exact sub_pos.mp hpos
  have hh2_lt1 : (q - qi) ^ 2 < 1 := by
    have hm : (q - qi) * (q - qi) < 1 * 1 :=
      mul_lt_mul hh_lt1 (le_of_lt hh_lt1) hh_pos (le_of_lt h1)
    simpa only [mul_one, sq] using hm
  have hh4_pos : 0 < (q - qi) ^ 4 := pow_pos hh_pos 4
  have hh4_lt1 : (q - qi) ^ 4 < 1 := by
    have hh2_pos : 0 < (q - qi) ^ 2 := pow_pos hh_pos 2
    have hm : (q - qi) ^ 2 * (q - qi) ^ 2 < 1 * 1 :=
      mul_lt_mul hh2_lt1 (le_of_lt hh2_lt1) hh2_pos (le_of_lt h1)
    have hp4 : (q - qi) ^ 2 * (q - qi) ^ 2 = (q - qi) ^ 4 := by ring
    rw [hp4, mul_one] at hm
    exact hm
  have hd3_pos : 0 < q ^ 2 + 1 + qi ^ 2 := by
    have h_d3 : q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 3 := by linear_combination 2 * hq
    rw [h_d3]
    have hh2_nn : 0 ≤ (q - qi) ^ 2 := pow_nonneg (le_of_lt hh_pos) 2
    linarith
  have hd3_lt4 : q ^ 2 + 1 + qi ^ 2 < 4 := by
    have h_d3 : q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 3 := by linear_combination 2 * hq
    linarith
  have hexact := (borromean_quark_markov_ratio_exact q qi hq).2.1
  have hlt_top : borromeanMarkovClearedD2 q qi < (q + qi) ^ 2 := by
    have hdiff_pos : 0 < (q + qi) ^ 2 - borromeanMarkovClearedD2 q qi := by
      rw [hexact]
      exact mul_pos hh4_pos hd3_pos
    exact sub_pos.mp hdiff_pos
  have hpos_bot : 0 < borromeanMarkovClearedD2 q qi := by
    have hprod_lt4 : (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2) < 4 := by
      have hm : (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2) < 1 * 4 :=
        mul_lt_mul hh4_lt1 (le_of_lt hd3_lt4) hd3_pos (le_of_lt h1)
      simpa only [one_mul] using hm
    have hd2_gt4 : 4 < (q + qi) ^ 2 := by
      have h_d2 : (q + qi) ^ 2 = (q - qi) ^ 2 + 4 := by linear_combination 4 * hq
      have hh2_pos : 0 < (q - qi) ^ 2 := pow_pos hh_pos 2
      linarith
    linarith
  exact ⟨hpos_bot, hlt_top⟩

/-- Even-skein `(q - q⁻¹)^(2k)` nuclear-jet cumulant correction factor `1 - ∑_{k=1}^K c_k (q - q⁻¹)^(2k)`
over `[CommRing R]`. -/
def nuclearJetCumulantAux {R : Type*} [CommRing R] (hSq : R) : Nat → List R → R
  | _, [] => 0
  | k, c :: rest => c * hSq ^ (k + 1) + nuclearJetCumulantAux hSq (k + 1) rest

def nuclearJetCumulantFactor {R : Type*} [CommRing R] (q qi : R) (coeffs : List R) : R :=
  1 - nuclearJetCumulantAux ((q - qi) ^ 2) 0 coeffs

/-- Bar-parity `q ↔ q⁻¹` invariance of the nuclear-jet `(q - q⁻¹)^(2k)` cumulant factor and exact
`O((q - q⁻¹)²)` Wedderburn weight-sum deficit on `H_3(R, q)`, contrasted with the `pn`-crossing
extremal-channel cancellation dichotomy (`confined-knot-binding`, `qou-gpb5`). -/
theorem wedderburn_vs_markov_pn_dichotomy
    {R : Type*} [CommRing R] (q qi wWedd : R) (coeffs : List R) (hq : q * qi = 1) :
    nuclearJetCumulantFactor q qi coeffs = nuclearJetCumulantFactor qi q coeffs ∧
      ((q + qi) + 2) * ((q + qi) * (q ^ 2 + 1 + qi ^ 2) - (1 + (q + qi) ^ 2 + 1)) =
        (q - qi) ^ 2 * ((q + qi) ^ 2 + (q + qi) + 1) ∧
      (wWedd * (2 * q - (q - qi)) + wWedd * (-2 * qi - (q - qi)) = 0) ∧
      ((q ^ 2 + qi ^ 2) * (2 * q - (q - qi)) + 0 * (-2 * qi - (q - qi)) =
        (q ^ 2 + qi ^ 2) * (q + qi)) := by
  have hsq : (q - qi) ^ 2 = (qi - q) ^ 2 := by ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold nuclearJetCumulantFactor
    rw [hsq]
  · linear_combination (2 * q ^ 2 + 4 * q * qi + 2 * qi ^ 2 + 4) * hq
  · ring
  · ring

/-! ## Section 3: `qou-dsmi` — `τ`-Lepton `lk = 3` Grading, `K5`/`K7` Survivors & Gauge Blindness -/

/-- Explicit elements of the 3-strand permutation group `S₃`. -/
inductive S3Perm
  | e
  | a
  | b
  | c
  | r
  | r2
  deriving DecidableEq, Repr

/-- Group multiplication on `S₃` (`a = (0 1)`, `b = (1 2)`, `c = (0 2)`, `r = (0 1 2)`, `r2 = (0 2 1)`). -/
def s3Mul : S3Perm → S3Perm → S3Perm
  | .e, y => y
  | x, .e => x
  | .a, .a => .e
  | .a, .b => .r
  | .a, .c => .r2
  | .a, .r => .b
  | .a, .r2 => .c
  | .b, .a => .r2
  | .b, .b => .e
  | .b, .c => .r
  | .b, .r => .c
  | .b, .r2 => .a
  | .c, .a => .r
  | .c, .b => .r2
  | .c, .c => .e
  | .c, .r => .a
  | .c, .r2 => .b
  | .r, .a => .c
  | .r, .b => .a
  | .r, .c => .b
  | .r, .r => .r2
  | .r, .r2 => .e
  | .r2, .a => .b
  | .r2, .b => .c
  | .r2, .c => .a
  | .r2, .r => .e
  | .r2, .r2 => .r

/-- Number of cycle orbits (`components` of the 3-braid closure) for each element of `S₃`. -/
def s3Comps : S3Perm → Nat
  | .e => 3
  | .a => 2
  | .b => 2
  | .c => 2
  | .r => 1
  | .r2 => 1

/-- Underlying transposition and crossing sign of each `B_3` letter. -/
def letterPerm : B3Letter → S3Perm
  | .s0 => .a
  | .s0i => .a
  | .s1 => .b
  | .s1i => .b

def letterSign : B3Letter → Int
  | .s0 => 1
  | .s0i => -1
  | .s1 => 1
  | .s1i => -1

/-- Induced strand permutation of a `B_3` word. -/
def wordPerm : List B3Letter → S3Perm
  | [] => .e
  | l :: rest => s3Mul (letterPerm l) (wordPerm rest)

/-- Total exponent sum (writhe `w`) of a `B_3` word. -/
def wordWrithe : List B3Letter → Int
  | [] => 0
  | l :: rest => letterSign l + wordWrithe rest

/-- Delete the `idx`-th letter of a word by structural recursion. -/
def eraseAt : List B3Letter → Nat → List B3Letter
  | [], _ => []
  | _ :: xs, 0 => xs
  | x :: xs, idx + 1 => x :: eraseAt xs idx

/-- Whether the letter at `idx` joins two distinct closure components (smoothing merges them). -/
def isInterCrossing (fullWord : List B3Letter) (idx : Nat) : Bool :=
  decide (s3Comps (wordPerm (eraseAt fullWord idx)) + 1 = s3Comps (wordPerm fullWord))

/-- Structural tail scan over a suffix `rem` starting at offset `idx` in `fullWord`. -/
def twiceLinkingScan (fullWord : List B3Letter) : Nat → List B3Letter → Int
  | _, [] => 0
  | idx, l :: rem =>
    (if isInterCrossing fullWord idx then letterSign l else 0) +
      twiceLinkingScan fullWord (idx + 1) rem

def selfWritheScan (fullWord : List B3Letter) : Nat → List B3Letter → Int
  | _, [] => 0
  | idx, l :: rem =>
    (if isInterCrossing fullWord idx then 0 else letterSign l) +
      selfWritheScan fullWord (idx + 1) rem

/-- Twice the total inter-component linking number (`2 · lk`) of a 3-strand braid closure. -/
def twiceLinkingNumber (w : List B3Letter) : Int :=
  twiceLinkingScan w 0 w

/-- Signed intra-component self-crossing writhe (`s`) of a 3-strand braid closure. -/
def selfCrossingWrithe (w : List B3Letter) : Int :=
  selfWritheScan w 0 w

private lemma writhe_scan_split_aux (fullWord : List B3Letter) (idx : Nat) :
    ∀ rem : List B3Letter,
      wordWrithe rem = twiceLinkingScan fullWord idx rem + selfWritheScan fullWord idx rem
  | [] => rfl
  | l :: rem => by
    simp only [wordWrithe, twiceLinkingScan, selfWritheScan]
    have ih := writhe_scan_split_aux fullWord (idx + 1) rem
    rw [ih]
    cases isInterCrossing fullWord idx <;> simp <;> ring

/-- **Universal 3-Strand Writhe Decomposition `w = 2 · lk + s` (`qou-dsmi`).**
Every 3-strand braid word splits additively into inter-component linking `2 · lk` plus
intra-component self-crossing writhe `s`. -/
theorem wordWrithe_eq_twiceLinking_add_self (w : List B3Letter) :
    wordWrithe w = twiceLinkingNumber w + selfCrossingWrithe w :=
  writhe_scan_split_aux w 0 w

/-- Canonical charged-lepton words (`e`, `μ`, `K5`, `K7`) and superseded Whitehead candidate `C0`. -/
def electronWord : List B3Letter :=
  [.s0, .s1, .s0]

def muonWord : List B3Letter :=
  [.s0, .s0, .s0, .s0, .s1i]

def tauK5Word : List B3Letter :=
  [.s0, .s0, .s0, .s0, .s0, .s0, .s1i]

def tauK7Word : List B3Letter :=
  [.s0, .s0, .s0, .s0, .s0, .s1, .s0]

def tauLegacyC0Word : List B3Letter :=
  [.s0, .s0, .s1i, .s0, .s1i]

/-- **`τ`-Lepton Linking-Number Generation Grading & Whitehead `C0` Exclusion (`qou-dsmi`).**
1. All four charged-lepton candidates (`e`, `μ`, `K5`, `K7`) have odd length and `2`-component
   closures (`s3Comps = 2`);
2. Linking-number generation grading `lk = twiceLinkingNumber / 2` evaluates to `g = 1` on `e`
   (`2 · lk = 2`), `g = 2` on `μ` (`2 · lk = 4`), and `g = 3` on both `K5` and `K7` (`2 · lk = 6`),
   with `K5` (`w = 5, s = -1`) and `K7` (`w = 7, s = +1`) differing solely in stabilizing letter sign;
3. Legacy Whitehead candidate `C0` (`σ₀² σ₁⁻¹ σ₀ σ₁⁻¹`) has `w = 1` and `2 · lk = 0 ≠ 6` (`lk = 0 ≠ 3`),
   excluding `C0` under linking-number generation grading `G1`. -/
theorem lepton_linking_gradings_and_c0_exclusion :
    (s3Comps (wordPerm electronWord) = 2 ∧
      wordWrithe electronWord = 3 ∧
      twiceLinkingNumber electronWord = 2 ∧
      selfCrossingWrithe electronWord = 1) ∧
    (s3Comps (wordPerm muonWord) = 2 ∧
      wordWrithe muonWord = 3 ∧
      twiceLinkingNumber muonWord = 4 ∧
      selfCrossingWrithe muonWord = -1) ∧
    (s3Comps (wordPerm tauK5Word) = 2 ∧
      wordWrithe tauK5Word = 5 ∧
      twiceLinkingNumber tauK5Word = 6 ∧
      selfCrossingWrithe tauK5Word = -1) ∧
    (s3Comps (wordPerm tauK7Word) = 2 ∧
      wordWrithe tauK7Word = 7 ∧
      twiceLinkingNumber tauK7Word = 6 ∧
      selfCrossingWrithe tauK7Word = 1) ∧
    (s3Comps (wordPerm tauLegacyC0Word) = 2 ∧
      wordWrithe tauLegacyC0Word = 1 ∧
      twiceLinkingNumber tauLegacyC0Word = 0 ∧
      twiceLinkingNumber tauLegacyC0Word ≠ 6) := by
  decide

/-- **Algebraic Exclusion of `charge ~ writhe` Across Generations (`qou-dsmi`).**
In any commutative ring `R` where `2` is regular (`∀ x : R, 2 * x = 0 → x = 0`), no linear scaling
`α · writhe(w)` can assign the same nonzero electric charge `qLepton ≠ 0` to `electronWord` (`w = 3`)
and either `tauK5Word` (`w = 5`) or `tauK7Word` (`w = 7`). -/
theorem charge_not_linear_in_writhe
    {R : Type*} [CommRing R]
    (h2reg : ∀ x : R, 2 * x = 0 → x = 0)
    {qLepton : R} (hq_ne : qLepton ≠ 0) :
    (¬ ∃ α : R,
        α * (wordWrithe electronWord : R) = qLepton ∧
          α * (wordWrithe tauK5Word : R) = qLepton) ∧
    (¬ ∃ α : R,
        α * (wordWrithe electronWord : R) = qLepton ∧
          α * (wordWrithe tauK7Word : R) = qLepton) := by
  have he : wordWrithe electronWord = 3 := by decide
  have hk5 : wordWrithe tauK5Word = 5 := by decide
  have hk7 : wordWrithe tauK7Word = 7 := by decide
  constructor
  · rintro ⟨α, h1, h2⟩
    rw [he] at h1
    rw [hk5] at h2
    norm_num at h1 h2
    have h2a : 2 * α = 0 := by linear_combination h2 - h1
    have ha0 : α = 0 := h2reg α h2a
    rw [ha0, zero_mul] at h1
    exact hq_ne h1.symm
  · rintro ⟨α, h1, h2⟩
    rw [he] at h1
    rw [hk7] at h2
    norm_num at h1 h2
    have h4a : 2 * (2 * α) = 0 := by linear_combination h2 - h1
    have ha0 : α = 0 := h2reg α (h2reg (2 * α) h4a)
    rw [ha0, zero_mul] at h1
    exact hq_ne h1.symm

/-- Convention-D Markov-invariant ring mass functional `[2]_q · q^{-2 wr} · ((q² + q⁻²) q^{wr} + tr ρ_{(2,1)}(w))`
over `[CommRing R]` (`q · qi = 1`) for words of non-negative writhe `wr : Nat`. -/
def ringMassOfNonnegWrithe {R : Type*} [CommRing R] (q qi : R) (w : List B3Letter) (wr : Nat) : R :=
  (q + qi) * qi ^ (2 * wr) * ((q ^ 2 + qi ^ 2) * q ^ wr + (evalWordStd q qi w).tr)

/-- **Shared `T(2, 6)` Markov-Class Ring Mass of `K5` and `K7` (`qou-dsmi`, `lepton-word-gauge-ledger`).**
Over any commutative ring `R` with `q · q⁻¹ = 1`, `electronWord` (`g = 1`), `muonWord` (`g = 2`),
and both `lk = 3` `τ` survivors `tauK5Word` (`w = 5`) and `tauK7Word` (`w = 7`) satisfy:
1. `q⁶ · m_q(e) = (q² + 1)(q⁴ + 1)`;
2. `q¹² · m_q(μ) = (q² + 1)(q⁸ + q⁴ - q² + 1)`;
3. `q¹⁸ · m_q(K5) = (q² + 1)(q⁴ + 1)(q⁸ - q² + 1) = q¹⁸ · m_q(K7)`;
4. `m_q(K5) = m_q(K7)` identically (without requiring `q` cancellation). -/
theorem tau_k5_and_k7_share_t26_markov_mass
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q ^ 6 * ringMassOfNonnegWrithe q qi electronWord 3 =
        (q ^ 2 + 1) * (q ^ 4 + 1) ∧
      q ^ 12 * ringMassOfNonnegWrithe q qi muonWord 3 =
        (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1) ∧
      q ^ 18 * ringMassOfNonnegWrithe q qi tauK5Word 5 =
        (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) ∧
      q ^ 18 * ringMassOfNonnegWrithe q qi tauK7Word 7 =
        (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) ∧
      ringMassOfNonnegWrithe q qi tauK5Word 5 =
        ringMassOfNonnegWrithe q qi tauK7Word 7 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp only [ringMassOfNonnegWrithe, electronWord, evalWordStd, letterStdEnd2,
      H3StdEnd2.one, H3StdEnd2.mul, H3StdEnd2.tr]
    linear_combination
      (q ^ 11 * qi ^ 5 + q ^ 10 * qi ^ 6 + q ^ 10 * qi ^ 4 + q ^ 9 * qi ^ 7 + q ^ 9 * qi ^ 5 +
        q ^ 9 * qi ^ 3 + q ^ 8 * qi ^ 8 + q ^ 8 * qi ^ 4 + q ^ 8 * qi ^ 2 + q ^ 7 * qi ^ 7 +
        q ^ 7 * qi ^ 5 + q ^ 7 * qi ^ 3 + q ^ 7 * qi + q ^ 6 * qi ^ 8 + q ^ 6 * qi ^ 6 +
        q ^ 6 * qi ^ 4 + q ^ 6 * qi ^ 2 + q ^ 6 + q ^ 5 * qi ^ 5 + q ^ 5 * qi ^ 3 + q ^ 5 * qi +
        q ^ 4 * qi ^ 4 + q ^ 4 * qi ^ 2 + q ^ 4 + q ^ 3 * qi ^ 3 + q ^ 3 * qi + q ^ 2 * qi ^ 2 +
        q ^ 2 + q * qi + 1) * hq
  · simp only [ringMassOfNonnegWrithe, muonWord, evalWordStd, letterStdEnd2,
      H3StdEnd2.one, H3StdEnd2.mul, H3StdEnd2.tr]
    linear_combination
      (q ^ 15 * qi ^ 7 + q ^ 15 * qi ^ 5 + q ^ 14 * qi ^ 8 + q ^ 14 * qi ^ 6 + q ^ 14 * qi ^ 4 +
        q ^ 13 * qi ^ 7 + q ^ 13 * qi ^ 5 + q ^ 13 * qi ^ 3 + q ^ 12 * qi ^ 10 + q ^ 12 * qi ^ 6 +
        q ^ 12 * qi ^ 4 + q ^ 12 * qi ^ 2 + q ^ 11 * qi ^ 11 + q ^ 11 * qi ^ 5 + q ^ 11 * qi ^ 3 +
        q ^ 11 * qi + q ^ 10 * qi ^ 10 + q ^ 10 * qi ^ 4 + q ^ 10 * qi ^ 2 + q ^ 10 +
        q ^ 9 * qi ^ 9 + q ^ 9 * qi ^ 3 + q ^ 9 * qi + q ^ 8 * qi ^ 8 + q ^ 8 * qi ^ 2 + q ^ 8 +
        q ^ 7 * qi ^ 7 + q ^ 7 * qi + q ^ 6 * qi ^ 6 + q ^ 6 + q ^ 5 * qi ^ 5 + q ^ 4 * qi ^ 4 +
        q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1) * hq
  · simp only [ringMassOfNonnegWrithe, tauK5Word, evalWordStd, letterStdEnd2,
      H3StdEnd2.one, H3StdEnd2.mul, H3StdEnd2.tr]
    linear_combination
      (q ^ 23 * qi ^ 11 + q ^ 23 * qi ^ 9 + q ^ 22 * qi ^ 12 + q ^ 22 * qi ^ 10 + q ^ 22 * qi ^ 8 +
        q ^ 21 * qi ^ 11 + q ^ 21 * qi ^ 9 + q ^ 21 * qi ^ 7 + q ^ 20 * qi ^ 10 + q ^ 20 * qi ^ 8 +
        q ^ 20 * qi ^ 6 + q ^ 19 * qi ^ 9 + q ^ 19 * qi ^ 7 + q ^ 19 * qi ^ 5 + q ^ 18 * qi ^ 16 +
        q ^ 18 * qi ^ 8 + q ^ 18 * qi ^ 6 + q ^ 18 * qi ^ 4 + q ^ 17 * qi ^ 17 + q ^ 17 * qi ^ 7 +
        q ^ 17 * qi ^ 5 + q ^ 17 * qi ^ 3 + q ^ 16 * qi ^ 16 + q ^ 16 * qi ^ 6 + q ^ 16 * qi ^ 4 +
        q ^ 16 * qi ^ 2 + q ^ 15 * qi ^ 15 + q ^ 15 * qi ^ 5 + q ^ 15 * qi ^ 3 + q ^ 15 * qi +
        q ^ 14 * qi ^ 14 + q ^ 14 * qi ^ 4 + q ^ 14 * qi ^ 2 + q ^ 14 + q ^ 13 * qi ^ 13 +
        q ^ 13 * qi ^ 3 + q ^ 13 * qi + q ^ 12 * qi ^ 12 + q ^ 12 * qi ^ 2 + q ^ 12 +
        q ^ 11 * qi ^ 11 + q ^ 11 * qi + q ^ 10 * qi ^ 10 + q ^ 10 + q ^ 9 * qi ^ 9 +
        q ^ 8 * qi ^ 8 + q ^ 7 * qi ^ 7 + q ^ 6 * qi ^ 6 + q ^ 5 * qi ^ 5 + q ^ 4 * qi ^ 4 +
        q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1) * hq
  · simp only [ringMassOfNonnegWrithe, tauK7Word, evalWordStd, letterStdEnd2,
      H3StdEnd2.one, H3StdEnd2.mul, H3StdEnd2.tr]
    linear_combination
      (q ^ 27 * qi ^ 13 + q ^ 26 * qi ^ 14 + q ^ 26 * qi ^ 12 + q ^ 25 * qi ^ 15 +
        q ^ 25 * qi ^ 13 + q ^ 25 * qi ^ 11 + q ^ 24 * qi ^ 16 + q ^ 24 * qi ^ 12 +
        q ^ 24 * qi ^ 10 + q ^ 23 * qi ^ 13 + q ^ 23 * qi ^ 11 + q ^ 23 * qi ^ 9 +
        q ^ 22 * qi ^ 12 + q ^ 22 * qi ^ 10 + q ^ 22 * qi ^ 8 + q ^ 21 * qi ^ 11 +
        q ^ 21 * qi ^ 9 + q ^ 21 * qi ^ 7 + q ^ 20 * qi ^ 10 + q ^ 20 * qi ^ 8 + q ^ 20 * qi ^ 6 +
        q ^ 19 * qi ^ 19 + q ^ 19 * qi ^ 9 + q ^ 19 * qi ^ 7 + q ^ 19 * qi ^ 5 +
        q ^ 18 * qi ^ 20 + q ^ 18 * qi ^ 18 + q ^ 18 * qi ^ 8 + q ^ 18 * qi ^ 6 + q ^ 18 * qi ^ 4 +
        q ^ 17 * qi ^ 17 + q ^ 17 * qi ^ 7 + q ^ 17 * qi ^ 5 + q ^ 17 * qi ^ 3 +
        q ^ 16 * qi ^ 16 + q ^ 16 * qi ^ 6 + q ^ 16 * qi ^ 4 + q ^ 16 * qi ^ 2 +
        q ^ 15 * qi ^ 15 + q ^ 15 * qi ^ 5 + q ^ 15 * qi ^ 3 + q ^ 15 * qi +
        q ^ 14 * qi ^ 14 + q ^ 14 * qi ^ 4 + q ^ 14 * qi ^ 2 + q ^ 14 + q ^ 13 * qi ^ 13 +
        q ^ 13 * qi ^ 3 + q ^ 13 * qi + q ^ 12 * qi ^ 12 + q ^ 12 * qi ^ 2 + q ^ 12 +
        q ^ 11 * qi ^ 11 + q ^ 11 * qi + q ^ 10 * qi ^ 10 + q ^ 10 + q ^ 9 * qi ^ 9 +
        q ^ 8 * qi ^ 8 + q ^ 7 * qi ^ 7 + q ^ 6 * qi ^ 6 + q ^ 5 * qi ^ 5 + q ^ 4 * qi ^ 4 +
        q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1) * hq
  · simp only [ringMassOfNonnegWrithe, tauK5Word, tauK7Word, evalWordStd, letterStdEnd2,
      H3StdEnd2.one, H3StdEnd2.mul, H3StdEnd2.tr]
    linear_combination
      (-q ^ 9 * qi ^ 13 - q ^ 8 * qi ^ 14 - q ^ 8 * qi ^ 12 - q ^ 7 * qi ^ 15 -
        q ^ 7 * qi ^ 13 - q ^ 7 * qi ^ 11 - q ^ 6 * qi ^ 16 - q ^ 6 * qi ^ 12 -
        q ^ 6 * qi ^ 10 - q ^ 5 * qi ^ 13 - q * qi ^ 19 - qi ^ 20 - qi ^ 18 + qi ^ 16) * hq

/-- Strand-slot electroweak weights `(2 T₃, Y)` for a charged-lepton doublet/singlet fibre
(`Q = T₃ + Y / 6`, cleared by `6` as `6 Q = 3 (2 T₃) + Y`, independent of the `B_3` braid word). -/
structure LeptonStrandFibreWeights where
  twoT3Left : Int := -1
  yLeft : Int := -3
  twoT3Right : Int := 0
  yRight : Int := -6
  twoT3Neutrino : Int := 1
  yNeutrino : Int := -3

/-- Cleared electric charge `6 Q = 3 (2 T₃) + Y`. -/
def sixElectricCharge (twoT3 y : Int) : Int :=
  3 * twoT3 + y

/-- Cleared strand-fibre `(6 Q_γ, 6 g_L^Z, 6 g_R^Z, g_W)` gauge coupling tuple of a charged-lepton
state dressed by `_word : List B3Letter`, where the gauge generators act exclusively on the strand
representation slot and commute with `H_3(R, q)`. -/
def clearedLeptonGaugeCouplings
    {R : Type*} [CommRing R] (wt : LeptonStrandFibreWeights) (sW2 : R) (_word : List B3Letter) :
    R × R × R × R :=
  let sixQL : R := (sixElectricCharge wt.twoT3Left wt.yLeft : Int)
  let sixQR : R := (sixElectricCharge wt.twoT3Right wt.yRight : Int)
  let threeTwoT3L : R := (3 * wt.twoT3Left : Int)
  (sixQL, threeTwoT3L - sixQL * sW2, -sixQR * sW2, 1)

/-- **Generation-Blindness of Charged-Lepton Gauge Couplings (`qou-dsmi`, `T1` Non-Separation).**
For the canonical lepton strand-fibre weights (`wt = {}`) and any Weinberg mixing element `sW2 : R`:
1. Both chiral charged-lepton slots carry cleared electric charge `-6` (`Q = -1`) and the neutrino
   slot carries `0`;
2. The `(γ, Z_L, Z_R, W^± → ν_ℓ)` coupling tuple evaluates to `(-6, -3 + 6 · sW2, 6 · sW2, 1)`
   identically across `electronWord`, `muonWord`, `tauK5Word`, and `tauK7Word`, proving charged-lepton
   gauge universality and showing `T1` cannot separate `K5` from `K7`. -/
theorem lepton_gauge_couplings_generation_blind
    {R : Type*} [CommRing R] (sW2 : R) :
    let wt : LeptonStrandFibreWeights := {}
    sixElectricCharge wt.twoT3Left wt.yLeft = -6 ∧
      sixElectricCharge wt.twoT3Right wt.yRight = -6 ∧
      sixElectricCharge wt.twoT3Neutrino wt.yNeutrino = 0 ∧
      clearedLeptonGaugeCouplings wt sW2 electronWord = (-6, -3 + 6 * sW2, 6 * sW2, 1) ∧
      clearedLeptonGaugeCouplings wt sW2 muonWord =
        clearedLeptonGaugeCouplings wt sW2 electronWord ∧
      clearedLeptonGaugeCouplings wt sW2 tauK5Word =
        clearedLeptonGaugeCouplings wt sW2 electronWord ∧
      clearedLeptonGaugeCouplings wt sW2 tauK7Word =
        clearedLeptonGaugeCouplings wt sW2 tauK5Word := by
  dsimp only
  refine ⟨by decide, by decide, by decide, ?_, rfl, rfl, rfl⟩
  unfold clearedLeptonGaugeCouplings sixElectricCharge
  ext <;> norm_num

/-- Zero-instance open word-selection premise for any non-Markov word-level reading that would
distinguish `tauK5Word` (`s = -1, w = 5`) from `tauK7Word` (`s = +1, w = 7`) beyond their shared
`T(2, 6)` Markov link class, linking number `lk = 3`, and universal gauge couplings (`qou-dsmi`,
`selected = "none"`). -/
structure TauWordK5VsK7SelectionPremise (R : Type*) [CommRing R] where
  wordSelector : List B3Letter → Bool
  separates_k5_k7 : wordSelector tauK5Word ≠ wordSelector tauK7Word

/-- **Every item of the plaquette page.** `W 0 X = 1`, `W (T+1) X = s X * W T X` with `s 0 = 1`,
`s (X+1) = u * s X`; then (1) `W T X = u^(T X)`, multiplicative along either side; (2) Creutz's
identity without division, with difference `0` at `u = 1`; (3) the strict inequality for
`0 < u < 1`; (4) the two plaquette weights built from `q > 1`. -/
theorem plaquette_loop_every_item {R : Type*} [CommRing R] :
    (∀ (u : R) (T X : ℕ), wilsonRectAreaExpectation u 0 X = 1 ∧
      wilsonRectAreaExpectation u (T + 1) X = wilsonStrip u X * wilsonRectAreaExpectation u T X ∧
      wilsonStrip u 0 = 1 ∧ wilsonStrip u (X + 1) = u * wilsonStrip u X ∧
      ∀ v c : R, wilsonDressedLoop u v c T X =
        c * v ^ (2 * (T + X)) * wilsonRectAreaExpectation u T X) ∧
    (∀ (u : R) (T X : ℕ), wilsonRectAreaExpectation u T X = u ^ (T * X)) ∧
    (∀ (u : R) (T T' X X' : ℕ),
      wilsonRectAreaExpectation u (T + T') X =
        wilsonRectAreaExpectation u T X * wilsonRectAreaExpectation u T' X ∧
      wilsonRectAreaExpectation u T (X + X') =
        wilsonRectAreaExpectation u T X * wilsonRectAreaExpectation u T X') ∧
    (∀ (u v c : R) (T X : ℕ),
      wilsonDressedLoop u v c (T + 1) (X + 1) * wilsonDressedLoop u v c T X =
        u * (wilsonDressedLoop u v c (T + 1) X * wilsonDressedLoop u v c T (X + 1)) ∧
      wilsonDressedLoop 1 v c (T + 1) (X + 1) * wilsonDressedLoop 1 v c T X -
        wilsonDressedLoop 1 v c (T + 1) X * wilsonDressedLoop 1 v c T (X + 1) = 0) ∧
    (∀ [LinearOrder R] [IsStrictOrderedRing R],
      (∀ u v c : R, 0 < u → u < 1 → 0 < v → 0 < c → ∀ T X : ℕ,
        0 < wilsonDressedLoop u v c (T + 1) (X + 1) * wilsonDressedLoop u v c T X ∧
        wilsonDressedLoop u v c (T + 1) (X + 1) * wilsonDressedLoop u v c T X <
          wilsonDressedLoop u v c (T + 1) X * wilsonDressedLoop u v c T (X + 1)) ∧
      ∀ q qi : R, q * qi = 1 → 1 < q →
        (∀ u : R, (q + qi) * u = 2 →
          (q + qi) * (1 - u) = (q - 1) * (1 - qi) ∧ 0 < (q - 1) * (1 - qi) ∧ 0 < u ∧ u < 1) ∧
        ∀ a b ua ub : R, 0 < a → a < b → (1 + a * ((q - 1) * (1 - qi))) * ua = 1 →
          (1 + b * ((q - 1) * (1 - qi))) * ub = 1 → 0 < ub ∧ ub < ua ∧ ua < 1) := by
  refine ⟨fun u T X => ⟨rfl, rfl, rfl, rfl, fun _ _ => rfl⟩,
    fun u T X => wilsonRectAreaExpectation_eq_pow_area u T X,
    fun u T T' X X' => ⟨wilsonRectAreaExpectation_add_time u T T' X,
      wilsonRectAreaExpectation_add_space u T X X'⟩,
    fun u v c T X => creutz_ratio_cleared_isolates_uPlaq u v c T X, ?_⟩
  intro _ _
  refine ⟨fun u v c hu hu1 hv hc T X => creutz_ratio_strict_area_decay hu hu1 hv hc T X,
    fun q qi hq h1 => ?_⟩
  have hP : (q - 1) * (1 - qi) = qPressure q qi := rfl
  rw [hP]
  exact ⟨fun u hu => hecke_loop_plaquette_strict_unit_interval hq h1 hu,
    fun a b ua ub ha hab h2 h3 => casimir_resolvent_plaquette_ordering hq h1 ha hab h2 h3⟩

end QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading
