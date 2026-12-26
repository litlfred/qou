/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.EdgesEq

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `hasEdges_of`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

theorem hasEdges_of {l : Fin 4 → Fin 4 → ℝ} {p : Fin 4 → H3} (s : ∀ a b, l a b = l b a) (z : ∀ a, l a a = 0) (h : edges p = toSpace l) :
    HasEdges l p := by
  simp only [edges, toSpace, Prod.mk.injEq] at h
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  intro a b
  fin_cases a <;> fin_cases b <;> first | exact (dist_self _).trans (z _).symm | assumption | (rw [dist_comm, s]; assumption)

end

end QOU.TaylorWoodward
