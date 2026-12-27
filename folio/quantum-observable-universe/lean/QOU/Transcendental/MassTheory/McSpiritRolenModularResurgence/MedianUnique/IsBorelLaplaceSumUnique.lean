import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelSummableOfGevrey1
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.NumberTheory.LSeries.Basic

/-!
# `IsBorelLaplaceSum.unique`

A step of `MedianUnique`.

Archimedean step: T2 IsBorelLaplaceSum.unique
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set
open scoped Real

/-- `B` is the sum of the power series `ψ` near `0`. -/
def HasGerm (ψ : PowerSeries ℂ) (B : ℂ → ℂ) : Prop :=
  AnalyticAt ℂ B 0 ∧ ∀ᶠ u in 𝓝 0, HasSum (fun n => PowerSeries.coeff n ψ * u ^ n) (B u)

/-- The integrand `e^{-u/z} B(u) du/dt` of the Laplace integral at `u = t e^{iθ}`. -/
noncomputable def laplaceIntegrand (B : ℂ → ℂ) (θ : ℝ) (z : ℂ) (t : ℝ) : ℂ :=
  exp (-(t * exp (θ * I)) / z) * B (t * exp (θ * I)) * exp (θ * I)

/-- **Borel–Laplace sum** of `φ` in the direction `θ` at the point `z` (shift `1`). -/
def IsBorelLaplaceSum (φ : PowerSeries ℂ) (θ : ℝ) (z s : ℂ) : Prop :=
  0 < (z * exp (-(θ * I))).re ∧ ∃ B : ℂ → ℂ, HasGerm (borel 1 φ) B ∧
    (∀ t : ℝ, 0 ≤ t → AnalyticAt ℂ B (t * exp (θ * I))) ∧
    IntegrableOn (laplaceIntegrand B θ z) (Ioi 0) ∧
    s = z⁻¹ * ∫ t in Ioi (0 : ℝ), laplaceIntegrand B θ z t

/-- **Median resummation** across the ray `arg = θ`, at the point `z`: the mean of the lateral
Borel–Laplace sums. -/
def IsMedianSum (φ : PowerSeries ℂ) (θ : ℝ) (z v : ℂ) : Prop :=
  ∃ sp sm : ℂ, (∀ᶠ ε in 𝓝[>] (0 : ℝ), IsBorelLaplaceSum φ (θ + ε) z sp) ∧
    (∀ᶠ ε in 𝓝[>] (0 : ℝ), IsBorelLaplaceSum φ (θ - ε) z sm) ∧ v = (sp + sm) / 2

/-- The Dirichlet series `Σ a_m m^{-s}` converges absolutely in a right half-plane and has a
meromorphic continuation to the plane. -/
def IsContinuedDirichletSeries (a : ℕ → ℂ) : Prop :=
  ∃ L : ℂ → ℂ, MeromorphicOn L univ ∧ ∃ σ : ℝ, ∀ s : ℂ, σ < s.re → LSeriesHasSum a s (L s)

/-- **Modular resurgent series** (Fantini–Rella, Defs. 3.1 and 3.2, without the Euler product), with
simple poles. -/
def IsModularResurgent (φ : PowerSeries ℂ) : Prop :=
  IsGevrey1 φ ∧ ∃ (κ A : ℂ) (S : ℤ → ℂ) (B : ℂ → ℂ),
    (∀ n : ℕ, κ ≠ -n) ∧ A ≠ 0 ∧ (∃ m : ℤ, m ≠ 0 ∧ S m ≠ 0) ∧ HasGerm (borel κ φ) B ∧
    (∀ u : ℂ, (∀ m : ℤ, m ≠ 0 → u ≠ A * m) → AnalyticAt ℂ B u) ∧
    (∀ m : ℤ, m ≠ 0 → ∃ F : ℂ → ℂ, AnalyticAt ℂ F (A * m) ∧
      ∀ᶠ u in 𝓝[≠] (A * m), B u = -(S m / (2 * π * I * (u - A * m))) + F u) ∧
    IsContinuedDirichletSeries (fun m => S m) ∧ IsContinuedDirichletSeries (fun m => -S (-m))

/-- The Borel–Laplace sum is unique. -/
theorem IsBorelLaplaceSum.unique {φ : PowerSeries ℂ} {θ : ℝ} {z s s' : ℂ}
    (h : IsBorelLaplaceSum φ θ z s) (h' : IsBorelLaplaceSum φ θ z s') : s = s' := by
  obtain ⟨-, B, hg, ha, -, rfl⟩ := h
  obtain ⟨-, B', hg', ha', -, rfl⟩ := h'
  have hgerm : B =ᶠ[𝓝 0] B' := by
    filter_upwards [hg.2, hg'.2] with u h1 h2 using h1.unique h2
  have hpre : IsPreconnected ((fun t : ℝ => (t : ℂ) * exp (θ * I)) '' Ici 0) :=
    isPreconnected_Ici.image _ (by fun_prop : Continuous fun t : ℝ =>
      (t : ℂ) * exp (θ * I)).continuousOn
  have heq := AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (f := B) (g := B') (𝕜 := ℂ)
    (z₀ := 0) (by rintro _ ⟨t, ht, rfl⟩; exact ha t ht) (by rintro _ ⟨t, ht, rfl⟩; exact ha' t ht)
    hpre ⟨0, mem_Ici.2 le_rfl, by simp⟩ hgerm
  congr 1
  refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
  simp only [laplaceIntegrand]
  have h1 : B (t * exp (θ * I)) = B' (t * exp (θ * I)) := heq ⟨t, mem_Ici.2 (le_of_lt ht), rfl⟩
  rw [h1]

end QOU.MassTheory.McSpiritRolenModularResurgence
