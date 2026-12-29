import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.DzbMulHolo
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaNormSqEqMulIm
import QOU.Core.BlochRigidityAlgebra
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Normed.Module.Connected
import QOU.Transcendental.MassTheory.BlochRigidity.Growth
import QOU.Transcendental.MassTheory.BlochRigidity.Vanishing
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8FromRigidity

/-!
# `Abstract`, step 6 of 23: `first_identityS`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 first_identityS
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **D1a, abstract.** -/
theorem first_identityS (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y) :
    -S.omegaS φ y + S.omegaS φ (y / x) * (1 / x)
      - S.omegaS φ (y / x * ((1 - x) / (1 - y))) * ((1 - x) / (x * (1 - y) ^ 2))
      + S.omegaS φ ((1 - x) / (1 - y)) * ((1 - x) / (1 - y) ^ 2) = 0 := by
  have h1y : 1 - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  obtain ⟨a0, a1, b0, b1, c0, c1⟩ := args_ne hx0 hx1 hy0 hy1 hxy
  set Φ : ℂ → ℂ := fun w => (φ w : ℂ) with hΦdef
  have d1 : HasDerivAt (fun y => y / x) (1 / x) y := (hasDerivAt_id y).div_const x
  have d5 : HasDerivAt (fun y => (1 - x) / (1 - y)) ((1 - x) / (1 - y) ^ 2) y := by
    have := (hasDerivAt_const y (1 - x)).div ((hasDerivAt_const y (1 : ℂ)).sub (hasDerivAt_id y))
      h1y
    convert this using 1
    all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply]) <;> first | rfl | ring1)
    try simp
  have d4 : HasDerivAt (fun y => y / x * ((1 - x) / (1 - y)))
      ((1 - x) / (x * (1 - y) ^ 2)) y := by
    convert d1.mul d5 using 1
    field_simp
    ring
  have g1 : AnalyticAt ℂ (fun y : ℂ => y / x) y := by fun_prop (disch := assumption)
  have g4 : AnalyticAt ℂ (fun y : ℂ => y / x * ((1 - x) / (1 - y))) y := by
    fun_prop (disch := assumption)
  have g5 : AnalyticAt ℂ (fun y : ℂ => (1 - x) / (1 - y)) y := by
    fun_prop (disch := assumption)
  have m1 := S.mem_comp (f := Φ) g1 (hΦ _ a0 a1)
  have m4 := S.mem_comp (f := Φ) g4 (hΦ _ b0 b1)
  have m5 := S.mem_comp (f := Φ) g5 (hΦ _ c0 c1)
  have e1 := S.dz_comp (f := Φ) g1 (hΦ _ a0 a1)
  have e4 := S.dz_comp (f := Φ) g4 (hΦ _ b0 b1)
  have e5 := S.dz_comp (f := Φ) g5 (hΦ _ c0 c1)
  rw [d1.deriv] at e1
  rw [d4.deriv] at e4
  rw [d5.deriv] at e5
  have hev : (fun y' => Φ x - Φ y' + Φ (y' / x) - Φ (y' / x * ((1 - x) / (1 - y')))
      + Φ ((1 - x) / (1 - y'))) =ᶠ[𝓝 y] fun _ => (0 : ℂ) := by
    have hV : IsOpen ({0, 1, x}ᶜ : Set ℂ) := (Set.toFinite _).isClosed.isOpen_compl
    filter_upwards [hV.mem_nhds (by simp [hy0, hy1, Ne.symm hxy])] with y' hy'
    simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hy'
    obtain ⟨h0, h1, h2⟩ := hy'
    have := h5 x y' hx0 hx1 h0 h1 (Ne.symm h2)
    rw [flip_eq hx0 h0 h1] at this
    simp only [hΦdef]
    exact_mod_cast this
  have hz : S.dz (fun y' => Φ x - Φ y' + Φ (y' / x) - Φ (y' / x * ((1 - x) / (1 - y')))
      + Φ ((1 - x) / (1 - y'))) y = 0 := by
    simp only [dz]
    rw [S.d_congr hev, S.d_const, map_zero]
  simp only [dz] at hz
  rw [S.toGerm.map_d_five S.c₁ (S.mem_const y (Φ x)) (hΦ y hy0 hy1) m1 m4 m5] at hz
  simp only [S.d_const, map_zero] at hz
  simp only [dz] at e1 e4 e5
  simp only [omegaS, dz]
  rw [e1, e4, e5] at hz
  linear_combination hz

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
