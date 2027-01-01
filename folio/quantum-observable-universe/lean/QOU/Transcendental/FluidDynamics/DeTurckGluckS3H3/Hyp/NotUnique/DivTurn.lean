import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.CdiffTurn
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.HasDerivAtChMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.HasDerivAtHyMul

/-!
# The four properties do not determine the operator on `H³`: `div_turn`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `div_turn`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma div_turn (x : H3) : div turnField x = 0 := by
  have h : ∀ a, ∃ r : ℝ, D turnField x (bas a) = (r * gch x a) • !₂[-hy x 1, hy x 0, 0] + bu x • !₂[-dhy x (bas a) 1, dhy x (bas a) 0, 0] ∧
      r = deriv smoothTransition (1 / 4096 - (ch x - 1)) * -1 := fun a => by
    refine ⟨_, ?_, rfl⟩
    have h1 := hasDerivAt_ch_mul a x
    have h2 := hasDerivAt_coord' (hasDerivAt_hy_mul a x)
    have h3 : HasDerivAt smoothTransition (deriv smoothTransition (1 / 4096 - (ch (x * flow a 0) - 1))) (1 / 4096 - (ch (x * flow a 0) - 1)) :=
      ((smoothTransition.contDiff (n := 1)).differentiable one_ne_zero _).hasDerivAt
    have h4 := h3.comp (0 : ℝ) ((h1.sub_const 1).const_sub (1 / 4096))
    have h5 : HasDerivAt (fun s => (!₂[-hy (x * flow a s) 1, hy (x * flow a s) 0, 0] : T3)) !₂[-dhy x (bas a) 1, dhy x (bas a) 0, 0] 0 := by
      refine hasDerivAt_coords fun i => ?_
      fin_cases i
      · first | simpa using (h2 1).fun_neg | simpa using (h2 1).neg
      · simpa using h2 0
      · simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ)
    have h6 := h4.smul h5
    refine ((cdiff_turn 1).hasDerivAt_mul_flow a x).unique (h6.congr_deriv ?_)
    simp only [Function.comp, mul_flow_zero]
    rw [add_comm]
    congr 2
    ring
  rw [div_eq, Fin.sum_univ_three]
  obtain ⟨r, h0, hr⟩ := h 0
  obtain ⟨r', h1, hr'⟩ := h 1
  obtain ⟨r'', h2, -⟩ := h 2
  obtain rfl := hr.trans hr'.symm
  rw [h0, h1, h2]
  simp [turnField, dhy, gch, bas_apply]
  ring

end QOU.FluidDynamics.H3
