import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import MathlibExt.LieValuedForms

/-!
# Transport up to an intermediate time

Rescaling the time turns the transport up to `s` into a transport on `[0, 1]`.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 IsTransport.rescale
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- Rescaling the time. -/
theorem IsTransport.rescale {X U : ℝ → A} (h : IsTransport X U) {s : ℝ} (hs : s ∈ I) :
    IsTransport (fun u => s • X (s * u)) (fun u => U (s * u)) := by
  refine ⟨by simp [h.1], fun t ht => ?_⟩
  have hm : MapsTo (fun u : ℝ => s * u) I I := fun u hu =>
    ⟨mul_nonneg hs.1 hu.1, mul_le_one₀ hs.2 hu.1 hu.2⟩
  have := (h.2 _ (hm ht)).scomp t ((hasDerivAt_id t).const_mul s).hasDerivWithinAt hm
  simpa [Function.comp_def, mul_smul_comm] using this

end SurfaceStokes
