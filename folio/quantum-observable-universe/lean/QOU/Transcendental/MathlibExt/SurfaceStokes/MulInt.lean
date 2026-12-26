import QOU.Transcendental.MathlibExt.SurfaceStokes.OrderedProduct
import MathlibExt.LieValuedForms

/-!
# The multiplicative integral

`mulInt X` is the limit of the ordered products of `X`; it is the end value of the transport of `X`.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 mulInt_eq
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

variable [CompleteSpace A]

/-- The multiplicative integral `∏ (1 + X dt)` over `[0, 1]`: the limit of the ordered products. -/
noncomputable def mulInt (X : ℝ → A) : A := limUnder atTop (orderedProd X)

/-- The multiplicative integral is the end value of the transport. -/
theorem mulInt_eq [NormOneClass A] {X Y U : ℝ → A} (hX : ContinuousOn X I) (h : IsTransport X U)
    (e : EqOn Y X I) : mulInt Y = U 1 :=
  ((show IsTransport Y U from ⟨h.1, fun t ht => e ht ▸ h.2 t ht⟩).tendsto_orderedProd (hX.congr e)).limUnder_eq

end SurfaceStokes
