import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.BSAdd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.BSSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.CdiffTurn
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.DivTurn
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.IntegralBuPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.IsCompactTsupportInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.LamDiv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.LamGrad
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.TurnNe

/-!
# The four properties do not determine the operator on `H³`: `exists_other_operator`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `exists_other_operator`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The operator is not determined by the four properties on fields with divergence.** -/
theorem exists_other_operator : ∃ A : (H3 → T3) → H3 → T3,
    (∀ V W, CDiff ⊤ V → HasCompactSupport V → CDiff ⊤ W → HasCompactSupport W → A (V + W) = A V + A W) ∧
    (∀ (r : ℝ) V, A (r • V) = r • A V) ∧
    (∀ V, CDiff ⊤ V → HasCompactSupport V → CDiff ⊤ (A V) ∧ (∀ y, div (A V) y = 0) ∧
      ((∃ f : H3 → ℝ, CDiff ⊤ f ∧ ∀ x, V x = grad f x) → A V = 0) ∧
      ((∀ x, div V x = 0) → A V = BS V ∧ MemLp (A V) 2 vol ∧ ∀ y, curl (A V) y = V y)) ∧
    ∃ V, CDiff ⊤ V ∧ HasCompactSupport V ∧ A V ≠ BS V := by
  have c2 : ∀ {V : H3 → T3}, CDiff ⊤ V → HasCompactSupport V → Integrable (fun x => V x⁻¹ 2) vol := fun h hs =>
    ((EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).continuous.comp (h.continuous.comp continuous_inv)).integrable_of_hasCompactSupport
      (HasCompactSupport.comp_left (isCompact_tsupport_inv hs) (g := fun v : T3 => v 2) rfl)
  refine ⟨fun V y => BS V y - lam V • turnField y, fun V W hV hs hW hs' => funext fun y => ?_, fun r V => funext fun y => ?_,
    fun V hV hs => ?_, fun p => bu p • bas 2, ContDiffOn.smul (cdiff_bu ⊤) contDiffOn_const,
    HasCompactSupport.smul_right (f := bu) isCompact_tsupport_bu, fun h => ?_⟩
  · have e : lam (V + W) = lam V + lam W := integral_add (c2 hV hs) (c2 hW hs')
    simp only [Pi.add_apply, BS_add hV.continuous hs hW.continuous hs', e, add_smul]
    abel
  · have e : lam (r • V) = r * lam V := integral_const_mul r _
    simp only [Pi.smul_apply, BS_smul, e, smul_sub, mul_smul]
  · have h1 := hV.mono (m := 1) le_top
    have ht := (cdiff_turn ⊤).clm (lam V • ContinuousLinearMap.id ℝ T3)
    have ht1 := (cdiff_turn 1).clm (lam V • ContinuousLinearMap.id ℝ T3)
    obtain ⟨-, d, g, -, -, u⟩ := DeTurckGluck.biotSavartH3 ⊤ V le_top hV hs
    refine ⟨(hV.BS hs).sub ht, fun y => ?_, fun ⟨f, hf, e⟩ => funext fun y => ?_, fun hd => ?_⟩
    · refine (div_sub (h1.BS hs) ht1 y).trans ?_
      rw [d, zero_sub, neg_eq_zero]
      exact (div_smul (cdiff_turn 1) (lam V) y).trans (by rw [div_turn, mul_zero])
    · have hf1 := hf.mono (m := 1) le_top
      beta_reduce
      rw [g ⟨f, hf1, e⟩, lam_grad hs hf1 e]; simp
    · have e : (fun y => BS V y - lam V • turnField y) = BS V := funext fun y => by rw [lam_div h1 hs hd, zero_smul, sub_zero]
      obtain ⟨m, c, -⟩ := u hd
      beta_reduce
      rw [e]; exact ⟨rfl, m, c⟩
  · have e := congrFun h (flow 0 (1 / 100))
    have hl : lam (fun p => bu p • bas 2) = ∫ p, bu p ∂vol := by
      refine integral_congr_ae (Eventually.of_forall fun x => ?_)
      simp [bas_apply, bu, ch_inv]
    simp only [sub_eq_self, smul_eq_zero, hl, turn_ne, or_false, integral_bu_pos.ne'] at e

end QOU.FluidDynamics.H3
