import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import MathlibExt.LieValuedForms

/-!
# A transport may be changed off the unit interval

Being the transport of `X` depends only on the values on `[0, 1]`.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 IsTransport.congr_right
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- A function that agrees with the transport on `[0, 1]` is the transport. -/
theorem IsTransport.congr_right {X U V : ℝ → A} (h : IsTransport X U) (e : EqOn V U I) :
    IsTransport X V := by
  refine ⟨(e ⟨le_rfl, zero_le_one⟩).trans h.1, fun t ht => ?_⟩
  rw [e ht]
  exact (h.2 t ht).congr (fun x hx => e hx) (e ht)

end SurfaceStokes
