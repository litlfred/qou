import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.Mover

/-!
# The motion of the points is continuous in time and cluster size

Archimedean step: T3 `Mover.continuous_path`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}

/-- The positions and the velocities are jointly continuous in the time and the size of the clusters. -/
theorem Mover.continuous_path (μ : Mover b ζ) (x : Fin N) :
    (Continuous fun p : ℝ × ℂ => μ.path p.2 p.1 x) ∧ Continuous fun p : ℝ × ℂ => μ.path' p.2 p.1 x := by
  have hz : Continuous μ.z := continuous_iff_continuousAt.2 fun t => (μ.hz t).continuousAt
  have hw : Continuous μ.w := continuous_iff_continuousAt.2 fun t => (μ.hw t).continuousAt
  have hz' := μ.cz'
  have hw' := μ.cw'
  unfold path path'
  exact ⟨by fun_prop, by fun_prop⟩

end KZHolonomy.Cabling
