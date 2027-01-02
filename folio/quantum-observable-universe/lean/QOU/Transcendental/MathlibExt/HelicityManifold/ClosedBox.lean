import QOU.Transcendental.MathlibExt.HelicityManifold.ClosedBox.WedgeFieldCoord

/-!
# A closed form against a curl, in a box

Archimedean step: T3 `integral_closed_box`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **A closed form against a curl, in a box**: `∫ (ρ β(ξ) - dρ(w)) = 0`, for a function `ρ` with
compact support in a box of the interior, a closed one-form `β` and a field `w` with
`i_w μ = β ∧ α`, where `α` is a potential of `ξ`. -/
theorem integral_closed_box [T2Space M] [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {ν : Measure M} (hν : IsVolumeMeasure μ ν) {ξ : Field I M}
    {α β : OneForm I M} (hα : IsPotential μ ξ α) (hβ : IsPotential μ (fun _ => 0) β)
    {w : Field I M}
    (hw : ∀ x (p q : TangentSpace I x), μ x ![w x, p, q] = β x p * α x q - β x q * α x p)
    {x₀ : M} {O : Set E3} {σ : ℝ} (hO : IsBox I μ x₀ O σ) (hOI : O ⊆ range I) {K : Set M}
    (hK : IsCompact K) (hKO : K ⊆ (extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' O) {ρ : M → ℝ}
    {θ : OneForm I M} (hθ : SmoothOne θ) (hg : ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) ρ x (θ x))
    (h0 : ∀ x ∉ K, ρ x = 0) (h0' : ∀ x ∉ K, θ x = 0) :
    Integrable (fun x => ρ x * β x (ξ x) - θ x (w x)) ν ∧
      ∫ x, (ρ x * β x (ξ x) - θ x (w x)) ∂ν = 0 := by
  let e := extChartAt I x₀
  have hTO : O ∩ range I = O := inter_eq_left.2 hOI
  have hsub : O ⊆ e.target := by rw [← hTO]; exact hO.sub
  have hK' : IsCompact (e '' K) :=
    hK.image_of_continuousOn ((continuousOn_extChartAt x₀).mono fun x hx => (hKO hx).1)
  have hKT : e '' K ⊆ O := by
    rintro _ ⟨x, hx, rfl⟩
    exact (hKO hx).2
  have hz : ∀ u ∈ O, u ∉ e '' K → e.symm u ∉ K := fun u hu h h1 =>
    h ⟨_, h1, e.right_inv (hsub hu)⟩
  have hn : ∀ u ∈ O, e.target ∈ 𝓝 u := fun u hu => mem_of_superset (hO.isOpen.mem_nhds hu) hsub
  have ha : ContDiffOn ℝ 1 (coeffVec α x₀) O := (contDiffOn_coeffVec hα.1 x₀).mono hsub
  have hb : ContDiffOn ℝ 1 (coeffVec β x₀) O := (contDiffOn_coeffVec hβ.1 x₀).mono hsub
  have hr : ContDiffOn ℝ 1 (fun u => ρ (e.symm u)) O :=
    ((contDiffOn_primitive hθ hg x₀).mono hsub).of_le (by norm_num)
  -- the field `ρ b` in the chart
  let B : E3 → E3 := O.indicator fun u => ρ (e.symm u) • coeffVec β x₀ u
  have hBO : EqOn B (fun u => ρ (e.symm u) • coeffVec β x₀ u) O := fun u hu => indicator_of_mem hu _
  have hB : ContDiffOn ℝ 1 B O := (hr.smul hb).congr hBO
  have hB0 : ∀ u ∉ e '' K, B u = 0 := fun u hu => by
    by_cases huT : u ∈ O
    · rw [hBO huT]
      change ρ (e.symm u) • _ = _
      rw [h0 _ (hz u huT hu), zero_smul]
    · exact indicator_of_notMem huT _
  have key : ∀ u ∈ O, density μ x₀ u * (ρ (e.symm u) * β (e.symm u) (ξ (e.symm u)) -
      θ (e.symm u) (w (e.symm u))) =
      (∑ i, curlE (coeffVec α x₀) u i * B u i) - ∑ i, coeffVec α x₀ u i * curlE B u i :=
    fun u hu => by
    have h1 := dVec_eq_curl hα (hn u hu)
    have h2 := dVec_eq_curl hβ (hn u hu)
    have h3 : ∀ i, curlE (coeffVec β x₀) u i = 0 := fun i => by
      rw [← h2, dVec_eq hβ (hsub hu)]
      have h4 : coord (I := I) (M := M) (fun _ => 0) x₀ u = 0 :=
        map_zero (mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u))
      rw [h4]
      exact mul_zero _
    have dr : HasFDerivAt (fun u => ρ (e.symm u)) (rowForm (coeffVec θ x₀ u)) u :=
      (hasFDerivWithinAt_chart hg x₀ (hsub hu)).hasFDerivAt
        (mem_of_superset (hO.isOpen.mem_nhds hu) hOI)
    have db : HasFDerivAt (coeffVec β x₀) (fderiv ℝ (coeffVec β x₀) u) u :=
      ((hb.contDiffAt (hO.isOpen.mem_nhds hu)).differentiableAt one_ne_zero).hasFDerivAt
    have dB : ∀ j k, pd B j k u =
        ρ (e.symm u) * pd (coeffVec β x₀) j k u + coeffVec θ x₀ u j * coeffVec β x₀ u k :=
      fun j k => by
      have h4 : B =ᶠ[𝓝 u] fun u => ρ (e.symm u) • coeffVec β x₀ u :=
        eventually_of_mem (hO.isOpen.mem_nhds hu) hBO
      rw [pd, h4.fderiv_eq]
      refine (congrArg (fun T : E3 →L[ℝ] E3 => T (ee j) k) (dr.smul db).fderiv).trans ?_
      change ρ (e.symm u) * _ + rowForm (coeffVec θ x₀ u) (ee j) * _ = _
      rw [rowForm_ee]
      rfl
    have hBi : ∀ i, B u i = ρ (e.symm u) * coeffVec β x₀ u i := fun i => by rw [hBO hu]; rfl
    rw [form_field β ξ (hsub hu), form_field θ w (hsub hu), mul_sub, wedge_field_coord hw (hsub hu),
      ← h1]
    simp only [Fin.sum_univ_three, dVec_eq hα (hsub hu), hBi]
    have c0 : curlE B u 0 = pd B 1 2 u - pd B 2 1 u := rfl
    have c1 : curlE B u 1 = pd B 2 0 u - pd B 0 2 u := rfl
    have c2 : curlE B u 2 = pd B 0 1 u - pd B 1 0 u := rfl
    have g0 : pd (coeffVec β x₀) 1 2 u - pd (coeffVec β x₀) 2 1 u = 0 := h3 0
    have g1 : pd (coeffVec β x₀) 2 0 u - pd (coeffVec β x₀) 0 2 u = 0 := h3 1
    have g2 : pd (coeffVec β x₀) 0 1 u - pd (coeffVec β x₀) 1 0 u = 0 := h3 2
    rw [c0, c1, c2]
    simp only [dB]
    linear_combination (coeffVec α x₀ u 0 * ρ (e.symm u)) * g0 +
      (coeffVec α x₀ u 1 * ρ (e.symm u)) * g1 + (coeffVec α x₀ u 2 * ρ (e.symm u)) * g2
  have hq0 : ∀ u ∈ O, density μ x₀ u ≠ 0 := fun u hu => density_ne_zero hμ (hsub hu)
  have hFc : ContinuousOn (fun u => ρ (e.symm u) * β (e.symm u) (ξ (e.symm u)) -
      θ (e.symm u) (w (e.symm u))) O := by
    have hY : ContinuousOn (dVec α x₀) O := (continuousOn_dVec hα.1 x₀).mono hsub
    have hci : ∀ {f : E3 → E3} (_ : ContinuousOn f O) (i : Fin 3),
        ContinuousOn (fun u => f u i) O := fun h i =>
      (EuclideanSpace.proj i : E3 →L[ℝ] ℝ).continuous.comp_continuousOn h
    have ht : ContinuousOn (coeffVec θ x₀) O :=
      ((contDiffOn_coeffVec hθ x₀).mono hsub).continuousOn
    have hac := ha.continuousOn
    have hbc := hb.continuousOn
    have hP : ContinuousOn (fun u => (density μ x₀ u)⁻¹ *
        (ρ (e.symm u) * (∑ i, coeffVec β x₀ u i * dVec α x₀ u i) -
        (coeffVec θ x₀ u 0 *
          (coeffVec β x₀ u 1 * coeffVec α x₀ u 2 - coeffVec β x₀ u 2 * coeffVec α x₀ u 1) +
        coeffVec θ x₀ u 1 *
          (coeffVec β x₀ u 2 * coeffVec α x₀ u 0 - coeffVec β x₀ u 0 * coeffVec α x₀ u 2) +
        coeffVec θ x₀ u 2 *
          (coeffVec β x₀ u 0 * coeffVec α x₀ u 1 - coeffVec β x₀ u 1 * coeffVec α x₀ u 0)))) O :=
      (((continuousOn_density hμ x₀).mono hsub).inv₀ hq0).mul
        ((hr.continuousOn.mul (continuousOn_finset_sum _ fun i _ => (hci hbc i).mul (hci hY i))).sub
        ((((hci ht 0).mul (((hci hbc 1).mul (hci hac 2)).sub ((hci hbc 2).mul (hci hac 1)))).add
        ((hci ht 1).mul (((hci hbc 2).mul (hci hac 0)).sub ((hci hbc 0).mul (hci hac 2))))).add
        ((hci ht 2).mul (((hci hbc 0).mul (hci hac 1)).sub ((hci hbc 1).mul (hci hac 0))))))
    refine hP.congr fun u hu => ?_
    change ρ (e.symm u) * β (e.symm u) (ξ (e.symm u)) - θ (e.symm u) (w (e.symm u)) = _
    beta_reduce
    rw [← wedge_field_coord hw (hsub hu), form_field β ξ (hsub hu), form_field θ w (hsub hu)]
    simp only [dVec_eq hα (hsub hu), Fin.sum_univ_three]
    linear_combination -(ρ (e.symm u) * (coeffVec β x₀ u 0 * coord ξ x₀ u 0 +
      coeffVec β x₀ u 1 * coord ξ x₀ u 1 + coeffVec β x₀ u 2 * coord ξ x₀ u 2) -
      (coeffVec θ x₀ u 0 * coord w x₀ u 0 + coeffVec θ x₀ u 1 * coord w x₀ u 1 +
      coeffVec θ x₀ u 2 * coord w x₀ u 2)) * inv_mul_cancel₀ (hq0 u hu)
  obtain ⟨h1, h2⟩ := integral_box hμ hν hO hK hKO
    (F := fun x => ρ x * β x (ξ x) - θ x (w x)) (by rw [hTO]; exact hFc) fun x hx => by
      change ρ x * β x (ξ x) - θ x (w x) = 0
      rw [h0 x hx, h0' x hx, zero_mul]
      exact sub_zero (0 : ℝ)
  refine ⟨h1, h2.trans ?_⟩
  rw [hTO, setIntegral_congr_fun hO.isOpen.measurableSet key,
    setIntegral_curl_pair hO.isOpen hK' hKT ha hB hB0, mul_zero]

end

end MathlibExt.HelicityManifold
