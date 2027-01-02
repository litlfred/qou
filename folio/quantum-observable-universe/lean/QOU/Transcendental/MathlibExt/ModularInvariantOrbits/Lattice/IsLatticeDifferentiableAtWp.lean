import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeWpEq

/-!
# The Weierstrass function of a lattice: `IsLattice.differentiableAt_wp`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.differentiableAt_wp`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The Weierstrass function is holomorphic off the lattice. -/
theorem IsLattice.differentiableAt_wp (h : IsLattice ω) {z : ℂ} (hz : z ∈ off ω) :
    DifferentiableAt ℂ (wp ω) z := by
  obtain ⟨-, -, s, -, -, -, h3⟩ := h.tail 0 (R := ‖z‖ + 1) (by positivity)
  rw [show wp ω = _ from funext (h.wp_eq s)]
  refine (DifferentiableAt.fun_sum fun g _ => differentiableAt_term fun e => hz ⟨g, e.symm⟩).add ?_
  exact h3.differentiableAt (Metric.isOpen_ball.mem_nhds (by simp))

end

end MathlibExt.ModularInvariantOrbits
