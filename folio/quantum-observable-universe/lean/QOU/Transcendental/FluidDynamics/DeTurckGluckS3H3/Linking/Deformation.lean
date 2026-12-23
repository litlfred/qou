import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm
import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations

For closed curves `x`, `y` in `ℝ⁴`, a vector `p` and functions `α, β, δ` of `ρ ∈ [0, 1]` the map `Z = α x(s) - β y(t) + δ p` has the integral
of its angular form over `(ρ, s, t)`. If `α = 0` for `ρ = 0`, `β = 0` for `ρ = 1`, and `Z` has no zero, then the integral does not change when
`α, β, δ` are deformed (`coneInt_deform`). The proof is Stokes' theorem: the derivative in the parameter `σ` of the deformation is, by
`dang_closed`, a sum of derivatives in `ρ`, `s` and `t`, whose integrals vanish.

Archimedean step: T2 deformation invariance of the linking integral of a cone and a curve in `ℝ⁴`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- A closed curve in `ℝ⁴`, differentiable outside a countable set, with bounded derivative. -/
structure Closed4 (a : ℝ) (x : ℝ → E4) : Prop where
  nonneg : 0 ≤ a
  cont : ContinuousOn x (Icc 0 a)
  closed : x a = x 0
  ex : ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, ∀ t ∈ Ioo 0 a \ C, DifferentiableAt ℝ x t ∧ ‖deriv x t‖ ≤ B

/-- A function of `(σ, ρ)` with its first derivatives and its mixed second derivative. -/
structure Coef where
  f : ℝ → ℝ → ℝ
  f₁ : ℝ → ℝ → ℝ
  f₂ : ℝ → ℝ → ℝ
  f₁₂ : ℝ → ℝ → ℝ
  cf : Continuous fun q : ℝ × ℝ => f q.1 q.2
  cf₁ : Continuous fun q : ℝ × ℝ => f₁ q.1 q.2
  cf₂ : Continuous fun q : ℝ × ℝ => f₂ q.1 q.2
  cf₁₂ : Continuous fun q : ℝ × ℝ => f₁₂ q.1 q.2
  d₁ : ∀ σ ρ, HasDerivAt (fun σ => f σ ρ) (f₁ σ ρ) σ
  d₂ : ∀ σ ρ, HasDerivAt (f σ) (f₂ σ ρ) ρ
  d₁₂ : ∀ σ ρ, HasDerivAt (f₁ σ) (f₁₂ σ ρ) ρ
  d₂₁ : ∀ σ ρ, HasDerivAt (fun σ => f₂ σ ρ) (f₁₂ σ ρ) σ

lemma continuous_det4 : Continuous fun q : E4 × E4 × E4 × E4 => det4 q.1 q.2.1 q.2.2.1 q.2.2.2 := by
  unfold det4; fun_prop

lemma continuous_dot4 : Continuous fun q : E4 × E4 => dot4 q.1 q.2 := by unfold dot4; fun_prop

section Cont

variable {P : Type*} [TopologicalSpace P] {S : Set P} {z u v w z' u' v' w' : P → E4}

lemma continuousOn_det4 (hz : ContinuousOn z S) (hu : ContinuousOn u S) (hv : ContinuousOn v S) (hw : ContinuousOn w S) :
    ContinuousOn (fun q => det4 (z q) (u q) (v q) (w q)) S :=
  continuous_det4.comp_continuousOn (f := fun q => (z q, u q, v q, w q)) (hz.prodMk (hu.prodMk (hv.prodMk hw)))

lemma continuousOn_ang (hz : ContinuousOn z S) (hu : ContinuousOn u S) (hv : ContinuousOn v S) (hw : ContinuousOn w S)
    (h0 : ∀ q ∈ S, z q ≠ 0) : ContinuousOn (fun q => ang (z q) (u q) (v q) (w q)) S :=
  (continuousOn_det4 hz hu hv hw).div ((continuous_dot4.comp_continuousOn (f := fun q => (z q, z q)) (hz.prodMk hz)).pow 2)
    fun q hq => pow_ne_zero 2 (dot4_self_ne (h0 q hq))

lemma continuousOn_dang (hz : ContinuousOn z S) (hu : ContinuousOn u S) (hv : ContinuousOn v S) (hw : ContinuousOn w S)
    (hz' : ContinuousOn z' S) (hu' : ContinuousOn u' S) (hv' : ContinuousOn v' S) (hw' : ContinuousOn w' S) (h0 : ∀ q ∈ S, z q ≠ 0) :
    ContinuousOn (fun q => dang (z q) (u q) (v q) (w q) (z' q) (u' q) (v' q) (w' q)) S := by
  have d := continuous_dot4.comp_continuousOn (f := fun q => (z q, z q)) (hz.prodMk hz)
  refine ((((continuousOn_det4 hz' hu hv hw).add (continuousOn_det4 hz hu' hv hw)).add (continuousOn_det4 hz hu hv' hw)).add
    (continuousOn_det4 hz hu hv hw') |>.div (d.pow 2) fun q hq => pow_ne_zero 2 (dot4_self_ne (h0 q hq))).sub ?_
  exact ((continuousOn_const.mul (continuous_dot4.comp_continuousOn (f := fun q => (z q, z' q)) (hz.prodMk hz'))).mul (continuousOn_det4 hz hu hv hw)).div (d.pow 3)
    fun q hq => pow_ne_zero 3 (dot4_self_ne (h0 q hq))

end Cont

/-- A continuous function of a parameter in a compact set and of two bounded measurable vectors is integrable. -/
lemma integrable_vel {P : Type*} [TopologicalSpace P] [T2Space P] [SecondCountableTopology P] [MeasurableSpace P] [BorelSpace P]
    {E : Type*} [NormedAddCommGroup E] [ProperSpace E] [SecondCountableTopology E] [MeasurableSpace E] [BorelSpace E]
    {μ : Measure P} [IsFiniteMeasure μ] {K : Set P} (hK : IsCompact K) (hμ : ∀ᵐ q ∂μ, q ∈ K) {U V : P → E} (hU : Measurable U)
    (hV : Measurable V) {B : ℝ} (hB : ∀ᵐ q ∂μ, ‖U q‖ ≤ B ∧ ‖V q‖ ≤ B) {G : P × E × E → ℝ} (hG : ContinuousOn G (K ×ˢ univ)) :
    Integrable (fun q => G (q, U q, V q)) μ := by
  have hS : MeasurableSet (K ×ˢ (univ : Set (E × E))) := hK.measurableSet.prod MeasurableSet.univ
  have h1 : Measurable ((K ×ˢ (univ : Set (E × E))).indicator G) := by
    refine measurable_of_restrict_of_restrict_compl hS ?_ ?_
    · exact (funext fun q => indicator_of_mem q.2 G : restrict _ (indicator _ G) = restrict _ G) ▸ hG.restrict.measurable
    · have e : (K ×ˢ (univ : Set (E × E)))ᶜ.restrict ((K ×ˢ univ).indicator G) = fun _ => 0 :=
        funext fun q => indicator_of_notMem (s := K ×ˢ univ) q.2 G
      rw [e]; exact measurable_const
  have h2 : Measurable fun q => (q, U q, V q) := measurable_id.prodMk (hU.prodMk hV)
  obtain ⟨A, hA⟩ := (hK.prod ((isCompact_closedBall (0 : E) B).prod (isCompact_closedBall (0 : E) B))).exists_bound_of_continuousOn
    (hG.mono (prod_mono_right (subset_univ _)))
  refine Integrable.of_bound (C := A) ⟨_, (h1.comp h2).stronglyMeasurable, ?_⟩ ?_
  · filter_upwards [hμ] with q hq
    exact (indicator_of_mem (mk_mem_prod hq (mem_univ _)) G).symm
  · filter_upwards [hμ, hB] with q hq hb
    exact hA _ (mk_mem_prod hq (mk_mem_prod (mem_closedBall_zero_iff.2 hb.1) (mem_closedBall_zero_iff.2 hb.2)))

namespace Closed4

variable {a : ℝ} {x : ℝ → E4} (h : Closed4 a x)

include h

lemma ae_reg : ∃ B : ℝ, ∀ᵐ s ∂volume.restrict (Ioc 0 a), HasDerivAt x (deriv x s) s ∧ ‖deriv x s‖ ≤ B := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨B, ?_⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae
    (measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton a)).measure_zero volume))] with s h1 h2
  obtain ⟨h3, h4⟩ := hB s ⟨⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩
  exact ⟨h3.hasDerivAt, h4⟩

/-- The integral of a derivative along a closed curve vanishes. -/
lemma integral_deriv {F : ℝ → ℝ} {F' : ℝ → ℝ} (hF : ContinuousOn F (Icc 0 a)) (h0 : F a = F 0)
    (hd : ∀ s ∈ Ioo 0 a, HasDerivAt x (deriv x s) s → HasDerivAt F (F' s) s) (hi : Integrable F' (volume.restrict (Ioc 0 a))) :
    ∫ s in Ioc 0 a, F' s = 0 := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  rw [← intervalIntegral.integral_of_le h.nonneg, integral_eq_of_hasDerivAt_off_countable_of_le F F' h.nonneg hC hF
    (fun s hs => hd s hs.1 (hB s hs).1.hasDerivAt) ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 hi), h0, sub_self]

end Closed4

section Fubini

variable {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] {μ : Measure α} {ν : Measure β} [SFinite μ] [SFinite ν] {f : α × β → ℝ}

lemma integral_zero_fst (hf : Integrable f (μ.prod ν)) (h : ∀ᵐ b ∂ν, Integrable (fun a => f (a, b)) μ → ∫ a, f (a, b) ∂μ = 0) :
    ∫ q, f q ∂μ.prod ν = 0 := by
  rw [integral_prod_symm _ hf]
  refine integral_eq_zero_of_ae ?_
  filter_upwards [h, hf.prod_left_ae] with b h1 h2 using h1 h2

lemma integral_zero_snd (hf : Integrable f (μ.prod ν)) (h : ∀ᵐ a ∂μ, Integrable (fun b => f (a, b)) ν → ∫ b, f (a, b) ∂ν = 0) :
    ∫ q, f q ∂μ.prod ν = 0 := by
  rw [integral_prod _ hf]
  refine integral_eq_zero_of_ae ?_
  filter_upwards [h, hf.prod_right_ae] with b h1 h2 using h1 h2

end Fubini

/-- `f x(s) - g y(t) + h p`. -/
noncomputable def comb (x y : ℝ → E4) (p : E4) (f g h : ℝ → ℝ → ℝ) (σ ρ s t : ℝ) : E4 := f σ ρ • x s - g σ ρ • y t + h σ ρ • p

/-- The angular form of the cone and the curve. -/
noncomputable def coneForm (x y : ℝ → E4) (p : E4) (A B D : Coef) (σ : ℝ) (q : ℝ × ℝ × ℝ) : ℝ :=
  ang (comb x y p A.f B.f D.f σ q.1 q.2.1 q.2.2) (comb x y p A.f₂ B.f₂ D.f₂ σ q.1 q.2.1 q.2.2) (A.f σ q.1 • deriv x q.2.1)
    ((-B.f σ q.1) • deriv y q.2.2)

/-- The measure on the parameters `(ρ, s, t)`. -/
noncomputable def coneMeas (a b : ℝ) : Measure (ℝ × ℝ × ℝ) :=
  (volume.restrict (Ioc 0 1)).prod ((volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))

instance (a b : ℝ) : IsFiniteMeasure (coneMeas a b) := by unfold coneMeas; infer_instance

section Deform

variable {a b : ℝ} {x y : ℝ → E4} {p : E4} {A B D : Coef}

lemma continuousOn_comb {P : Type*} [TopologicalSpace P] {S : Set P} {f g h : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2)
    (hg : Continuous fun q : ℝ × ℝ => g q.1 q.2) (hh : Continuous fun q : ℝ × ℝ => h q.1 q.2) {σ ρ s t : P → ℝ} (hσ : Continuous σ)
    (hρ : Continuous ρ) (hx : ContinuousOn (fun q => x (s q)) S) (hy : ContinuousOn (fun q => y (t q)) S) :
    ContinuousOn (fun q => comb x y p f g h (σ q) (ρ q) (s q) (t q)) S := by
  have c := hσ.prodMk hρ
  exact (((hf.comp c).continuousOn.smul hx).sub ((hg.comp c).continuousOn.smul hy)).add ((hh.comp c).continuousOn.smul continuousOn_const)

variable (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

include hx hy h0

lemma integrable_coneForm {σ : ℝ} (hσ : σ ∈ Icc (0 : ℝ) 1) : Integrable (coneForm x y p A B D σ) (coneMeas a b) := by
  obtain ⟨B₁, h1⟩ := hx.ae_reg
  obtain ⟨B₂, h2⟩ := hy.ae_reg
  have hm1 := ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))
  have hm2 := ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := a))
  have hm3 := ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := b))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have hK : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  refine integrable_vel (μ := coneMeas a b) hK ?_ (U := fun q => deriv x q.2.1) (V := fun q => deriv y q.2.2)
    ((measurable_deriv x).comp (by fun_prop)) ((measurable_deriv y).comp (by fun_prop)) (B := max B₁ B₂) ?_
    (G := fun m => ang (comb x y p A.f B.f D.f σ m.1.1 m.1.2.1 m.1.2.2) (comb x y p A.f₂ B.f₂ D.f₂ σ m.1.1 m.1.2.1 m.1.2.2)
      (A.f σ m.1.1 • m.2.1) ((-B.f σ m.1.1) • m.2.2)) ?_
  · filter_upwards [q1.ae hm1, q2.ae (q3.ae hm2), q2.ae (q4.ae hm3)] with q h3 h4 h5
    exact ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4, Ioc_subset_Icc_self h5⟩
  · filter_upwards [q2.ae (q3.ae h1), q2.ae (q4.ae h2)] with q h3 h4
    exact ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩
  · have cx : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => x m.1.2.1) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hx.cont.comp (by fun_prop) fun m hm => hm.1.2.1
    have cy : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => y m.1.2.2) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hy.cont.comp (by fun_prop) fun m hm => hm.1.2.2
    refine continuousOn_ang (continuousOn_comb A.cf B.cf D.cf continuous_const (by fun_prop) cx cy)
      (continuousOn_comb A.cf₂ B.cf₂ D.cf₂ continuous_const (by fun_prop) cx cy) ?_ ?_
      fun m hm => h0 _ hσ _ hm.1.1 _ hm.1.2.1 _ hm.1.2.2
    · exact ((A.cf.comp (continuous_const.prodMk (by fun_prop : Continuous fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.1.1))).smul
        (by fun_prop)).continuousOn
    · exact ((B.cf.comp (continuous_const.prodMk (by fun_prop : Continuous fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.1.1))).neg.smul
        (by fun_prop)).continuousOn

end Deform

end QOU.FluidDynamics.S3
