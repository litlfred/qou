import QOU.Transcendental.Observations.QCltCumulantSeries
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones
import QOU.Observations.QCltMarkovTreeGraph
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# `QCltFreeEnergyDensity`, step 1 of 6: `term_le`

Split from `QOU.Transcendental.Observations.QCltFreeEnergyDensity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 term_le
-/

namespace QOU.Transcendental.Observations.QCltFreeEnergyDensity

open MeasureTheory ProbabilityTheory Real Filter Topology Polynomial
open scoped Nat
open QOU.Transcendental.Observations.QCltCumulantSeries QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltBerryEsseenCited
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeGraph

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- The `n`-independent radius `1/(24 e A)`, `A = AB δ ε`. -/
noncomputable def rho (δ ε : ℝ) : ℝ := rad 12 (AB δ ε)

/-! ## 2. The density in `n`, without any law -/

/-- The slope `c_r` of `κ_r(S_n) = n c_r + d_r` (eventually in `n`). -/
noncomputable def slope (r : ℕ) : ℝ := (kap_affine T r).choose

/-- The offset `d_r`. -/
noncomputable def offset (r : ℕ) : ℝ := (kap_affine T r).choose_spec.choose

/-- The elementary estimate `r^{r−2} (2D)^{r−1} A^r s^r / r! ≤ (2eDAs)^r / (2D)`, `r ≥ 2`
(from `r^r / r! ≤ e^r`). -/
theorem term_le (D A s : ℝ) (hD : 0 < D) (hA : 0 < A) (hs : 0 ≤ s) (r : ℕ) (hr : 2 ≤ r) :
    (r : ℝ) ^ (r - 2) * (2 * D) ^ (r - 1) * A ^ r * s ^ r / (r ! : ℝ)
      ≤ (2 * exp 1 * D * A * s) ^ r / (2 * D) := by
  have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast (by omega : 1 ≤ r)
  have hfac : (0 : ℝ) < r ! := by exact_mod_cast Nat.factorial_pos r
  have h2D : 0 < 2 * D := by positivity
  have hpow : (r : ℝ) ^ (r - 2) ≤ (r : ℝ) ^ r :=
    pow_le_pow_right₀ hr1 (Nat.sub_le r 2)
  have hD1 : (2 * D) ^ (r - 1) * (2 * D) = (2 * D) ^ r := by
    rw [← pow_succ]; congr 1; omega
  have hexpr : (r : ℝ) ^ r / (r ! : ℝ) ≤ exp 1 ^ r := by
    have := Real.pow_div_factorial_le_exp (x := (r : ℝ)) (by positivity) r
    rwa [← Real.exp_one_pow] at this
  have hrhs : (2 * exp 1 * D * A * s) ^ r / (2 * D)
      = exp 1 ^ r * ((2 * D) ^ r * A ^ r * s ^ r) / (2 * D) := by
    rw [show 2 * exp 1 * D * A * s = exp 1 * (2 * D) * A * s by ring, mul_pow, mul_pow,
      mul_pow]
    ring
  rw [hrhs, le_div_iff₀ h2D, div_mul_eq_mul_div, div_le_iff₀ hfac]
  have hX : 0 ≤ (2 * D) ^ r * A ^ r * s ^ r := by positivity
  calc (r : ℝ) ^ (r - 2) * (2 * D) ^ (r - 1) * A ^ r * s ^ r * (2 * D)
      = (r : ℝ) ^ (r - 2) * ((2 * D) ^ (r - 1) * (2 * D)) * A ^ r * s ^ r := by ring
    _ = (r : ℝ) ^ (r - 2) * ((2 * D) ^ r * A ^ r * s ^ r) := by rw [hD1]; ring
    _ ≤ (r : ℝ) ^ r * ((2 * D) ^ r * A ^ r * s ^ r) :=
        mul_le_mul_of_nonneg_right hpow hX
    _ = ((r : ℝ) ^ r / (r ! : ℝ)) * ((2 * D) ^ r * A ^ r * s ^ r) * (r ! : ℝ) := by
        field_simp
    _ ≤ exp 1 ^ r * ((2 * D) ^ r * A ^ r * s ^ r) * (r ! : ℝ) := by
        gcongr

/-- The dominating sequence `r^{r−2} 24^{r−1} A^r |t|^r / r!` (zero for `r < 2`). -/
noncomputable def dom (δ ε t : ℝ) (r : ℕ) : ℝ :=
  if 2 ≤ r then (r : ℝ) ^ (r - 2) * (2 * 12) ^ (r - 1) * AB δ ε ^ r * |t| ^ r / (r ! : ℝ)
  else 0
end QOU.Transcendental.Observations.QCltFreeEnergyDensity
