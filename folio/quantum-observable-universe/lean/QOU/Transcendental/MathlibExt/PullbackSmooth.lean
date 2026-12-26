import QOU.Transcendental.MathlibExt.PullbackSmooth.ContDiffOnCompContinuousLinearMap

/-!
# The pullback of a smooth form is smooth

Let `f` be a continuous alternating map and `L` a continuous linear map.  The composite
`f ∘ (L, …, L)` is linear in `f` and polynomial in `L`, so it depends smoothly on the pair.
Hence the pullback of a form of class `Cᵐ` along a map of class `Cᵐ⁺¹` is of class `Cᵐ`.
This holds for arbitrary normed spaces over a nontrivially normed field of characteristic zero.

The composite is first formed among continuous multilinear maps, where Mathlib supplies its
smoothness.  In characteristic zero the alternating maps are a continuous direct summand, the
projection being `(n!)⁻¹` times the alternatization, and this returns the statement to
alternating maps.

* `ManifoldForms.alternatizationL`: alternatization as a continuous linear map.
* `ManifoldForms.contDiffOn_compContinuousLinearMap`: smoothness of the composite.
* `ManifoldForms.contDiffOn_pullback`: smoothness of the pullback.

Archimedean step: T3 `ManifoldForms.contDiffOn_pullback`
-/

namespace ManifoldForms

open ContinuousAlternatingMap Set
open scoped ContDiff

variable {𝕜 E E' F X : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  [NormedAddCommGroup X] [NormedSpace 𝕜 X] {n : ℕ}

variable [CharZero 𝕜]

/-- The pullback of a form of class `Cᵐ` along a map of class `Cᵐ⁺¹` is of class `Cᵐ`. -/
theorem contDiffOn_pullback {m r : WithTop ℕ∞} (hm : m + 1 ≤ r) {U : Set E} {V : Set E'}
    (hU : IsOpen U) {φ : E → E'} (hφ : ContDiffOn 𝕜 r φ U) (hUV : MapsTo φ U V)
    {η : E' → E' [⋀^Fin n]→L[𝕜] F} (hη : ContDiffOn 𝕜 m η V) :
    ContDiffOn 𝕜 m (pullback φ η) U :=
  contDiffOn_compContinuousLinearMap
    (hη.comp (hφ.of_le (le_self_add.trans hm)) hUV) (hφ.fderiv_of_isOpen hU hm)

end ManifoldForms
