import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic
import QOU.MassTheory.EmCouplingBringZeroMode
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.QStep

/-!
# `QOU.StandardModel.ElectroweakBringSchwingerBridge` — Algebraic Torus-Link Trace Polynomials,
# Seifert Genus Sum (`1 + 2 + 3 = 6`), and Symbolic-Period Fixed-Point Cubic (`[CommRing K]`)

Algebraic core of the electroweak Bring–Schwinger bridge (`epic qou-dk7p`):
1. **Section 1 (`[CommRing R]`):** Binomial trace polynomials `twoMulP m h = 2 P_m(h)`, exact
   Chebyshev/Laurent identities `(q + q⁻¹) · 2 P_m(q - q⁻¹) = q^{2m+1} + q^{-(2m+1)}`, and
   `W`/`Z`-anchored Higgs reconciliation (`higgs_W_Z_anchor_reconciliation`).
2. **Section 2 (`ℕ` / `ℤ` / `[CommRing R]`):** Seifert genus sum
   `ewSeifertGenusSum = 1 + 2 + 3 = 6 = -bringTilingEuler`, division-free `IsEWGenusTerm`, and
   symbolic-period (`p : K`) zero-mode `ewBringZeroModeP p = p⁻¹ = (3/2) · bringZeroModeValueP p`
   (`Ring.inverse`, for units `2`, `3`, `5`).
3. **Section 3 (`[CommRing K]`, unit hypotheses):** `π`-free tree complexities `ewBareCrossingComplexity`,
   `ewDressedTreeComplexity`, `hbarQ`, the loop contraction `ewLoopContraction q = h² =
   (q − q⁻¹)²`, and symbolic-period fixed-point cubic equivalence `ewFixedPoint_iff_cubicP`.

The loop parameter of the fixed point is `c = h²`, the corpus Hecke-skein bar contraction
(`hecke_skein_bar_contraction`, the same contraction as the EM relation), by owner ruling
2026-12-18: the law is bar-invariant, which excludes the former `c = ℏ_q²` (`ℏ_q = 1 − q⁻¹`);
the change is numerically inert (0.15 ppb on `N_v`).

The `ℝ` (`p = Real.pi`) specialization lives in
`QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal`.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open QOU.Archimedean (bringZeroModeValueP gaussBonnetAreaP bringTilingEuler
  bringTilingEuler_eq bringSurfaceAreaP bringSurfaceAreaP_eq_gaussBonnet)
open QOU.QInteger (qIntBal)

/-! ## Section 1: 2-Strand Torus-Link Trace Polynomials `P_m(h)` and `W`/`Z` Anchor Reconciliation -/

section TracePolynomials

variable {R : Type*} [CommRing R]

/-- Doubled binomial trace polynomial `2 · P_m(h) = ∑_{j=0}^m C(m+j, 2j) h^{2j}` for `m = 1..4`. -/
def twoMulP : ℕ → R → R
  | 0, _ => 1
  | 1, h => 1 + h ^ 2
  | 2, h => 1 + 3 * h ^ 2 + h ^ 4
  | 3, h => 1 + 6 * h ^ 2 + 5 * h ^ 4 + h ^ 6
  | 4, h => 1 + 10 * h ^ 2 + 15 * h ^ 4 + 7 * h ^ 6 + h ^ 8
  | _ + 5, _ => 0

theorem twoMulP2_binomial_coeffs :
    Nat.choose (2 + 0) 0 = 1 ∧ Nat.choose (2 + 1) 2 = 3 ∧ Nat.choose (2 + 2) 4 = 1 := by
  decide

theorem twoMulP3_binomial_coeffs :
    Nat.choose (3 + 0) 0 = 1 ∧ Nat.choose (3 + 1) 2 = 6 ∧
    Nat.choose (3 + 2) 4 = 5 ∧ Nat.choose (3 + 3) 6 = 1 := by
  decide

theorem twoMulP4_binomial_coeffs :
    Nat.choose (4 + 0) 0 = 1 ∧ Nat.choose (4 + 1) 2 = 10 ∧
    Nat.choose (4 + 2) 4 = 15 ∧ Nat.choose (4 + 3) 6 = 7 ∧
    Nat.choose (4 + 4) 8 = 1 := by
  decide

theorem qInt2_sq_eq_h_sq_add_four (q qi : R) (hinv : q * qi = 1) :
    (q + qi) ^ 2 = (q - qi) ^ 2 + 4 := by
  calc
    (q + qi) ^ 2 = (q - qi) ^ 2 + 4 * (q * qi) := by ring
    _ = (q - qi) ^ 2 + 4 * 1 := by rw [hinv]
    _ = (q - qi) ^ 2 + 4 := by ring

theorem twoMulP1_laurent (q qi : R) (hinv : q * qi = 1) :
    (q + qi) * twoMulP 1 (q - qi) = q ^ 3 + qi ^ 3 := by
  unfold twoMulP
  calc
    (q + qi) * (1 + (q - qi) ^ 2)
        = (q ^ 3 + qi ^ 3) + (q + qi) * (1 - q * qi) := by ring
    _ = (q ^ 3 + qi ^ 3) + (q + qi) * (1 - 1) := by rw [hinv]
    _ = q ^ 3 + qi ^ 3 := by ring

theorem twoMulP2_laurent (q qi : R) (hinv : q * qi = 1) :
    (q + qi) * twoMulP 2 (q - qi) = q ^ 5 + qi ^ 5 := by
  unfold twoMulP
  have h1 : q * qi = 1 := hinv
  have h2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [h1]; ring
  calc
    (q + qi) * (1 + 3 * (q - qi) ^ 2 + (q - qi) ^ 4)
        = (q ^ 5 + qi ^ 5)
          + (q ^ 3 + qi ^ 3) * (3 - 3 * (q * qi))
          + (q + qi) * (1 - 3 * (q * qi) + 2 * (q ^ 2 * qi ^ 2)) := by ring
    _ = q ^ 5 + qi ^ 5 := by rw [h1, h2]; ring

theorem twoMulP3_laurent (q qi : R) (hinv : q * qi = 1) :
    (q + qi) * twoMulP 3 (q - qi) = q ^ 7 + qi ^ 7 := by
  unfold twoMulP
  have h1 : q * qi = 1 := hinv
  have h2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [h1]; ring
  have h3 : q ^ 3 * qi ^ 3 = 1 := by
    calc q ^ 3 * qi ^ 3 = (q * qi) ^ 3 := by ring
    _ = 1 := by rw [h1]; ring
  calc
    (q + qi) * (1 + 6 * (q - qi) ^ 2 + 5 * (q - qi) ^ 4 + (q - qi) ^ 6)
        = (q ^ 7 + qi ^ 7)
          + (q ^ 5 + qi ^ 5) * (5 - 5 * (q * qi))
          + (q ^ 3 + qi ^ 3) * (6 - 15 * (q * qi) + 9 * (q ^ 2 * qi ^ 2))
          + (q + qi) * (1 - 6 * (q * qi) + 10 * (q ^ 2 * qi ^ 2) - 5 * (q ^ 3 * qi ^ 3)) := by ring
    _ = q ^ 7 + qi ^ 7 := by rw [h1, h2, h3]; ring

theorem twoMulP4_laurent (q qi : R) (hinv : q * qi = 1) :
    (q + qi) * twoMulP 4 (q - qi) = q ^ 9 + qi ^ 9 := by
  unfold twoMulP
  have h1 : q * qi = 1 := hinv
  have h2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [h1]; ring
  have h3 : q ^ 3 * qi ^ 3 = 1 := by
    calc q ^ 3 * qi ^ 3 = (q * qi) ^ 3 := by ring
    _ = 1 := by rw [h1]; ring
  have h4 : q ^ 4 * qi ^ 4 = 1 := by
    calc q ^ 4 * qi ^ 4 = (q * qi) ^ 4 := by ring
    _ = 1 := by rw [h1]; ring
  calc
    (q + qi) * (1 + 10 * (q - qi) ^ 2 + 15 * (q - qi) ^ 4 + 7 * (q - qi) ^ 6 + (q - qi) ^ 8)
        = (q ^ 9 + qi ^ 9)
          + (q ^ 7 + qi ^ 7) * (7 - 7 * (q * qi))
          + (q ^ 5 + qi ^ 5) * (15 - 35 * (q * qi) + 20 * (q ^ 2 * qi ^ 2))
          + (q ^ 3 + qi ^ 3) * (10 - 45 * (q * qi) + 63 * (q ^ 2 * qi ^ 2) - 28 * (q ^ 3 * qi ^ 3))
          + (q + qi) * (1 - 10 * (q * qi) + 30 * (q ^ 2 * qi ^ 2) - 35 * (q ^ 3 * qi ^ 3)
              + 14 * (q ^ 4 * qi ^ 4)) := by ring
    _ = q ^ 9 + qi ^ 9 := by rw [h1, h2, h3, h4]; ring

theorem higgs_W_Z_anchor_reconciliation
    (mW mZ P2 P3 P4 q2 C : R)
    (hZW : mZ * P2 * 4 = mW * P3 * q2 ^ 2) :
    (mW * P4 * q2 * C) * (P3 * q2) = (mZ * P4 * 4 * C) * P2 := by
  calc
    (mW * P4 * q2 * C) * (P3 * q2) = (mW * P3 * q2 ^ 2) * (P4 * C) := by ring
    _ = (mZ * P2 * 4) * (P4 * C) := by rw [← hZW]
    _ = (mZ * P4 * 4 * C) * P2 := by ring

end TracePolynomials

/-! ## Section 2: Electroweak Seifert Genus Sum (`1 + 2 + 3 = 6`) and Symbolic Zero-Mode -/

/-- Seifert genus of the 2-component even-twist torus link `T(2, 2k)`: `g(T(2, 2k)) = k - 1`. -/
def seifertGenusTorusLink2 (k : ℕ) : ℕ := k - 1

theorem ewTriplet_seifertGenera :
    seifertGenusTorusLink2 2 = 1 ∧
    seifertGenusTorusLink2 3 = 2 ∧
    seifertGenusTorusLink2 4 = 3 := ⟨rfl, rfl, rfl⟩

/-- Total Seifert genus `g_W + g_Z + g_H = 1 + 2 + 3 = 6`. -/
def ewSeifertGenusSum : ℕ :=
  seifertGenusTorusLink2 2 + seifertGenusTorusLink2 3 + seifertGenusTorusLink2 4

theorem ewSeifertGenusSum_eq_six : ewSeifertGenusSum = 6 := rfl

theorem ewSeifertGenusSum_eq_neg_bringTilingEuler :
    (ewSeifertGenusSum : ℤ) = -bringTilingEuler := by
  rw [ewSeifertGenusSum_eq_six, bringTilingEuler_eq]
  norm_num

/-- Division-free genus relation `4 · p · (g - 1) · T = 2 · G_EW`. -/
def IsEWGenusTerm {R : Type*} [CommRing R] (g G_EW p T : R) : Prop :=
  4 * p * (g - 1) * T = 2 * G_EW

theorem isEWGenusTerm_four_six_iff {R : Type*} [CommRing R] (p T : R) :
    IsEWGenusTerm 4 6 p T ↔ 12 * p * T = 12 := by
  unfold IsEWGenusTerm
  have e1 : (4 : R) * p * (4 - 1) * T = 12 * p * T := by ring
  have e2 : (2 : R) * 6 = 12 := by norm_num
  rw [e1, e2]

theorem isEWGenusTerm_four_six_of_mul_eq_one {R : Type*} [CommRing R] (p T : R)
    (h : p * T = 1) : IsEWGenusTerm 4 6 p T := by
  rw [isEWGenusTerm_four_six_iff]
  calc
    12 * p * T = 12 * (p * T) := by ring
    _ = 12 * 1 := by rw [h]
    _ = 12 := by ring

/-! ## Section 3: `π`-Free Tree Complexities and Symbolic-Period Fixed-Point Cubic (`[CommRing K]`)

Stated over a commutative ring, ring-first (qou-lean-rules §7c): every inverse is
`Ring.inverse`, which is `x⁻¹` over a field (`Ring.inverse_eq_inv'`), and every `x ≠ 0`
hypothesis is `IsUnit x`. Over a field every hypothesis here follows from `x ≠ 0`. -/

/-- Bare electroweak crossing complexity `q · [4]_q · [6]_q · [8]_q` over `[CommRing K]`. -/
noncomputable def ewBareCrossingComplexity {K : Type*} [CommRing K] (q : K) : K :=
  q * qIntBal q 4 * qIntBal q 6 * qIntBal q 8

/-- Quantum-dimension-dressed electroweak tree complexity
`N_v^tree(q) = q · ([2]_q / 2) · [4]_q · [6]_q · [8]_q` over `[CommRing K]`. -/
noncomputable def ewDressedTreeComplexity {K : Type*} [CommRing K] (q : K) : K :=
  ewBareCrossingComplexity q * (qIntBal q 2 * Ring.inverse 2)

/-- Asymmetric Habiro deformation parameter `ℏ_q = 1 - q⁻¹` over `[CommRing K]`. -/
noncomputable def hbarQ {K : Type*} [CommRing K] (q : K) : K := QStep.stepBwd (Ring.inverse q)

/-- Electroweak loop contraction `c = h² = (q - q⁻¹)²` over `[CommRing K]`: the bar-Hermitian
2-vertex Hecke-skein contraction (`hecke_skein_bar_contraction`), the same contraction as the
EM relation. Owner ruling 2026-12-18 replaces the former `ℏ_q² = (1 - q⁻¹)²`. -/
noncomputable def ewLoopContraction {K : Type*} [CommRing K] (q : K) : K :=
  (q - Ring.inverse q) ^ 2

/-- The loop contraction is a square, hence nonnegative over an ordered ring. -/
theorem ewLoopContraction_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : K) : 0 ≤ ewLoopContraction q :=
  sq_nonneg _

/-- The loop contraction is bar-invariant: `c(q⁻¹) = c(q)` for a unit `q`. -/
theorem ewLoopContraction_bar {K : Type*} [CommRing K] (q : Kˣ) :
    ewLoopContraction ((q⁻¹ : Kˣ) : K) = ewLoopContraction (q : K) := by
  unfold ewLoopContraction
  rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  ring

section SymbolicPeriodFixedPoint

variable {K : Type*} [CommRing K]

/-- Symbolic electroweak Bring zero-mode `2 · G_EW / Area(Σ₄)` with period symbol `p : K`. -/
noncomputable def ewBringZeroModeP (p : K) : K :=
  (2 * (ewSeifertGenusSum : K)) * Ring.inverse (gaussBonnetAreaP p 4)

/-- `ewBringZeroModeP p = p⁻¹` (as `Ring.inverse`, for every `p`) when `2` and `3` are units. -/
theorem ewBringZeroModeP_eq_inverse (p : K) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    ewBringZeroModeP p = Ring.inverse p := by
  unfold ewBringZeroModeP gaussBonnetAreaP
  rw [ewSeifertGenusSum_eq_six]
  have h12 : IsUnit (12 : K) := by
    have e : (12 : K) = 2 * 2 * 3 := by norm_num
    rw [e]; exact (h2.mul h2).mul h3
  have harea : (4 * p * ((4 : K) - 1)) = 12 * p := by ring
  rw [harea, Ring.mul_inverse_rev]
  push_cast
  have e12 := Ring.mul_inverse_cancel _ h12
  linear_combination Ring.inverse p * e12

/-- The electroweak zero-mode is `2G_EW / Area(Bring)` and `(3/2)` times the Bring zero-mode, for
units `2`, `3`, `5`. -/
theorem ewBringZeroModeP_eq_three_halves_bringZeroModeP (p : K) (h2 : IsUnit (2 : K))
    (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K)) :
    (2 * (ewSeifertGenusSum : K)) * Ring.inverse (bringSurfaceAreaP p) = ewBringZeroModeP p ∧
    ewBringZeroModeP p = 3 * Ring.inverse 2 * bringZeroModeValueP p := by
  refine ⟨?_, ?_⟩
  · rw [bringSurfaceAreaP_eq_gaussBonnet p h2 h5]; rfl
  · rw [ewBringZeroModeP_eq_inverse p h2 h3]
    unfold bringZeroModeValueP
    rw [Ring.mul_inverse_rev]
    have e2 := Ring.mul_inverse_cancel _ h2
    have e3 := Ring.mul_inverse_cancel _ h3
    linear_combination (-Ring.inverse p) * e3 - Ring.inverse p * (3 * Ring.inverse (3 : K)) * e2

/-- Symbolic constant part `T_EW(p, q) = ewDressedTreeComplexity q + ewBringZeroModeP p`. -/
noncomputable def ewFixedPointConstP (p q : K) : K :=
  ewDressedTreeComplexity q + ewBringZeroModeP p

/-- Symbolic Bring harmonic-1-form normalization `H(p, q) = [2]_q / (8p)`. -/
noncomputable def ewHabiroNormP (p q : K) : K :=
  qIntBal q 2 * Ring.inverse (8 * p)

/-- The vev loop sign `σ = -1`: the custodial `SU(2)_L × SU(2)_R` bidoublet closure
(`QOU.StandardModel.ElectroweakVevCustodialClosure`, PR #18917). By owner ruling 2026-12-24
22:35Z ("promote the σ = -1 custodial", superseding the 2026-12-19 `σ = +1` ruling): the
on the custodial bidoublet `Φ = V_L ⊗ V_R` hypercharge acts as the Cartan `T_3^R` and the `ε_R` closure
is invariant under it (`epsBilinear_cartan_hypercharge_invariant`), discharging Obstruction 1:
`VevDoubletLoopClosure.eps_closure_hypercharge`; it also preserves the untwisted N13 pivotal Markov
trace `+[2]_q` on `V_L` (discharging Obstruction 2: `VevPivotalTwist`), yielding `σ = -1` and
a globally unique positive fixed-point cubic root. -/
def ewLoopSign : K := -1

/-- Symbolic electroweak self-consistency relation `1 / α_v = T_EW + σ · α_v · H · (1 - h² · α_v)`
with `h² = ewLoopContraction q` and `σ = ewLoopSign`. -/
def IsElectroweakVevFixedPointP (p q α_v : K) : Prop :=
  Ring.inverse α_v =
    ewFixedPointConstP p q + ewLoopSign * (α_v * ewHabiroNormP p q * (1 - ewLoopContraction q * α_v))

/-- Symbolic characteristic electroweak cubic `-σ h² H α_v³ + σ H α_v² + T_EW α_v - 1`. -/
noncomputable def ewFixedPointCubicP (p q α_v : K) : K :=
  -(ewLoopSign * (ewLoopContraction q * ewHabiroNormP p q)) * α_v ^ 3
    + ewLoopSign * ewHabiroNormP p q * α_v ^ 2
    + ewFixedPointConstP p q * α_v - 1

/-- Equivalence between the symbolic self-consistency equation and vanishing of
`ewFixedPointCubicP`, for a unit `α_v` (over a field: `α_v ≠ 0`). -/
theorem ewFixedPoint_iff_cubicP (p q α_v : K) (hα : IsUnit α_v) :
    IsElectroweakVevFixedPointP p q α_v ↔ ewFixedPointCubicP p q α_v = 0 := by
  unfold IsElectroweakVevFixedPointP ewFixedPointCubicP
  have e := Ring.mul_inverse_cancel _ hα
  constructor
  · intro h; linear_combination -α_v * h + e
  · intro h
    linear_combination -Ring.inverse α_v * h +
      (ewFixedPointConstP p q + ewLoopSign * (α_v * ewHabiroNormP p q *
        (1 - ewLoopContraction q * α_v))) * e

/-- Symbolic ordered-ring conjecture carrier (`§3b-cond`, NO instance). -/
class ElectroweakVevFixedPointClassP [LinearOrder K] [IsStrictOrderedRing K]
    (p q α_v : K) : Prop where
  alpha_v_pos : 0 < α_v
  fixed_point : IsElectroweakVevFixedPointP p q α_v

/-- The fixed point is a root of the cubic, and `T_EW = N_v^tree + p⁻¹`, for units `α_v`, `2`,
`3` (over an ordered field all three follow from `0 < α_v`). -/
theorem ew_vev_is_fixed_point_rootP [LinearOrder K] [IsStrictOrderedRing K]
    (p q α_v : K) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (hα : IsUnit α_v) [inst : ElectroweakVevFixedPointClassP p q α_v] :
    ewFixedPointCubicP p q α_v = 0 ∧
    ewFixedPointConstP p q = ewDressedTreeComplexity q + Ring.inverse p := by
  refine ⟨?_, ?_⟩
  · exact (ewFixedPoint_iff_cubicP p q α_v hα).mp inst.fixed_point
  · unfold ewFixedPointConstP
    rw [ewBringZeroModeP_eq_inverse p h2 h3]

/-- The loop sign is `±1`. The active value is `-1` (owner ruling 2026-12-24 22:35Z, custodial
`SU(2)_L × SU(2)_R` closure in `QOU.StandardModel.ElectroweakVevCustodialClosure`). -/
theorem ewLoopSign_cases {K : Type*} [CommRing K] :
    (ewLoopSign : K) = 1 ∨ (ewLoopSign : K) = -1 := Or.inr rfl

/-- **The difference quotient of the shape cubic is positive on `[0, 2/T]`, for either loop sign.**
Stated over an ordered commutative ring with `a·T ≤ 2`, `b·T ≤ 2` in place of `a, b ≤ 2/T`. -/
theorem ewShape_factor_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {T H c a b : K} (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c)
    (hHT : 12 * c * H + 4 * H * T < T ^ 3) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (haT : a * T ≤ 2) (hbT : b * T ≤ 2) :
    0 < ewLoopSign * (H * (a + b) - c * H * (b ^ 2 + a * b + a ^ 2)) + T := by
  have hA : 0 ≤ a * T := mul_nonneg ha hT.le
  have hB : 0 ≤ b * T := mul_nonneg hb hT.le
  have hAA : (a * T) * (a * T) ≤ (a * T) * 2 := mul_le_mul_of_nonneg_left haT hA
  have hAB : (a * T) * (b * T) ≤ (a * T) * 2 := mul_le_mul_of_nonneg_left hbT hA
  have hBB : (b * T) * (b * T) ≤ (b * T) * 2 := mul_le_mul_of_nonneg_left hbT hB
  have hS : (b * T) * (b * T) + (a * T) * (b * T) + (a * T) * (a * T) ≤ 12 := by linarith
  have hcH : 0 ≤ c * H := mul_nonneg hc hH
  have hHT0 : 0 ≤ H * T := mul_nonneg hH hT.le
  have h1 : c * H * ((b * T) * (b * T) + (a * T) * (b * T) + (a * T) * (a * T)) ≤ c * H * 12 :=
    mul_le_mul_of_nonneg_left hS hcH
  have h1' : 0 ≤ c * H * ((b * T) * (b * T) + (a * T) * (b * T) + (a * T) * (a * T)) :=
    mul_nonneg hcH (by positivity)
  have h2 : H * T * (a * T + b * T) ≤ H * T * 4 :=
    mul_le_mul_of_nonneg_left (by linarith) hHT0
  have h2' : 0 ≤ H * T * (a * T + b * T) := mul_nonneg hHT0 (by linarith)
  have hT2 : 0 < T ^ 2 := by positivity
  have e : T ^ 2 * (ewLoopSign * (H * (a + b) - c * H * (b ^ 2 + a * b + a ^ 2)) + T) =
      ewLoopSign * (H * T * (a * T + b * T) -
        c * H * ((b * T) * (b * T) + (a * T) * (b * T) + (a * T) * (a * T))) + T ^ 3 := by
    ring
  have hprod : 0 < T ^ 2 * (ewLoopSign * (H * (a + b) - c * H * (b ^ 2 + a * b + a ^ 2)) + T) := by
    rw [e]
    rcases ewLoopSign_cases (K := K) with h | h <;> rw [h] <;> linarith
  by_contra hX
  push_neg at hX
  have := mul_nonpos_of_nonneg_of_nonpos hT2.le hX
  linarith

end SymbolicPeriodFixedPoint


end QOU.StandardModel
