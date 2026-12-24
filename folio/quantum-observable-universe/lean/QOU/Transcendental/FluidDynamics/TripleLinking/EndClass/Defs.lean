import QOU.Core.TripleLinking.CircleConjugation
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop

/-!
# The end of a lift determines the degrees of the loop: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The loop of maps into the 2-sphere given by the path `W`. -/
noncomputable def conjLoop (W : ℝ × E3 → UQ) (f : E3 → ℍ[ℝ]) (x : E3) : ℍ[ℝ] := closeUp W x * f x * star (closeUp W x)

/-- The constant path. -/
noncomputable def commPath {f : E3 → ℍ[ℝ]} {e : E3 → ℍ[ℝ]} (he : UMap e) (h : ∀ x, e x * f x = f x * e x) : pathGroup f :=
  ⟨⟨fun q => toUQ (e q.2) (he.unit _), (he.cont.comp continuous_snd).subtype_mk _⟩,
    ⟨fun _ x i => Subtype.ext (he.per x i), h, h⟩⟩

/-- The standard path as an element of the group of paths. -/
noncomputable def stdUPath (j : Fin 3) : pathGroup fun _ => ui :=
  ⟨⟨fun q => toUQ (stdW q.1 (q.2 j)) (norm_stdW _ _), (contDiff_comp_coord j (f := fun q => stdW q.1 q.2) contDiff_stdW).continuous.subtype_mk _⟩,
    ⟨fun u x i => Subtype.ext (by
      show stdW u ((x + Pi.single i 1 : E3) j) = stdW u (x j)
      rw [Pi.add_apply, Pi.single_apply]; split_ifs
      · exact stdW_add_one _ _
      · rw [add_zero]),
    fun x => by show stdW 0 _ * ui = ui * stdW 0 _; rw [stdW_zero _ (by norm_num), one_mul, mul_one],
    fun x => by show stdW 1 _ * ui = ui * stdW 1 _; rw [stdW_one _ (by norm_num)]; exact circ_comm _ _ _⟩⟩

end QOU.TripleLinking
