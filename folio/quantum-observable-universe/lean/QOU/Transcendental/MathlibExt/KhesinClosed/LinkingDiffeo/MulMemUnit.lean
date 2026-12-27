import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.RayMem

/-!
# Gauss's linking integral under a diffeomorphism: `mul_mem_unit`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 mul_mem_unit
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}

lemma mul_mem_unit {u τ : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hτ : τ ∈ Icc (0 : ℝ) 1) :
    u * τ ∈ Icc (0 : ℝ) 1 :=
  ⟨mul_nonneg hu.1 hτ.1, mul_le_one₀ hu.2 hτ.1 hτ.2⟩

end

end MathlibExt.KhesinClosed
