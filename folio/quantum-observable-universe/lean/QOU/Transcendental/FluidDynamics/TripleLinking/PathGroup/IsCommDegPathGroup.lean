import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.IsUIComm
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.UHtpCloseUp
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.UMapCloseUp
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.UQNorm

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `isCommDeg_pathGroup`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `isCommDeg_pathGroup`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The degree on the group of paths.** -/
theorem isCommDeg_pathGroup {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} (hf : ∀ x, IsUI (f x)) :
    IsCommDeg (loopGroup f) fun W : pathGroup f => D (closeUp W.1) := by
  have um : ∀ {a : pathGroup f}, a ∈ loopGroup f → UMap (closeUp a.1) := fun {a} ha => uMap_closeUp a.2.1 fun x => (ha.1 x).trans (ha.2 x).symm
  refine ⟨fun {a b} ha hb => hD.mul (um ha) (um hb), fun g k => ⟨fun x => ?_, fun x => ?_⟩, fun g {a} ha => ?_⟩
  · have c : g.1 (0, x) * k.1 (0, x) = k.1 (0, x) * g.1 (0, x) := Subtype.ext ((hf x).comm (g.2.2.1 x) (k.2.2.1 x))
    show g.1 (0, x) * k.1 (0, x) * (g.1 (0, x))⁻¹ * (k.1 (0, x))⁻¹ = 1
    rw [c]; group
  · have c : g.1 (1, x) * k.1 (1, x) = k.1 (1, x) * g.1 (1, x) := Subtype.ext ((hf x).comm (g.2.2.2 x) (k.2.2.2 x))
    show g.1 (1, x) * k.1 (1, x) * (g.1 (1, x))⁻¹ * (k.1 (1, x))⁻¹ = 1
    rw [c]; group
  · have h1 := hD.htp (uHtp_closeUp (K := fun q => g.1 (q.1 * q.2.1, q.2.2) * a.1 q.2 * (g.1 (q.1 * q.2.1, q.2.2))⁻¹)
      (((g.1.continuous.comp (by fun_prop)).mul (a.1.continuous.comp continuous_snd)).mul (g.1.continuous.comp (by fun_prop)).inv)
      (fun τ t x i => by simp only [g.2.1, a.2.1]) (fun τ x => by simp only [ha.1, ha.2, mul_one, mul_inv_cancel]))
    have e1 : (closeUp fun q => g.1 (1 * q.1, q.2) * a.1 q * (g.1 (1 * q.1, q.2))⁻¹) = closeUp (g * a * g⁻¹).1 := by
      simp only [one_mul]; rfl
    have ug : UMap fun x => (g.1 (0, x) : ℍ[ℝ]) :=
      ⟨continuous_subtype_val.comp (g.1.continuous.comp (by fun_prop)), fun x i => by simp only [g.2.1], fun x => UQ.norm _⟩
    have h2 := hD.mul (ug.mul (um ha)) ug.star
    rw [hD.mul ug (um ha)] at h2
    have h3 := hD.mul ug ug.star
    have h4 := hD.mul UMap.one UMap.one
    have e3 : (fun x => (g.1 (0, x) : ℍ[ℝ]) * star (g.1 (0, x) : ℍ[ℝ])) = fun _ => 1 * 1 := funext fun x => by
      rw [mul_star_self_of_norm (UQ.norm _), one_mul]
    rw [e3] at h3
    simp only [one_mul] at h3 h4
    have e2 : (closeUp fun q => g.1 (0 * q.1, q.2) * a.1 q * (g.1 (0 * q.1, q.2))⁻¹) =
        fun x => (g.1 (0, x) : ℍ[ℝ]) * closeUp a.1 x * star (g.1 (0, x) : ℍ[ℝ]) := by
      simp only [zero_mul]; rfl
    simp only [e1, e2] at h1
    rw [← h1, h2]
    linarith

end QOU.TripleLinking
