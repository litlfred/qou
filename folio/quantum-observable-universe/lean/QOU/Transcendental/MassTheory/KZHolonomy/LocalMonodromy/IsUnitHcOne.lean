import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.ExistsIsUnitNearZero
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 23 of 29: `isUnit_Hc_one`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isUnit_Hc_one
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)
section Analytic
variable [CompleteSpace A]

lemma isUnit_Hc_one (hNR : NonResonant (Mc ρ κ c 0)) : IsUnit (cseries (Hc ρ κ c hNR) 1) := by
  obtain ⟨ε, hε0, hε1, hεu⟩ := exists_isUnit_near_zero ρ κ c hNR
  have hbH := boundedOn_Hc ρ κ c hNR
  have hbM := boundedOn_Mc ρ κ c 2 (by norm_num)
  set Y : ℂ → A := fun z => cseries (Hc ρ κ c hNR) z * cpowA (Mc ρ κ c 0) z
  set s : ℝ → ℝ := fun τ => ε + τ * (1 - ε)
  have hs_pos : ∀ τ ∈ Icc (0 : ℝ) 1, 0 < s τ := fun τ hτ => by
    have : 0 ≤ τ * (1 - ε) := mul_nonneg hτ.1 (by linarith)
    simp only [s]; linarith
  have hs_le : ∀ τ ∈ Icc (0 : ℝ) 1, s τ ≤ 1 := fun τ hτ => by
    have : τ * (1 - ε) ≤ 1 * (1 - ε) := mul_le_mul_of_nonneg_right hτ.2 (by linarith)
    simp only [s]; linarith
  have hnorm : ∀ τ ∈ Icc (0 : ℝ) 1, ‖((s τ : ℝ) : ℂ)‖ < 2 := fun τ hτ => by
    rw [Complex.norm_real, Real.norm_of_nonneg (hs_pos τ hτ).le]; linarith [hs_le τ hτ]
  set X : ℝ → A := fun τ =>
    ((((1 - ε : ℝ) : ℂ)) * ((s τ : ℝ) : ℂ)⁻¹) • cseries (Mc ρ κ c) ((s τ : ℝ) : ℂ)
  have hsd : ∀ τ : ℝ, HasDerivAt (fun τ => ((s τ : ℝ) : ℂ)) (((1 - ε : ℝ) : ℂ)) τ := by
    intro τ
    have := (((hasDerivAt_id τ).mul_const (1 - ε)).const_add ε).ofReal_comp
    simpa [s] using this
  have hW : ∀ τ ∈ Icc (0 : ℝ) 1,
      HasDerivWithinAt (fun τ => Y ((s τ : ℝ) : ℂ)) (X τ * Y ((s τ : ℝ) : ℂ)) (Icc 0 1) τ := by
    intro τ hτ
    have hY := hasDerivAt_csolution hbM hbH (formalSol_isFormalGauge (Mc ρ κ c) hNR)
      (Complex.ofReal_mem_slitPlane.2 (hs_pos τ hτ)) (hnorm τ hτ)
    have := (hY.scomp τ (hsd τ)).hasDerivWithinAt (s := Icc 0 1)
    convert this using 1
    all_goals try (funext xx; rfl)
    simp only [X, smul_mul_assoc, smul_smul, Y]
  have hX : ContinuousOn X (Icc 0 1) := by
    intro τ hτ
    have h1 : ContinuousAt (fun τ => ((s τ : ℝ) : ℂ)) τ := (hsd τ).continuousAt
    have h2 : ContinuousAt (fun τ => cseries (Mc ρ κ c) ((s τ : ℝ) : ℂ)) τ :=
      ContinuousAt.comp (g := cseries (Mc ρ κ c))
        (hasDerivAt_cseries hbM (hnorm τ hτ)).continuousAt h1
    have h3 : ContinuousAt (fun τ => ((s τ : ℝ) : ℂ)⁻¹) τ :=
      h1.inv₀ (by exact_mod_cast (hs_pos τ hτ).ne')
    exact ((continuousAt_const.mul h3).smul h2).continuousWithinAt
  obtain ⟨Φ, hΦ⟩ := exists_isFundSol hX
  have heq := linear_eqOn_of_hasDerivWithinAt hX hW
    (W' := fun τ => Φ τ * Y ((s 0 : ℝ) : ℂ))
    (fun τ hτ => by simpa only [mul_assoc] using (hΦ.2 τ hτ).mul_const _)
    (by simp only [hΦ.1, one_mul]) ⟨zero_le_one, le_rfl⟩
  simp only at heq
  have hs0 : s 0 = ε := by simp [s]
  have hs1 : s 1 = 1 := by simp [s]
  rw [hs1, hs0] at heq
  have hcp : cpowA (Mc ρ κ c 0) 1 = 1 := by
    simp [cpowA]
  have hY1 : Y (((1 : ℝ) : ℂ)) = cseries (Hc ρ κ c hNR) 1 := by
    simp only [Y, Complex.ofReal_one]; rw [hcp, mul_one]
  rw [hY1] at heq
  rw [heq]
  exact (hΦ.isUnit hX 1 ⟨zero_le_one, le_rfl⟩).mul (hεu.mul (isUnit_cpowA _ _))

/-! ### The Hecke quadratic -/


end Analytic

end KZHolonomy.LocalMonodromy
