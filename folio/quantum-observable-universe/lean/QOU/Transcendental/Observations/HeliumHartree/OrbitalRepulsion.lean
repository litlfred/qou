import QOU.Transcendental.Observations.HeliumHartree.OrbitalKinetic

/-!
# `HeliumHartree`, step 8 of 10: `orbital_repulsion`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 orbital_repulsion
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

/-- **The repulsion integral** `∬ φ(x)² φ(y)² / ‖x - y‖ = 5c/8`, over `ℝ³ × ℝ³`. -/
theorem orbital_repulsion (hc : 0 < c) :
    Integrable (fun p : E3 × E3 => orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖) ∧
      ∫ p : E3 × E3, orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖ = 5 / 8 * c := by
  have hc2 : 0 < 2 * c := by positivity
  have hc4 : 0 < 4 * c := by positivity
  obtain ⟨m1, w1⟩ := moment 1 hc2
  obtain ⟨m2, w2⟩ := moment 1 hc4
  obtain ⟨m3, w3⟩ := moment 2 hc4
  have split : ∫ r in Ioi (0 : ℝ), (r ^ 1 * exp (-(2 * c * r)) - r ^ 1 * exp (-(4 * c * r)) -
      c * (r ^ 2 * exp (-(4 * c * r)))) = (Nat.factorial 1 : ℝ) / (2 * c) ^ (1 + 1) -
        (Nat.factorial 1 : ℝ) / (4 * c) ^ (1 + 1) - c * ((Nat.factorial 2 : ℝ) / (4 * c) ^ (2 + 1)) := by
    rw [← w1, ← w2, ← w3, ← integral_const_mul]
    exact (integral_sub (m1.sub m2) (m3.const_mul c)).trans
      (congrArg (· - _) (integral_sub m1 m2))
  have ae0 : ∀ᵐ x : E3, x ≠ 0 := compl_mem_ae_iff.2 (measure_singleton (0 : E3))
  have e : EqOn (fun r => c ^ 3 / π * (r ^ 1 * exp (-(2 * c * r)) - r ^ 1 * exp (-(4 * c * r)) -
      c * (r ^ 2 * exp (-(4 * c * r))))) (fun r => r ^ 2 * (density c r * cloud c r)) (Ioi 0) :=
    fun r hr => by
      have hr0 : r ≠ 0 := ne_of_gt hr
      have hx : exp (-(4 * c * r)) = exp (-(2 * c * r)) * exp (-(2 * c * r)) := by
        rw [← exp_add]; congr 1; ring
      simp only [density, cloud, hx]; field_simp; ring
  have hi : Integrable fun x : E3 => density c ‖x‖ * cloud c ‖x‖ := by
    rw [integrable_radial (f := fun r => density c r * cloud c r)]
    exact IntegrableOn.congr_fun (((m1.sub m2).sub (m3.const_mul c)).const_mul _) e
      measurableSet_Ioi
  have hv : ∫ x : E3, density c ‖x‖ * cloud c ‖x‖ = 5 / 8 * c := by
    rw [integral_radial (fun r => density c r * cloud c r),
      ← setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul, split]
    field_simp; norm_num [Nat.factorial]; try ring
  have inner : ∀ x : E3, x ≠ 0 →
      Integrable (fun y => orbital c x ^ 2 * orbital c y ^ 2 / ‖x - y‖) ∧
      ∫ y, orbital c x ^ 2 * orbital c y ^ 2 / ‖x - y‖ = density c ‖x‖ * cloud c ‖x‖ := by
    intro x hx
    obtain ⟨h1, h2⟩ := orbital_potential hc hx
    simp only [mul_div_assoc]
    exact ⟨h1.const_mul _, by rw [integral_const_mul, h2, orbital_sq hc]⟩
  have hint : Integrable
      (fun p : E3 × E3 => orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖) := by
    have hm : AEStronglyMeasurable
        (fun p : E3 × E3 => orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖)
        (volume.prod volume) := by
      refine Measurable.aestronglyMeasurable ?_
      unfold orbital; fun_prop
    refine (integrable_prod_iff hm).2 ⟨ae0.mono fun x hx => (inner x hx).1, hi.congr ?_⟩
    refine ae0.mono fun x hx => ?_
    simp only
    rw [← (inner x hx).2]
    refine integral_congr_ae (.of_forall fun y => ?_)
    exact (Real.norm_of_nonneg (by positivity)).symm
  refine ⟨hint, ?_⟩
  rw [show (volume : Measure (E3 × E3)) = volume.prod volume from rfl, integral_prod _ hint, ← hv]
  exact integral_congr_ae (ae0.mono fun x hx => (inner x hx).2)

end QOU.Observations.HeliumHartree
