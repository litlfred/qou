import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ArithmeticFunction.Defs
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.NumberTheory.ArithmeticFunction.Zeta
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `McSpiritRolenModularResurgence`, step 1 of 2: `borel_summable_of_gevrey1`

Split from `QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `McSpiritRolenModularResurgence.lean`.

Archimedean step: T2 borel_summable_of_gevrey1
-/

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Asymptotics
open scoped Real

/-! ## Formal power series: Gevrey-1 and the Borel transform (§2.1) -/

/-- **Definition 2.1.** `φ = Σ aₙ zⁿ` is Gevrey-1 if `|aₙ| ≤ A Bⁿ Γ(n + 1)` (`Γ(n + 1) = n!`). -/
def IsGevrey1 (φ : PowerSeries ℂ) : Prop :=
  ∃ A B : ℝ, 0 < A ∧ 0 < B ∧ ∀ n, ‖PowerSeries.coeff n φ‖ ≤ A * B ^ n * (n.factorial : ℝ)

/-- **Definition 2.2.** The Borel transform with shift `κ`: `Σ aₙ zⁿ ↦ Σ aₙ / Γ(n + κ) uⁿ`. -/
noncomputable def borel (κ : ℂ) (φ : PowerSeries ℂ) : PowerSeries ℂ :=
  PowerSeries.mk fun n => PowerSeries.coeff n φ / Complex.Gamma (n + κ)

/-- **Lemma 2.3.** The Borel transform of a Gevrey-1 series converges absolutely on a disc
about `0`. -/
theorem borel_summable_of_gevrey1 {φ : PowerSeries ℂ} (h : IsGevrey1 φ) :
    ∃ r : ℝ, 0 < r ∧ Summable fun n => ‖PowerSeries.coeff n (borel 1 φ)‖ * r ^ n := by
  obtain ⟨A, B, hA, hB, hb⟩ := h
  refine ⟨1 / (2 * B), by positivity, ?_⟩
  have hgeo : Summable fun n : ℕ => A * (1 / 2 : ℝ) ^ n :=
    summable_geometric_two.mul_left A
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) hgeo
  have hfac : (0 : ℝ) < n.factorial := by exact_mod_cast Nat.factorial_pos n
  have hcoeff : PowerSeries.coeff n (borel 1 φ) = PowerSeries.coeff n φ / (n.factorial : ℂ) := by
    simp [borel, Complex.Gamma_nat_eq_factorial]
  rw [hcoeff, norm_div, Complex.norm_natCast]
  have h1 : ‖PowerSeries.coeff n φ‖ / (n.factorial : ℝ) ≤ A * B ^ n := by
    rw [div_le_iff₀ hfac]; exact hb n
  calc ‖PowerSeries.coeff n φ‖ / (n.factorial : ℝ) * (1 / (2 * B)) ^ n
      ≤ A * B ^ n * (1 / (2 * B)) ^ n := by gcongr
    _ = A * (1 / 2) ^ n := by
      rw [mul_assoc, ← mul_pow]; congr 2; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
