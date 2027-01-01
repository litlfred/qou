import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- Parameters `(σ, ρ, s, t)` and the two velocities. -/
abbrev Par := (ℝ × ℝ × ℝ × ℝ) × E4 × E4

end QOU.FluidDynamics.S3

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

/-- `comb` as a function on `Par`. -/
noncomputable def cb (f g h : ℝ → ℝ → ℝ) (m : Par) : E4 := comb x y p f g h m.1.1 m.1.2.1 m.1.2.2.1 m.1.2.2.2

/-- A multiple of the first velocity. -/
noncomputable def vx (f : ℝ → ℝ → ℝ) (m : Par) : E4 := f m.1.1 m.1.2.1 • m.2.1

/-- A multiple of the second velocity. -/
noncomputable def vy (f : ℝ → ℝ → ℝ) (m : Par) : E4 := (-f m.1.1 m.1.2.1) • m.2.2

/-- The derivative in `σ`. -/
noncomputable def d1 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₂ B.f₂ D.f₂ m) (vx A.f m) (vy B.f m)
  (cb x y p A.f₁ B.f₁ D.f₁ m) (cb x y p A.f₁₂ B.f₁₂ D.f₁₂ m) (vx A.f₁ m) (vy B.f₁ m)

/-- The derivative in `ρ`. -/
noncomputable def d2 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₁ B.f₁ D.f₁ m) (vx A.f m) (vy B.f m)
  (cb x y p A.f₂ B.f₂ D.f₂ m) (cb x y p A.f₁₂ B.f₁₂ D.f₁₂ m) (vx A.f₂ m) (vy B.f₂ m)

/-- The derivative in `s`. -/
noncomputable def d3 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₁ B.f₁ D.f₁ m) (cb x y p A.f₂ B.f₂ D.f₂ m) (vy B.f m)
  (vx A.f m) (vx A.f₁ m) (vx A.f₂ m) 0

/-- The derivative in `t`. -/
noncomputable def d4 (m : Par) : ℝ := dang (cb x y p A.f B.f D.f m) (cb x y p A.f₁ B.f₁ D.f₁ m) (cb x y p A.f₂ B.f₂ D.f₂ m) (vx A.f m)
  (vy B.f m) (vy B.f₁ m) (vy B.f₂ m) 0

/-- The compact set of the parameters. -/
def box (a b : ℝ) : Set (ℝ × ℝ × ℝ × ℝ) := Icc 0 1 ×ˢ Icc 0 1 ×ˢ Icc 0 a ×ˢ Icc 0 b

/-- The measure on the four parameters. -/
noncomputable def boxMeas (a b : ℝ) : Measure (ℝ × ℝ × ℝ × ℝ) := (volume.restrict (Ioc 0 1)).prod (coneMeas a b)

/-- The velocities at the parameters. -/
noncomputable def par (q : ℝ × ℝ × ℝ × ℝ) : Par := (q, deriv x q.2.2.1, deriv y q.2.2.2)

end QOU.FluidDynamics.S3
