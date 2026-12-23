import QOU.Transcendental.MathlibExt.SurfaceStokes.MulInt
import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportRescale

/-!
# Transport up to an intermediate time as a multiplicative integral

`transportTo X s` is the multiplicative integral of `X` over `[0, s]`.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 transportTo_eq
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

variable [CompleteSpace A]

/-- The transport of `X` up to the time `s`. -/
noncomputable def transportTo (X : ℝ → A) (s : ℝ) : A := mulInt fun u => s • X (s * u)

/-- It is the value at `s` of the transport. -/
theorem transportTo_eq [NormOneClass A] {X U : ℝ → A} (hX : ContinuousOn X I)
    (h : IsTransport X U) {s : ℝ} (hs : s ∈ I) : transportTo X s = U s := by
  have hm : MapsTo (fun u : ℝ => s * u) I I := fun u hu =>
    ⟨mul_nonneg hs.1 hu.1, mul_le_one₀ hs.2 hu.1 hu.2⟩
  have := mulInt_eq (Y := fun u => s • X (s * u))
    ((hX.comp (by fun_prop) hm).const_smul s) (h.rescale hs) fun _ _ => rfl
  simpa [transportTo] using this

end SurfaceStokes
