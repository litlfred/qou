import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential.CoeffInChart

/-!
# A potential of the field in a small chart

In a chart `k` onto `ℝ³` that lies inside a chart of the atlas, the potential `α` of the field `ξ`
has coefficients `a` of class `C¹`, and `curl a = q X`, where `q` is the density of the volume form
and `X` the field in the coordinates of `k`; and `curl a` is of class `C¹`
(`exists_chart_potential`).

Archimedean step: T1 exists_chart_potential exterior derivative under a change of coordinates
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **The potential of the field in a small chart.** -/
theorem exists_chart_potential {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M}
    (hμ : IsVolumeForm μ) (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) :
    ∃ a : R3 → R3, ContDiff ℝ 1 a ∧ ContDiff ℝ 1 (curl a) ∧
      (∀ z, curl a z = chartDensity μ k z • mfderiv I 𝓘(ℝ, R3) k (k.symm z) (ξ (k.symm z))) ∧
      ∀ z v, a z ⬝ᵥ v = α (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) := by
  let φ := extChartAt I x₀
  let Ψ : R3 → R3 := fun z => toR3 (φ (k.symm z))
  let A : R3 → R3 := fun x => toR3 (coeffVec α x₀ (toR3.symm x))
  let Q : R3 → R3 := fun x => toR3 (density μ x₀ (toR3.symm x) • coord ξ x₀ (toR3.symm x))
  have hΨ : ContDiff ℝ 2 Ψ := toR3.contDiff.comp hx.smooth
  have ht : ∀ z, φ (k.symm z) ∈ φ.target := fun z => φ.map_source (hx.mem z)
  have htn : ∀ z, φ.target ∈ 𝓝 (φ (k.symm z)) := hx.nhds
  have hA : ∀ z, ContDiffAt ℝ 1 A (Ψ z) := fun z => by
    refine toR3.contDiff.contDiffAt.comp _ (ContDiffAt.comp (g := coeffVec α x₀) (Ψ z) ?_
      toR3.symm.contDiff.contDiffAt)
    simp only [Ψ, ContinuousLinearEquiv.symm_apply_apply]
    exact (contDiffOn_coeffVec hα.1 x₀).contDiffAt (htn z)
  have hQ : ∀ z, ContDiffAt ℝ 1 Q (Ψ z) := fun z => by
    refine toR3.contDiff.contDiffAt.comp _ (ContDiffAt.comp
      (g := fun u => density μ x₀ u • coord ξ x₀ u) (Ψ z) ?_ toR3.symm.contDiff.contDiffAt)
    simp only [Ψ, ContinuousLinearEquiv.symm_apply_apply]
    exact (((hμ.smooth x₀ _ _ _).contDiffAt (htn z)).of_le (by simp)).smul
      (((hξ x₀).contDiffAt (htn z)).of_le (by simp))
  have hcA : ∀ z, curl A (Ψ z) = Q (Ψ z) := fun z => by
    have e : toR3.symm (Ψ z) = φ (k.symm z) := toR3.symm_apply_apply _
    have h1 : DifferentiableAt ℝ (coeffVec α x₀) (toR3.symm (Ψ z)) := by
      rw [e]; exact ((contDiffOn_coeffVec hα.1 x₀).contDiffAt (htn z)).differentiableAt one_ne_zero
    rw [curl_toR3 h1, curlE_coeff hα (by rw [e]; exact htn z)]
  have hD : ∀ z v, fderiv ℝ Ψ z v = toR3 (fderiv ℝ (fun z => φ (k.symm z)) z v) := fun z v => by
    have h := (toR3.toContinuousLinearMap.hasFDerivAt (x := φ (k.symm z))).comp z
      ((hx.smooth.differentiable (by norm_num)) z).hasFDerivAt
    exact congrArg (fun T => T v) h.fderiv
  have hDΨ : ContDiff ℝ 1 (fderiv ℝ Ψ) := hΨ.fderiv_right (by norm_num)
  let v : R3 → R3 := fun z => mfderiv I 𝓘(ℝ, R3) k (k.symm z) (ξ (k.symm z))
  let ρ : R3 → ℝ := fun z => density μ x₀ (φ (k.symm z))
  have hv : ∀ z, fderiv ℝ Ψ z (ρ z • v z) = Q (Ψ z) := fun z => by
    rw [map_smul, hD]
    simp only [Q, Ψ, ρ, v, φ, ContinuousLinearEquiv.symm_apply_apply, map_smul]
    rw [coord_inChart hk hx]
  have hc : ∀ z, curl (pullCov Ψ A) z = (fderiv ℝ Ψ z).det • ρ z • v z := fun z =>
    curl_pullCov_apply hΨ.contDiffAt ((hA z).differentiableAt one_ne_zero) ((hv z).trans (hcA z).symm)
  have hQΨ : ContDiff ℝ 1 fun z => Q (Ψ z) := contDiff_iff_contDiffAt.2 fun z =>
    (hQ z).comp z (hΨ.of_le (by norm_num)).contDiffAt
  have hAΨ : ContDiff ℝ 1 fun z => A (Ψ z) := contDiff_iff_contDiffAt.2 fun z =>
    (hA z).comp z (hΨ.of_le (by norm_num)).contDiffAt
  refine ⟨pullCov Ψ A, ?_, ?_, fun z => ?_, fun z v => ?_⟩
  · refine contDiff_pi.2 fun i => ?_
    simp only [pullCov, dotProduct]
    exact ContDiff.sum fun j _ => (contDiff_pi.1 hAΨ j).mul
      (contDiff_pi.1 (hDΨ.clm_apply contDiff_const) j)
  · -- the components of the curl are triple products, by Cramer's rule
    let c : Fin 3 → R3 → R3 := fun j z => fderiv ℝ Ψ z (Pi.single j 1)
    have h1 : ∀ j, ContDiff ℝ 1 (c j) := fun j => hDΨ.clm_apply contDiff_const
    have h2 : ∀ {a b d : R3 → R3}, ContDiff ℝ 1 a → ContDiff ℝ 1 b → ContDiff ℝ 1 d →
        ContDiff ℝ 1 fun z => det3 (a z) (b z) (d z) := fun ha hb hd => by
      have a' := contDiff_pi.1 ha
      have b' := contDiff_pi.1 hb
      have d' := contDiff_pi.1 hd
      simp only [det3_expand]
      exact (((a' 0).mul (((b' 1).mul (d' 2)).sub ((b' 2).mul (d' 1)))).add
        ((a' 1).mul (((b' 2).mul (d' 0)).sub ((b' 0).mul (d' 2))))).add
        ((a' 2).mul (((b' 0).mul (d' 1)).sub ((b' 1).mul (d' 0))))
    have h3 : ∀ z p q r, det3 (fderiv ℝ Ψ z p) (fderiv ℝ Ψ z q) (fderiv ℝ Ψ z r) =
        (fderiv ℝ Ψ z).det * det3 p q r := fun z => det3_map (fderiv ℝ Ψ z : R3 →ₗ[ℝ] R3)
    refine contDiff_pi.2 fun i => ?_
    fin_cases i
    · refine (congrArg (ContDiff ℝ 1) (funext fun z => ?_)).mpr (h2 hQΨ (h1 1) (h1 2))
      rw [hc, ← hv, h3]; simp [det3_expand]
    · refine (congrArg (ContDiff ℝ 1) (funext fun z => ?_)).mpr (h2 (h1 0) hQΨ (h1 2))
      rw [hc, ← hv, h3]; simp [det3_expand]
    · refine (congrArg (ContDiff ℝ 1) (funext fun z => ?_)).mpr (h2 (h1 0) (h1 1) hQΨ)
      rw [hc, ← hv, h3]; simp [det3_expand]
  · have h1 := (chartDensity_eq hk μ x₀ (hx.mem z)).trans (congrArg (· * _) ((by
      rw [← hD, ← hD, ← hD]; rfl : _ = _).trans (det3_columns (fderiv ℝ Ψ z : R3 →ₗ[ℝ] R3))))
    rw [hc, smul_smul, h1]
    rfl
  · rw [pullCov_dot, hD, ← coeff_inChart hk hx]
    simp only [A, Ψ, ContinuousLinearEquiv.symm_apply_apply]
    rfl

end

end MathlibExt.KhesinClosed
