import QOU.Transcendental.HyperbolicVolume.Ideal.SumIVolFaces

set_option autoImplicit false

/-!
# The orientation of an ideal tetrahedron with a vertex at infinity

Archimedean step: T3 `det4_infty`
-/

namespace QOU.HyperbolicVolume

/-- The orientation of `∞, u, v, w` is that of the triangle `u, v, w`. -/
theorem det4_infty (u v w : ℂ) : det4 (liftB ∘ ![none, some u, some v, some w])
    = (v.re - u.re) * (w.im - u.im) - (v.im - u.im) * (w.re - u.re) := by
  simp [det4, d4, liftB]; ring

end QOU.HyperbolicVolume
