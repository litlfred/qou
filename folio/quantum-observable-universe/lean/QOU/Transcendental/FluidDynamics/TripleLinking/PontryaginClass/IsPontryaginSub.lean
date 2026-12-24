import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Deg3Eq
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Homotopic3Symm
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Homotopic3Trans
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.NormQF
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.NormQI
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.QIRotL
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.SphDegSubOfHomotopic

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `isPontryagin_sub`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `isPontryagin_sub`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- Two values of Pontryagin's invariant differ by the degree of a map that commutes with `g'` up to homotopy. -/
theorem isPontryagin_sub {g g' : E3 → E3} {p : Fin 3 → ℤ} (h : SphMap (fun x => qI (g' x)) p) {n n' : ℤ} (hn : IsPontryagin g g' n)
    (hn' : IsPontryagin g g' n') : ∃ a : Fin 3 → ℤ, n' - n = 2 * ∑ i, a i * p i := by
  obtain ⟨w, cw, pw, dw, hH⟩ := hn
  obtain ⟨w', cw', pw', dw', hH'⟩ := hn'
  obtain ⟨K, cK, K0, K1, pK, uK⟩ := hH'.symm.trans hH
  have k1 : ∀ q, ‖qI (K q)‖ = 1 := fun q => by rw [norm_qI, uK]
  obtain ⟨a, m⟩ := sphDeg_sub_of_homotopic h (W := fun x => qF (w x).v) (W' := fun x => qF (w' x).v) (qF.contDiff.comp cw) (qF.contDiff.comp cw')
    (fun x i => by simp only [pw x i]) (fun x i => by simp only [pw' x i]) (fun x => by rw [norm_qF, (w x).norm_v])
    (fun x => by rw [norm_qF, (w' x).norm_v]) (K := fun q => qI (K q)) (qI.continuous.comp cK)
    (fun t x i => congrArg qI (pK t x i)) k1 (fun q => im_sq (isIm_quatI _) (by
      have e := normSq_coord (qI (K q)); rw [k1, show (qI (K q)).re = 0 from rfl] at e; linarith))
    (fun x => (congrArg qI (K0 x)).trans (qI_rotL _ _)) (fun x => (congrArg qI (K1 x)).trans (qI_rotL _ _))
  rw [← deg3_eq cw, ← deg3_eq cw', dw, dw'] at m
  refine ⟨-a, ?_⟩
  have : ((n' - n : ℤ) : ℝ) = ((2 * ∑ i, (-a) i * p i : ℤ) : ℝ) := by
    push_cast [Pi.neg_apply]
    simp only [neg_mul, Finset.sum_neg_distrib]
    linarith
  exact_mod_cast this

end QOU.TripleLinking
