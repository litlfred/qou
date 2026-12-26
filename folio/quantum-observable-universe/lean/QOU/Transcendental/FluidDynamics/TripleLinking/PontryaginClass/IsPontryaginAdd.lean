import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Deg3Eq
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.NormQF
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.QIInj
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.QIRotL
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Structure

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `isPontryagin_add`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `isPontryagin_add`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- Pontryagin's invariant can be changed by `2 (a·p)`. -/
theorem isPontryagin_add {g g' : E3 → E3} {p : Fin 3 → ℤ} (h : SphMap (fun x => qI (g' x)) p) {n : ℤ} (hn : IsPontryagin g g' n) (a : Fin 3 → ℤ) :
    IsPontryagin g g' (n + 2 * ∑ i, a i * p i) := by
  obtain ⟨w, cw, pw, dw, hH⟩ := hn
  let e : E3 → ℍ[ℝ] := expMap (-a) (fun x => qI (g' x))
  let W : E3 → ℍ[ℝ] := fun x => qF (w x).v
  have W1 : ∀ x, ‖W x‖ = 1 := fun x => by simp only [W, norm_qF, (w x).norm_v]
  have e1 : ∀ x, ‖e x‖ = 1 := fun x => norm_circ (h.im x) (h.unit x) (cos_sq_add_sin_sq _)
  have cW : ContDiff ℝ 1 W := qF.contDiff.comp cw
  have ce : ContDiff ℝ 1 e := contDiff_expMap _ h.smooth
  have pW : IsPer W := fun x i => by simp only [W, pw x i]
  have pe : IsPer e := per_expMap _ h.per
  have u1 : ∀ x, ‖W x * e x‖ = 1 := fun x => by rw [norm_mul, W1, e1, one_mul]
  have cu := cW.mul ce
  let u : E3 → S3 := fun x => ptS (W x * e x) (u1 x)
  have cu' : ContDiff ℝ 1 fun x => (u x).v := by
    refine contDiff_euclidean.2 fun i => ?_
    let f0 : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.re, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_re⟩
    let f1 : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.imI, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_imI⟩
    let f2 : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.imJ, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_imJ⟩
    let f3 : ℍ[ℝ] →L[ℝ] ℝ := ⟨⟨⟨fun q => q.imK, fun _ _ => rfl⟩, fun _ _ => rfl⟩, Quaternion.continuous_imK⟩
    fin_cases i
    · exact f0.contDiff.comp cu
    · exact f1.contDiff.comp cu
    · exact f2.contDiff.comp cu
    · exact f3.contDiff.comp cu
  refine ⟨u, cu', fun x i => ?_, ?_, ?_⟩
  · have : W (x + Pi.single i 1) * e (x + Pi.single i 1) = W x * e x := by rw [pW x i, pe x i]
    simp only [u, this]
  · rw [deg3_eq cu']
    show sphDeg (fun x => W x * e x) = _
    rw [sphDeg_mul cW ce pW pe W1 e1, ← deg3_eq cw, dw, sphDeg_expMap h]
    push_cast [Pi.neg_apply]
    simp only [neg_mul, Finset.sum_neg_distrib]
    ring
  · have : (fun x => -rotL (u x) (g' x)) = fun x => -rotL (w x) (g' x) := funext fun x => qI_inj (by
      rw [qI_rotL, qI_rotL]
      show W x * e x * qI (g' x) * star (W x * e x) = W x * qI (g' x) * star (W x)
      have c : e x * qI (g' x) = qI (g' x) * e x := by
        simp only [e, expMap, circ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
      calc _ = W x * (e x * qI (g' x)) * star (e x) * star (W x) := by rw [star_mul]; noncomm_ring
        _ = W x * qI (g' x) * (e x * star (e x)) * star (W x) := by rw [c]; noncomm_ring
        _ = _ := by rw [mul_star_self_of_norm (e1 x), mul_one])
    rw [this]; exact hH

end QOU.TripleLinking
