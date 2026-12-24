/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.PosLabelsAt

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `tendsto_edgeAt`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

theorem tendsto_edgeAt {r : ℝ} (hr : 2 < r) (n : Fin 4 → Fin 4 → ℕ) :
    Tendsto (fun k => toSpace (edgeAt r n k)) atTop (𝓝 (toSpace (edge r n))) := by
  have e : ∀ a b, a ≠ b → Tendsto (fun k => edgeAt r n k a b) atTop (𝓝 (edge r n a b)) := fun a b hab => by
    refine ((level_limits hr).2.1 (n a b)).congr fun k => ?_
    rw [edgeAt, if_neg hab]; push_cast; ring
  exact (e _ _ (by decide)).prodMk_nhds ((e _ _ (by decide)).prodMk_nhds ((e _ _ (by decide)).prodMk_nhds ((e _ _ (by decide)).prodMk_nhds
    ((e _ _ (by decide)).prodMk_nhds (e _ _ (by decide))))))

end

end QOU.TaylorWoodward
