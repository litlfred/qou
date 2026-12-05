import QOU.Transcendental.MassTheory.FormCMellinOrder
import QOU.Transcendental.MassTheory.FormCThermalCharge
import QOU.Transcendental.MassTheory.QWalkHeatKernel
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut

/-!
# Form C and q-walk series as located cuts, with explicit rates

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Routes three `tsum` quantities for `scripts/coev-routing-audit.py`,
route (a), without editing their defining modules:

* `deltaB2_convergesTo`: `Δ_{B₂}(q) = Σ (1 − q^{−2n})/n²` (`FormCMellinOrder.deltaB2`) is a
  located cut for `q² ≥ 1`, by the rate `2/(n+1)` of its inverse-square majorant;
* `kmsMeanCharge_located`: the KMS mean charge (`FormCThermalCharge.kmsMeanCharge`) is the
  quotient of two located cuts for `q > 1`, the numerator `Σ n·q^{−2n}` by the geometric rate
  `(1 + q^{−2})/2` and the denominator `Σ q^{−2n}` by the rate `q^{−2}`, and it equals the
  algebraic `1/(q² − 1)` (`kmsMeanCharge_eq`);
* `besselI_convergesTo`: `I_n(2t) = Σ_k t^{2k+n}/(k!(k+n)!)` (`QWalkHeatKernel.besselI`) is a
  located cut for every `t`, by the geometric rate `1/2` from `x^k/k! ≤ eˣ` at `x = 2t²`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.FormCQWalkLocatedCuts

open QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)
open scoped Nat

/-! ### `Δ_{B₂}` -/

/-- **`Δ_{B₂}(q)` is a located cut for `q² ≥ 1`, by the rate `2/(n+1)`.** -/
theorem deltaB2_convergesTo {q : ℝ} (hq : 1 ≤ q ^ 2) :
    ConvergesTo (fun N => ∑ n ∈ Finset.range N, (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 2)
      (QOU.Archimedean.FormCMellinOrder.deltaB2 q) := by
  refine convergesTo_tsum_of_abs_le_inv_sq fun n => ?_
  have hu0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hu1 : (q ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq
  have hp0 : 0 ≤ (q ^ 2)⁻¹ ^ (n + 1) := pow_nonneg hu0 _
  have hp1 : (q ^ 2)⁻¹ ^ (n + 1) ≤ 1 := pow_le_one₀ hu0 hu1
  have hn : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hn, abs_of_nonneg (by linarith)]
  push_cast
  gcongr
  linarith

/-! ### The KMS mean charge -/

/-- `n ρⁿ ≤ ρ/(1 − ρ)²` for `0 ≤ ρ < 1`: one term of `Σ n ρⁿ`. -/
theorem nat_mul_pow_le {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ < 1) (n : ℕ) :
    (n : ℝ) * ρ ^ n ≤ ρ / (1 - ρ) ^ 2 := by
  have hn : ‖ρ‖ < 1 := by rwa [Real.norm_eq_abs, abs_of_nonneg h0]
  have hs := hasSum_coe_mul_geometric_of_norm_lt_one hn
  rw [← hs.tsum_eq]
  exact hs.summable.le_tsum n (fun j _ => by positivity)

/-- **The KMS mean charge is a quotient of located cuts** for `q > 1`: numerator and
denominator converge by explicit geometric rates, and the quotient is `1/(q² − 1)`. -/
theorem kmsMeanCharge_located {q : ℝ} (hq : 1 < q) :
    ConvergesTo
        (fun N => ∑ n ∈ Finset.range N, (n : ℝ) * QOU.Archimedean.FormCThermalCharge.thermalEigen q n)
        (∑' n : ℕ, (n : ℝ) * QOU.Archimedean.FormCThermalCharge.thermalEigen q n) ∧
      ConvergesTo
        (fun N => ∑ n ∈ Finset.range N, QOU.Archimedean.FormCThermalCharge.thermalEigen q n)
        (∑' n : ℕ, QOU.Archimedean.FormCThermalCharge.thermalEigen q n) ∧
      QOU.Archimedean.FormCThermalCharge.kmsMeanCharge q =
        (∑' n : ℕ, (n : ℝ) * QOU.Archimedean.FormCThermalCharge.thermalEigen q n) /
          (∑' n : ℕ, QOU.Archimedean.FormCThermalCharge.thermalEigen q n) ∧
      QOU.Archimedean.FormCThermalCharge.kmsMeanCharge q = 1 / (q ^ 2 - 1) := by
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hu0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hu1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2
  have he : ∀ n : ℕ, QOU.Archimedean.FormCThermalCharge.thermalEigen q n = (q ^ 2)⁻¹ ^ n :=
    fun _ => rfl
  set u : ℝ := (q ^ 2)⁻¹ with hu
  have h1u : (0 : ℝ) < 1 + u := by linarith
  set r : ℝ := (1 + u) / 2 with hr
  set ρ : ℝ := 2 * u / (1 + u) with hρ
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by rw [hr]; linarith
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ < 1 := by rw [hρ, div_lt_one h1u]; linarith
  have hρr : ρ * r = u := by
    rw [hρ, hr]; field_simp
  refine ⟨?_, ?_, rfl, QOU.Archimedean.FormCThermalCharge.kmsMeanCharge_eq hq⟩
  · refine convergesTo_tsum_of_abs_le_geometric (C := ρ / (1 - ρ) ^ 2) hr0 hr1 fun n => ?_
    rw [he, abs_of_nonneg (by positivity), ← hρr, mul_pow, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right (nat_mul_pow_le hρ0 hρ1 n) (pow_nonneg hr0 n)
  · refine convergesTo_tsum_of_abs_le_geometric (C := 1) hu0 hu1 fun n => ?_
    rw [he, abs_of_nonneg (by positivity), one_mul]

/-! ### The Bessel series -/

/-- `|t^{2k+n}/(k!(k+n)!)| ≤ |t|ⁿ e^{2t²} (1/2)^k`. -/
theorem abs_besselTerm_le (n : ℕ) (t : ℝ) (k : ℕ) :
    |QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm n t k| ≤
      |t| ^ n * Real.exp (2 * t ^ 2) * (1 / 2) ^ k := by
  have hkf : (0 : ℝ) < (k ! : ℝ) := by positivity
  have hk1 : (1 : ℝ) ≤ ((k + n) ! : ℝ) := by
    exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.factorial_ne_zero _)
  have he := Real.pow_div_factorial_le_exp (x := 2 * t ^ 2) (by positivity) k
  calc |QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm n t k|
      = |t| ^ (2 * k + n) / ((k ! : ℝ) * ((k + n) ! : ℝ)) := by
        rw [QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm, abs_div, abs_pow,
          abs_of_pos (by positivity : (0 : ℝ) < (k ! : ℝ) * ((k + n) ! : ℝ))]
    _ ≤ |t| ^ (2 * k + n) / (k ! : ℝ) := by
        apply div_le_div_of_nonneg_left (by positivity) hkf
        nlinarith
    _ = |t| ^ n * ((2 * t ^ 2) ^ k / (k ! : ℝ)) * (1 / 2) ^ k := by
        have h2 : (2 : ℝ) ^ k * (1 / 2) ^ k = 1 := by rw [← mul_pow]; norm_num
        rw [pow_add, pow_mul, sq_abs, mul_pow,
          show |t| ^ n * ((2 : ℝ) ^ k * (t ^ 2) ^ k / (k ! : ℝ)) * (1 / 2) ^ k =
            (t ^ 2) ^ k * |t| ^ n / (k ! : ℝ) * ((2 : ℝ) ^ k * (1 / 2) ^ k) by ring, h2, mul_one]
    _ ≤ |t| ^ n * Real.exp (2 * t ^ 2) * (1 / 2) ^ k := by gcongr

/-- **`I_n(2t)` is a located cut for every `t`, by the geometric rate `1/2`.** -/
theorem besselI_convergesTo (n : ℕ) (t : ℝ) :
    ConvergesTo
      (fun N => ∑ k ∈ Finset.range N, QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm n t k)
      (QOU.Transcendental.MassTheory.QWalkHeatKernel.besselI n t) :=
  convergesTo_tsum_of_abs_le_geometric (C := |t| ^ n * Real.exp (2 * t ^ 2)) (by norm_num)
    (by norm_num) (abs_besselTerm_le n t)

end QOU.Transcendental.FormCQWalkLocatedCuts
