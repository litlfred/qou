import QOU.Transcendental.MathlibExt.SiegelHaar
import MathlibExt.LatticeSiegelSL
import MathlibExt.OrbitSelect
import MathlibExt.PiExtendScalars
import Mathlib.MeasureTheory.Constructions.Polish.EmbeddingReal
import Mathlib.MeasureTheory.Group.FundamentalDomain

/-!
# `SL_n(ℤ)\SL_n(ℝ)` has finite volume

`SL_n(ℤ)` is the subgroup of `SL_n(ℝ)` of the elements that map the standard lattice `ℤⁿ` onto
itself. It acts on `SL_n(ℝ)` by right multiplication, and it has a measurable fundamental domain
of finite Haar measure, contained in a Siegel set: `exists_isFundamentalDomain_SLZ`.

The Siegel set `S` with constants `t ≥ 4/3`, `u ≥ 1/2` meets every orbit `gSL_n(ℤ)`, by the
reduction theorem for `SL_n(ℤ)` (`exists_det_one_isSiegel`), and meets it only finitely often,
by the finiteness property in integer coordinates (`finite_coeff_isSiegel`). Choosing an
injective measurable `f : SL_n(ℝ) → ℝ` and keeping in each orbit the point of `S` at which `f` is
least (`Subgroup.orbitSelect`) gives a fundamental domain inside `S`, which has finite Haar
measure (`measure_siegelSLR_lt_top`).

Archimedean step: T3 exists_isFundamentalDomain_SLZ
-/

open MeasureTheory Finset Module
open LinearMap (BilinForm)
open scoped ENNReal Pointwise

namespace LatticeReduction

variable {n : ℕ}

/-- The standard lattice `ℤⁿ` in `ℝⁿ`. -/
noncomputable def stdLattice (n : ℕ) : Submodule ℤ (EuclideanSpace ℝ (Fin n)) :=
  Submodule.span ℤ (Set.range (stdB n))

/-- `SL_n(ℤ)`: the elements of `SL_n(ℝ)` that map the standard lattice onto itself. -/
def SLZ (n : ℕ) : Subgroup (SLR n) where
  carrier := {g | ∀ x ∈ stdLattice n,
    SLR.toEnd g x ∈ stdLattice n ∧ SLR.toEnd g⁻¹ x ∈ stdLattice n}
  one_mem' x hx := ⟨hx, by rw [inv_one]; exact hx⟩
  mul_mem' {g h} hg hh x hx := ⟨(hg _ (hh x hx).1).1, by
    rw [mul_inv_rev]; exact (hh _ (hg x hx).2).2⟩
  inv_mem' {g} hg x hx := ⟨(hg x hx).2, by rw [inv_inv]; exact (hg x hx).1⟩

/-- **`SL_n(ℤ)\SL_n(ℝ)` has finite volume.** For constants `t ≥ 4/3` and `u ≥ 1/2`, the group
`SL_n(ℤ)`, acting by right multiplication, has a measurable fundamental domain contained in the
Siegel set of `SL_n(ℝ)`, and it has finite measure for every Haar measure. -/
theorem exists_isFundamentalDomain_SLZ [MeasurableSpace (SLR n)] [BorelSpace (SLR n)]
    (μ : Measure (SLR n)) [μ.IsHaarMeasure] {t u : ℝ} (ht : 4 ≤ 3 * t) (hu : 1 ≤ 2 * u) :
    ∃ F ⊆ siegelSLR t u n, MeasurableSet F ∧ IsFundamentalDomain (SLZ n).op F μ ∧
      μ F < ∞ := by
  set E := EuclideanSpace ℝ (Fin n)
  have hip : PosDef (ip E) :=
    ⟨fun x y => real_inner_comm y x, fun _ hx => real_inner_self_pos.mpr hx⟩
  -- coordinates
  have hcoordSum (c : Fin n → ℝ) (k : Fin n) : (∑ i, c i • stdB n i) k = c k := by
    change (WithLp.linearEquiv 2 ℝ (Fin n → ℝ) (∑ i, c i • stdB n i)) k = c k
    rw [map_sum, Finset.sum_apply]
    simp [EuclideanSpace.basisFun_apply, Pi.single_apply]
  have hsum (x : E) : x = ∑ j, x j • stdB n j := by
    have := ((stdB n).toBasis.sum_repr x).symm
    simpa only [OrthonormalBasis.coe_toBasis_repr_apply, EuclideanSpace.basisFun_repr,
      OrthonormalBasis.coe_toBasis] using this
  have hmemL (x : E) : x ∈ stdLattice n ↔ ∀ j, ∃ z : ℤ, x j = z := by
    constructor
    · intro hx j
      obtain ⟨c, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℤ).mp hx
      refine ⟨c j, ?_⟩
      have : (∑ i, c i • stdB n i : E) = ∑ i, (c i : ℝ) • stdB n i :=
        Finset.sum_congr rfl fun i _ => (Int.cast_smul_eq_zsmul ℝ _ _).symm
      rw [this, hcoordSum]
    · intro h
      choose z hz using h
      rw [hsum x]
      refine Submodule.sum_mem _ fun j _ => ?_
      rw [hz j, Int.cast_smul_eq_zsmul]
      exact zsmul_mem (Submodule.subset_span (Set.mem_range_self j)) _
  -- the frame of an element
  have hframe_li (g : SLR n) : LinearIndependent ℝ fun i => SLR.toEnd g (stdB n i) := by
    have hinj : Function.Injective (SLR.toEnd g) := by
      intro x y hxy
      have := congrArg (SLR.toEnd g⁻¹) hxy
      change SLR.toEnd (g⁻¹ * g) x = SLR.toEnd (g⁻¹ * g) y at this
      rwa [inv_mul_cancel] at this
    have := (stdB n).toBasis.linearIndependent.map' (SLR.toEnd g).toLinearMap
      (LinearMap.ker_eq_bot.mpr hinj)
    convert this using 1
    funext i
    simp
  -- the real endomorphism of an integral one
  set W := WithLp.linearEquiv 2 ℝ (Fin n → ℝ)
  let realMap (e : (Fin n → ℤ) →ₗ[ℤ] Fin n → ℤ) : E →ₗ[ℝ] E :=
    W.symm.conj (LinearMap.extendPi ℝ e)
  have realMap_comp (e f : (Fin n → ℤ) →ₗ[ℤ] Fin n → ℤ) :
      realMap (e ∘ₗ f) = realMap e ∘ₗ realMap f := by
    simp only [realMap, LinearMap.extendPi_comp, LinearEquiv.conj_comp]
  have realMap_id : realMap LinearMap.id = LinearMap.id := by
    simp only [realMap, LinearMap.extendPi_id, LinearEquiv.conj_id]
  have det_realMap (e : (Fin n → ℤ) →ₗ[ℤ] Fin n → ℤ) :
      LinearMap.det (realMap e) = ((LinearMap.det e : ℤ) : ℝ) := by
    simp only [realMap]
    rw [LinearEquiv.conj_apply, LinearMap.comp_assoc, LinearMap.det_conj, LinearMap.det_extendPi,
      algebraMap_int_eq, eq_intCast]
  have realMap_std (e : (Fin n → ℤ) →ₗ[ℤ] Fin n → ℤ) (i k : Fin n) :
      (realMap e (stdB n i)) k = (e (Pi.single i 1) k : ℝ) := by
    have hW : W (stdB n i) = Pi.single i 1 := by
      funext j; simp [W, EuclideanSpace.basisFun_apply, Pi.single_apply]
    change W.symm (LinearMap.extendPi ℝ e (W (stdB n i))) k = _
    rw [hW, LinearMap.extendPi_single]
    simp [W]
  have hcoordSmulSum (c : Fin n → ℝ) (v : Fin n → E) (k : Fin n) :
      (∑ j, c j • v j) k = ∑ j, c j * v j k := by
    change (W (∑ j, c j • v j)) k = _
    rw [map_sum, Finset.sum_apply]
    rfl
  have realMap_lattice (e : (Fin n → ℤ) →ₗ[ℤ] Fin n → ℤ) (x : E) (hx : x ∈ stdLattice n) :
      realMap e x ∈ stdLattice n := by
    rw [hmemL] at hx ⊢
    choose z hz using hx
    intro k
    refine ⟨∑ j, z j * e (Pi.single j 1) k, ?_⟩
    rw [hsum x, map_sum]
    simp only [map_smul]
    rw [hcoordSmulSum]
    push_cast
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [realMap_std, hz j]
  -- an element of `SL_n(ℤ)` from an integral change of basis of determinant one
  have mkSLR (e : (Fin n → ℤ) ≃ₗ[ℤ] (Fin n → ℤ))
      (he : LinearMap.det (e : (Fin n → ℤ) →ₗ[ℤ] Fin n → ℤ) = 1) :
      ∃ γ ∈ SLZ n, ∀ x, SLR.toEnd γ x = realMap e x := by
    have h1 : realMap e ∘ₗ realMap e.symm = LinearMap.id := by
      rw [← realMap_comp, ← realMap_id]
      congr 1
      exact LinearMap.ext fun x => e.apply_symm_apply x
    have h2 : realMap e.symm ∘ₗ realMap e = LinearMap.id := by
      rw [← realMap_comp, ← realMap_id]
      congr 1
      exact LinearMap.ext fun x => e.symm_apply_apply x
    let U : (E →L[ℝ] E)ˣ :=
      ⟨LinearMap.toContinuousLinearMap (realMap e),
        LinearMap.toContinuousLinearMap (realMap e.symm),
        ContinuousLinearMap.ext fun x => LinearMap.congr_fun h1 x,
        ContinuousLinearMap.ext fun x => LinearMap.congr_fun h2 x⟩
    have hU : (U : E →L[ℝ] E).det = 1 := by
      change LinearMap.det (realMap e) = 1
      rw [det_realMap, he, Int.cast_one]
    refine ⟨⟨U, hU⟩, fun x hx => ⟨realMap_lattice e x hx, realMap_lattice e.symm x hx⟩,
      fun x => rfl⟩
  -- the Siegel set meets every orbit
  have hcover (g : SLR n) : ∃ γ ∈ SLZ n, g * γ ∈ siegelSLR t u n := by
    obtain ⟨e, he, hS⟩ := exists_det_one_isSiegel hip hu ht (hframe_li g)
    obtain ⟨γ, hγ, hγx⟩ := mkSLR e he
    refine ⟨γ, hγ, ?_⟩
    change IsSiegel (ip _) t u fun i => SLR.toEnd (g * γ) (stdB n i)
    convert hS using 2
    rename_i i
    change SLR.toEnd g (SLR.toEnd γ (stdB n i)) = _
    rw [hγx, hsum (realMap e (stdB n i)), map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul, realMap_std, Int.cast_smul_eq_zsmul]
    rfl
  -- integer coordinates of the elements of `SL_n(ℤ)`
  set cf : SLR n → Fin n → Fin n → ℤ := fun γ i j => ⌊SLR.toEnd γ (stdB n i) j⌋
  have hcf (γ : SLR n) (hγ : γ ∈ SLZ n) (i j : Fin n) :
      SLR.toEnd γ (stdB n i) j = cf γ i j := by
    obtain ⟨z, hz⟩ := (hmemL _).mp (hγ _ (Submodule.subset_span (Set.mem_range_self i))).1 j
    simp only [cf, hz, Int.floor_intCast]
  have hcf_inj : Set.InjOn cf (SLZ n) := by
    intro γ hγ γ' hγ' h
    have : SLR.toEnd γ = SLR.toEnd γ' := by
      refine ContinuousLinearMap.coe_injective ((stdB n).toBasis.ext fun i => ?_)
      ext j
      simp only [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe]
      rw [hcf γ hγ, hcf γ' hγ', h]
    exact Subtype.ext (Units.ext this)
  have hframe_mul (y γ : SLR n) (hγ : γ ∈ SLZ n) (i : Fin n) :
      SLR.toEnd (y * γ) (stdB n i) = ∑ j, cf γ i j • SLR.toEnd y (stdB n j) := by
    change SLR.toEnd y (SLR.toEnd γ (stdB n i)) = _
    rw [hsum (SLR.toEnd γ (stdB n i)), map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul, hcf γ hγ, Int.cast_smul_eq_zsmul]
  -- the Siegel set meets every orbit only finitely often
  have hfin (y : SLR n) (hy : y ∈ siegelSLR t u n) :
      {γ | γ ∈ SLZ n ∧ y * γ ∈ siegelSLR t u n}.Finite := by
    refine Set.Finite.of_finite_image ((finite_coeff_isSiegel hip t u).subset ?_)
      (hcf_inj.mono fun γ hγ => hγ.1)
    rintro _ ⟨γ, ⟨hγ, hyγ⟩, rfl⟩
    refine ⟨fun i => SLR.toEnd y (stdB n i), hframe_li y, hy, ?_, cf γ⁻¹, fun p => ?_⟩
    · change IsSiegel _ t u (fun i => SLR.toEnd (y * γ) (stdB n i)) at hyγ
      simpa only [hframe_mul y γ hγ] using hyγ
    · have e1 : SLR.toEnd y (stdB n p) = SLR.toEnd (y * γ) (SLR.toEnd γ⁻¹ (stdB n p)) := by
        change _ = SLR.toEnd y (SLR.toEnd (γ * γ⁻¹) (stdB n p))
        rw [mul_inv_cancel]; rfl
      change SLR.toEnd y (stdB n p) = _
      rw [e1, hsum (SLR.toEnd γ⁻¹ (stdB n p)), map_sum]
      refine Finset.sum_congr rfl fun l _ => ?_
      rw [map_smul, hcf γ⁻¹ (inv_mem hγ), Int.cast_smul_eq_zsmul, hframe_mul y γ hγ]
  -- countability
  haveI : Countable (SLZ n) :=
    Function.Injective.countable (f := fun γ : SLZ n => cf γ) fun a b h =>
      Subtype.ext (hcf_inj a.2 b.2 h)
  haveI : Countable (SLZ n).op :=
    Function.Injective.countable (f := fun γ : (SLZ n).op => cf (MulOpposite.unop γ.1))
      fun a b h => Subtype.ext (MulOpposite.unop_injective
        (hcf_inj (Subgroup.mem_op.mp a.2) (Subgroup.mem_op.mp b.2) h))
  -- the fundamental domain
  obtain ⟨f, hf⟩ := exists_measurableEmbedding_real (α := SLR n)
  have hS := measure_siegelSLR_lt_top μ t u
  haveI : MeasurableMul (SLR n) := inferInstance
  set F := Subgroup.orbitSelect (SLZ n) (siegelSLR t u n) f
  have hF : MeasurableSet F := by
    rw [show F = _ from Subgroup.orbitSelect_eq (SLZ n) (siegelSLR t u n) f]
    refine hS.1.inter (MeasurableSet.iInter fun γ => ?_)
    have e1 : {y : SLR n | y * (γ : SLR n) ∈ siegelSLR t u n → f y ≤ f (y * (γ : SLR n))} =
        (fun y => y * (γ : SLR n)) ⁻¹' (siegelSLR t u n)ᶜ ∪
          {y | f y ≤ f (y * (γ : SLR n))} := by
      ext y; simp [imp_iff_not_or]
    rw [e1]
    exact (hS.1.compl.preimage (measurable_mul_const _)).union
      (measurableSet_le hf.measurable (hf.measurable.comp (measurable_mul_const _)))
  refine ⟨F, Subgroup.orbitSelect_subset _ _ _, hF,
    IsFundamentalDomain.mk' hF.nullMeasurableSet fun x => ?_,
    (measure_mono (Subgroup.orbitSelect_subset _ _ _)).trans_lt hS.2⟩
  obtain ⟨γ, hγ, huniq⟩ := Subgroup.existsUnique_mul_mem_orbitSelect hf.injective hcover hfin x
  refine ⟨⟨MulOpposite.op (γ : SLR n), Subgroup.mem_op.mpr γ.2⟩, hγ, fun g hg => ?_⟩
  have h1 := huniq ⟨MulOpposite.unop g.1, Subgroup.mem_op.mp g.2⟩ hg
  exact Subtype.ext (MulOpposite.unop_injective (congrArg Subtype.val h1))

end LatticeReduction
