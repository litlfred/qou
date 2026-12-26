import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.ExistsApprox
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.NormPDerLe
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.TendstoSphDeg

/-!
# The degree of maps into the 3-sphere is additive: `sphDeg_mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `sphDeg_mul`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

variable [NormedSpace ℝ F]

/-- **The degree of maps of the 3-torus into the 3-sphere is additive for products.** -/
theorem sphDeg_mul {f g : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (hg : ContDiff ℝ 1 g) (pf : IsPer f) (pg : IsPer g)
    (hf1 : ∀ x, ‖f x‖ = 1) (hg1 : ∀ x, ‖g x‖ = 1) : sphDeg (fun x => f x * g x) = sphDeg f + sphDeg g := by
  obtain ⟨F, F2, Fp, F1, Fu, Fd⟩ := exists_approx hf.continuous pf hf1
  obtain ⟨G, G2, Gp, G1, Gu, Gd⟩ := exists_approx hg.continuous pg hg1
  obtain ⟨Fd, C, hC⟩ := Fd hf
  obtain ⟨Gd, D, hD⟩ := Gd hg
  have t : ∀ {H : ℕ → E3 → ℍ[ℝ]} {h : E3 → ℍ[ℝ]}, (∀ ε > 0, ∀ᶠ n in atTop, ∀ x, ‖H n x - h x‖ ≤ ε) → ∀ x, Tendsto (fun n => H n x) atTop (𝓝 (h x)) :=
    fun hu x => Metric.tendsto_nhds.2 fun ε hε => by
      filter_upwards [hu _ (half_pos hε)] with n hn
      rw [dist_eq_norm]; exact (hn x).trans_lt (half_lt_self hε)
  have c1 : ∀ {h : E3 → ℍ[ℝ]}, ContDiff ℝ 2 h → ContDiff ℝ 1 h := fun h => h.of_le (by norm_num)
  have e : ∀ {H : ℕ → E3 → ℍ[ℝ]} {h : E3 → ℍ[ℝ]}, (∀ x, Tendsto (fun n => fderiv ℝ (H n) x) atTop (𝓝 (fderiv ℝ h x))) →
      ∀ i x, Tendsto (fun n => pDer (H n) i x) atTop (𝓝 (pDer h i x)) := fun hh i x =>
    ((ContinuousLinearMap.apply ℝ ℍ[ℝ] (Pi.single i (1 : ℝ) : E3)).continuous.tendsto _).comp (hh x)
  have hC' := fun n i x => (norm_pDer_le (F n) i x).trans (hC n x)
  have hD' := fun n i x => (norm_pDer_le (G n) i x).trans (hD n x)
  have dF := fun n x => (c1 (F2 n)).differentiable one_ne_zero x
  have dG := fun n x => (c1 (G2 n)).differentiable one_ne_zero x
  have key := tendsto_sphDeg (G := fun n x => F n x * G n x) (f := fun x => f x * g x) (C := D + C) (fun n => (c1 (F2 n)).mul (c1 (G2 n)))
    (fun n x => by rw [norm_mul, F1, G1, one_mul]) (fun x => (t Fu x).mul (t Gu x)) (fun i x => by
      simp only [pDer_mul (hf.differentiable one_ne_zero x) (hg.differentiable one_ne_zero x), fun n => pDer_mul (dF n x) (dG n x)]
      exact ((t Fu x).mul (e Gd i x)).add ((e Fd i x).mul (t Gu x))) fun n i x => by
      rw [pDer_mul (dF n x) (dG n x)]
      refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
      · rw [norm_mul, F1, one_mul]; exact hD' n i x
      · rw [norm_mul, G1, mul_one]; exact hC' n i x
  refine tendsto_nhds_unique key ?_
  simp only [fun n => sphDeg_mul_aux (F2 n) (G2 n) (Fp n) (Gp n) (F1 n) (G1 n)]
  exact (tendsto_sphDeg (fun n => c1 (F2 n)) F1 (t Fu) (e Fd) hC').add (tendsto_sphDeg (fun n => c1 (G2 n)) G1 (t Gu) (e Gd) hD')

end QOU.TripleLinking
