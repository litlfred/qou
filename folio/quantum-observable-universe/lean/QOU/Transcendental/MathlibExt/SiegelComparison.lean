import QOU.Transcendental.MathlibExt.SiegelComparison.IsSiegelScalarUnitMul

/-!
# The comparison theorem for a group with Siegel sets

Let `A` be a finite-dimensional real algebra with involution, with representations `πᵢ` on `𝕜ᵢᴺ`,
and let `Γ` act on the cone of the elements `g g*` through a homomorphism `f` to the units with
`|det| = 1`.  Suppose that finitely many translates of a Siegel set meet each orbit, that only
finitely many elements of `Γ` carry a point of a translate of a larger Siegel set to a point of
another one, and that a power of `‖g‖ ‖g⁻¹‖` is integrable on the part of the Siegel set where the
determinant is in a bounded interval.  Then the comparison theorem holds for `Γ`.

* `GramCoordinates.siegel_comparison`: the theorem.

Archimedean step: T3 `GramCoordinates.siegel_comparison`
-/

namespace MathlibExt.GramCoordinates

open Set Filter MeasureTheory SmoothForms HermitianSquares UnitModulus SquareIntegrableForms
  EquivariantDecomposition
open scoped ContDiff Topology ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A]

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}
  {π : ∀ i, A →+* Op (𝕜 i) N} (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
include hπ hs

/-- **The comparison theorem for a group with Siegel sets.** -/
theorem siegel_comparison {Γ : Type} [Group Γ] [Countable Γ] [MeasurableSpace A] [BorelSpace A]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    {κ : Type} [Fintype κ] {𝕂 : κ → Type*} [∀ i, RCLike (𝕂 i)]
    {V : κ → Type} [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕂 i) (V i)]
    [∀ i, FiniteDimensional (𝕂 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕂 i) (V i)]
    {l : Measure Aˣ} [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [l.IsInvInvariant]
    [l.IsOpenPosMeasure] [Nontrivial A] (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕂 i) (V i))
    (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
      |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)
    (hA : ∀ r, 0 ≤ r → Convex ℝ (bounded A r)) (hcone : Convex ℝ (squares A))
    (f : Γ →* Aˣ) (hf : ∀ γ, modulus ℝ (f γ) = 1) (F : Finset Aˣ) {c c' : ℝ} (hc : 0 < c)
    (hcc' : c < c')
    (hcover : ∀ g : Aˣ, ∃ γ, ∃ t ∈ F, IsSiegel π c (pt (t⁻¹ * (f γ⁻¹ * g)) : Herm A))
    (hfin : ∀ t ∈ F, ∀ t' ∈ F, {γ | ∃ g : Aˣ, IsSiegel π c' (pt (t⁻¹ * g) : Herm A) ∧
      IsSiegel π c' (pt (t'⁻¹ * (f γ⁻¹ * g)) : Herm A)}.Finite) {q : ℕ}
    (hint : ∀ a b : ℝ, 0 < a → ∫⁻ g in {g | IsSiegel π c (pt g : Herm A) ∧
      (determinantNorm hd).toFun (pt g) ∈ Ico a b}, ENNReal.ofReal (weight g ^ (16 * (q + 1))) ∂l <
          ⊤)
    (hn : ∀ i, 4 * (q + 1) < if Module.finrank ℝ (𝕂 i) = 1 then Module.finrank (𝕂 i) (V i) + 2
      else 2 * Module.finrank (𝕂 i) (V i)) :
    FormsComparison E f q := by
  let β : ContDiffBump (0 : ℝ) := ⟨c, c', hc, hcc'⟩
  let M := determinantNorm hd
  let R : Set Aˣ := {g | ∃ t ∈ F, IsSiegel π c (pt (t⁻¹ * g) : Herm A)}
  have hR (t : Aˣ) : IsClosed {g : Aˣ | IsSiegel π c (pt (t⁻¹ * g) : Herm A)} :=
    (isClosed_isSiegel hπ hs c).preimage (continuous_const.mul continuous_id)
  have hR₀ : R = ⋃ t ∈ F, {g : Aˣ | IsSiegel π c (pt (t⁻¹ * g) : Herm A)} := by
    ext g
    simp only [R, mem_setOf_eq, mem_iUnion, exists_prop]
  obtain ⟨χ, T, hT, hχ, hχs⟩ := exists_cutoff_growth hπ hs f (F := F) (β := β) hcover hfin
  obtain ⟨C, hC, hC'⟩ := exists_norm_unit_le hd
  have hfinR (g : Aˣ) : {γ | f γ⁻¹ * g ∈ R}.Finite := by
    obtain ⟨γ₀, t₀, ht₀, h₀⟩ := hcover g
    refine ((F.finite_toSet.biUnion fun t ht => hfin t₀ ht₀ t ht).image (γ₀ * ·)).subset ?_
    rintro γ ⟨t, ht, h⟩
    refine ⟨γ₀⁻¹ * γ, mem_iUnion₂.2 ⟨t, ht, f γ₀⁻¹ * g, fun j => (h₀ j).trans hcc'.le, ?_⟩,
      mul_inv_cancel_left _ _⟩
    have h₁ : f (γ₀⁻¹ * γ)⁻¹ * (f γ₀⁻¹ * g) = f γ⁻¹ * g := by
      rw [← mul_assoc, ← map_mul, mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel, mul_one]
    rw [h₁]
    exact fun j => (h j).trans hcc'.le
  have hM (t g : Aˣ) : M.toFun (pt (t * g)) = M.toFun (pt t) * M.toFun (pt g) := by
    rw [← act_pt]
    exact M.act t _ ((action A).mapsTo g one_mem_squares)
  have hMp (g : Aˣ) : 0 < M.toFun (pt g) := M.pos _ ((action A).mapsTo g one_mem_squares)
  have hw : Continuous (weight (A := A)) :=
    Units.continuous_val.norm.mul (Units.continuous_val.comp continuous_inv).norm
  have hMc : Continuous fun g : Aˣ => M.toFun (pt g) :=
    M.contDiffOn.continuousOn.comp_continuous continuous_pt fun g =>
      (action A).mapsTo g one_mem_squares
  have hwp (g : Aˣ) : 0 ≤ weight g := zero_le_one.trans (one_le_weight g)
  refine comparison (l := l) M e hA hcone f (fun γ => determinantNorm_act_one hd (hf γ)) (R := R)
    ?_ ?_ hcover hfinR χ T (fun g hg => hT ⟨g, hg⟩) ?_ (fun r hr => hχs r hr.ne') hC
    (fun g => (hC' g).1) (fun g => (hC' g).2) ?_ hn
  · rw [hR₀]
    exact (F.finite_toSet.isClosed_biUnion fun t _ => hR t).measurableSet
  · rintro r hr g ⟨t, ht, h⟩
    refine ⟨t, ht, ?_⟩
    rw [← mul_assoc, (scalarUnit_comm hr t⁻¹).eq, mul_assoc]
    exact isSiegel_scalarUnit_mul hπ hr h
  · intro γ hγ j
    obtain ⟨C, hC, h⟩ := hχ γ hγ j
    exact ⟨C, hC, fun g hg => h ⟨g, hg⟩⟩
  · have h₁ : {g ∈ R | M.toFun ((action A).act g 1) ∈ Ico (1 : ℝ) 2} ⊆
        ⋃ t : F, {g | IsSiegel π c (pt ((t : Aˣ)⁻¹ * g) : Herm A) ∧ M.toFun (pt g) ∈ Ico (1 : ℝ)
            2} := by
      rintro g ⟨⟨t, ht, h⟩, h'⟩
      exact mem_iUnion.2 ⟨⟨t, ht⟩, h, h'⟩
    refine (lintegral_mono_set h₁).trans_lt ((lintegral_iUnion_le _ _).trans_lt ?_)
    rw [tsum_fintype]
    refine ENNReal.sum_lt_top.2 fun t _ => ?_
    obtain ⟨t, -⟩ := t
    let S : Set Aˣ := {g | IsSiegel π c (pt g : Herm A) ∧
      M.toFun (pt g) ∈ Ico (M.toFun (pt t))⁻¹ (2 * (M.toFun (pt t))⁻¹)}
    have hS : MeasurableSet S := (isClosed_isSiegel hπ hs c).measurableSet.inter
      (hMc.measurable measurableSet_Ico)
    have h₂ : {g | IsSiegel π c (pt (t⁻¹ * g) : Herm A) ∧ M.toFun (pt g) ∈ Ico (1 : ℝ) 2} =
        (t⁻¹ * ·) ⁻¹' S := by
      ext g
      refine and_congr Iff.rfl ?_
      change _ ↔ M.toFun (pt (t⁻¹ * g)) ∈ Ico _ _
      have h₃ := hM t (t⁻¹ * g)
      rw [mul_inv_cancel_left] at h₃
      rw [h₃, mem_Ico, mem_Ico, ← div_eq_mul_inv, lt_div_iff₀ (hMp t), inv_le_iff_one_le_mul₀
          (hMp t),
        mul_comm]
    have h₄ (g : Aˣ) : ENNReal.ofReal (weight g ^ (16 * (q + 1))) ≤
        ENNReal.ofReal (weight t ^ (16 * (q + 1))) *
          ENNReal.ofReal (weight (t⁻¹ * g) ^ (16 * (q + 1))) := by
      rw [← ENNReal.ofReal_mul (pow_nonneg (hwp _) _), ← mul_pow]
      refine ENNReal.ofReal_le_ofReal (pow_le_pow_left₀ (hwp _) ?_ _)
      have h₅ := weight_mul_le t (t⁻¹ * g)
      rwa [mul_inv_cancel_left] at h₅
    rw [h₂]
    refine (lintegral_mono fun g => h₄ g).trans_lt ?_
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine ENNReal.mul_lt_top ENNReal.ofReal_lt_top ?_
    have h₆ : ∫⁻ g in (t⁻¹ * ·) ⁻¹' S, ENNReal.ofReal (weight (t⁻¹ * g) ^ (16 * (q + 1))) ∂l =
        ∫⁻ g in S, ENNReal.ofReal (weight g ^ (16 * (q + 1))) ∂l :=
      (measurePreserving_mul_left l t⁻¹).setLIntegral_comp_preimage hS
        (hw.measurable.pow_const _).ennreal_ofReal
    rw [h₆]
    exact hint _ _ (inv_pos.2 (hMp t))

end MathlibExt.GramCoordinates
