import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic
import QOU.MassTheory.EmCouplingBringZeroMode
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.QStep

/-!
# `QOU.StandardModel.ElectroweakBringSchwingerBridge` — Algebraic Torus-Link Trace Polynomials,
# Seifert Genus Sum (`1 + 2 + 3 = 6`), and Symbolic-Period Fixed-Point Cubic (`[Field K]`)

Algebraic core of the electroweak Bring–Schwinger bridge (`epic qou-dk7p`):
1. **Section 1 (`[CommRing R]`):** Binomial trace polynomials `twoMulP m h = 2 P_m(h)`, exact
   Chebyshev/Laurent identities `(q + q⁻¹) · 2 P_m(q - q⁻¹) = q^{2m+1} + q^{-(2m+1)}`, and
   `W`/`Z`-anchored Higgs reconciliation (`higgs_W_Z_anchor_reconciliation`).
2. **Section 2 (`ℕ` / `ℤ` / `[CommRing R]` / `[Field K]`):** Seifert genus sum
   `ewSeifertGenusSum = 1 + 2 + 3 = 6 = -bringTilingEuler`, division-free `IsEWGenusTerm`, and
   symbolic-period (`p : K`, `p ≠ 0`) zero-mode `ewBringZeroModeP p = 1 / p = (3/2) · bringZeroModeValueP p`.
3. **Section 3 (`[Field K]`):** `π`-free tree complexities `ewBareCrossingComplexity`,
   `ewDressedTreeComplexity`, `hbarQ`, and symbolic-period fixed-point cubic equivalence
   `ewFixedPoint_iff_cubicP`.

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

/-! ## Section 3r: Ring Form of the Fixed-Point Cubic (`[CommRing R]`, `Ring.inverse`)

The same objects over any commutative ring, with `Ring.inverse` in place of division. Section 3
below proves they agree with the field forms over a field of characteristic zero. -/

section RingForm

variable {R : Type*} [CommRing R]

/-- Bare electroweak crossing complexity `q · [4]_q · [6]_q · [8]_q` over `[CommRing R]`. -/
noncomputable def ewBareCrossingComplexityR (q : R) : R :=
  q * qIntBal q 4 * qIntBal q 6 * qIntBal q 8

/-- Dressed tree complexity `q · ([2]_q / 2) · [4]_q · [6]_q · [8]_q` over `[CommRing R]`. -/
noncomputable def ewDressedTreeComplexityR (q : R) : R :=
  ewBareCrossingComplexityR q * (qIntBal q 2 * Ring.inverse 2)

/-- Asymmetric Habiro deformation parameter `ℏ_q = 1 - q⁻¹` over `[CommRing R]`. -/
noncomputable def hbarQR (q : R) : R := QStep.stepBwd (Ring.inverse q)

/-- Electroweak Bring zero-mode `2 · G_EW / Area(Σ₄)`, `Area(Σ₄) = 4p(4 - 1)`, over `[CommRing R]`. -/
noncomputable def ewBringZeroModePR (p : R) : R :=
  (2 * (ewSeifertGenusSum : R)) * Ring.inverse (4 * p * (4 - 1))

/-- The zero mode is `p⁻¹` whenever `2` and `3` are units. -/
theorem ewBringZeroModePR_eq_inverse (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (p : R) :
    ewBringZeroModePR p = Ring.inverse p := by
  unfold ewBringZeroModePR
  rw [ewSeifertGenusSum_eq_six]
  have h12 : IsUnit (12 : R) := by
    have e : (12 : R) = 2 * 2 * 3 := by norm_num
    rw [e]; exact (h2.mul h2).mul h3
  have e12 := Ring.mul_inverse_cancel _ h12
  have e : (4 : R) * p * (4 - 1) = 12 * p := by ring
  rw [e, Ring.mul_inverse_rev]
  push_cast
  linear_combination Ring.inverse p * e12

/-- Constant part `T_EW(p, q) = ewDressedTreeComplexityR q + ewBringZeroModePR p`. -/
noncomputable def ewFixedPointConstPR (p q : R) : R :=
  ewDressedTreeComplexityR q + ewBringZeroModePR p

/-- Bring harmonic-1-form normalization `H(p, q) = [2]_q / (8p)` over `[CommRing R]`. -/
noncomputable def ewHabiroNormPR (p q : R) : R :=
  qIntBal q 2 * Ring.inverse (8 * p)

/-- Self-consistency relation `1 / α_v = T_EW - α_v · H · (1 - ℏ_q² · α_v)` over `[CommRing R]`. -/
def IsElectroweakVevFixedPointPR (p q α_v : R) : Prop :=
  Ring.inverse α_v = ewFixedPointConstPR p q - α_v * ewHabiroNormPR p q * (1 - (hbarQR q) ^ 2 * α_v)

/-- Characteristic cubic `ℏ_q² H α_v³ - H α_v² + T_EW α_v - 1` over `[CommRing R]`. -/
noncomputable def ewFixedPointCubicPR (p q α_v : R) : R :=
  (hbarQR q) ^ 2 * ewHabiroNormPR p q * α_v ^ 3 - ewHabiroNormPR p q * α_v ^ 2
    + ewFixedPointConstPR p q * α_v - 1

/-- For a unit `α_v`, the self-consistency equation is vanishing of the cubic. -/
theorem ewFixedPoint_iff_cubicPR (p q α_v : R) (hα : IsUnit α_v) :
    IsElectroweakVevFixedPointPR p q α_v ↔ ewFixedPointCubicPR p q α_v = 0 := by
  unfold IsElectroweakVevFixedPointPR ewFixedPointCubicPR
  have e := Ring.mul_inverse_cancel _ hα
  have e' := Ring.inverse_mul_cancel _ hα
  constructor
  · intro h; linear_combination (-α_v) * h + e
  · intro h
    · linear_combination (α_v^2*(hbarQR q)^2*(ewHabiroNormPR p q) - α_v*(ewHabiroNormPR p q)
        + (ewFixedPointConstPR p q)) * e' + (-Ring.inverse α_v) * h

/-- Ordered-ring conjecture carrier (`§3b-cond`, NO instance): a positive unit `α_v` solving
the self-consistency equation. Over an ordered field the unit condition is automatic. -/
class ElectroweakVevFixedPointClassPR [LinearOrder R] [IsStrictOrderedRing R]
    (p q α_v : R) : Prop where
  alpha_v_pos : 0 < α_v
  alpha_v_unit : IsUnit α_v
  fixed_point : IsElectroweakVevFixedPointPR p q α_v

theorem ew_vev_is_fixed_point_rootPR [LinearOrder R] [IsStrictOrderedRing R]
    (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (p q α_v : R) [inst : ElectroweakVevFixedPointClassPR p q α_v] :
    ewFixedPointCubicPR p q α_v = 0 ∧
    ewFixedPointConstPR p q = ewDressedTreeComplexityR q + Ring.inverse p := by
  refine ⟨?_, ?_⟩
  · exact (ewFixedPoint_iff_cubicPR p q α_v inst.alpha_v_unit).mp inst.fixed_point
  · unfold ewFixedPointConstPR
    rw [ewBringZeroModePR_eq_inverse h2 h3]

end RingForm

/-! ## Section 3: `π`-Free Tree Complexities and Symbolic-Period Fixed-Point Cubic (`[Field K]`) -/

/-- Bare electroweak crossing complexity `q · [4]_q · [6]_q · [8]_q` over `[Field K]`. -/
noncomputable def ewBareCrossingComplexity {K : Type*} [Field K] (q : K) : K :=
  q * qIntBal q 4 * qIntBal q 6 * qIntBal q 8

/-- Quantum-dimension-dressed electroweak tree complexity
`N_v^tree(q) = q · ([2]_q / 2) · [4]_q · [6]_q · [8]_q` over `[Field K]`. -/
noncomputable def ewDressedTreeComplexity {K : Type*} [Field K] (q : K) : K :=
  ewBareCrossingComplexity q * (qIntBal q 2 / 2)

/-- Asymmetric Habiro deformation parameter `ℏ_q = 1 - q⁻¹` over `[Field K]`. -/
def hbarQ {K : Type*} [Field K] (q : K) : K := QStep.stepBwd q⁻¹

section SymbolicPeriodFixedPoint

variable {K : Type*} [Field K]

/-- Symbolic electroweak Bring zero-mode `2 · G_EW / Area(Σ₄)` with period symbol `p : K`. -/
def ewBringZeroModeP [CharZero K] (p : K) : K :=
  (2 * (ewSeifertGenusSum : K)) / gaussBonnetAreaP p 4

theorem ewBringZeroModeP_eq_one_div_p [CharZero K] {p : K} (hp : p ≠ 0) :
    ewBringZeroModeP p = 1 / p := by
  unfold ewBringZeroModeP gaussBonnetAreaP
  rw [ewSeifertGenusSum_eq_six]
  field_simp [hp]
  ring

theorem ewBringZeroModeP_eq_three_halves_bringZeroModeP [CharZero K] {p : K} (hp : p ≠ 0) :
    (2 * (ewSeifertGenusSum : K)) / bringSurfaceAreaP p = ewBringZeroModeP p ∧
    ewBringZeroModeP p = (3 / 2 : K) * bringZeroModeValueP p := by
  refine ⟨?_, ?_⟩
  · rw [bringSurfaceAreaP_eq_gaussBonnet]; rfl
  · rw [ewBringZeroModeP_eq_one_div_p hp]
    unfold bringZeroModeValueP
    field_simp [hp]

/-- Symbolic constant part `T_EW(p, q) = ewDressedTreeComplexity q + ewBringZeroModeP p`. -/
noncomputable def ewFixedPointConstP [CharZero K] (p q : K) : K :=
  ewDressedTreeComplexity q + ewBringZeroModeP p

/-- Symbolic Bring harmonic-1-form normalization `H(p, q) = [2]_q / (8p)`. -/
noncomputable def ewHabiroNormP (p q : K) : K :=
  qIntBal q 2 / (8 * p)

/-- Symbolic electroweak self-consistency relation `1 / α_v = T_EW - α_v · H · (1 - ℏ_q² · α_v)`. -/
def IsElectroweakVevFixedPointP [CharZero K] (p q α_v : K) : Prop :=
  1 / α_v = ewFixedPointConstP p q - α_v * ewHabiroNormP p q * (1 - (hbarQ q) ^ 2 * α_v)

/-- Symbolic characteristic electroweak cubic `ℏ_q² H α_v³ - H α_v² + T_EW α_v - 1`. -/
noncomputable def ewFixedPointCubicP [CharZero K] (p q α_v : K) : K :=
  (hbarQ q) ^ 2 * ewHabiroNormP p q * α_v ^ 3 - ewHabiroNormP p q * α_v ^ 2
    + ewFixedPointConstP p q * α_v - 1

/-- Equivalence between the symbolic self-consistency equation and vanishing of `ewFixedPointCubicP`. -/
theorem ewFixedPoint_iff_cubicP [CharZero K] (p q α_v : K) (hα : α_v ≠ 0) :
    IsElectroweakVevFixedPointP p q α_v ↔ ewFixedPointCubicP p q α_v = 0 := by
  unfold IsElectroweakVevFixedPointP ewFixedPointCubicP
  rw [div_eq_iff hα]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

/-- Symbolic ordered-field conjecture carrier (`§3b-cond`, NO instance). -/
class ElectroweakVevFixedPointClassP [LinearOrder K] [IsStrictOrderedRing K]
    (p q α_v : K) : Prop where
  alpha_v_pos : 0 < α_v
  fixed_point : IsElectroweakVevFixedPointP p q α_v

theorem ew_vev_is_fixed_point_rootP [LinearOrder K] [IsStrictOrderedRing K]
    (p q α_v : K) (hp : p ≠ 0) [inst : ElectroweakVevFixedPointClassP p q α_v] :
    ewFixedPointCubicP p q α_v = 0 ∧
    ewFixedPointConstP p q = ewDressedTreeComplexity q + 1 / p := by
  refine ⟨?_, ?_⟩
  · exact (ewFixedPoint_iff_cubicP p q α_v inst.alpha_v_pos.ne').mp inst.fixed_point
  · unfold ewFixedPointConstP
    rw [ewBringZeroModeP_eq_one_div_p hp]

/-! ### Field bridges: the ring forms of Section 3r agree with the field forms -/

theorem hbarQR_eq_hbarQ (q : K) : hbarQR q = hbarQ q := by
  unfold hbarQR hbarQ; rw [Ring.inverse_eq_inv']

theorem ewDressedTreeComplexityR_eq (q : K) :
    ewDressedTreeComplexityR q = ewDressedTreeComplexity q := by
  unfold ewDressedTreeComplexityR ewDressedTreeComplexity ewBareCrossingComplexityR
    ewBareCrossingComplexity
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

theorem ewBringZeroModePR_eq [CharZero K] (p : K) : ewBringZeroModePR p = ewBringZeroModeP p := by
  unfold ewBringZeroModePR ewBringZeroModeP gaussBonnetAreaP
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

theorem ewFixedPointConstPR_eq [CharZero K] (p q : K) :
    ewFixedPointConstPR p q = ewFixedPointConstP p q := by
  unfold ewFixedPointConstPR ewFixedPointConstP
  rw [ewDressedTreeComplexityR_eq, ewBringZeroModePR_eq]

theorem ewHabiroNormPR_eq (p q : K) : ewHabiroNormPR p q = ewHabiroNormP p q := by
  unfold ewHabiroNormPR ewHabiroNormP
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

theorem ewFixedPointCubicPR_eq [CharZero K] (p q α_v : K) :
    ewFixedPointCubicPR p q α_v = ewFixedPointCubicP p q α_v := by
  unfold ewFixedPointCubicPR ewFixedPointCubicP
  rw [hbarQR_eq_hbarQ, ewHabiroNormPR_eq, ewFixedPointConstPR_eq]

theorem isElectroweakVevFixedPointPR_iff [CharZero K] (p q α_v : K) :
    IsElectroweakVevFixedPointPR p q α_v ↔ IsElectroweakVevFixedPointP p q α_v := by
  unfold IsElectroweakVevFixedPointPR IsElectroweakVevFixedPointP
  rw [hbarQR_eq_hbarQ, ewHabiroNormPR_eq, ewFixedPointConstPR_eq, Ring.inverse_eq_inv',
    one_div]

/-- Over an ordered field of characteristic zero the ring carrier and the field carrier coincide. -/
theorem electroweakVevFixedPointClassPR_iff [CharZero K] [LinearOrder K] [IsStrictOrderedRing K]
    (p q α_v : K) :
    ElectroweakVevFixedPointClassPR p q α_v ↔ ElectroweakVevFixedPointClassP p q α_v := by
  constructor
  · intro h
    exact ⟨h.alpha_v_pos, (isElectroweakVevFixedPointPR_iff p q α_v).mp h.fixed_point⟩
  · intro h
    exact ⟨h.alpha_v_pos, h.alpha_v_pos.ne'.isUnit,
      (isElectroweakVevFixedPointPR_iff p q α_v).mpr h.fixed_point⟩

end SymbolicPeriodFixedPoint

end QOU.StandardModel
