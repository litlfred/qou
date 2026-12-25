import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.GammaSOfRealRe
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

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `Abstract`, step 9 of 23: `mixed_identityS`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mixed_identityS
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **D1b, abstract (mixed derivative).** -/
theorem mixed_identityS (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y) :
    S.gammaS φ (y / x) * (starRingEnd ℂ) (-y / x ^ 2) * (1 / x)
      - S.gammaS φ (y / x * ((1 - x) / (1 - y))) * (starRingEnd ℂ) (-y / (x ^ 2 * (1 - y)))
          * ((1 - x) / (x * (1 - y) ^ 2))
      + S.gammaS φ ((1 - x) / (1 - y)) * (starRingEnd ℂ) (-1 / (1 - y))
          * ((1 - x) / (1 - y) ^ 2) = 0 := by
  have h1y : 1 - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hxy2 : x * (1 - y) ^ 2 ≠ 0 := mul_ne_zero hx0 (pow_ne_zero 2 h1y)
  have h1y2 : (1 - y) ^ 2 ≠ 0 := pow_ne_zero 2 h1y
  obtain ⟨a0, a1, b0, b1, c0, c1⟩ := args_ne hx0 hx1 hy0 hy1 hxy
  set ω : ℂ → ℂ := S.omegaS φ with hωdef
  have mω : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z ω := fun z h0 h1 => S.mem_dz (hΦ z h0 h1)
  have g1 : HasDerivAt (fun x => y / x) (-y / x ^ 2) x := by
    convert (hasDerivAt_const x y).div (hasDerivAt_id x) hx0 using 1
    all_goals first | ring1 | simp | (funext xx; simp)
  have g5 : HasDerivAt (fun x => (1 - x) / (1 - y)) (-1 / (1 - y)) x := by
    convert ((hasDerivAt_const x (1 : ℂ)).sub (hasDerivAt_id x)).div_const (1 - y) using 1
    all_goals first | ring1 | simp | (funext xx; simp)
  have g4 : HasDerivAt (fun x => y / x * ((1 - x) / (1 - y))) (-y / (x ^ 2 * (1 - y))) x := by
    convert g1.mul g5 using 1
    field_simp
    ring
  have a1' : AnalyticAt ℂ (fun x : ℂ => y / x) x := by fun_prop (disch := assumption)
  have a4' : AnalyticAt ℂ (fun x : ℂ => y / x * ((1 - x) / (1 - y))) x := by
    fun_prop (disch := assumption)
  have a5' : AnalyticAt ℂ (fun x : ℂ => (1 - x) / (1 - y)) x := by
    fun_prop (disch := assumption)
  have k1 : AnalyticAt ℂ (fun x : ℂ => 1 / x) x := by fun_prop (disch := assumption)
  have k4 : AnalyticAt ℂ (fun x : ℂ => (1 - x) / (x * (1 - y) ^ 2)) x := by
    fun_prop (disch := assumption)
  have k5 : AnalyticAt ℂ (fun x : ℂ => (1 - x) / (1 - y) ^ 2) x := by
    fun_prop (disch := assumption)
  have m1 := S.mem_comp (f := ω) a1' (mω _ a0 a1)
  have m4 := S.mem_comp (f := ω) a4' (mω _ b0 b1)
  have m5 := S.mem_comp (f := ω) a5' (mω _ c0 c1)
  have t1 := S.dzb_mul_holo m1 k1
  have t4 := S.dzb_mul_holo m4 k4
  have t5 := S.dzb_mul_holo m5 k5
  have e1 := S.dzb_comp (f := ω) a1' (mω _ a0 a1)
  have e4 := S.dzb_comp (f := ω) a4' (mω _ b0 b1)
  have e5 := S.dzb_comp (f := ω) a5' (mω _ c0 c1)
  rw [g1.deriv] at e1
  rw [g4.deriv] at e4
  rw [g5.deriv] at e5
  have hev : (fun x' => -ω y + ω (y / x') * (1 / x')
      - ω (y / x' * ((1 - x') / (1 - y))) * ((1 - x') / (x' * (1 - y) ^ 2))
      + ω ((1 - x') / (1 - y)) * ((1 - x') / (1 - y) ^ 2)) =ᶠ[𝓝 x] fun _ => (0 : ℂ) := by
    have hV : IsOpen ({0, 1, y}ᶜ : Set ℂ) := (Set.toFinite _).isClosed.isOpen_compl
    filter_upwards [hV.mem_nhds (by simp [hx0, hx1, hxy])] with x' hx'
    simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hx'
    obtain ⟨h0, h1, h2⟩ := hx'
    exact first_identityS hΦ h5 h0 h1 hy0 hy1 h2
  have hz : S.dzb (fun x' => -ω y + ω (y / x') * (1 / x')
      - ω (y / x' * ((1 - x') / (1 - y))) * ((1 - x') / (x' * (1 - y) ^ 2))
      + ω ((1 - x') / (1 - y)) * ((1 - x') / (1 - y) ^ 2)) x = 0 := by
    simp only [dzb]
    rw [S.d_congr hev, S.d_const, map_zero]
  simp only [dzb] at hz
  rw [S.toGerm.map_d_four S.c₂ (S.mem_const x (-ω y)) (S.mem_mul m1 (S.mem_holo k1))
    (S.mem_mul m4 (S.mem_holo k4)) (S.mem_mul m5 (S.mem_holo k5))] at hz
  simp only [dzb] at t1 t4 t5 e1 e4 e5
  rw [t1, t4, t5, e1, e4, e5, S.toGerm.d_const, map_zero] at hz
  simp only [gammaS, dzb]
  linear_combination hz

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
