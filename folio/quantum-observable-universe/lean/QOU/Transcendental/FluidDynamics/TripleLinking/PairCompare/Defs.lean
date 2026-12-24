import QOU.Core.TripleLinking.CommutatorRatio
import QOU.Core.TripleLinking.GroupCancellation
import QOU.Transcendental.FluidDynamics.TripleLinking.PairClass
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist

/-!
# The composition law for two pairs of curves: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Conjugation by `V` takes the paths over `f'` to the paths over `f`. -/
noncomputable def pathTransport {f f' : E3 → ℍ[ℝ]} (V : C(E3, UQ)) (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x)
    (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x) : pathGroup f' →* pathGroup f :=
  MonoidHom.mk' (fun W => ⟨⟨fun q => V q.2 * W.1 q * (V q.2)⁻¹, ((V.continuous.comp continuous_snd).mul W.1.continuous).mul (V.continuous.comp continuous_snd).inv⟩,
    by
      have key : ∀ {w : ℍ[ℝ]} (x : E3), w * f' x = f' x * w → (V x : ℍ[ℝ]) * w * star (V x : ℍ[ℝ]) * f x = f x * ((V x : ℍ[ℝ]) * w * star (V x : ℍ[ℝ])) :=
        fun {w} x hw => by
          have s1 := star_mul_self_of_norm (UQ.norm (V x))
          have s2 := mul_star_self_of_norm (UQ.norm (V x))
          have e : star (V x : ℍ[ℝ]) * f x = f' x * star (V x : ℍ[ℝ]) := by
            calc _ = star (V x : ℍ[ℝ]) * (f x * V x) * star (V x : ℍ[ℝ]) := by rw [mul_assoc, mul_assoc, s2, mul_one]
              _ = _ := by rw [← hV, ← mul_assoc, s1, one_mul]
          rw [mul_assoc, e, ← mul_assoc, mul_assoc (V x : ℍ[ℝ]), hw, ← mul_assoc, hV]; simp only [mul_assoc]
      exact ⟨fun t x i => by show V _ * W.1 _ * (V _)⁻¹ = V _ * W.1 _ * (V _)⁻¹; rw [pV, W.2.1], fun x => key x (W.2.2.1 x), fun x => key x (W.2.2.2 x)⟩⟩)
    fun W W' => Subtype.ext (ContinuousMap.ext fun q => by
      show V q.2 * (W.1 q * W'.1 q) * (V q.2)⁻¹ = V q.2 * W.1 q * (V q.2)⁻¹ * (V q.2 * W'.1 q * (V q.2)⁻¹)
      group)

end QOU.TripleLinking
