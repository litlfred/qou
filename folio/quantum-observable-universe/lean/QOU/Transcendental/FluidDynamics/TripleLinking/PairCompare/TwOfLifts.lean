import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.CloseUpQuot
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.ConjCancel
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.IHtpCharQRefl

/-!
# The composition law for two pairs of curves: `tw_of_lifts`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

Archimedean step: T2 `tw_of_lifts`

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **Lifts of two loops with the same end give a conjugation of the characteristic maps.** -/
lemma tw_of_lifts {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : CurvePair X Y) {b b' : S3}
    {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x) (fV : D (fun x => (V x : ℍ[ℝ])) = 0)
    (hV : ∀ x, (V x : ℍ[ℝ]) * chB X' Y' b' x = chB X Y b x * V x) {c c' : ℝ → S3} (hc : BaseLoop X Y b c) (hc' : BaseLoop X' Y' b' c') {a : Fin 3 → ℤ}
    {W : pathGroup (chB X Y b)} {W' : pathGroup (chB X' Y' b')} (hW : LoopLift X Y b c a W) (hW' : LoopLift X' Y' b' c' a W') :
    W * (pathTransport V pV hV W')⁻¹ ∈ loopGroup (chB X Y b) ∧ IsConjTwist D (charQ X Y c) (charQ X' Y' c') (D (closeUp (W * (pathTransport V pV hV W')⁻¹).1)) := by
  have uV : UMap fun x => (V x : ℍ[ℝ]) := ⟨continuous_subtype_val.comp V.continuous, fun x i => by simp only [pV], fun x => UQ.norm _⟩
  have m : W * (pathTransport V pV hV W')⁻¹ ∈ loopGroup (chB X Y b) := by
    refine ⟨fun x => ?_, fun x => ?_⟩
    · show W.1 (0, x) * (V x * W'.1 (0, x) * (V x)⁻¹)⁻¹ = 1
      rw [hW.start, hW'.start]; group
    · show W.1 (1, x) * (V x * W'.1 (1, x) * (V x)⁻¹)⁻¹ = 1
      rw [mul_inv_eq_one, eq_mul_inv_iff_mul_eq]
      refine Subtype.ext ?_
      show (W.1 (1, x) : ℍ[ℝ]) * V x = V x * (W'.1 (1, x) : ℍ[ℝ])
      rw [hW.stop, hW'.stop, expMap, expMap]
      simp only [circ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hV]
  have um := uMap_closeUp (W * (pathTransport V pV hV W')⁻¹).2.1 fun x => (m.1 x).trans (m.2 x).symm
  refine ⟨m, _, um.mul uV, by rw [hD.mul um uV, fV, add_zero], ?_⟩
  have e : (fun x => closeUp (W * (pathTransport V pV hV W')⁻¹).1 x * (V x : ℍ[ℝ]) * charQ X' Y' c' x * star (closeUp (W * (pathTransport V pV hV W')⁻¹).1 x * (V x : ℍ[ℝ])))
      = charQ X Y c := funext fun x => by
    rw [← hW.conjLoop_eq hc.per, ← hW'.conjLoop_eq hc'.per, conjLoop, conjLoop]
    exact conj_cancel (closeUp_quot pV hV W W' x) (hV x) (UQ.norm _)
  rw [e]
  exact iHtp_charQ_refl h hc.per hc.off

end QOU.TripleLinking
