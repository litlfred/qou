import QOU.Transcendental.MathlibExt.QuotientMeasure.IsOpenPosMeasure

/-!
# The invariant measure on the quotient by a group with a set of representatives of finite measure

Let `Λ` be a countable closed subgroup of a Polish group `G` with a measure that is invariant under
left and right translations.  Let `D` be a measurable set of finite measure that meets each coset
`gΛ`, and only finitely often.  Then there is a finite measure on `G ⧸ Λ` that is invariant under
`G`.  If the square of a function `h` on `D` is integrable, then there is a square-integrable
function `B` on `G ⧸ Λ` with `h(x) ≤ B(xΛ)` for `x ∈ D`.

* `QuotientMeasure.exists_measure`: the measure on the quotient.

Archimedean step: T3 `QuotientMeasure.exists_measure`
-/

namespace MathlibExt.QuotientMeasure

open Set MeasureTheory TopologicalSpace
open scoped ENNReal Topology Pointwise

attribute [-instance] Quotient.instMeasurableSpace Quot.instMeasurableSpace

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
  [MeasurableSpace G] [BorelSpace G] (l : Measure G) {Λ : Subgroup G} [Countable Λ] {D : Set G}

variable [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [MeasurableSpace (G ⧸ Λ)]
  [BorelSpace (G ⧸ Λ)] {F : Set G}

/-- **The invariant measure on the quotient**, and the square-integrable functions on the quotient
that dominate functions on `D`. -/
theorem exists_measure [l.IsOpenPosMeasure] (hΛ : IsClosed (Λ : Set G)) (hD : MeasurableSet D)
    (hcover : ∀ x, ∃ γ ∈ Λ, x * γ ∈ D) (hfin : ∀ x, {γ | γ ∈ Λ ∧ x * γ ∈ D}.Finite)
    (hlD : l D < ∞) : ∃ ν : Measure (G ⧸ Λ), IsFiniteMeasure ν ∧ SMulInvariantMeasure G (G ⧸ Λ) ν ∧
      ν.IsOpenPosMeasure ∧ ∀ h : G → ℝ, Measurable h → ∫⁻ x in D, ‖h x‖ₑ ^ 2 ∂l < ∞ →
        ∃ B : G ⧸ Λ → ℝ, MemLp B 2 ν ∧ ∀ x ∈ D, h x ≤ B x := by
  have hm : Measurable ((↑) : G → G ⧸ Λ) := (QuotientGroup.continuous_mk (N := Λ)).measurable
  -- a fundamental domain inside `D`
  obtain ⟨F, hFD, hF⟩ : ∃ F ⊆ D, IsFundamentalDomain Λ.op F l := by
    obtain ⟨f, hf⟩ := exists_measurableEmbedding_real (α := G)
    have hF : MeasurableSet (Subgroup.orbitSelect Λ D f) := by
      rw [Subgroup.orbitSelect_eq]
      refine hD.inter (MeasurableSet.iInter fun γ => ?_)
      have e1 : {y : G | y * (γ : G) ∈ D → f y ≤ f (y * (γ : G))} =
          (fun y => y * (γ : G)) ⁻¹' Dᶜ ∪ {y | f y ≤ f (y * (γ : G))} := by
        ext y
        simp [imp_iff_not_or]
      rw [e1]
      exact (hD.compl.preimage (measurable_mul_const _)).union
        (measurableSet_le hf.measurable (hf.measurable.comp (measurable_mul_const _)))
    refine ⟨_, Subgroup.orbitSelect_subset _ _ _, IsFundamentalDomain.mk' hF.nullMeasurableSet
      fun x => ?_⟩
    obtain ⟨γ, hγ, huniq⟩ := Subgroup.existsUnique_mul_mem_orbitSelect hf.injective hcover
        (fun x _ => hfin x) x
    refine ⟨⟨MulOpposite.op (γ : G), Subgroup.mem_op.mpr γ.2⟩, hγ, fun g hg => ?_⟩
    have h1 := huniq ⟨MulOpposite.unop g.1, Subgroup.mem_op.mp g.2⟩ hg
    exact Subtype.ext (MulOpposite.unop_injective (congrArg Subtype.val h1))
  refine ⟨quotientMeasure l Λ F, ⟨?_⟩, smulInvariantMeasure l hF, isOpenPosMeasure l hF,
    fun h hh hhD => ?_⟩
  · rw [quotientMeasure, Measure.map_apply hm MeasurableSet.univ, preimage_univ,
      Measure.restrict_apply_univ]
    exact (measure_mono hFD).trans_lt hlD
  let w : G → ℝ≥0∞ := D.indicator fun x => ‖h x‖ₑ ^ 2
  have hw : Measurable w := (hh.enorm.pow_const 2).indicator hD
  let W (x : G) : ℝ≥0∞ := ∑' γ : Λ, w (x * γ)
  have hW : Measurable W := Measurable.ennreal_tsum fun γ => hw.comp (measurable_mul_const _)
  have hWΛ (x : G) (γ : Λ) : W (x * γ) = W x := by
    refine Eq.trans ?_ ((Equiv.mulLeft γ).tsum_eq fun δ : Λ => w (x * δ))
    refine tsum_congr fun δ => ?_
    rw [Equiv.coe_mulLeft, Subgroup.coe_mul, mul_assoc]
  have hWt (x : G) : W x ≠ ∞ := by
    have hs : (Function.support fun γ : Λ => w (x * γ)).Finite :=
      ((hfin x).preimage Subtype.val_injective.injOn).subset fun γ hγ => ⟨γ.2, by
        by_contra hx
        exact hγ (indicator_of_notMem hx _)⟩
    change ∑' γ : Λ, w (x * γ) ≠ ∞
    rw [tsum_eq_sum (s := hs.toFinset) fun γ hγ => by simpa using hγ]
    refine ENNReal.sum_ne_top.2 fun γ _ => ?_
    refine ne_top_of_le_ne_top (b := ‖h (x * γ)‖ₑ ^ 2) (by finiteness) (indicator_le_self _ _ _)
  let B : G ⧸ Λ → ℝ := Quotient.lift (fun x => √(W x).toReal) fun x y hxy => by
    have h₁ := hWΛ x ⟨_, QuotientGroup.leftRel_apply.1 hxy⟩
    rw [Subtype.coe_mk, mul_inv_cancel_left] at h₁
    exact congrArg (fun a : ℝ≥0∞ => √a.toReal) h₁.symm
  have hB (x : G) : B x = √(W x).toReal := rfl
  have : T1Space (G ⧸ Λ) := ⟨fun y => by
    obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
    refine (QuotientGroup.isQuotientMap_mk (N := Λ)).isClosed_preimage.1 ?_
    have h₁ : ((↑) : G → G ⧸ Λ) ⁻¹' {(x : G ⧸ Λ)} = (fun z => x⁻¹ * z) ⁻¹' (Λ : Set G) := by
      ext z
      rw [mem_preimage, mem_singleton_iff, eq_comm, QuotientGroup.eq]
      rfl
    rw [h₁]
    exact hΛ.preimage (continuous_const_mul _)⟩
  have hBm : Measurable B :=
    (hm.measurable_comp_iff_of_surjective QuotientGroup.mk_surjective).1
      (hW.ennreal_toReal.sqrt)
  refine ⟨B, ?_, fun x hx => ?_⟩
  · rw [MeasureTheory.memLp_iff, eLpNorm_lt_top_iff_lintegral_rpow_enorm_lt_top two_ne_zero ENNReal.ofNat_ne_top,
      quotientMeasure, lintegral_map (hBm.enorm.pow_const _) hm]
    refine lt_of_eq_of_lt ?_ hhD
    rw [← lintegral_indicator hD]
    refine Eq.trans (lintegral_congr fun x => ?_) (lintegral_sum l hF hw)
    change ‖√(W x).toReal‖ₑ ^ _ = W x
    rw [ENNReal.toReal_ofNat, ENNReal.rpow_two, Real.enorm_eq_ofReal (Real.sqrt_nonneg _),
      ← ENNReal.ofReal_pow (Real.sqrt_nonneg _), Real.sq_sqrt ENNReal.toReal_nonneg,
      ENNReal.ofReal_toReal (hWt x)]
    all_goals exact hBm.aestronglyMeasurable
  · rw [hB]
    refine Real.le_sqrt_of_sq_le ?_
    have h₁ : w x ≤ W x := by
      have h₂ := ENNReal.le_tsum (f := fun γ : Λ => w (x * γ)) 1
      simpa using h₂
    have h₂ := ENNReal.toReal_mono (hWt x) h₁
    refine le_trans (le_of_eq ?_) h₂
    change _ = (D.indicator (fun x => ‖h x‖ₑ ^ 2) x).toReal
    rw [indicator_of_mem hx, ENNReal.toReal_pow, toReal_enorm, Real.norm_eq_abs, sq_abs]

end MathlibExt.QuotientMeasure
