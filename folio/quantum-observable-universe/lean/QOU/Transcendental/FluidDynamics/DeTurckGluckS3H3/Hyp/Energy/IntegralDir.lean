import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `integral_dir`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `integral_dir`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **A field without divergence is orthogonal to all gradients.** -/
theorem integral_dir (h : CDiff 1 V) (hs : HasCompactSupport V) (hd : ∀ x, div V x = 0) (y : H3) {g : H3 → T3} {g' : Fin 3 → H3 → T3}
    (hg : HasFlow flow g g') : ∫ x, ∑ a, rot x (V (y * x)) a • g' a x ∂vol = 0 := by
  have hV := h.hasFlow y
  have hf : ∀ a, HasFlow (fun _ : Unit => flow a) (fun x => rot x (V (y * x)) a • g x)
      fun _ x => rot x (V (y * x)) a • g' a x + rot' a x (V (y * x)) (D V (y * x) (fr a x)) a • g x := fun a =>
    ⟨(continuous_coord (continuous_rot hV.cont) a).fun_smul hg.cont, fun _ => ((continuous_coord (continuous_rot hV.cont) a).fun_smul (hg.cont' a)).fun_add
      ((continuous_coord (continuous_rot' hV.cont (hV.cont' a) a) a).fun_smul hg.cont), fun _ x => by
        have := (hasDerivAt_coord' (hasDerivAt_rot a x (hV.deriv a x)) a).smul (hg.deriv a x)
        simp only [flow_zero] at this
        exact this⟩
  have hfl : ∀ a, Flows fun _ : Unit => flow a := fun a => ⟨fun _ => flows.add a, fun _ => flows.cont a⟩
  have hsr : ∀ a, HasCompactSupport fun x => rot x (V (y * x)) a • g x := fun a => supp_of (isCompact_tsupport_mul hs y) fun x hx => by
    rw [hx]; fin_cases a <;> simp [rot]
  have h1 : ∫ x, ∑ a, (rot x (V (y * x)) a • g' a x + rot' a x (V (y * x)) (D V (y * x) (fr a x)) a • g x) ∂vol = 0 :=
    (integral_finset_sum _ fun a _ => ((hf a).cont' ()).integrable_of_hasCompactSupport ((hf a).hasCompactSupport (hfl a) (hsr a) ())).trans
      (Finset.sum_eq_zero fun a _ => integral_flow (μ := vol) (hfl a) (hf a) (hsr a) ())
  rw [← h1]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  have h2 : ∑ a, rot x (D V (y * x) (fr a x)) a = ∑ a, D V (y * x) (bas a) a := by
    rw [← sum_rot_conj x fun a => D V (y * x) (bas a)]
    exact Finset.sum_congr rfl fun a _ => by rw [← D_eq_sum]
  beta_reduce
  rw [Finset.sum_add_distrib, ← Finset.sum_smul, sum_rot (fun a => D V (y * x) (fr a x)), h2, ← div_eq, hd, zero_smul, add_zero]

end QOU.FluidDynamics.H3
