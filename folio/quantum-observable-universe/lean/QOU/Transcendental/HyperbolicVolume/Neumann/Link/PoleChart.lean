import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.DivMulComp

/-!
# A vector field with a pole along a curve

`PoleChart W Λ c ρ x₀` is a chart at the point `c x₀` of a curve `c` in the set `Λ`. In the chart the set `Λ` is the first axis, the 2-form of
`W` has the size `1/r`, where `r` is the distance to the axis, and its flux through a small circle around `c x` has the limit `ρ x`.

For a function `F` with small support, the integral of the divergence of `F W` is the integral of `-F ρ` over the curve.

Archimedean step: T3 PoleChart.setIntegral_div
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- **A chart at a point of a curve along which `W` has a pole.** -/
structure PoleChart (W : (Fin 3 → ℝ) → Fin 3 → ℂ) (Λ : Set (Fin 3 → ℝ)) (c : ℝ → Fin 3 → ℝ) (ρ : ℝ → ℂ) (x₀ : ℝ) where
  /-- The chart. -/
  Ψ : OpenPartialHomeomorph (Fin 3 → ℝ) (Fin 3 → ℝ)
  mem : ![x₀, 0, 0] ∈ Ψ.source
  smooth : ContDiffOn ℝ 2 Ψ Ψ.source
  det_pos : ∀ y ∈ Ψ.source, 0 < (fderiv ℝ Ψ y).det
  target : Ψ.target ⊆ upperHalfSpace
  axis : ∀ y ∈ Ψ.source, Ψ y ∈ Λ ↔ axisSq y = 0
  curve : ∀ x, ![x, 0, 0] ∈ Ψ.source → Ψ ![x, 0, 0] = c x
  /-- The field in the chart. -/
  V : (Fin 3 → ℝ) → Fin 3 → ℂ
  contDiffOn : ∀ i, ContDiffOn ℝ 1 (fun q => V q i) (Ψ.source ∩ {y | axisSq y ≠ 0})
  pull : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, ((fderiv ℝ Ψ y).det : ℂ) * W (Ψ y) i = ∑ j, (fderiv ℝ Ψ y (Pi.single j 1) i : ℂ) * V y j
  differentiableAt : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, DifferentiableAt ℝ (fun q => W q i) (Ψ y)
  div_pull : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ((fderiv ℝ Ψ y).det : ℂ) * div W (Ψ y) = div V y
  bound : ∀ K, IsCompact K → K ⊆ Ψ.source → ∃ C : ℝ, ∀ y ∈ K, axisSq y ≠ 0 →
    (∀ i, ‖V y i‖ ≤ C * (√(axisSq y))⁻¹) ∧ ‖div V y‖ ≤ C * (√(axisSq y))⁻¹
  /-- The limit of the radial component. -/
  a : ℝ → ℝ → ℂ
  a_cont : ContinuousOn (uncurry a) {z | ![z.1, 0, 0] ∈ Ψ.source}
  lim : ∀ x θ, ![x, 0, 0] ∈ Ψ.source → Tendsto (fun r : ℝ => (r : ℂ) * (V ![x, r * Real.cos θ, r * Real.sin θ] 1 * Real.cos θ +
      V ![x, r * Real.cos θ, r * Real.sin θ] 2 * Real.sin θ)) (𝓝[>] 0) (𝓝 (a x θ))
  int : ∀ x, ![x, 0, 0] ∈ Ψ.source → ∫ θ in Ioo (-Real.pi) Real.pi, a x θ = ρ x

theorem continuous_axis : Continuous fun x : ℝ => (![x, 0, 0] : Fin 3 → ℝ) :=
  continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop

theorem norm_single_one (j : Fin 3) : ‖(Pi.single j 1 : Fin 3 → ℝ)‖ = 1 := by
  rw [Pi.norm_single]; exact norm_one

/-- The divergence of the product of a function and a field. -/
theorem div_ofReal_mul {G : (Fin 3 → ℝ) → ℝ} {V : (Fin 3 → ℝ) → Fin 3 → ℂ} {y : Fin 3 → ℝ} (hG : DifferentiableAt ℝ G y)
    (hV : ∀ i, DifferentiableAt ℝ (fun q => V q i) y) : div (fun q i => (G q : ℂ) * V q i) y = (G y : ℂ) * div V y +
      ∑ j, (fderiv ℝ G y (Pi.single j 1) : ℂ) * V y j := by
  have h1 : ∀ i, fderiv ℝ (fun q => (G q : ℂ) * V q i) y (Pi.single i 1) = (G y : ℂ) * fderiv ℝ (fun q => V q i) y (Pi.single i 1) +
      (fderiv ℝ G y (Pi.single i 1) : ℂ) * V y i := fun i => by
    have h3 : HasFDerivAt (fun q => (G q : ℂ)) (Complex.ofRealCLM.comp (fderiv ℝ G y)) y := Complex.ofRealCLM.hasFDerivAt.comp y hG.hasFDerivAt
    rw [show fderiv ℝ (fun q => (G q : ℂ) * V q i) y = _ from (h3.mul (hV i).hasFDerivAt).fderiv]
    simp [mul_comm]
  simp only [div, h1, Finset.sum_add_distrib, Finset.mul_sum]

/-- **The local form of the divergence theorem.** -/
theorem PoleChart.setIntegral_div {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {Λ : Set (Fin 3 → ℝ)} {c : ℝ → Fin 3 → ℝ} {ρ : ℝ → ℂ} {x₀ : ℝ}
    (P : PoleChart W Λ c ρ x₀) {A N : Set (Fin 3 → ℝ)} (hA : IsCompact A) (hAN : A ⊆ N) (hN : IsOpen N) (hNt : N ⊆ P.Ψ.target)
    {F : (Fin 3 → ℝ) → ℝ} (hF : ContDiffOn ℝ 1 F upperHalfSpace) (hFA : ∀ p ∈ N, F p ≠ 0 → p ∈ A) :
    IntegrableOn (div fun q i => (F q : ℂ) * W q i) N ∧
      ∫ p in N, div (fun q i => (F q : ℂ) * W q i) p =
        -∫ x, {x | ![x, 0, 0] ∈ P.Ψ.source ∩ P.Ψ ⁻¹' N}.indicator (fun x => (F (c x) : ℂ) * ρ x) x := by
  let Ψ := P.Ψ
  let S : Set (Fin 3 → ℝ) := Ψ.source ∩ Ψ ⁻¹' N
  have hS : IsOpen S := Ψ.isOpen_inter_preimage hN
  have hSs : S ⊆ Ψ.source := inter_subset_left
  have hUo : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have himg : Ψ '' S = N := by
    ext p
    refine ⟨fun ⟨y, hy, e⟩ => e ▸ hy.2, fun hp => ⟨Ψ.symm p, ⟨Ψ.map_target (hNt hp), ?_⟩, Ψ.right_inv (hNt hp)⟩⟩
    show Ψ (Ψ.symm p) ∈ N
    rwa [Ψ.right_inv (hNt hp)]
  let B : Set (Fin 3 → ℝ) := Ψ.symm '' A
  have hB : IsCompact B := hA.image_of_continuousOn (Ψ.continuousOn_symm.mono (hAN.trans hNt))
  have hBS : B ⊆ S := by
    rintro _ ⟨p, hp, rfl⟩
    refine ⟨Ψ.map_target (hNt (hAN hp)), ?_⟩
    show Ψ (Ψ.symm p) ∈ N
    rw [Ψ.right_inv (hNt (hAN hp))]; exact hAN hp
  have hFB : ∀ y ∈ S, F (Ψ y) ≠ 0 → y ∈ B := fun y hy h => ⟨Ψ y, hFA _ hy.2 h, Ψ.left_inv hy.1⟩
  have hΨU : ∀ y ∈ Ψ.source, Ψ y ∈ upperHalfSpace := fun y hy => P.target (Ψ.map_source hy)
  have hG : ContDiffOn ℝ 1 (fun y => F (Ψ y)) Ψ.source := hF.comp (P.smooth.of_le (by norm_num)) hΨU
  have hax : IsOpen {y : Fin 3 → ℝ | axisSq y ≠ 0} := isOpen_ne_fun continuous_axisSq continuous_const
  let U : (Fin 3 → ℝ) → Fin 3 → ℂ := fun y => S.indicator (fun y i => (F (Ψ y) : ℂ) * P.V y i) y
  have hUe : ∀ y ∈ S, U =ᶠ[𝓝 y] fun y i => (F (Ψ y) : ℂ) * P.V y i := fun y hy => by
    filter_upwards [hS.mem_nhds hy] with q hq using indicator_of_mem hq _
  have hU0 : ∀ y, U y ≠ 0 → y ∈ B := fun y hy => by
    by_cases h : y ∈ S
    · refine hFB y h fun h1 => hy ?_
      rw [show U y = _ from indicator_of_mem h _]
      funext i; simp [h1]
    · exact (hy (indicator_of_notMem h _)).elim
  have hU0' : ∀ y ∉ B, U =ᶠ[𝓝 y] fun _ => 0 := fun y hy => by
    filter_upwards [hB.isClosed.isOpen_compl.mem_nhds hy] with q hq
    by_contra h
    exact hq (hU0 q h)
  have hGc : ∀ y ∈ Ψ.source, ContDiffAt ℝ 1 (fun y => (F (Ψ y) : ℂ)) y := fun y hy =>
    Complex.ofRealCLM.contDiff.contDiffAt.comp y (hG.contDiffAt (Ψ.open_source.mem_nhds hy))
  have hVc : ∀ y ∈ Ψ.source, axisSq y ≠ 0 → ∀ i, ContDiffAt ℝ 1 (fun q => P.V q i) y := fun y hy h i =>
    (P.contDiffOn i).contDiffAt ((Ψ.open_source.inter hax).mem_nhds ⟨hy, h⟩)
  have hUs : ∀ i, ContDiffOn ℝ 1 (fun q => U q i) {y | axisSq y ≠ 0} := fun i y hy => by
    by_cases h : y ∈ B
    · exact (((hGc y (hSs (hBS h))).mul (hVc y (hSs (hBS h)) hy i)).congr_of_eventuallyEq
        ((hUe y (hBS h)).mono fun q hq => congrFun hq i)).contDiffWithinAt
    · exact ((contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ((hU0' y h).mono fun q hq => congrFun hq i)).contDiffWithinAt
  -- the divergence
  have hdiv1 : ∀ y ∈ S, axisSq y ≠ 0 → div U y = (F (Ψ y) : ℂ) * div P.V y +
      ∑ j, (fderiv ℝ (fun q => F (Ψ q)) y (Pi.single j 1) : ℂ) * P.V y j := fun y hy h => by
    rw [← div_ofReal_mul ((hG.contDiffAt (Ψ.open_source.mem_nhds hy.1)).differentiableAt le_rfl)
      fun i => (hVc y hy.1 h i).differentiableAt le_rfl]
    exact Finset.sum_congr rfl fun i _ => by
      have h2 : (fun q => U q i) =ᶠ[𝓝 y] fun q => (F (Ψ q) : ℂ) * P.V q i := (hUe y hy).mono fun q hq => congrFun hq i
      rw [h2.fderiv_eq]
  have hdiv2 : ∀ y ∈ S, axisSq y ≠ 0 → ((fderiv ℝ Ψ y).det : ℂ) * div (fun q i => (F q : ℂ) * W q i) (Ψ y) = div U y := fun y hy h => by
    have h1 := div_mul_comp (χ := F) (W := W) (W' := P.V) (φ := Ψ) (p := y) (c := 1) (c' := ((fderiv ℝ Ψ y).det : ℂ))
      ((P.smooth.contDiffAt (Ψ.open_source.mem_nhds hy.1)).differentiableAt (by norm_num))
      ((hF.contDiffAt (hUo.mem_nhds (hΨU y hy.1))).differentiableAt le_rfl) (P.differentiableAt y hy.1 h)
      (fun i => by rw [P.pull y hy.1 h i, one_mul]) (by rw [P.div_pull y hy.1 h, one_mul])
    rw [h1, hdiv1 y hy h, one_mul, one_mul]
  -- the bounds
  obtain ⟨C, hC⟩ := P.bound B hB (hBS.trans hSs)
  obtain ⟨C₁, hC₁⟩ := hB.exists_bound_of_continuousOn (hG.continuousOn.mono (hBS.trans hSs))
  obtain ⟨C₂, hC₂⟩ := hB.exists_bound_of_continuousOn ((hG.continuousOn_fderiv_of_isOpen Ψ.open_source le_rfl).mono (hBS.trans hSs))
  let C₃ : ℝ := |C₁| * |C| + 3 * (|C₂| * |C|)
  have hbU : ∀ y i, axisSq y ≠ 0 → ‖U y i‖ ≤ C₃ * (√(axisSq y))⁻¹ := fun y i h => by
    have h0 : 0 ≤ (√(axisSq y))⁻¹ := by positivity
    by_cases hy : y ∈ B
    · rw [show U y = _ from indicator_of_mem (hBS hy) _, norm_mul, Complex.norm_real]
      have h1 := (hC₁ y hy).trans (le_abs_self _)
      have h2 := ((hC y hy h).1 i).trans (mul_le_mul_of_nonneg_right (le_abs_self C) h0)
      calc _ ≤ |C₁| * (|C| * (√(axisSq y))⁻¹) := mul_le_mul h1 h2 (norm_nonneg _) (abs_nonneg _)
        _ ≤ _ := by
          simp only [C₃]
          have : 0 ≤ 3 * (|C₂| * |C|) * (√(axisSq y))⁻¹ := by positivity
          linarith
    · rw [show U y = 0 from (hU0' y hy).self_of_nhds, Pi.zero_apply, norm_zero]; positivity
  have hbU' : ∀ y, axisSq y ≠ 0 → ‖div U y‖ ≤ C₃ * (√(axisSq y))⁻¹ := fun y h => by
    have h0 : 0 ≤ (√(axisSq y))⁻¹ := by positivity
    by_cases hy : y ∈ B
    · rw [hdiv1 y (hBS hy) h]
      have h1 := (hC₁ y hy).trans (le_abs_self _)
      have h2 : ∀ i, ‖P.V y i‖ ≤ |C| * (√(axisSq y))⁻¹ := fun i => ((hC y hy h).1 i).trans (mul_le_mul_of_nonneg_right (le_abs_self C) h0)
      have h3 := (hC y hy h).2.trans (mul_le_mul_of_nonneg_right (le_abs_self C) h0)
      have h4 : ∀ j : Fin 3, ‖(fderiv ℝ (fun q => F (Ψ q)) y (Pi.single j 1) : ℂ) * P.V y j‖ ≤ |C₂| * (|C| * (√(axisSq y))⁻¹) := fun j => by
        rw [norm_mul, Complex.norm_real]
        refine mul_le_mul ?_ (h2 j) (norm_nonneg _) (abs_nonneg _)
        refine (ContinuousLinearMap.le_opNorm _ _).trans ?_
        rw [norm_single_one, mul_one]
        exact (hC₂ y hy).trans (le_abs_self _)
      refine (norm_add_le _ _).trans ?_
      have h5 : ‖(F (Ψ y) : ℂ) * div P.V y‖ ≤ |C₁| * (|C| * (√(axisSq y))⁻¹) := by
        rw [norm_mul, Complex.norm_real]; exact mul_le_mul h1 h3 (norm_nonneg _) (abs_nonneg _)
      have h6 := (norm_sum_le _ _).trans (Finset.sum_le_sum fun j (_ : j ∈ Finset.univ) => h4 j)
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h6
      simp only [C₃]
      push_cast at h6
      linarith
    · have h1 : div U y = 0 := Finset.sum_eq_zero fun i _ => by
        have : (fun q => U q i) =ᶠ[𝓝 y] fun _ => 0 := (hU0' y hy).mono fun q hq => congrFun hq i
        rw [this.fderiv_eq]; simp
      rw [h1, norm_zero]; positivity
  -- the limit
  have hcx := continuous_axis
  let T : Set ℝ := {x | ![x, 0, 0] ∈ S}
  let a : ℝ → ℝ → ℂ := fun x θ => T.indicator (fun x => (F (Ψ ![x, 0, 0]) : ℂ) * P.a x θ) x
  have ha0 : ∀ x θ, ![x, 0, 0] ∉ B → a x θ = 0 := fun x θ hx => by
    by_cases h : x ∈ T
    · rw [show a x θ = _ from indicator_of_mem h _]
      rw [show F (Ψ ![x, 0, 0]) = 0 from by_contra fun h1 => hx (hFB _ h h1)]; simp
    · exact indicator_of_notMem h _
  have hac : Continuous (uncurry a) := continuous_iff_continuousAt.2 fun ⟨x, θ⟩ => by
    have hc1 : Continuous fun z : ℝ × ℝ => (![z.1, 0, 0] : Fin 3 → ℝ) := hcx.comp continuous_fst
    by_cases hx : ![x, 0, 0] ∈ B
    · have h1 : {z : ℝ × ℝ | ![z.1, 0, 0] ∈ S} ∈ 𝓝 (x, θ) := (hS.preimage hc1).mem_nhds (hBS hx)
      have h2 : ContinuousAt (fun z : ℝ × ℝ => (F (Ψ ![z.1, 0, 0]) : ℂ) * uncurry P.a z) (x, θ) := by
        refine ContinuousAt.mul ?_ (P.a_cont.continuousAt ((Ψ.open_source.preimage hc1).mem_nhds (hSs (hBS hx))))
        exact ContinuousAt.comp_of_eq (hGc _ (hSs (hBS hx))).continuousAt hc1.continuousAt rfl
      refine h2.congr ?_
      filter_upwards [h1] with z hz
      exact (indicator_of_mem (show z.1 ∈ T from hz) fun x => (F (Ψ ![x, 0, 0]) : ℂ) * P.a x z.2).symm
    · refine (continuousAt_const (y := (0 : ℂ))).congr ?_
      filter_upwards [(hB.isClosed.isOpen_compl.preimage hc1).mem_nhds hx] with z hz using (ha0 z.1 z.2 hz).symm
  obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ y ∈ B, y ∈ Icc (fun _ : Fin 3 => -M) fun _ => M := by
    obtain ⟨M, hM⟩ := hB.isBounded.exists_norm_le
    exact ⟨M, fun y hy => ⟨fun i => (abs_le.1 ((norm_le_pi_norm y i).trans (hM y hy))).1, fun i => (abs_le.1 ((norm_le_pi_norm y i).trans (hM y hy))).2⟩⟩
  have hlim : ∀ x θ, Tendsto (fun r : ℝ => (r : ℂ) * (U ![x, r * Real.cos θ, r * Real.sin θ] 1 * Real.cos θ +
      U ![x, r * Real.cos θ, r * Real.sin θ] 2 * Real.sin θ)) (𝓝[>] 0) (𝓝 (a x θ)) := fun x θ => by
    have h1 : Tendsto (fun r : ℝ => (![x, r * Real.cos θ, r * Real.sin θ] : Fin 3 → ℝ)) (𝓝[>] 0) (𝓝 ![x, 0, 0]) := by
      have h2 : Continuous fun r : ℝ => (![x, r * Real.cos θ, r * Real.sin θ] : Fin 3 → ℝ) :=
        continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop
      have h3 := h2.tendsto 0
      simp only [zero_mul] at h3
      exact h3.mono_left nhdsWithin_le_nhds
    by_cases hx : ![x, 0, 0] ∈ B
    · have h2 := ((hGc _ (hSs (hBS hx))).continuousAt.tendsto.comp h1).mul (P.lim x θ (hSs (hBS hx)))
      rw [show a x θ = _ from indicator_of_mem (show x ∈ T from hBS hx) _]
      refine h2.congr' ?_
      filter_upwards [h1.eventually (hS.mem_nhds (hBS hx))] with r hr
      rw [show U _ = _ from indicator_of_mem hr _]
      simp only [comp_apply]
      ring
    · rw [ha0 x θ hx]
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [h1.eventually (hB.isClosed.isOpen_compl.mem_nhds hx)] with r hr
      rw [show U ![x, r * Real.cos θ, r * Real.sin θ] = 0 from (hU0' _ hr).self_of_nhds]; simp
  obtain ⟨hi, hI⟩ := integral_div_axis hUs (fun y hy => hM y (hU0 y hy)) hbU hbU' hac (fun x θ hx => ha0 x θ fun h => by
    have h1 := hM _ h
    exact absurd (abs_le.2 ⟨h1.1 0, h1.2 0⟩) (not_le.2 hx)) hlim
  -- the change of variables
  have hdU : ∀ y ∉ S, div U y = 0 := fun y hy => Finset.sum_eq_zero fun i _ => by
    have : (fun q => U q i) =ᶠ[𝓝 y] fun _ => 0 := (hU0' y fun h => hy (hBS h)).mono fun q hq => congrFun hq i
    rw [this.fderiv_eq]; simp
  have hae : ∀ᵐ y ∂(volume.restrict S), |(fderiv ℝ Ψ y).det| • div (fun q i => (F q : ℂ) * W q i) (Ψ y) = div U y := by
    filter_upwards [ae_restrict_of_ae ae_axisSq_ne, ae_restrict_mem hS.measurableSet] with y h1 h2
    rw [abs_of_pos (P.det_pos y h2.1), Complex.real_smul]
    exact hdiv2 y h2 h1
  have hd : ∀ y ∈ S, HasFDerivWithinAt Ψ (fderiv ℝ Ψ y) S y := fun y hy =>
    ((P.smooth.contDiffAt (Ψ.open_source.mem_nhds hy.1)).differentiableAt (by norm_num)).hasFDerivAt.hasFDerivWithinAt
  have hinj : InjOn Ψ S := Ψ.injOn.mono hSs
  constructor
  · rw [← himg, integrableOn_image_iff_integrableOn_abs_det_fderiv_smul volume hS.measurableSet hd hinj]
    exact (integrable_congr hae).2 hi.integrableOn
  · have e1 : ∫ p in N, div (fun q i => (F q : ℂ) * W q i) p =
        ∫ y in S, |(fderiv ℝ Ψ y).det| • div (fun q i => (F q : ℂ) * W q i) (Ψ y) := by
      rw [← integral_image_eq_integral_abs_det_fderiv_smul volume hS.measurableSet hd hinj, himg]
    rw [e1, integral_congr_ae hae, setIntegral_eq_integral_of_forall_compl_eq_zero hdU, hI]
    congr 1
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    show ∫ θ in Ioo (-Real.pi) Real.pi, a x θ = T.indicator (fun x => (F (c x) : ℂ) * ρ x) x
    by_cases hx : x ∈ T
    · rw [indicator_of_mem hx, ← P.int x (hSs hx), ← P.curve x (hSs hx), ← integral_const_mul]
      refine integral_congr_ae (Eventually.of_forall fun θ => ?_)
      exact indicator_of_mem hx _
    · rw [indicator_of_notMem hx]
      refine (integral_congr_ae (Eventually.of_forall fun θ => ?_)).trans (integral_zero _ _)
      exact indicator_of_notMem hx _

end QOU.HyperbolicVolume.Neumann
