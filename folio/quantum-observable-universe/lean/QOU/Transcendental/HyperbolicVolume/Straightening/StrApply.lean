import QOU.Transcendental.HyperbolicVolume.Straightening.StraightCongr

set_option autoImplicit false

/-!
# Straightening of singular simplices: `str_apply`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `str_apply`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

/-- The `i`-th vertex of the topological simplex. -/
noncomputable def vertex (i : ι) : Bary ι :=
  ⟨Pi.single i 1, by simp [Bary]⟩

/-- The vertices of a singular simplex. -/
noncomputable def verts (σ : C(Bary ι, H3)) (i : ι) : H3 := σ (vertex i)

/-- **The straightening of a singular simplex**: the straight simplex on its vertices. -/
noncomputable def str (σ : C(Bary ι, H3)) : C(Bary ι, H3) :=
  ⟨straight (verts σ), continuous_straight _⟩

theorem str_apply (σ : C(Bary ι, H3)) (f : Bary ι) : str σ f = straight (verts σ) f := rfl

end Straight
end QOU.HyperbolicVolume
