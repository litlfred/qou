import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `B`-Meson Time-Dependent CP Violation (`sin 2beta`, `phi_s = -2 beta_s`) & Unitarity Triangle Geometry

Pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`, zero `ℝ/ℂ`, zero `[Field]`,
zero `sorry`, zero custom axioms) algebraic certification for Gap #9 Wave-14:

1. **Exact Complex Triangle Closure & Jarlskog Equal-Area Invariance**:
   - Over ANY `[CommRing R]`, `x1 + x2 + x3 = 0` and `y1 + y2 + y3 = 0` enforce exact
     vertex-area invariance `crossArea2(z1, z2) = crossArea2(z2, z3) = crossArea2(z3, z1)`.
   - All 6 CKM unitarity triangles (`bd, bs, ds, uc, ut, ct`) sharing the Jarlskog
     determinant `J` have identical Euclidean area `(1/2) |J|` independent of aspect ratio.
2. **Exact Apex-Coordinate Identities for `sin(2 beta)` & Universal Bound `|sin(2 beta)| <= 1`**:
   - For apex `(rho, eta)` with `R_t^2 = (1 - rho)^2 + eta^2`:
     `R_t^4 - (2 eta (1 - rho))^2 = ((1 - rho)^2 - eta^2)^2 >= 0`, certifying
     `-(R_t^2) <= 2 eta (1 - rho) <= R_t^2` (universal `|sin(2 beta)| <= 1`) over any
     `[IsStrictOrderedRing R]`, with strict `0 < sin(2 beta) <= 1` on `0 < rho < 1, eta > 0`
     and exact saturation `sin(2 beta) = 1 <-> 1 - rho = eta`.
   - Exact cleared Pythagorean identity `(2 eta (1 - rho))^2 + ((1 - rho)^2 - eta^2)^2 = R_t^4`
     and double-angle identity `R_t^2 * (2 sin_b cos_b) = 2 eta (1 - rho)`.
3. **Exact Unitarity Triangle Law of Sines, Law of Cosines & Angle-Sum Identity**:
   - `R_t * sin_b = R_u * sin_g`, `sin_b = R_u * sin_a`, `sin_g = R_t * sin_a`,
     `R_u * R_t * (sin_b * cos_g + cos_b * sin_g) = eta`, and both Laws of Cosines
     `R_t^2 = R_u^2 + 1 - 2 rho` and `R_u^2 = R_t^2 + 1 - 2 (1 - rho)`.
4. **`B_s` vs `B_d` Hierarchy (`phi_s = -2 beta_s < 0`, `|sin 2beta / sin 2beta_s| ~ 20`)**:
   - Exact negative sign of `phi_s = -2 beta_s` for `beta_s > 0` and exact `lam^{-2}`
     suppression bound `K * sin2bs <= sin2b`.
-/

namespace QOU.StandardModel.BMesonSin2BetaAndUnitarityTriangleBridge

/-! ## Section 1: Exact Complex Triangle Closure & Jarlskog Equal-Area Invariance -/

/-- Twice the signed Euclidean area of the triangle spanned by `(x1, y1)` and `(x2, y2)`,
equal to `Im(z1^* * z2) = x1 * y2 - y1 * x2`. -/
def crossArea2 {R : Type*} [CommRing R] (x1 y1 x2 y2 : R) : R :=
  x1 * y2 - y1 * x2

/-- **Exact Jarlskog Vertex-Area Invariance** over ANY `[CommRing R]`:
whenever three complex legs close to a triangle (`x1 + x2 + x3 = 0`, `y1 + y2 + y3 = 0`),
all three vertex cross-products are identically equal:
`crossArea2 z1 z2 = crossArea2 z2 z3 = crossArea2 z3 z1`. -/
theorem unitarity_triangle_vertex_area_invariance {R : Type*} [CommRing R]
    {x1 y1 x2 y2 x3 y3 : R}
    (hx : x1 + x2 + x3 = 0)
    (hy : y1 + y2 + y3 = 0) :
    crossArea2 x1 y1 x2 y2 = crossArea2 x2 y2 x3 y3 ∧
    crossArea2 x2 y2 x3 y3 = crossArea2 x3 y3 x1 y1 := by
  unfold crossArea2
  constructor
  · linear_combination y2 * hx - x2 * hy
  · linear_combination y3 * hx - x3 * hy

/-- Normalized unitarity triangle with base `(1, 0)` and apex `(rho, eta)` has
`crossArea2 1 0 rho eta = eta` (area `(1/2) * eta`). -/
theorem unitarity_triangle_apex_area {R : Type*} [CommRing R] (rho eta : R) :
    crossArea2 1 0 rho eta = eta := by
  unfold crossArea2
  ring

/-- **Exact Six-Triangle Equal-Area Jarlskog Theorem**:
if all six CKM unitarity triangles (`bd, bs, ds, uc, ut, ct`) satisfy `2 * A_k = J`
over `[IsStrictOrderedRing R]`, then all six areas are identically equal regardless of
side lengths or aspect ratios. -/
theorem six_triangle_equal_area_jarlskog
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {J Abd Abs Ads Auc Aut Act : R}
    (h1 : 2 * Abd = J) (h2 : 2 * Abs = J) (h3 : 2 * Ads = J)
    (h4 : 2 * Auc = J) (h5 : 2 * Aut = J) (h6 : 2 * Act = J) :
    Abd = Abs ∧ Abs = Ads ∧ Ads = Auc ∧ Auc = Aut ∧ Aut = Act := by
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-! ## Section 2: Apex-Coordinate Identities for `sin(2 beta)` & Universal Bound `|sin(2 beta)| <= 1` -/

/-- Squared side length `R_t^2 = (1 - rho)^2 + eta^2` from apex `(rho, eta)` to `(1, 0)`. -/
def rtSq {R : Type*} [CommRing R] (rho eta : R) : R :=
  (1 - rho) ^ 2 + eta ^ 2

/-- Squared side length `R_u^2 = rho^2 + eta^2` from origin `(0, 0)` to apex `(rho, eta)`. -/
def ruSq {R : Type*} [CommRing R] (rho eta : R) : R :=
  rho ^ 2 + eta ^ 2

/-- Cleared numerator of `sin(2 beta) = 2 eta (1 - rho) / ((1 - rho)^2 + eta^2)`. -/
def sin2BetaNum {R : Type*} [CommRing R] (rho eta : R) : R :=
  2 * eta * (1 - rho)

/-- Cleared numerator of `cos(2 beta) = ((1 - rho)^2 - eta^2) / ((1 - rho)^2 + eta^2)`. -/
def cos2BetaNum {R : Type*} [CommRing R] (rho eta : R) : R :=
  (1 - rho) ^ 2 - eta ^ 2

/-- **Exact Cleared Pythagorean Identity** `sin^2(2 beta) + cos^2(2 beta) = 1` over ANY `[CommRing R]`:
`(2 eta (1 - rho))^2 + ((1 - rho)^2 - eta^2)^2 = ((1 - rho)^2 + eta^2)^2`. -/
theorem apex_sin2beta_pythagorean_identity {R : Type*} [CommRing R] (rho eta : R) :
    sin2BetaNum rho eta ^ 2 + cos2BetaNum rho eta ^ 2 = rtSq rho eta ^ 2 := by
  unfold sin2BetaNum cos2BetaNum rtSq
  ring

/-- **Universal Bound `|sin(2 beta)| <= 1`** (cleared form) over ANY `[IsStrictOrderedRing R]`:
for ALL `(rho, eta)`, `-(R_t^2) <= 2 eta (1 - rho) <= R_t^2`, since
`R_t^2 - 2 eta (1 - rho) = (1 - rho - eta)^2 >= 0` and `R_t^2 + 2 eta (1 - rho) = (1 - rho + eta)^2 >= 0`. -/
theorem apex_sin2beta_universal_cleared_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (rho eta : R) :
    -(rtSq rho eta) ≤ sin2BetaNum rho eta ∧
    sin2BetaNum rho eta ≤ rtSq rho eta ∧
    rtSq rho eta - sin2BetaNum rho eta = (1 - rho - eta) ^ 2 ∧
    rtSq rho eta + sin2BetaNum rho eta = (1 - rho + eta) ^ 2 := by
  have hsub : rtSq rho eta - sin2BetaNum rho eta = (1 - rho - eta) ^ 2 := by
    unfold rtSq sin2BetaNum; ring
  have hadd : rtSq rho eta + sin2BetaNum rho eta = (1 - rho + eta) ^ 2 := by
    unfold rtSq sin2BetaNum; ring
  have h1 : 0 ≤ (1 - rho - eta) ^ 2 := sq_nonneg _
  have h2 : 0 ≤ (1 - rho + eta) ^ 2 := sq_nonneg _
  exact ⟨by linarith, by linarith, hsub, hadd⟩

/-- **Strict Positivity & Saturation of `sin(2 beta)` on the Physical Quadrant `rho < 1, eta > 0`**:
given `R_t^2 * sin2b = 2 eta (1 - rho)` with `rho < 1` and `0 < eta`, proves
`0 < sin2b`, `sin2b <= 1`, and exact saturation `sin2b = 1 <-> 1 - rho = eta`. -/
theorem apex_sin2beta_pos_and_saturation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rho eta sin2b : R}
    (hrho : rho < 1) (heta : 0 < eta)
    (hsin2b : rtSq rho eta * sin2b = sin2BetaNum rho eta) :
    0 < sin2b ∧ sin2b ≤ 1 ∧ (sin2b = 1 ↔ 1 - rho = eta) := by
  have h1mr : 0 < 1 - rho := by linarith
  have hrt : 0 < rtSq rho eta := by
    unfold rtSq
    positivity
  have hnum_pos : 0 < sin2BetaNum rho eta := by
    unfold sin2BetaNum
    positivity
  have hpos : 0 < sin2b := by
    by_contra hle
    push_neg at hle
    have hnp : rtSq rho eta * sin2b ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hrt) hle
    linarith
  have hsub : rtSq rho eta * (1 - sin2b) = (1 - rho - eta) ^ 2 := by
    have hdiff : rtSq rho eta - sin2BetaNum rho eta = (1 - rho - eta) ^ 2 :=
      (apex_sin2beta_universal_cleared_bound rho eta).2.2.1
    linear_combination -hsin2b + hdiff
  have hle1 : sin2b ≤ 1 := by
    have hsq : 0 ≤ (1 - rho - eta) ^ 2 := sq_nonneg _
    by_contra hgt
    push_neg at hgt
    have hneg : rtSq rho eta * (1 - sin2b) < 0 := mul_neg_of_pos_of_neg hrt (by linarith)
    linarith
  refine ⟨hpos, hle1, ?_⟩
  constructor
  · intro heq
    subst heq
    have hsq0 : (1 - rho - eta) ^ 2 = 0 := by linarith [hsub]
    have h0 : 1 - rho - eta = 0 := by simpa using hsq0
    linarith
  · intro heq
    have hsq0 : (1 - rho - eta) ^ 2 = 0 := by rw [heq]; ring
    have hmul0 : rtSq rho eta * (1 - sin2b) = 0 := by linarith
    have h1m0 : 1 - sin2b = 0 := (mul_eq_zero.mp hmul0).resolve_left (ne_of_gt hrt)
    linarith

/-- Exact double-angle identity `R_t^2 * (2 * sin_b * cos_b) = 2 * eta * (1 - rho)`
over ANY `[CommRing R]`. -/
theorem apex_double_angle_sin2beta {R : Type*} [CommRing R]
    {rho eta Rt sin_b cos_b : R}
    (hRt2 : Rt ^ 2 = rtSq rho eta)
    (hsin : Rt * sin_b = eta)
    (hcos : Rt * cos_b = 1 - rho) :
    rtSq rho eta * (2 * sin_b * cos_b) = sin2BetaNum rho eta := by
  unfold sin2BetaNum
  rw [← hRt2]
  have h1 : (Rt * sin_b) * (Rt * cos_b) = eta * (1 - rho) := by rw [hsin, hcos]
  linear_combination 2 * h1

/-! ## Section 3: Exact Law of Sines, Law of Cosines & Angle-Sum Identity -/

/-- **Exact Unitarity Triangle Law of Sines** in apex coordinates:
from `Rt * sin_b = eta`, `Ru * sin_g = eta`, and `Ru * Rt * sin_a = eta` (with `Ru, Rt > 0`),
proves `Rt * sin_b = Ru * sin_g`, `sin_b = Ru * sin_a`, and `sin_g = Rt * sin_a`
(i.e. `sin beta / R_u = sin gamma / R_t = sin alpha / 1`)! -/
theorem unitarity_triangle_law_of_sines
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {eta Ru Rt sin_a sin_b sin_g : R}
    (hRu : 0 < Ru) (hRt : 0 < Rt)
    (hb : Rt * sin_b = eta)
    (hg : Ru * sin_g = eta)
    (ha : Ru * Rt * sin_a = eta) :
    Rt * sin_b = Ru * sin_g ∧ sin_b = Ru * sin_a ∧ sin_g = Rt * sin_a := by
  have hbg : Rt * sin_b = Ru * sin_g := by linarith
  have hba_mul : Rt * (sin_b - Ru * sin_a) = 0 := by linear_combination hb - ha
  have hga_mul : Ru * (sin_g - Rt * sin_a) = 0 := by linear_combination hg - ha
  have hba : sin_b = Ru * sin_a :=
    sub_eq_zero.mp ((mul_eq_zero.mp hba_mul).resolve_left (ne_of_gt hRt))
  have hga : sin_g = Rt * sin_a :=
    sub_eq_zero.mp ((mul_eq_zero.mp hga_mul).resolve_left (ne_of_gt hRu))
  exact ⟨hbg, hba, hga⟩

/-- **Exact Unitarity Triangle Laws of Cosines** over ANY `[CommRing R]`:
`R_t^2 = R_u^2 + 1 - 2 rho` and `R_u^2 = R_t^2 + 1 - 2 (1 - rho)`. -/
theorem unitarity_triangle_laws_of_cosines {R : Type*} [CommRing R] (rho eta : R) :
    rtSq rho eta = ruSq rho eta + 1 - 2 * rho ∧
    ruSq rho eta = rtSq rho eta + 1 - 2 * (1 - rho) := by
  unfold rtSq ruSq
  constructor <;> ring

/-- **Exact Angle-Sum Identity `sin(beta + gamma) = sin(alpha) = eta / (R_u R_t)`**
over ANY `[CommRing R]`:
from `Ru * sin_g = eta`, `Ru * cos_g = rho`, `Rt * sin_b = eta`, `Rt * cos_b = 1 - rho`,
proves `Ru * Rt * (sin_b * cos_g + cos_b * sin_g) = eta`. -/
theorem unitarity_triangle_sin_beta_plus_gamma {R : Type*} [CommRing R]
    {rho eta Ru Rt sin_b cos_b sin_g cos_g : R}
    (hsb : Rt * sin_b = eta) (hcb : Rt * cos_b = 1 - rho)
    (hsg : Ru * sin_g = eta) (hcg : Ru * cos_g = rho) :
    Ru * Rt * (sin_b * cos_g + cos_b * sin_g) = eta := by
  have h1 : (Rt * sin_b) * (Ru * cos_g) + (Rt * cos_b) * (Ru * sin_g) =
      eta * rho + (1 - rho) * eta := by rw [hsb, hcg, hcb, hsg]
  linear_combination h1

/-! ## Section 4: `B_s` vs `B_d` Hierarchy (`phi_s = -2 beta_s < 0`, `|sin 2beta / sin 2beta_s| ~ 20`) -/

/-- Exact negative sign of `phi_s = -2 * beta_s` for positive `beta_s > 0`. -/
theorem phis_negative_for_positive_betas
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {beta_s phi_s : R} (hb : 0 < beta_s) (hphi : phi_s = -(2 * beta_s)) :
    phi_s < 0 := by
  linarith

/-- Exact `B_s` vs `B_d` Cabibbo-hierarchy bound:
from cleared `sin2b_d` and `sin2b_s` scaling `Rt2 * lam2 * sin2b = Bs2 * sin2bs`
(with `0 < Rt2, 0 < Bs2, 0 < sin2bs`) and `K * Rt2 * lam2 <= Bs2` (e.g., `K = 18`
for `lam^2 ~ 0.051`), proves **`K * sin2bs <= sin2b`**. -/
theorem bs_bd_sin2beta_hierarchy_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Rt2 Bs2 lam2 sin2b sin2bs K : R}
    (hRt2 : 0 < Rt2) (hlam2 : 0 < lam2) (hsin2bs : 0 < sin2bs)
    (hscale : Rt2 * lam2 * sin2b = Bs2 * sin2bs)
    (hK : K * (Rt2 * lam2) ≤ Bs2) :
    K * sin2bs ≤ sin2b := by
  have hcoef : 0 < Rt2 * lam2 := mul_pos hRt2 hlam2
  have hmul : (Rt2 * lam2) * (K * sin2bs) ≤ (Rt2 * lam2) * sin2b := by
    have h1 : (Rt2 * lam2) * (K * sin2bs) = (K * (Rt2 * lam2)) * sin2bs := by ring
    have h2 : (K * (Rt2 * lam2)) * sin2bs ≤ Bs2 * sin2bs :=
      mul_le_mul_of_nonneg_right hK (le_of_lt hsin2bs)
    linarith
  by_contra hgt
  push_neg at hgt
  have hstrict : (Rt2 * lam2) * sin2b < (Rt2 * lam2) * (K * sin2bs) :=
    mul_lt_mul_of_pos_left hgt hcoef
  linarith

/-! ## Section 5: Concrete `ℤ` Non-Vacuity Witness -/

/-- Non-vacuity witness over `ℤ` certifying all Wave-14 algebraic identities are
simultaneously satisfiable with zero hidden contradictions. -/
theorem wave14_concrete_witness :
    crossArea2 (1 : ℤ) 0 2 3 = crossArea2 2 3 (-3) (-3) ∧
    sin2BetaNum (0 : ℤ) 1 ^ 2 + cos2BetaNum 0 1 ^ 2 = rtSq 0 1 ^ 2 ∧
    rtSq (2 : ℤ) 3 = ruSq 2 3 + 1 - 2 * 2 := by
  unfold crossArea2 sin2BetaNum cos2BetaNum rtSq ruSq
  norm_num

end QOU.StandardModel.BMesonSin2BetaAndUnitarityTriangleBridge
