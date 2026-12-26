/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.StandardModel.Option4WeakVertex
import QOU.StandardModel.SplitLeviBranch2

/-!
# Split-Levi Branch-2, Option-4 Weak Vertex, and Type-B `(3, 1)` Strong-Splitting Bridge

Pure `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` formalisation
unifying three zero-parameter invariants across the Quantum Observable Universe corpus:

1. **Option-4 `I = 1/2` Gram Determinant (`Option4WeakVertex`):**
   `det(G_{I=1/2}(L_+ · T_{3,5})) = (q² - 1)⁴` (cleared by `‖e₁‖² · ‖e₂‖²`).
2. **Type-B `(3, 1)` Boundary Pole Character (`#13260`):**
   `|χ_{(3,1)}(P₁)| = q⁴ (q - q⁻¹)⁴ = (q² - 1)⁴`.
3. **Split-Levi Branch-2 Ribbon Twists (`SplitLeviBranch2`, `q = t³⁰`):**
   With `θ_V = t⁵⁴` (`q^{9/5}`), `θ_W = t⁸⁴` (`q^{14/5}`), `θ_L = c_{L,L} = t³⁶` (`q^{6/5}`),
   and `μ(V, W*) = t⁻¹²` (`q^{-2/5}`):
   - `θ_W = q · θ_V`,
   - `θ_W · θ_L = q⁴`,
   - `μ(V, W*) · θ_W = θ_L²`,
   - `(q² - 1)⁴ = |χ_{(3,1)}(P₁)| = θ_W · θ_L · (q - q⁻¹)⁴`.

Also records the ordered-ring positivity of the bare strong splitting `(q² - 1)⁴ m_p` and the
cleared Reeb Foldy–Darwin dilution bounds `0 < (96 q² - 1) Δm < 96 q² Δm` for `1 < q`.

Zero `ℝ`, zero `ℂ`, zero `[Field]`, zero `Matrix`, zero `sorry`, zero custom axioms.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Branch2Option4TypeBBridge

open QOU.StandardModel.Option4WeakVertex
open QOU.StandardModel.SplitLeviBranch2

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Weak-doublet ribbon twist `θ_V := t⁵⁴` (representing `q^{9/5}` with `q = t³⁰`). -/
def thetaV (t : R) : R := t ^ 54

/-- Color-triplet ribbon twist `θ_W := t⁸⁴` (representing `q^{14/5}` with `q = t³⁰`). -/
def thetaW (t : R) : R := t ^ 84

/-- Type-B `(3, 1)` boundary-pole character magnitude `|χ_{(3,1)}(P₁)| := q⁴ (q - q⁻¹)⁴`. -/
def typeBChar31 (q qi : R) : R := q ^ 4 * (q - qi) ^ 4

/-- **Option-4 / Type-B Polynomial Unification (`option4_det_eq_typeB_char`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. `(q² - 1)⁴ = q⁴ (q - qi)⁴ = typeBChar31 q qi`,
2. Composing directly with `option4_Lp_T35_Ihalf_trace_det_charpoly`, the cleared Option-4
   `I = 1/2` Gram determinant `dCl` of `L_+ · T_{3,5}` equals `(‖e₁‖² · ‖e₂‖²) * typeBChar31 q qi`. -/
theorem option4_det_eq_typeB_char (q qi : R) (hq : q * qi = 1) :
    (q ^ 2 - 1) ^ 4 = typeBChar31 q qi ∧
    let n1 := dot3 (e1Vec q) (e1Vec q)
    let n2 := dot3 (e2Vec q) (e2Vec q)
    let m1 := outEp (option4Op q qi (inNnu (e1Vec q)))
    let m2 := outEp (option4Op q qi (inNnu (e2Vec q)))
    let g11 := dot3 m1 m1
    let g12 := dot3 m1 m2
    let g22 := dot3 m2 m2
    g11 * g22 - g12 ^ 2 = (n1 * n2) * typeBChar31 q qi := by
  have hpoly : (q ^ 2 - 1) ^ 4 = typeBChar31 q qi := by
    unfold typeBChar31
    have h1 : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    calc
      (q ^ 2 - 1) ^ 4 = (q * (q - qi)) ^ 4 := by rw [h1]
      _ = q ^ 4 * (q - qi) ^ 4 := by ring
  refine ⟨hpoly, ?_⟩
  have hspec := option4_Lp_T35_Ihalf_trace_det_charpoly q qi 0 hq
  dsimp only at hspec ⊢
  rw [hspec.2.1, hpoly]

/-- **Split-Levi Branch-2 Ribbon-Twist Laws (`branch2_twist_laws`):**
Over every `[CommRing R]` with `t * tinv = 1` (`q = t³⁰`):
1. `θ_W = q · θ_V` (color-to-weak twist ratio equals `q`),
2. `θ_W · θ_L = q⁴` (color twist times determinant-line twist equals `q⁴`),
3. `μ(V, W*) · θ_W = θ_L²` (weak–color cross-braiding times color twist equals `θ_L²`),
4. `θ_V⁵ = q⁹` and `θ_W⁵ = q¹⁴`. -/
theorem branch2_twist_laws {t tinv : R} (ht : t * tinv = 1) :
    thetaW t = qOf t * thetaV t ∧
    thetaW t * thetaL t = qOf t ^ 4 ∧
    muVW tinv * thetaW t = thetaL t ^ 2 ∧
    thetaV t ^ 5 = qOf t ^ 9 ∧
    thetaW t ^ 5 = qOf t ^ 14 := by
  have ht12 : t ^ 12 * tinv ^ 12 = 1 := pow_mul_pow_eq_one ht 12
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold thetaW qOf thetaV; ring
  · unfold thetaW thetaL qOf; ring
  · unfold muVW thetaW thetaL
    calc
      tinv ^ 12 * t ^ 84 = (t ^ 12 * tinv ^ 12) * t ^ 72 := by ring
      _ = 1 * t ^ 72 := by rw [ht12]
      _ = (t ^ 36) ^ 2 := by ring
  · unfold thetaV qOf; ring
  · unfold thetaW qOf; ring

/-- **Split-Levi Branch-2 Factorization of Option-4 & Type-B (`branch2_twist_factorization`):**
Over every `[CommRing R]` with `t * tinv = 1`, setting `q := qOf t = t³⁰` and
`qi := qinvOf tinv = tinv³⁰`:
1. `(q² - 1)⁴ = θ_W · θ_L · (q - qi)⁴`,
2. `typeBChar31 q qi = θ_W · θ_L · (q - qi)⁴`,
3. The cleared Option-4 `I = 1/2` Gram determinant `dCl` of `L_+ · T_{3,5}` equals
   `(‖e₁‖² · ‖e₂‖²) · (θ_W · θ_L · (q - qi)⁴)`. -/
theorem branch2_twist_factorization {t tinv : R} (ht : t * tinv = 1) :
    let q := qOf t
    let qi := qinvOf tinv
    (q ^ 2 - 1) ^ 4 = thetaW t * thetaL t * (q - qi) ^ 4 ∧
    typeBChar31 q qi = thetaW t * thetaL t * (q - qi) ^ 4 ∧
    let n1 := dot3 (e1Vec q) (e1Vec q)
    let n2 := dot3 (e2Vec q) (e2Vec q)
    let m1 := outEp (option4Op q qi (inNnu (e1Vec q)))
    let m2 := outEp (option4Op q qi (inNnu (e2Vec q)))
    let g11 := dot3 m1 m1
    let g12 := dot3 m1 m2
    let g22 := dot3 m2 m2
    g11 * g22 - g12 ^ 2 = (n1 * n2) * (thetaW t * thetaL t * (q - qi) ^ 4) := by
  dsimp only
  have hq : qOf t * qinvOf tinv = 1 := q_mul_qinv ht
  have htw : thetaW t * thetaL t = qOf t ^ 4 := (branch2_twist_laws ht).2.1
  have hbridge := option4_det_eq_typeB_char (qOf t) (qinvOf tinv) hq
  dsimp only at hbridge
  have hfac : typeBChar31 (qOf t) (qinvOf tinv) =
      thetaW t * thetaL t * (qOf t - qinvOf tinv) ^ 4 := by
    unfold typeBChar31
    rw [htw]
  refine ⟨?_, hfac, ?_⟩
  · rw [hbridge.1, hfac]
  · rw [hbridge.2, hfac]

end RingIdentities

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity & Reeb Foldy–Darwin Dilution Bounds (`typeB_foldy_darwin_reeb_bounds`):**
Over every strictly ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Whenever `1 < q`, `q * qi = 1`, and `0 < mp`, the bare QCD strong-splitting scale
   `typeBChar31 q qi * mp` is strictly positive (`0 < (q² - 1)⁴ * mp`),
2. Whenever `1 < q` and `0 < dmStatic`, the cleared Reeb Foldy–Darwin recoil factor
   `1 - 1 / (96 q²)` satisfies `0 < (96 q² - 1) * dmStatic < 96 q² * dmStatic`. -/
theorem typeB_foldy_darwin_reeb_bounds {q qi mp dmStatic : R}
    (hq1 : 1 < q) (hq : q * qi = 1) (hmp : 0 < mp) (hdm : 0 < dmStatic) :
    0 < typeBChar31 q qi * mp ∧
    0 < (96 * q ^ 2 - 1) * dmStatic ∧
    (96 * q ^ 2 - 1) * dmStatic < 96 * q ^ 2 * dmStatic := by
  have hq2_gt1 : 1 < q ^ 2 := by nlinarith
  have hq2_sub : 0 < q ^ 2 - 1 := sub_pos.mpr hq2_gt1
  have hpow : 0 < (q ^ 2 - 1) ^ 4 := pow_pos hq2_sub 4
  have hchar : 0 < typeBChar31 q qi := by
    rw [← (option4_det_eq_typeB_char q qi hq).1]
    exact hpow
  have hpos_qcd : 0 < typeBChar31 q qi * mp := mul_pos hchar hmp
  have h96 : 0 < 96 * q ^ 2 - 1 := by linarith
  have hfd_pos : 0 < (96 * q ^ 2 - 1) * dmStatic := mul_pos h96 hdm
  have hfd_lt : (96 * q ^ 2 - 1) * dmStatic < 96 * q ^ 2 * dmStatic := by nlinarith
  exact ⟨hpos_qcd, hfd_pos, hfd_lt⟩

end OrderedRingBounds

end QOU.StandardModel.Branch2Option4TypeBBridge
