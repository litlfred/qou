import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.CurlPullCov
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.PullCovDot

/-!
# A potential of the field in a small chart

In a chart `k` onto `ℝ³` that lies inside a chart of the atlas, the potential `α` of the field `ξ` has
coefficients `a` of class `C¹`, and `curl a = q X`, where `q` is the density of the volume form and `X`
the field in the coordinates of `k`; and `curl a` is of class `C¹` (`exists_chart_potential`).

Archimedean step: T1 the exterior derivative under a change of coordinates
-/

set_option autoImplicit false

open Filter Topology Set
open scoped Manifold ContDiff Matrix
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The curl in the two ways to write a vector. -/
lemma curl_toR3 {a : KhesinCorrected.E3 → KhesinCorrected.E3} {x : R3}
    (ha : DifferentiableAt ℝ a (toR3.symm x)) :
    curl (fun x => toR3 (a (toR3.symm x))) x = toR3 (curlE a (toR3.symm x)) := by
  have h : ∀ v, fderiv ℝ (fun x => toR3 (a (toR3.symm x))) x v =
      toR3 (fderiv ℝ a (toR3.symm x) (toR3.symm v)) := fun v => by
    have h := (toR3.toContinuousLinearMap.hasFDerivAt (x := a (toR3.symm x))).comp x
      (ha.hasFDerivAt.comp x toR3.symm.toContinuousLinearMap.hasFDerivAt)
    exact congrArg (fun T => T v) h.fderiv
  have hd : DifferentiableAt ℝ (fun x => toR3 (a (toR3.symm x))) x :=
    (toR3.differentiableAt).comp x (ha.comp x toR3.symm.differentiableAt)
  rw [curl_eq_classical hd]
  ext i
  fin_cases i <;> · simp only [curlE, pd, h]; rfl

lemma det3_mulVec (J : Matrix (Fin 3) (Fin 3) ℝ) : det3 (J *ᵥ Pi.single 0 1) (J *ᵥ Pi.single 1 1)
    (J *ᵥ Pi.single 2 1) = J.det := by
  rw [det3_expand, Matrix.det_fin_three]
  simp [Matrix.mulVec, dotProduct, Pi.single_apply]
  ring

lemma contDiff_adjugate {J : R3 → Matrix (Fin 3) (Fin 3) ℝ}
    (hJ : ∀ i j, ContDiff ℝ 1 fun z => J z i j) (i j : Fin 3) :
    ContDiff ℝ 1 fun z => (J z).adjugate i j := by
  have h : ∀ a b c d a' b' c' d', ContDiff ℝ 1 fun z =>
      J z a b * J z c d - J z a' b' * J z c' d' := fun a b c d a' b' c' d' =>
    ((hJ a b).mul (hJ c d)).sub ((hJ a' b').mul (hJ c' d'))
  have h' : ∀ a b c d a' b' c' d', ContDiff ℝ 1 fun z =>
      -(J z a b * J z c d) + J z a' b' * J z c' d' := fun a b c d a' b' c' d' =>
    ((hJ a b).mul (hJ c d)).neg.add ((hJ a' b').mul (hJ c' d'))
  simp only [Matrix.adjugate_fin_three]
  fin_cases i <;> fin_cases j <;> first | exact h _ _ _ _ _ _ _ _ | exact h' _ _ _ _ _ _ _ _

/-- The derivative of the change of coordinates. -/
lemma fderiv_inChart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (z v : R3) : fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v =
      mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z)
        (mfderiv 𝓘(ℝ, R3) I k.symm z v) := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : MDifferentiableAt I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z) :=
    mdifferentiableAt_extChartAt (by simpa [extChartAt_source] using hx.mem z)
  rw [← mfderiv_eq_fderiv]
  exact congrArg (fun T => T v) (mfderiv_comp z h1 (hk.mdiff_symm z))

/-- The coordinates of the field in the two charts. -/
lemma coord_inChart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (ξ : Field I M) (z : R3) :
    coord ξ x₀ (extChartAt I x₀ (k.symm z)) = fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z
      (mfderiv I 𝓘(ℝ, R3) k (k.symm z) (ξ (k.symm z))) := by
  have k1 : ∀ y (_ : y = k.symm z), (mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) y (ξ y) :
      KhesinCorrected.E3) = mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z)
        (ξ (k.symm z)) := by
    rintro y rfl; rfl
  have k2 : ∀ w (_ : w = z) (v : R3), (mfderiv 𝓘(ℝ, R3) I k.symm w v : KhesinCorrected.E3) =
      mfderiv 𝓘(ℝ, R3) I k.symm z v := by
    rintro w rfl v; rfl
  rw [fderiv_inChart hk hx]
  refine (k1 _ ((extChartAt I x₀).left_inv (hx.mem z))).trans ?_
  have h1 := hk.symm_comp (hk.symm_mem z) (ξ (k.symm z))
  exact (congrArg (fun v => (mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z) v :
    KhesinCorrected.E3)) ((k2 _ (hk.right_inv z) _).symm.trans h1)).symm

/-- The coefficients of a form in the two charts. -/
lemma coeff_inChart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (α : OneForm I M) (z v : R3) :
    toR3 (coeffVec α x₀ (extChartAt I x₀ (k.symm z))) ⬝ᵥ
      toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v) =
        α (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) := by
  set u := extChartAt I x₀ (k.symm z)
  set w := fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v with hw
  have h1 : α ((extChartAt I x₀).symm u) (chartVec x₀ u w) =
      toR3 (coeffVec α x₀ u) ⬝ᵥ toR3 w := by
    have h2 := eq_sum_ee w
    rw [Fin.sum_univ_three] at h2
    conv_lhs => rw [h2, chartVec_add, chartVec_add, chartVec_smul, chartVec_smul, chartVec_smul]
    simp only [map_add, map_smul, smul_eq_mul, dotProduct, Fin.sum_univ_three]
    change w 0 * coeffVec α x₀ u 0 + w 1 * coeffVec α x₀ u 1 + w 2 * coeffVec α x₀ u 2 =
      coeffVec α x₀ u 0 * w 0 + coeffVec α x₀ u 1 * w 1 + coeffVec α x₀ u 2 * w 2
    ring
  have k1 : ∀ y (_ : y = k.symm z) (v : KhesinCorrected.E3),
      (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v = (α (k.symm z) : KhesinCorrected.E3 →L[ℝ] ℝ) v := by
    rintro y rfl v; rfl
  rw [← h1]
  refine (k1 _ ((extChartAt I x₀).left_inv (hx.mem z)) _).trans ?_
  exact congrArg (fun v => (α (k.symm z) : KhesinCorrected.E3 →L[ℝ] ℝ) v)
    (mfderiv_symm_eq hk x₀ (hx.mem z) v).symm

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
      rw [e]; exact ((contDiffOn_coeffVec hα.1 x₀).contDiffAt (htn z)).differentiableAt le_rfl
    rw [curl_toR3 h1, curlE_coeff hα (by rw [e]; exact htn z)]
  have hD : ∀ z v, fderiv ℝ Ψ z v = toR3 (fderiv ℝ (fun z => φ (k.symm z)) z v) := fun z v => by
    have h := (toR3.toContinuousLinearMap.hasFDerivAt (x := φ (k.symm z))).comp z
      ((hx.smooth.differentiable (by norm_num)) z).hasFDerivAt
    exact congrArg (fun T => T v) h.fderiv
  have hDΨ : ContDiff ℝ 1 (fderiv ℝ Ψ) := hΨ.fderiv_right (by norm_num)
  have hc : ∀ z, curl (pullCov Ψ A) z = (jac Ψ z).adjugate *ᵥ Q (Ψ z) := fun z => by
    rw [curl_pullCov hΨ.contDiffAt ((hA z).differentiableAt le_rfl), hcA]
  have hj : ∀ i j, ContDiff ℝ 1 fun z => jac Ψ z i j := fun i j => by
    have h1 : (fun z => jac Ψ z i j) = fun z => fderiv ℝ Ψ z (Pi.single j 1) i := funext fun z => by
      simp only [jac, LinearMap.toMatrix'_apply]
      exact congrArg (fun v => fderiv ℝ Ψ z v i) (funext fun l => by simp [Pi.single_apply])
    rw [h1]
    exact contDiff_pi.1 (hDΨ.clm_apply contDiff_const) i
  have hQΨ : ContDiff ℝ 1 fun z => Q (Ψ z) := contDiff_iff_contDiffAt.2 fun z =>
    (hQ z).comp z (hΨ.of_le (by norm_num)).contDiffAt
  have hAΨ : ContDiff ℝ 1 fun z => A (Ψ z) := contDiff_iff_contDiffAt.2 fun z =>
    (hA z).comp z (hΨ.of_le (by norm_num)).contDiffAt
  refine ⟨pullCov Ψ A, ?_, ?_, fun z => ?_, fun z v => ?_⟩
  · refine contDiff_pi.2 fun i => ?_
    simp only [pullCov, dotProduct]
    exact ContDiff.sum fun j _ => (contDiff_pi.1 hAΨ j).mul
      (contDiff_pi.1 (hDΨ.clm_apply contDiff_const) j)
  · rw [funext hc]
    refine contDiff_pi.2 fun i => ?_
    have h1 := fun j => contDiff_pi.1 hQΨ j
    simp only [Matrix.mulVec, dotProduct]
    exact ContDiff.sum fun j _ => (contDiff_adjugate hj i j).mul (h1 j)
  · have h1 := chartDensity_eq hk μ x₀ (hx.mem z)
    have h2 : ∀ v, toR3 (fderiv ℝ (fun z => φ (k.symm z)) z v) = jac Ψ z *ᵥ v := fun v => by
      rw [← fderiv_eq_jac_mulVec, hD]
    rw [h2, h2, h2, det3_mulVec] at h1
    have h3 : Q (Ψ z) = density μ x₀ (φ (k.symm z)) •
        (jac Ψ z *ᵥ mfderiv I 𝓘(ℝ, R3) k (k.symm z) (ξ (k.symm z))) := by
      rw [← h2]
      simp only [Q, Ψ, ContinuousLinearEquiv.symm_apply_apply, map_smul]
      rw [coord_inChart hk hx]
    rw [hc, h3, Matrix.mulVec_smul, Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec,
      Matrix.one_mulVec, smul_smul, h1, mul_comm]
  · rw [pullCov_dot, hD, ← coeff_inChart hk hx]
    simp only [A, Ψ, ContinuousLinearEquiv.symm_apply_apply]
    rfl

end

end MathlibExt.KhesinClosed
