import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.EndClassAux
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop: `end_class`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `end_class`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The end of a lift determines the degrees of the loop.** -/
theorem end_class {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} (cf : Continuous f) (pf : IsPer f) (uf : ∀ x, IsUI (f x))
    (hb : ∀ x, f (zeroAt 2 x) = f x) {W : pathGroup f} {p a : Fin 3 → ℤ} (ha : a 2 = 0) (h0 : ∀ x, W.1 (0, x) = 1)
    (h1 : ∀ x, (W.1 (1, x) : ℍ[ℝ]) = expMap a f x) (hW : HasDegs (conjLoop W.1 f) p) : p 0 = a 1 ∧ p 1 = -a 0 := by
  have s1 : SphMap (stdMap 1) (Pi.single 0 (-1)) := by
    have : (Pi.single 0 (-1) : Fin 3 → ℤ) = ![-1, 0, 0] := by decide
    rw [this]; exact sphMap_stdMap_one
  have s0 : SphMap (stdMap 0) (Pi.single 1 1) := by
    have : (Pi.single 1 1 : Fin 3 → ℤ) = ![0, 1, 0] := by decide
    rw [this]; exact sphMap_stdMap_zero
  have e1 := end_class_aux hD (i := 0) (j := 1) (by decide) (by decide) (by decide) s1 cf pf uf hb ha h0 h1 hW
  have e0 := end_class_aux hD (i := 1) (j := 0) (by decide) (by decide) (by decide) s0 cf pf uf hb ha h0 h1 hW
  exact ⟨by rw [e1]; ring, by rw [e0]; ring⟩

end QOU.TripleLinking
