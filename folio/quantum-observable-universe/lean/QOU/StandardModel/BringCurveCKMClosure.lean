/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.PreTranscription.T2HeckeEigenvalues
import QOU.StandardModel.BringCurveCKMHierarchy
import QOU.StandardModel.ComplexSkewCayleyJarlskog

/-!
# Bring-Curve & Ribbon-Framed Hecke CKM Closure (`|V_{ud}|`, `|V_{us}|`, `J_{CP}`) — Wave 15

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
zero `Field`, zero `Matrix`, zero `Module`, zero `ℝ`/`ℂ`/`ℚ`, zero `Classical`, zero `sorry`,
zero custom axioms) formalization closing the remaining `~4.5%` Gap-#6 Cabibbo deficit after
Wave 14 (`QOU.StandardModel.BringCurveCKMHierarchy`) with zero fitted parameters and zero
Selected `N40`:

1. **Ribbon-Framed (`T_+ = v σ`) & Asymmetric Iwahori–Hecke (`(T - q)(T + 1) = 0`) Generators (`§1`):**
   - From the corpus symmetric Hecke relation `(σ - q)(σ + q⁻¹) = 0` (`q = v²`, `q⁻¹ = v⁻²`,
     `v · v⁻¹ = 1`, `QOU.PreTranscription.T2HeckeEigenvalues.IsHecke`), proves that the positively
     ribbon-framed generator `T_+ = v σ` (carrying the ribbon twist ratio
     `Θ_Hecke / Θ_R = q² / q^{3/2} = v = q^{1/2}` of `rem:sqrt-q-ribbon-structure`) satisfies
     `(T_+ - v³)(T_+ + v⁻¹) = 0` and `T_+² = (v h) T_+ + q`, with ribbon skein parameter
     `h_+ = v h = v³ - v⁻¹`.
   - Compares `h_+ = v h` directly against the standard asymmetric Iwahori–Hecke generator
     `(T_IH - q)(T_IH + 1) = 0` (`T_IH² = (q - 1) T_IH + q`, cleared step numerator
     `h_IH = 2 (q - 1)`):
     * **Exact Unframed-to-Ribbon Lift:** `v h - h = (v - 1) h > 0` for all `1 < v`.
     * **Exact Unframed-to-Iwahori Lift:** `2 (q - 1) - h = [2]_q - 2 = (v - v⁻¹)² > 0` for all
       `1 < v`.
     * **Exact Third-Order Bridge (`ribbon_vs_asym_third_order_bridge`):**
       `v (v h - 2 (q - 1)) = (v - 1)³ (v + 1)` and `2 (v h) = (v + v⁻¹) · 2 (q - 1)`, proving
       that ribbon-framed symmetric Hecke and asymmetric Iwahori–Hecke agree to `O((v - 1)³)`
       (differing solely by the half-angle quantum-dimension ratio `[2]_v / 2 = (v + v⁻¹) / 2`).

2. **Unconditional Positivity of the Ribbon-Framed Step Determinant (`§2`):**
   - Whereas Wave 14's unframed Jucys–Murphy `H_5(q)` determinant factor `q ([2]_q - 2 h) = 3 - q²`
     required `q² < 3`, proves the exact cleared ribbon-framed identity
     `v² (v [2]_q - 2 h) = v⁵ - 2 v⁴ + v + 2` and its **global integer sum-of-squares certificate**:
     `64 (v⁵ - 2 v⁴ + v + 2) = 64 v (v² - v - 1)² + 16 v (2 v - 3)² + (8 v - 9)² + 47`.
   - **Unconditional Positivity (`ribbon_step_det_unconditionally_pos`):**
     For **every** `0 < v` (`v · v⁻¹ = 1`, zero upper bound on `q = v²`), proves constructively
     `0 < v [2]_q - 2 h` (forcing `a_d c_u > a_u c_d` and hence all three PDG unitarity-asymmetry
     signs `|V_{td}| > |V_{ub}|`, `|V_{us}| > |V_{cd}|`, `|V_{cb}| > |V_{ts}|`).
   - Also proves step-determinant positivity for the asymmetric Iwahori–Hecke step
     (`q² ((q - 1)[2]_q - h²) = (q - 1)(2 - (q - 1)²) > 0` for `1 < q`, `(q - 1)² < 2`) and for
     the non-`N40` chiral `P7` step `a_d = 1 / (3 [3]_q)` (`[2]_q² - 6 [3]_q h² > 0` for `5 h² ≤ 1`).

3. **Three-Stage Monotone Cabibbo-Lift & Row-1 Unitarity Closure (`§3`):**
   - **Stage 0 → Stage 1 (`cayley_exceeds_collision_weight_denom`):**
     `(1 + 4 a²) - (1 + a²)² = a² (2 - a²) > 0` for `0 < a² < 2`, proving the `SU(3)` skew-Cayley
     denominator strictly lifts `|V_{us}|²` above the `2 × 2` collision-weight baseline.
   - **Exact Row-1 Unitarity (`hodge_two_sector_row1_unitarity`):**
     `|V₁₁|² + |V₁₂|² + |V₁₃|² = ((1 + a_u² + c_u²)(1 + a_d² + c_d²))²` on `ckmHodgeTwoSector`.
   - **Master Cabibbo-Lift Factorization (`cabibbo_lift_exact_factorization`):**
     For any `(a_u, a_d, a_d')`, proves that lifting `a_d ↦ a_d'` strictly increases `|V_{us}|²`
     and simultaneously lowers `|V_{ud}|²` by the **exact same cleared polynomial**:
     `4 ((a_d')² - a_d²)(1 - a_d² (a_d')²)(1 - 6 a_u² + a_u⁴) > 0` (covering both Stage 1 → Stage 2
     up-sector quadrature `0 → a_u` and Stage 2 → Stage 3 ribbon-framing `a_d → v a_d`).

4. **Exact `V₃₁ - V₁₃` Vector Factorization & Boundary Jarlskog Plaquettes (`§4–§5`):**
   - Proves on the full 4-parameter `ckmHodgeTwoSector` manifold that `V₃₁ - V₁₃` factors linearly
     through `stepDet = a_d c_u - a_u c_d`:
     `Re(V₃₁ - V₁₃) = -4 stepDet (a_d a_u + c_d c_u)`, `Im(V₃₁ - V₁₃) = -4 stepDet`,
     `|V₃₁ - V₁₃|² = 16 stepDet² (1 + (a_d a_u + c_d c_u)²)`.
   - Proves exact closed-form cleared Jarlskog plaquettes and positivity at both `2–3` sector
     boundaries (`c_d = 0` and `c_u = 0`), subblock equality `J₁₁₂₂ = J₁₂₂₃` on the full
     4-parameter manifold, and concrete `ℤ` non-vacuity witnesses for every major theorem.
-/

set_option autoImplicit false

namespace QOU
namespace StandardModel
namespace BringCurveCKMClosure

open QOU.PreTranscription.T2HeckeEigenvalues
open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.BringCurveCKMHierarchy

/-! ## §1. Ribbon-Framed & Asymmetric Iwahori–Hecke Generators over `[CommRing R]` -/

section RibbonAndAsymHecke

variable {R E : Type*}

/-- Positively ribbon-framed Hecke relation `(T - v³)(T + v⁻¹) = 0` for `T = v σ` carrying
the ribbon twist ratio `Θ_Hecke / Θ_R = q² / q^{3/2} = v` (`v² = q`, `v · vi = 1`). -/
def IsRibbonHecke [CommRing R] [Ring E] [Algebra R E] (v vi : R) (T : E) : Prop :=
  (T - algebraMap R E (v ^ 3)) * (T + algebraMap R E vi) = 0

/-- Standard asymmetric Iwahori–Hecke relation `(T - q)(T + 1) = 0` (`T² = (q - 1) T + q`). -/
def IsAsymIwahoriHecke [CommRing R] [Ring E] [Algebra R E] (q : R) (T : E) : Prop :=
  (T - algebraMap R E q) * (T + 1) = 0

/-- Ribbon-framed Hecke skein parameter `h_+ = v · (q - q⁻¹) = v · h(v², vi²)`. -/
def ribbonSkeinH [CommRing R] (v vi : R) : R :=
  v * qHeckeH (v ^ 2) (vi ^ 2)

/-- Cleared asymmetric Iwahori–Hecke `1–2` step numerator `2 (q - 1) = 2 (v² - 1)`. -/
def asymIwahoriSkeinH [CommRing R] (v : R) : R :=
  2 * (v ^ 2 - 1)

/-- Lifting the corpus symmetric Hecke generator `σ` (`(σ - q)(σ + q⁻¹) = 0`, `q = v²`) by the
ribbon framing unit `v` produces `T_+ = v σ` satisfying both `(T_+ - v³)(T_+ + v⁻¹) = 0` and
the quadratic skein relation `T_+² = (v h) T_+ + v²`. -/
theorem ribbon_hecke_of_symmetric [CommRing R] [Ring E] [Algebra R E]
    (v vi : R) (hv : v * vi = 1) (σ : E) (hσ : IsHecke (v ^ 2) (vi ^ 2) σ) :
    let T := algebraMap R E v * σ
    IsRibbonHecke v vi T ∧
      T * T = algebraMap R E (ribbonSkeinH v vi) * T + algebraMap R E (v ^ 2) := by
  intro T
  have hq : v ^ 2 * vi ^ 2 = 1 := by
    calc
      v ^ 2 * vi ^ 2 = (v * vi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hv]
      _ = 1 := by ring
  have hsq : σ * σ = algebraMap R E (v ^ 2 - vi ^ 2) * σ + 1 := sq_eq hq hσ
  have hv_comm : σ * algebraMap R E v = algebraMap R E v * σ := (Algebra.commutes v σ).symm
  have hTsq : T * T = algebraMap R E (ribbonSkeinH v vi) * T + algebraMap R E (v ^ 2) := by
    dsimp only [T, ribbonSkeinH, qHeckeH]
    calc
      algebraMap R E v * σ * (algebraMap R E v * σ)
          = algebraMap R E v * (σ * algebraMap R E v) * σ := by simp only [mul_assoc]
      _ = algebraMap R E v * (algebraMap R E v * σ) * σ := by rw [hv_comm]
      _ = (algebraMap R E v * algebraMap R E v) * (σ * σ) := by simp only [mul_assoc]
      _ = (algebraMap R E v * algebraMap R E v) * (algebraMap R E (v ^ 2 - vi ^ 2) * σ + 1) := by
            rw [hsq]
      _ = algebraMap R E (v * (v ^ 2 - vi ^ 2)) * (algebraMap R E v * σ) +
            algebraMap R E (v ^ 2) := by
            have hc1 : algebraMap R E (v ^ 2 - vi ^ 2) * algebraMap R E v =
                algebraMap R E v * algebraMap R E (v ^ 2 - vi ^ 2) := by
              rw [← map_mul, ← map_mul, mul_comm]
            have hc2 : algebraMap R E v * (algebraMap R E (v ^ 2 - vi ^ 2) * σ) =
                algebraMap R E (v ^ 2 - vi ^ 2) * (algebraMap R E v * σ) := by
              rw [← mul_assoc, ← hc1, mul_assoc]
            rw [mul_add, mul_one]
            congr 1
            · rw [map_mul]
              calc
                algebraMap R E v * algebraMap R E v * (algebraMap R E (v ^ 2 - vi ^ 2) * σ)
                    = algebraMap R E v * (algebraMap R E v * (algebraMap R E (v ^ 2 - vi ^ 2) * σ)) := by
                      rw [mul_assoc]
                _ = algebraMap R E v * (algebraMap R E (v ^ 2 - vi ^ 2) * (algebraMap R E v * σ)) := by
                      rw [hc2]
                _ = algebraMap R E v * algebraMap R E (v ^ 2 - vi ^ 2) * (algebraMap R E v * σ) := by
                      rw [← mul_assoc]
            · rw [← map_mul, ← pow_two]
  refine ⟨?_, hTsq⟩
  unfold IsRibbonHecke
  have hdiff : algebraMap R E (v ^ 3) - algebraMap R E vi = algebraMap R E (ribbonSkeinH v vi) := by
    rw [← map_sub]
    congr 1
    unfold ribbonSkeinH qHeckeH
    calc
      v ^ 3 - vi = v ^ 3 - (v * vi) * vi := by rw [hv]; ring
      _ = v * (v ^ 2 - vi ^ 2) := by ring
  have hprod : algebraMap R E (v ^ 3) * algebraMap R E vi = algebraMap R E (v ^ 2) := by
    rw [← map_mul]
    congr 1
    calc
      v ^ 3 * vi = v ^ 2 * (v * vi) := by ring
      _ = v ^ 2 * 1 := by rw [hv]
      _ = v ^ 2 := by ring
  have hcomm_vi : T * algebraMap R E vi = algebraMap R E vi * T := (Algebra.commutes vi T).symm
  calc
    (T - algebraMap R E (v ^ 3)) * (T + algebraMap R E vi)
        = T * T + T * algebraMap R E vi - algebraMap R E (v ^ 3) * T -
            algebraMap R E (v ^ 3) * algebraMap R E vi := by
          rw [sub_mul, mul_add, mul_add]; abel
    _ = (algebraMap R E (ribbonSkeinH v vi) * T + algebraMap R E (v ^ 2)) +
          algebraMap R E vi * T - algebraMap R E (v ^ 3) * T - algebraMap R E (v ^ 2) := by
          rw [hTsq, hcomm_vi, hprod]
    _ = (algebraMap R E (ribbonSkeinH v vi) + algebraMap R E vi - algebraMap R E (v ^ 3)) * T := by
          rw [sub_mul, add_mul]; abel
    _ = (algebraMap R E (v ^ 3) - algebraMap R E vi + algebraMap R E vi -
          algebraMap R E (v ^ 3)) * T := by
          rw [← hdiff]
    _ = 0 := by
          have h0 : algebraMap R E (v ^ 3) - algebraMap R E vi + algebraMap R E vi -
              algebraMap R E (v ^ 3) = 0 := by abel
          rw [h0, zero_mul]

/-- Quadratic skein relation for the asymmetric Iwahori–Hecke generator `(T - q)(T + 1) = 0`:
`T² = (q - 1) T + q`. -/
theorem asym_iwahori_hecke_sq [CommRing R] [Ring E] [Algebra R E] (q : R) (T : E)
    (hT : IsAsymIwahoriHecke q T) :
    T * T = algebraMap R E (q - 1) * T + algebraMap R E q := by
  unfold IsAsymIwahoriHecke at hT
  have hx : (T - algebraMap R E q) * (T + 1) = T * T + T - algebraMap R E q * T - algebraMap R E q := by
    rw [sub_mul, mul_add, mul_add, mul_one, mul_one]; abel
  rw [hx] at hT
  rw [map_sub, map_one, sub_mul, one_mul]
  rw [← sub_eq_zero]
  have hy : T * T - (algebraMap R E q * T - T + algebraMap R E q) =
      T * T + T - algebraMap R E q * T - algebraMap R E q := by abel
  rw [hy, hT]

/-- Exact ribbon twist ratio `Θ_Hecke · Θ_R⁻¹ = q² · q^{-3/2} = v⁴ · v⁻³ = v` (`v · vi = 1`). -/
theorem ribbon_twist_ratio_eq_v [CommRing R] (v vi : R) (hv : v * vi = 1) :
    v ^ 4 * vi ^ 3 = v := by
  calc
    v ^ 4 * vi ^ 3 = v * (v * vi) ^ 3 := by ring
    _ = v * 1 ^ 3 := by rw [hv]
    _ = v := by ring

/-- Exact Laurent expansion `ribbonSkeinH v vi = v³ - vi` whenever `v · vi = 1`. -/
theorem ribbon_skein_expansion [CommRing R] (v vi : R) (hv : v * vi = 1) :
    ribbonSkeinH v vi = v ^ 3 - vi := by
  unfold ribbonSkeinH qHeckeH
  calc
    v * (v ^ 2 - vi ^ 2) = v ^ 3 - (v * vi) * vi := by ring
    _ = v ^ 3 - 1 * vi := by rw [hv]
    _ = v ^ 3 - vi := by ring

/-- Exact lift of ribbon-framed skein parameter over unframed symmetric Hecke:
`h_+ - h = (v - 1) h`. -/
theorem ribbon_vs_unframed_lift [CommRing R] (v vi : R) :
    ribbonSkeinH v vi - qHeckeH (v ^ 2) (vi ^ 2) = (v - 1) * qHeckeH (v ^ 2) (vi ^ 2) := by
  unfold ribbonSkeinH qHeckeH
  ring

/-- For every `1 < v` (`v · vi = 1`), the ribbon-framed skein parameter strictly exceeds the
unframed symmetric Hecke parameter (`h < v h`). -/
theorem ribbon_strictly_exceeds_unframed [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi : R) (hv : v * vi = 1) (hv1 : 1 < v) :
    qHeckeH (v ^ 2) (vi ^ 2) < ribbonSkeinH v vi := by
  have hvi_pos : 0 < vi := pos_of_mul_pos_right (by rw [hv]; exact zero_lt_one) (by linarith)
  have hvi_lt1 : vi < 1 := by
    have h1 : v * vi < v * 1 := by rw [hv, mul_one]; exact hv1
    exact lt_of_mul_lt_mul_left h1 (by linarith)
  have hh_pos : 0 < qHeckeH (v ^ 2) (vi ^ 2) := by
    unfold qHeckeH
    have hv2 : 1 < v ^ 2 := by nlinarith
    have hvi2 : vi ^ 2 < 1 := by nlinarith
    linarith
  have hdiff := ribbon_vs_unframed_lift v vi
  have hvm1 : 0 < v - 1 := sub_pos.mpr hv1
  have hpos : 0 < (v - 1) * qHeckeH (v ^ 2) (vi ^ 2) := mul_pos hvm1 hh_pos
  linarith

/-- Exact lift of the asymmetric Iwahori–Hecke numerator `2 (q - 1)` over unframed `h`:
`2 (q - 1) - h = [2]_q - 2 = (v - vi)²`. -/
theorem asym_vs_unframed_lift [CommRing R] (v vi : R) (hv : v * vi = 1) :
    asymIwahoriSkeinH v - qHeckeH (v ^ 2) (vi ^ 2) = qInt2 (v ^ 2) (vi ^ 2) - 2 ∧
    qInt2 (v ^ 2) (vi ^ 2) - 2 = (v - vi) ^ 2 := by
  refine ⟨?_, ?_⟩
  · unfold asymIwahoriSkeinH qHeckeH qInt2; ring
  · unfold qInt2
    calc
      v ^ 2 + vi ^ 2 - 2 = v ^ 2 + vi ^ 2 - 2 * (v * vi) := by rw [hv]; ring
      _ = (v - vi) ^ 2 := by ring

/-- For every `1 < v` (`v · vi = 1`), the asymmetric Iwahori–Hecke numerator strictly exceeds
the unframed symmetric Hecke parameter (`h < 2 (q - 1)`). -/
theorem asym_strictly_exceeds_unframed [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi : R) (hv : v * vi = 1) (hv1 : 1 < v) :
    qHeckeH (v ^ 2) (vi ^ 2) < asymIwahoriSkeinH v := by
  have hvi_lt1 : vi < 1 := by
    have h1 : v * vi < v * 1 := by rw [hv, mul_one]; exact hv1
    exact lt_of_mul_lt_mul_left h1 (by linarith)
  have hne : v - vi ≠ 0 := by linarith
  have hsq : 0 < (v - vi) ^ 2 := sq_pos_of_ne_zero hne
  obtain ⟨h1, h2⟩ := asym_vs_unframed_lift v vi hv
  linarith

/-- **Third-Order Bridge Between Ribbon-Framed & Asymmetric Iwahori–Hecke (`O((v - 1)³)`):**
Proves `v (ribbonSkeinH v vi - asymIwahoriSkeinH v) = (v - 1)³ (v + 1)` and
`2 · ribbonSkeinH v vi = (v + vi) · asymIwahoriSkeinH v`, showing that the two mechanisms agree
to third order in `(v - 1)` and differ strictly by the half-angle quantum-dimension ratio
`[2]_v / 2 = (v + vi) / 2`. -/
theorem ribbon_vs_asym_third_order_bridge [CommRing R] (v vi : R) (hv : v * vi = 1) :
    v * (ribbonSkeinH v vi - asymIwahoriSkeinH v) = (v - 1) ^ 3 * (v + 1) ∧
    2 * ribbonSkeinH v vi = (v + vi) * asymIwahoriSkeinH v := by
  have hexp := ribbon_skein_expansion v vi hv
  refine ⟨?_, ?_⟩
  · rw [hexp]
    unfold asymIwahoriSkeinH
    calc
      v * (v ^ 3 - vi - 2 * (v ^ 2 - 1)) = v ^ 4 - 2 * v ^ 3 + 2 * v - v * vi := by ring
      _ = v ^ 4 - 2 * v ^ 3 + 2 * v - 1 := by rw [hv]
      _ = (v - 1) ^ 3 * (v + 1) := by ring
  · rw [hexp]
    unfold asymIwahoriSkeinH
    calc
      2 * (v ^ 3 - vi) = 2 * v ^ 3 - 2 * vi + 2 * (v * vi - 1) * v := by rw [hv]; ring
      _ = (v + vi) * (2 * (v ^ 2 - 1)) := by ring

/-- Strict ordering `h < 2 (q - 1) < v h` for every `1 < v` (`v · vi = 1`). -/
theorem skein_hierarchy_chain [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi : R) (hv : v * vi = 1) (hv1 : 1 < v) :
    qHeckeH (v ^ 2) (vi ^ 2) < asymIwahoriSkeinH v ∧
    asymIwahoriSkeinH v < ribbonSkeinH v vi := by
  refine ⟨asym_strictly_exceeds_unframed v vi hv hv1, ?_⟩
  have hbr := (ribbon_vs_asym_third_order_bridge v vi hv).1
  have hvm1 : 0 < v - 1 := sub_pos.mpr hv1
  have hvp1 : 0 < v + 1 := by linarith
  have hprod : 0 < v * (ribbonSkeinH v vi - asymIwahoriSkeinH v) := by
    rw [hbr]
    positivity
  have hsub : 0 < ribbonSkeinH v vi - asymIwahoriSkeinH v :=
    pos_of_mul_pos_right hprod (by linarith)
  linarith

end RibbonAndAsymHecke

/-! ## §2. Unconditional Positivity of the Ribbon-Framed Step Determinant (`∀ 0 < v`) -/

section UnconditionalStepDet

variable {R : Type*}

/-- Cleared ribbon-framed Jucys–Murphy `H_5(q)` step-determinant factor identity:
for `(a_d, a_u, c_u, c_d) = (v h/[2]_q, h/([2]_q [3]_q), h/(2 [2]_q [3]_q), (h/[2]_q)²)`,
`a_d c_u - a_u c_d` carries the factor `v [2]_q - 2 h`, and
`v² (v [2]_q - 2 h) = v⁵ - 2 v⁴ + v + 2`. -/
theorem ribbon_step_det_factor_identity [CommRing R] (v vi : R) (hv : v * vi = 1) :
    v ^ 2 * (v * qInt2 (v ^ 2) (vi ^ 2) - 2 * qHeckeH (v ^ 2) (vi ^ 2)) =
      v ^ 5 - 2 * v ^ 4 + v + 2 := by
  unfold qInt2 qHeckeH
  have hv2 : v ^ 2 * vi ^ 2 = 1 := by
    calc
      v ^ 2 * vi ^ 2 = (v * vi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hv]
      _ = 1 := by ring
  calc
    v ^ 2 * (v * (v ^ 2 + vi ^ 2) - 2 * (v ^ 2 - vi ^ 2))
        = v ^ 5 - 2 * v ^ 4 + v * (v ^ 2 * vi ^ 2) + 2 * (v ^ 2 * vi ^ 2) := by ring
    _ = v ^ 5 - 2 * v ^ 4 + v * 1 + 2 * 1 := by rw [hv2]
    _ = v ^ 5 - 2 * v ^ 4 + v + 2 := by ring

/-- **Exact Global Integer Sum-of-Squares Certificate:**
`64 (v⁵ - 2 v⁴ + v + 2) = 64 v (v² - v - 1)² + 16 v (2 v - 3)² + (8 v - 9)² + 47`,
holding identically in every commutative ring `[CommRing R]`. -/
theorem ribbon_step_det_global_sos [CommRing R] (v : R) :
    64 * (v ^ 5 - 2 * v ^ 4 + v + 2) =
      64 * v * (v ^ 2 - v - 1) ^ 2 + 16 * v * (2 * v - 3) ^ 2 + (8 * v - 9) ^ 2 + 47 := by
  ring

/-- **Unconditional Positivity of the Ribbon-Framed Step Determinant (`∀ 0 < v`, Zero Upper Bound):**
Unlike Wave 14's unframed factor `3 - q²` (which required `q² < 3`), ribbon framing `a_d ↦ v a_d`
forces `0 < v [2]_q - 2 h` (hence `a_d c_u > a_u c_d` and all three PDG unitarity-asymmetry signs
`|V_{td}| > |V_{ub}|`, `|V_{us}| > |V_{cd}|`, `|V_{cb}| > |V_{ts}|`) for **every** `0 < v`
(`v · vi = 1`) in any strictly ordered commutative ring, proved constructively without `Classical`. -/
theorem ribbon_step_det_unconditionally_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi : R) (hv : v * vi = 1) (hvpos : 0 < v) :
    0 < v * qInt2 (v ^ 2) (vi ^ 2) - 2 * qHeckeH (v ^ 2) (vi ^ 2) := by
  have hid := ribbon_step_det_factor_identity v vi hv
  have hsos := ribbon_step_det_global_sos v
  have h64_pos : 0 < 64 * (v ^ 5 - 2 * v ^ 4 + v + 2) := by
    rw [hsos]
    have t1 : 0 ≤ 64 * v * (v ^ 2 - v - 1) ^ 2 := by positivity
    have t2 : 0 ≤ 16 * v * (2 * v - 3) ^ 2 := by positivity
    have t3 : 0 ≤ (8 * v - 9) ^ 2 := sq_nonneg (8 * v - 9)
    linarith
  have hpoly_pos : 0 < v ^ 5 - 2 * v ^ 4 + v + 2 :=
    pos_of_mul_pos_right h64_pos (by norm_num)
  have hv2_nonneg : 0 ≤ v ^ 2 := sq_nonneg v
  rw [← hid] at hpoly_pos
  exact pos_of_mul_pos_right hpoly_pos hv2_nonneg

/-- Ribbon framing strictly strengthens the physical step-determinant factor relative to Wave 14
for every `1 < v` (`v · vi = 1`). -/
theorem ribbon_step_det_strictly_exceeds_unframed
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v vi : R) (hv : v * vi = 1) (hv1 : 1 < v) :
    qInt2 (v ^ 2) (vi ^ 2) - 2 * qHeckeH (v ^ 2) (vi ^ 2) <
      v * qInt2 (v ^ 2) (vi ^ 2) - 2 * qHeckeH (v ^ 2) (vi ^ 2) := by
  have hq : v ^ 2 * vi ^ 2 = 1 := by
    calc
      v ^ 2 * vi ^ 2 = (v * vi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hv]
      _ = 1 := by ring
  have h2ge : 2 ≤ qInt2 (v ^ 2) (vi ^ 2) := qInt2_ge_two (v ^ 2) (vi ^ 2) hq (by nlinarith)
  have hdiff : (v * qInt2 (v ^ 2) (vi ^ 2) - 2 * qHeckeH (v ^ 2) (vi ^ 2)) -
      (qInt2 (v ^ 2) (vi ^ 2) - 2 * qHeckeH (v ^ 2) (vi ^ 2)) =
      (v - 1) * qInt2 (v ^ 2) (vi ^ 2) := by ring
  have hpos : 0 < (v - 1) * qInt2 (v ^ 2) (vi ^ 2) := by nlinarith
  linarith

/-- Cleared step-determinant factor identity for the asymmetric Iwahori–Hecke step
`a_d = 2 (q - 1) / [2]_q`: `q² ((q - 1)[2]_q - h²) = (q - 1)(2 - (q - 1)²)`. -/
theorem asym_step_det_factor_identity [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q ^ 2 * ((q - 1) * qInt2 q qi - (qHeckeH q qi) ^ 2) = (q - 1) * (2 - (q - 1) ^ 2) := by
  unfold qInt2 qHeckeH
  calc
    q ^ 2 * ((q - 1) * (q + qi) - (q - qi) ^ 2)
        = (q - 1) * (q ^ 3 + q * (q * qi)) - (q ^ 2 - q * qi) ^ 2 := by ring
    _ = (q - 1) * (q ^ 3 + q * 1) - (q ^ 2 - 1) ^ 2 := by rw [hq]
    _ = (q - 1) * (2 - (q - 1) ^ 2) := by ring

/-- Positivity of the asymmetric Iwahori–Hecke step determinant for every `1 < q` with
`(q - 1)² < 2` (i.e. `1 < q < 1 + √2`, comfortably including physical `q_0 ≈ 1.11`). -/
theorem asym_step_det_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) (hqbound : (q - 1) ^ 2 < 2) :
    0 < (q - 1) * qInt2 q qi - (qHeckeH q qi) ^ 2 := by
  have hid := asym_step_det_factor_identity q qi hq
  have hrhs : 0 < (q - 1) * (2 - (q - 1) ^ 2) := mul_pos (sub_pos.mpr hq1) (sub_pos.mpr hqbound)
  rw [← hid] at hrhs
  exact pos_of_mul_pos_right hrhs (sq_nonneg q)

/-- Exact `[3]_q = 3 + h²` and `[2]_q² = 4 + h²` identities (`q · qi = 1`) used in the non-`N40`
chiral `P7` step-determinant positivity bound. -/
theorem qInt2_sq_and_qInt3_from_h [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (qInt2 q qi) ^ 2 = 4 + (qHeckeH q qi) ^ 2 ∧
    qInt3 q qi = 3 + (qHeckeH q qi) ^ 2 := by
  refine ⟨?_, ?_⟩
  · unfold qInt2 qHeckeH
    calc
      (q + qi) ^ 2 = 4 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 4 * 1 + (q - qi) ^ 2 := by rw [hq]
      _ = 4 + (q - qi) ^ 2 := by ring
  · unfold qInt3 qHeckeH
    calc
      q ^ 2 + 1 + qi ^ 2 = 1 + 2 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 1 + 2 * 1 + (q - qi) ^ 2 := by rw [hq]
      _ = 3 + (q - qi) ^ 2 := by ring

/-- Positivity of the cleared step determinant `[2]_q² - 6 [3]_q h² > 0` for the non-`N40`
chiral `P7` (`m_s / m̂ = 3 [3]_q²`, `a_d = 1 / (3 [3]_q)`) step whenever `5 h² ≤ 1`
(including physical `q_0 ≈ 1.11`, where `5 h_0² ≈ 0.219 ≤ 1`). -/
theorem p7_chiral_non_n40_step_det_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hh5 : 5 * (qHeckeH q qi) ^ 2 ≤ 1) :
    0 < (qInt2 q qi) ^ 2 - 6 * qInt3 q qi * (qHeckeH q qi) ^ 2 := by
  obtain ⟨h2sq, h3eq⟩ := qInt2_sq_and_qInt3_from_h q qi hq
  rw [h2sq, h3eq]
  set x := (qHeckeH q qi) ^ 2
  have hx_nn : 0 ≤ x := sq_nonneg (qHeckeH q qi)
  have hclean : 25 * (4 + x - 6 * (3 + x) * x) =
      9 + 85 * (1 - 5 * x) + 6 * (1 - 5 * x) * (1 + 5 * x) := by
    ring
  have h15 : 0 ≤ 1 - 5 * x := sub_nonneg.mpr hh5
  have h1p5 : 0 ≤ 1 + 5 * x := by linarith
  have hpos25 : 0 < 25 * (4 + x - 6 * (3 + x) * x) := by
    rw [hclean]
    have t1 : 0 ≤ 85 * (1 - 5 * x) := by positivity
    have t2 : 0 ≤ 6 * (1 - 5 * x) * (1 + 5 * x) := by positivity
    linarith
  exact pos_of_mul_pos_right hpos25 (by norm_num)

end UnconditionalStepDet

/-! ## §3. Three-Stage Monotone Cabibbo-Lift & Row-1 Unitarity Closure -/

section MonotoneCabibboLift

variable {R : Type*}

/-- **Stage 0 → Stage 1 (`SU(3)` Skew-Cayley vs `2 × 2` Collision-Weight Baseline):**
Proves `(1 + 4 a²) - (1 + a²)² = a² (2 - a²)`, so on the physical small-step domain `0 < a² < 2`
the cleared skew-Cayley Cabibbo modulus strictly exceeds the `2 × 2` collision-weight baseline:
`4 a² (1 + a²)² < 4 a² (1 + 4 a²)`. -/
theorem cayley_exceeds_collision_weight_denom [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a : R) (ha0 : a ≠ 0) (ha2 : a ^ 2 < 2) :
    (1 + 4 * a ^ 2) - (1 + a ^ 2) ^ 2 = a ^ 2 * (2 - a ^ 2) ∧
    4 * a ^ 2 * (1 + a ^ 2) ^ 2 < 4 * a ^ 2 * (1 + 4 * a ^ 2) := by
  have hid : (1 + 4 * a ^ 2) - (1 + a ^ 2) ^ 2 = a ^ 2 * (2 - a ^ 2) := by ring
  refine ⟨hid, ?_⟩
  have hsq : 0 < a ^ 2 := sq_pos_of_ne_zero ha0
  have h2m : 0 < 2 - a ^ 2 := sub_pos.mpr ha2
  have hdiff : 4 * a ^ 2 * (1 + 4 * a ^ 2) - 4 * a ^ 2 * (1 + a ^ 2) ^ 2 =
      4 * a ^ 2 * (a ^ 2 * (2 - a ^ 2)) := by ring
  have hpos : 0 < 4 * a ^ 2 * (a ^ 2 * (2 - a ^ 2)) := by positivity
  linarith

/-- **Exact Cleared Row-1 Unitarity on `ckmHodgeTwoSector`:**
`|V₁₁|² + |V₁₂|² + |V₁₃|² = ((1 + a_u² + c_u²)(1 + a_d² + c_d²))²` identically over `[CommRing R]`. -/
theorem hodge_two_sector_row1_unitarity [CommRing R] (a_u c_u a_d c_d : R) :
    let V := ckmHodgeTwoSector a_u c_u a_d c_d
    CkmGauss.normSq V.a11 + CkmGauss.normSq V.a12 + CkmGauss.normSq V.a13 =
      ((1 + a_u ^ 2 + c_u ^ 2) * (1 + a_d ^ 2 + c_d ^ 2)) ^ 2 := by
  simp only [ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
    CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
    CkmGauss.add, CkmGauss.conj]
  ring

/-- **Master Cabibbo-Lift & `|V_{ud}|`-Drop Exact Factorization:**
On the `1–2` orthogonal-phase Hodge-dual skew-Cayley block (`c_u = c_d = 0`), lifting `a_d ↦ a_d'`
changes cleared `|V₁₂|²` and `|V₁₁|²` by the **exact same factored polynomial**:
`4 ((a_d')² - a_d²)(1 - a_d² (a_d')²)(1 - 6 a_u² + a_u⁴)`. -/
theorem cabibbo_lift_exact_factorization [CommRing R] (a_u a_d a_d' : R) :
    let V1 := ckmHodgeTwoSector a_u 0 a_d 0
    let V2 := ckmHodgeTwoSector a_u 0 a_d' 0
    let D1 := 1 + a_d ^ 2
    let D2 := 1 + a_d' ^ 2
    let Δ := 4 * (a_d' ^ 2 - a_d ^ 2) * (1 - a_d ^ 2 * a_d' ^ 2) * (1 - 6 * a_u ^ 2 + a_u ^ 4)
    CkmGauss.normSq V2.a12 * D1 ^ 2 - CkmGauss.normSq V1.a12 * D2 ^ 2 = Δ ∧
    CkmGauss.normSq V1.a11 * D2 ^ 2 - CkmGauss.normSq V2.a11 * D1 ^ 2 = Δ := by
  refine ⟨?_, ?_⟩ <;>
    simp only [ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj] <;>
    ring

/-- **Strict Cabibbo-Lift Monotonicity (Stage 2 → Stage 3 Ribbon / Asymmetric Lift):**
Whenever `0 < a_d < a_d'`, `a_d · a_d' < 1`, and `6 a_u² < 1`, lifting `a_d ↦ a_d'` strictly
increases `|V_{us}|²` and strictly decreases `|V_{ud}|²` (cleared of denominators). -/
theorem cabibbo_lift_strict_monotonicity [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_u a_d a_d' : R)
    (had : 0 < a_d) (hlift : a_d < a_d') (hprod : a_d * a_d' < 1) (hau6 : 6 * a_u ^ 2 < 1) :
    let V1 := ckmHodgeTwoSector a_u 0 a_d 0
    let V2 := ckmHodgeTwoSector a_u 0 a_d' 0
    let D1 := 1 + a_d ^ 2
    let D2 := 1 + a_d' ^ 2
    CkmGauss.normSq V1.a12 * D2 ^ 2 < CkmGauss.normSq V2.a12 * D1 ^ 2 ∧
    CkmGauss.normSq V2.a11 * D1 ^ 2 < CkmGauss.normSq V1.a11 * D2 ^ 2 := by
  obtain ⟨h12, h11⟩ := cabibbo_lift_exact_factorization a_u a_d a_d'
  have had' : 0 < a_d' := lt_trans had hlift
  have hf1 : 0 < a_d' ^ 2 - a_d ^ 2 := by
    have : a_d' ^ 2 - a_d ^ 2 = (a_d' - a_d) * (a_d' + a_d) := by ring
    rw [this]
    exact mul_pos (sub_pos.mpr hlift) (add_pos had' had)
  have hf2 : 0 < 1 - a_d ^ 2 * a_d' ^ 2 := by
    have hp_pos : 0 < a_d * a_d' := mul_pos had had'
    have hsq : (a_d * a_d') ^ 2 < 1 := by nlinarith
    have heq : a_d ^ 2 * a_d' ^ 2 = (a_d * a_d') ^ 2 := by ring
    rw [heq]
    exact sub_pos.mpr hsq
  have hf3 : 0 < 1 - 6 * a_u ^ 2 + a_u ^ 4 := by
    have h4 : 0 ≤ a_u ^ 4 := by positivity
    linarith
  have hΔ : 0 < 4 * (a_d' ^ 2 - a_d ^ 2) * (1 - a_d ^ 2 * a_d' ^ 2) *
      (1 - 6 * a_u ^ 2 + a_u ^ 4) := by positivity
  exact ⟨by linarith, by linarith⟩

/-- **Stage 1 → Stage 2 Up-Sector Orthogonal-Quadrature Lift:**
Adding a nonzero imaginary up-sector step `a_u ≠ 0` (`a_u² < 1`) at fixed down step `a_d`
(`6 a_d² < 1`) strictly increases `|V_{us}|²` and strictly lowers `|V_{ud}|²` by the exact
cleared amount `4 a_u² (1 - 6 a_d² + a_d⁴) > 0`. -/
theorem up_sector_quadrature_cabibbo_lift [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_u a_d : R) (hau0 : a_u ≠ 0) (had6 : 6 * a_d ^ 2 < 1) :
    let V0 := ckmHodgeTwoSector 0 0 a_d 0
    let V1 := ckmHodgeTwoSector a_u 0 a_d 0
    let Du := 1 + a_u ^ 2
    CkmGauss.normSq V1.a12 - CkmGauss.normSq V0.a12 * Du ^ 2 =
      4 * a_u ^ 2 * (1 - 6 * a_d ^ 2 + a_d ^ 4) ∧
    CkmGauss.normSq V0.a12 * Du ^ 2 < CkmGauss.normSq V1.a12 ∧
    CkmGauss.normSq V1.a11 < CkmGauss.normSq V0.a11 * Du ^ 2 := by
  have hid12 : CkmGauss.normSq (ckmHodgeTwoSector a_u 0 a_d 0).a12 -
      CkmGauss.normSq (ckmHodgeTwoSector 0 0 a_d 0).a12 * (1 + a_u ^ 2) ^ 2 =
      4 * a_u ^ 2 * (1 - 6 * a_d ^ 2 + a_d ^ 4) := by
    simp only [ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj]
    ring
  have hid11 : CkmGauss.normSq (ckmHodgeTwoSector 0 0 a_d 0).a11 * (1 + a_u ^ 2) ^ 2 -
      CkmGauss.normSq (ckmHodgeTwoSector a_u 0 a_d 0).a11 =
      4 * a_u ^ 2 * (1 - 6 * a_d ^ 2 + a_d ^ 4) := by
    simp only [ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj]
    ring
  have hsq : 0 < a_u ^ 2 := sq_pos_of_ne_zero hau0
  have hf : 0 < 1 - 6 * a_d ^ 2 + a_d ^ 4 := by
    have h4 : 0 ≤ a_d ^ 4 := by positivity
    linarith
  have hpos : 0 < 4 * a_u ^ 2 * (1 - 6 * a_d ^ 2 + a_d ^ 4) := by positivity
  exact ⟨hid12, by linarith, by linarith⟩

/-- Homogenized scale-`M` Cabibbo-lift factor
`4 ((a_d')² - a_d²)(M⁴ - a_d² (a_d')²)(M⁴ - 6 M² a_u² + a_u⁴)`, strictly positive over `ℤ` in the
PDG regime (`M = 100`, `a_u = 3`, `a_d = 10 < a_d' = 11`). -/
def cabibboLiftHomog [CommRing R] (M a_u a_d a_d' : R) : R :=
  4 * (a_d' ^ 2 - a_d ^ 2) * (M ^ 4 - a_d ^ 2 * a_d' ^ 2) *
    (M ^ 4 - 6 * M ^ 2 * a_u ^ 2 + a_u ^ 4)

/-- Positivity of the homogenized scale-`M` Cabibbo-lift factor on the physical small-step domain. -/
theorem cabibbo_lift_homog_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M a_u a_d a_d' : R)
    (had : 0 < a_d) (hlift : a_d < a_d') (hprod : a_d * a_d' < M ^ 2)
    (hau6 : 6 * a_u ^ 2 < M ^ 2) :
    0 < cabibboLiftHomog M a_u a_d a_d' := by
  unfold cabibboLiftHomog
  have had' : 0 < a_d' := lt_trans had hlift
  have hf1 : 0 < a_d' ^ 2 - a_d ^ 2 := by
    have : a_d' ^ 2 - a_d ^ 2 = (a_d' - a_d) * (a_d' + a_d) := by ring
    rw [this]
    exact mul_pos (sub_pos.mpr hlift) (add_pos had' had)
  have hf2 : 0 < M ^ 4 - a_d ^ 2 * a_d' ^ 2 := by
    have hp_pos : 0 < a_d * a_d' := mul_pos had had'
    have hM2_pos : 0 < M ^ 2 := lt_trans hp_pos hprod
    have hsq : (a_d * a_d') ^ 2 < (M ^ 2) ^ 2 := by nlinarith
    have h1 : a_d ^ 2 * a_d' ^ 2 = (a_d * a_d') ^ 2 := by ring
    have h2 : M ^ 4 = (M ^ 2) ^ 2 := by ring
    rw [h1, h2]
    exact sub_pos.mpr hsq
  have hf3 : 0 < M ^ 4 - 6 * M ^ 2 * a_u ^ 2 + a_u ^ 4 := by
    have hM2_pos : 0 < M ^ 2 := by
      have : 0 ≤ 6 * a_u ^ 2 := by positivity
      linarith
    have h1 : 0 < M ^ 2 * (M ^ 2 - 6 * a_u ^ 2) := mul_pos hM2_pos (sub_pos.mpr hau6)
    have h4 : 0 ≤ a_u ^ 4 := by positivity
    have heq : M ^ 4 - 6 * M ^ 2 * a_u ^ 2 + a_u ^ 4 =
        M ^ 2 * (M ^ 2 - 6 * a_u ^ 2) + a_u ^ 4 := by ring
    rw [heq]
    linarith
  positivity

end MonotoneCabibboLift

/-! ## §4. Exact `V₃₁ - V₁₃` Vector Factorization & Boundary Jarlskog Plaquettes -/

section VectorFactorizationAndJarlskog

variable {R : Type*}

/-- **Exact `V₃₁ - V₁₃` Complex Vector Factorization Through `stepDet = a_d c_u - a_u c_d`:**
On the full 4-parameter Hodge-dual orthogonal-phase manifold `V = ckmHodgeTwoSector a_u c_u a_d c_d`,
both the real and imaginary parts of `V₃₁ - V₁₃` factor linearly through `stepDet`:
`Re(V₃₁ - V₁₃) = -4 stepDet (a_d a_u + c_d c_u)`, `Im(V₃₁ - V₁₃) = -4 stepDet`, and
`|V₃₁ - V₁₃|² = 16 stepDet² (1 + (a_d a_u + c_d c_u)²)`. -/
theorem hodge_two_sector_v31_sub_v13_factorization [CommRing R] (a_u c_u a_d c_d : R) :
    let V := ckmHodgeTwoSector a_u c_u a_d c_d
    let d := stepDet a_u c_u a_d c_d
    V.a31.re - V.a13.re = -(4 * d * (a_d * a_u + c_d * c_u)) ∧
    V.a31.im - V.a13.im = -(4 * d) ∧
    (V.a31.re - V.a13.re) ^ 2 + (V.a31.im - V.a13.im) ^ 2 =
      16 * d ^ 2 * (1 + (a_d * a_u + c_d * c_u) ^ 2) := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [ckmHodgeTwoSector, stepDet, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul,
      CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal,
      CkmGauss.mul, CkmGauss.add, CkmGauss.conj] <;>
    ring

/-- **Exact Cleared Jarlskog Plaquette at the Up-`23` Boundary (`c_d = 0`):**
Proves `J₁₁₂₂(ckmHodgeTwoSector a_u c_u a_d 0) = 8 a_d a_u c_u² (1 - a_d²)(1 + a_d²)²(1 + a_u² - c_u²)(1 + a_u² + c_u²)`
and its strict positivity on the physical small-step domain. -/
theorem hodge_two_sector_jarlskog_up23_exact [CommRing R] (a_u c_u a_d : R) :
    jarlskogPlaquette1122 (ckmHodgeTwoSector a_u c_u a_d 0) =
      8 * a_d * a_u * c_u ^ 2 * (1 - a_d ^ 2) * (1 + a_d ^ 2) ^ 2 *
        (1 + a_u ^ 2 - c_u ^ 2) * (1 + a_u ^ 2 + c_u ^ 2) := by
  simp only [jarlskogPlaquette1122, ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer,
    CkmMat3.mul, CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal,
    CkmGauss.scaleReal, CkmGauss.mul, CkmGauss.add, CkmGauss.conj]
  ring

/-- Strict positivity of the cleared Jarlskog plaquette at the up-`23` boundary (`c_d = 0`). -/
theorem hodge_two_sector_jarlskog_up23_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_u c_u a_d : R) (hau : 0 < a_u) (hcu : 0 < c_u) (had : 0 < a_d)
    (had1 : a_d ^ 2 < 1) (hcu1 : c_u ^ 2 < 1 + a_u ^ 2) :
    0 < jarlskogPlaquette1122 (ckmHodgeTwoSector a_u c_u a_d 0) := by
  rw [hodge_two_sector_jarlskog_up23_exact]
  have h1 : 0 < 1 - a_d ^ 2 := sub_pos.mpr had1
  have h2 : 0 < 1 + a_d ^ 2 := by positivity
  have h3 : 0 < 1 + a_u ^ 2 - c_u ^ 2 := sub_pos.mpr hcu1
  have h4 : 0 < 1 + a_u ^ 2 + c_u ^ 2 := by positivity
  positivity

/-- **Exact Cleared Jarlskog Plaquette at the Down-`23` Boundary (`c_u = 0`):**
Proves `J₁₁₂₂(ckmHodgeTwoSector a_u 0 a_d c_d) = 8 a_d a_u c_d² (1 - a_u²)(1 + a_u²)²(1 + a_d² - c_d²)(1 + a_d² + c_d²)`
and its strict positivity on the physical small-step domain. -/
theorem hodge_two_sector_jarlskog_down23_exact [CommRing R] (a_u a_d c_d : R) :
    jarlskogPlaquette1122 (ckmHodgeTwoSector a_u 0 a_d c_d) =
      8 * a_d * a_u * c_d ^ 2 * (1 - a_u ^ 2) * (1 + a_u ^ 2) ^ 2 *
        (1 + a_d ^ 2 - c_d ^ 2) * (1 + a_d ^ 2 + c_d ^ 2) := by
  simp only [jarlskogPlaquette1122, ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer,
    CkmMat3.mul, CkmMat3.sum3, CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal,
    CkmGauss.scaleReal, CkmGauss.mul, CkmGauss.add, CkmGauss.conj]
  ring

/-- Strict positivity of the cleared Jarlskog plaquette at the down-`23` boundary (`c_u = 0`). -/
theorem hodge_two_sector_jarlskog_down23_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_u a_d c_d : R) (hau : 0 < a_u) (had : 0 < a_d) (hcd : 0 < c_d)
    (hau1 : a_u ^ 2 < 1) (hcd1 : c_d ^ 2 < 1 + a_d ^ 2) :
    0 < jarlskogPlaquette1122 (ckmHodgeTwoSector a_u 0 a_d c_d) := by
  rw [hodge_two_sector_jarlskog_down23_exact]
  have h1 : 0 < 1 - a_u ^ 2 := sub_pos.mpr hau1
  have h2 : 0 < 1 + a_u ^ 2 := by positivity
  have h3 : 0 < 1 + a_d ^ 2 - c_d ^ 2 := sub_pos.mpr hcd1
  have h4 : 0 < 1 + a_d ^ 2 + c_d ^ 2 := by positivity
  positivity

/-- Subblock equality of cleared Jarlskog plaquettes `J₁₁₂₂ = J₁₂₂₃` specialized to the full
4-parameter Hodge-dual orthogonal-phase manifold `ckmHodgeTwoSector`. -/
theorem hodge_two_sector_jarlskog_subblock_eq [CommRing R] (a_u c_u a_d c_d : R) :
    jarlskogPlaquette1122 (ckmHodgeTwoSector a_u c_u a_d c_d) =
      jarlskogPlaquette1223 (ckmHodgeTwoSector a_u c_u a_d c_d) := by
  exact jarlskog_plaquette_subblock_equality ⟨0, a_u⟩ ⟨0, -c_u⟩ ⟨a_d, 0⟩ ⟨c_d, 0⟩

end VectorFactorizationAndJarlskog

/-! ## §5. Concrete Non-Vacuity Over `ℤ` -/

section NonVacuityInt

/-- Concrete `ℤ` witness of the unconditional ribbon-framed step-determinant positivity and
global integer sum-of-squares certificate (`v = 1` and `v = 2`). -/
theorem nonvacuous_ribbon_step_det_int :
    0 < (1 : ℤ) * qInt2 ((1 : ℤ) ^ 2) ((1 : ℤ) ^ 2) -
      2 * qHeckeH ((1 : ℤ) ^ 2) ((1 : ℤ) ^ 2) ∧
    64 * ((2 : ℤ) ^ 5 - 2 * (2 : ℤ) ^ 4 + 2 + 2) = 256 ∧
    (1 : ℤ) * (ribbonSkeinH (1 : ℤ) 1 - asymIwahoriSkeinH (1 : ℤ)) = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · exact ribbon_step_det_unconditionally_pos (1 : ℤ) 1 (by norm_num) (by omega)
  · rw [ribbon_step_det_global_sos]
    norm_num
  · rw [(ribbon_vs_asym_third_order_bridge (1 : ℤ) 1 (by norm_num)).1]
    norm_num

/-- Concrete `ℤ` witness of the Wave-15 PDG-regime homogenized Cabibbo lift
(`M = 100`, `a_u = 3`, `a_d = 10 < a_d' = 11`), `V₃₁ - V₁₃` vector factorization at
`(a_u, c_u, a_d, c_d) = (3, 2, 11, 1)` (`stepDet = 19`), and non-zero Jarlskog subblock
equality at `(a_u, c_u, a_d, c_d) = (1, 1, 2, 1)`. -/
theorem nonvacuous_wave15_cabibbo_and_jarlskog_int :
    0 < cabibboLiftHomog (100 : ℤ) 3 10 11 ∧
    ((ckmHodgeTwoSector (3 : ℤ) 2 11 1).a31.im -
      (ckmHodgeTwoSector (3 : ℤ) 2 11 1).a13.im = -76) ∧
    jarlskogPlaquette1122 (ckmHodgeTwoSector (1 : ℤ) 1 2 1) =
      jarlskogPlaquette1223 (ckmHodgeTwoSector (1 : ℤ) 1 2 1) := by
  refine ⟨?_, ?_, ?_⟩
  · exact cabibbo_lift_homog_pos (100 : ℤ) 3 10 11
      (by omega) (by omega) (by norm_num) (by norm_num)
  · rw [(hodge_two_sector_v31_sub_v13_factorization (3 : ℤ) 2 11 1).2.1]
    unfold stepDet
    norm_num
  · exact hodge_two_sector_jarlskog_subblock_eq (1 : ℤ) 1 2 1

/-- Concrete `ℤ` witness of the non-`N40` chiral `P7` step-determinant positivity and
Stage 0 → Stage 1 Cayley denominator lift at `q = qi = 1`, `a = 1`. -/
theorem nonvacuous_p7_and_cayley_lift_int :
    0 < (qInt2 (1 : ℤ) 1) ^ 2 - 6 * qInt3 (1 : ℤ) 1 * (qHeckeH (1 : ℤ) 1) ^ 2 ∧
    4 * (1 : ℤ) ^ 2 * (1 + (1 : ℤ) ^ 2) ^ 2 < 4 * (1 : ℤ) ^ 2 * (1 + 4 * (1 : ℤ) ^ 2) := by
  refine ⟨?_, ?_⟩
  · exact p7_chiral_non_n40_step_det_pos (1 : ℤ) 1 (by norm_num)
      (by unfold qHeckeH; norm_num)
  · exact (cayley_exceeds_collision_weight_denom (1 : ℤ) (by omega) (by norm_num)).2

end NonVacuityInt

end BringCurveCKMClosure
end StandardModel
end QOU
