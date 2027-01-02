import QOU.Transcendental.MathlibExt.ReductionComparison.WeightScalarUnitMul

/-!
# The comparison theorem for a group with a set of representatives of controlled growth

Let a group `Γ` act through units of `A` with a set of representatives of finite volume, a cutoff
function of controlled growth, and an integrable power of the weight `‖g‖ ‖g⁻¹‖`.
Then the invariant forms on the cone that vanish on the direction of the scalars give the cohomology
of `Γ` in the degrees that the exponent of the weight allows.

* `SquareIntegrableForms.weight`: the weight.
* `SquareIntegrableForms.comparison`: the comparison.

Archimedean step: T3 `SquareIntegrableForms.comparison`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares HomogeneousFunction TopologicalSpace
open scoped Topology ContDiff ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A] {Γ : Type} [Group Γ]
  {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)]
  {V : ι → Type} [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

variable (E) in
/-- The comparison of the `Γ`-invariant forms with the forms invariant under all units, in degree
`q + 1`: each closed `Γ`-invariant form is an invariant form without a component along the
homotheties plus the differential of a `Γ`-invariant form, and an invariant form without a component
along the homotheties is zero if it is the differential of a `Γ`-invariant form. -/
def FormsComparison (f : Γ →* Aˣ) (q : ℕ) : Prop :=
  (∀ η : smoothForms E (cone A) (q + 1), d η = 0 →
      η ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) (q + 1)).invariants →
      ∃ τ ∈ ((action A).formsρ (1 : Aˣ →* (E →L[ℝ] E)) (q + 1)).invariants,
        (∀ w, τ.1 1 (Fin.cons 1 w) = 0) ∧
        ∃ ζ ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) q).invariants, η = τ + d ζ) ∧
    ∀ τ ∈ ((action A).formsρ (1 : Aˣ →* (E →L[ℝ] E)) (q + 1)).invariants,
      (∀ w, τ.1 1 (Fin.cons 1 w) = 0) →
      ∀ ζ ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) q).invariants, τ = d ζ → τ = 0

/-- **The comparison theorem.**  Let `Γ` act through `f : Γ → Aˣ`, and let `R` be a set of units
that is stable under homotheties, meets each `f(Γ) g`, and only finitely often.  Suppose that `Γ`
has a cutoff function that is invariant under homotheties, with derivatives of controlled growth on
`R`, and that a power of the weight is integrable on the part of `R` with `1 ≤ N < 2`.  Then in the
range of the vanishing theorem, each closed `Γ`-invariant form is an invariant form without a
component along the homotheties plus the differential of a `Γ`-invariant form, and an invariant form
without a component along the homotheties is zero if it is the differential of a `Γ`-invariant form.
-/
theorem comparison [Countable Γ] [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}
    [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [l.IsInvInvariant] [l.IsOpenPosMeasure]
    (N : HomogeneousFunction A) (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    (hA : ∀ r, 0 ≤ r → Convex ℝ (bounded A r)) (hcone : Convex ℝ (squares A))
    (f : Γ →* Aˣ) (hN : ∀ γ, N.toFun ((action A).act (f γ) 1) = 1) {R : Set Aˣ}
    (hR : MeasurableSet R) (hRs : ∀ r hr, ∀ g ∈ R, scalarUnit r hr * g ∈ R)
    (hcover : ∀ g : Aˣ, ∃ γ, f γ⁻¹ * g ∈ R) (hfin : ∀ g : Aˣ, {γ | f γ⁻¹ * g ∈ R}.Finite)
    (c : Cutoff ((action A).comap f)) (T : Finset Γ)
    (hT : ∀ g ∈ R, ∀ᶠ y in 𝓝 ((action A).act g 1), ∀ γ ∉ T, c.χ ((action A).act (f γ⁻¹) y) = 0)
    (hχ : ∀ γ ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ g ∈ R, ‖iteratedFDeriv ℝ j
      (fun y => c.χ ((action A).act (f γ⁻¹) ((action A).act g y))) 1‖ ≤ C * weight g ^ j)
    (hχs : ∀ r : ℝ, 0 < r → ∀ y ∈ cone A, ∀ γ,
      c.χ ((action A).act (f γ⁻¹) (r • y)) = c.χ ((action A).act (f γ⁻¹) y))
    {C : ℝ} (hC : 1 ≤ C) (hC₁ : ∀ g, ‖((N.unit g : Aˣ) : A)‖ ≤ C * weight g)
    (hC₂ : ∀ g, ‖(((N.unit g)⁻¹ : Aˣ) : A)‖ ≤ C * weight g) {q : ℕ}
    (hint : ∫⁻ g in {g ∈ R | N.toFun ((action A).act g 1) ∈ Ico (1 : ℝ) 2},
      ENNReal.ofReal (weight g ^ (16 * (q + 1))) ∂l < ⊤)
    (hn : ∀ i, 4 * (q + 1) < if Module.finrank ℝ (𝕜 i) = 1 then Module.finrank (𝕜 i) (V i) + 2
      else 2 * Module.finrank (𝕜 i) (V i)) :
    FormsComparison E f q := by
  have := polishSpace_units (A := A)
  have hpt : Continuous fun g : Aˣ => (action A).act g 1 := by
    refine continuous_induced_rng.2 ?_
    refine (Units.continuous_val.mul Units.continuous_val.star).congr fun g => ?_
    exact (sandwich_one (g : A)).symm
  have hNc : Continuous fun g : Aˣ => N.toFun ((action A).act g 1) :=
    N.contDiffOn.continuousOn.comp_continuous hpt fun g => (action A).mapsTo g one_mem_squares
  have hw : Continuous (weight (A := A)) :=
    Units.continuous_val.norm.mul (Units.continuous_val.comp continuous_inv).norm
  let S : Set Aˣ := {g ∈ R | N.toFun ((action A).act g 1) ∈ Ico (1 : ℝ) 2}
  have hSm : MeasurableSet S := hR.inter (hNc.measurable measurableSet_Ico)
  let Λ := scaledGroup f
  have hRz (k : ℤ) {g : Aˣ} (hg : g ∈ R) : scalarUnit 2 two_pos ^ k * g ∈ R := by
    rw [scalarUnit_zpow]
    exact hRs _ _ g hg
  have hsl (g : Aˣ) (γ : Γ) (k : ℤ) : f γ⁻¹ * scalarUnit 2 two_pos ^ (-k) * g ∈ S ↔
      f γ⁻¹ * g ∈ R ∧ N.toFun ((action A).act g 1) ∈ Ico ((2 : ℝ) ^ k) (2 ^ (k + 1)) := by
    have h₁ : f γ⁻¹ * scalarUnit 2 two_pos ^ (-k) * g =
        scalarUnit 2 two_pos ^ (-k) * (f γ⁻¹ * g) := by
      rw [((scalarUnit_comm two_pos (f γ⁻¹)).zpow_right (-k)).eq, mul_assoc]
    have h₂ : N.toFun ((action A).act (f γ⁻¹ * scalarUnit 2 two_pos ^ (-k) * g) 1) =
        2 ^ (-k) * N.toFun ((action A).act g 1) := by
      rw [(action A).mul_act _ _ _ one_mem_squares,
        N.toFun_scaled hN _ _ ((action A).mapsTo g one_mem_squares)]
    refine and_congr ⟨fun h => ?_, fun h => ?_⟩ ?_
    · have h₃ := hRz k h
      rwa [h₁, zpow_neg, mul_inv_cancel_left] at h₃
    · rw [h₁]
      exact hRz _ h
    · have hk : (0 : ℝ) < 2 ^ k := zpow_pos two_pos k
      rw [h₂, zpow_neg, mem_Ico, mem_Ico, inv_mul_lt_iff₀ hk, le_inv_mul_iff₀ hk, mul_one,
        zpow_add_one₀ two_ne_zero]
  have hinv (γ : Γ) (k : ℤ) : (f γ * scalarUnit 2 two_pos ^ k)⁻¹ =
      f γ⁻¹ * scalarUnit 2 two_pos ^ (-k) := by
    rw [((scalarUnit_comm two_pos (f γ)).zpow_right k).eq, mul_inv_rev, map_inv, zpow_neg]
  have hpos (g : Aˣ) := N.pos _ ((action A).mapsTo g one_mem_squares)
  have hS (g : Aˣ) : ∃ b ∈ Λ, ∃ s ∈ S, g = b * s := by
    obtain ⟨γ, hγ⟩ := hcover g
    obtain ⟨k, hk⟩ := exists_mem_Ico_zpow (hpos g) one_lt_two
    refine ⟨f γ * scalarUnit 2 two_pos ^ k, (mem_scaledGroup f).2 ⟨γ, k, rfl⟩, _,
      (hsl g γ k).2 ⟨hγ, hk⟩, ?_⟩
    rw [← hinv, mul_inv_cancel_left]
  have hfinS (g : Aˣ) : {b | b ∈ Λ ∧ b⁻¹ * g ∈ S}.Finite := by
    obtain ⟨k₀, hk₀⟩ := exists_mem_Ico_zpow (hpos g) one_lt_two
    refine ((hfin g).image fun γ => f γ * scalarUnit 2 two_pos ^ k₀).subset ?_
    rintro b ⟨hb, hbS⟩
    obtain ⟨γ, k, rfl⟩ := (mem_scaledGroup f).1 hb
    rw [hinv, hsl] at hbS
    have h₁ := (zpow_lt_zpow_iff_right₀ one_lt_two).1 (hbS.2.1.trans_lt hk₀.2)
    have h₂ := (zpow_lt_zpow_iff_right₀ one_lt_two).1 (hk₀.1.trans_lt hbS.2.2)
    obtain rfl : k = k₀ := by omega
    exact ⟨γ, hbS.1, rfl⟩
  let h (g : Aˣ) : ℝ := (C * weight g) ^ (8 * (q + 1))
  have hh : Measurable h := ((continuous_const.mul hw).pow _).measurable
  letI : MeasurableSpace (Aˣ ⧸ Λ) := borel _
  have : BorelSpace (Aˣ ⧸ Λ) := ⟨rfl⟩
  obtain ⟨ν, hν₁, hν₂, hν₃, hν⟩ := QuotientMeasure.exists_measure l (N.isClosed_scaledGroup hN c)
    (D := S⁻¹) hSm.inv (fun x => by
      obtain ⟨b, hb, s, hs, h₁⟩ := hS x⁻¹
      refine ⟨b, hb, ?_⟩
      rwa [mem_inv, mul_inv_rev, h₁, inv_mul_cancel_left])
    (fun x => (hfinS x⁻¹).subset fun b hb => ⟨hb.1, by
      have := hb.2
      rwa [mem_inv, mul_inv_rev] at this⟩) (by
      rw [Measure.measure_inv]
      refine lt_of_le_of_lt ?_ hint
      rw [← setLIntegral_one]
      refine lintegral_mono fun g => ?_
      rw [← ENNReal.ofReal_one]
      exact ENNReal.ofReal_le_ofReal (one_le_pow₀ (one_le_weight g)))
  obtain ⟨B, hB, hBh⟩ := hν h hh (by
    have h₁ : ∫⁻ x in S⁻¹, ‖h x‖ₑ ^ 2 ∂l = ∫⁻ x in S, ‖h x‖ₑ ^ 2 ∂l := by
      have h₂ := (Measure.measurePreserving_inv l).setLIntegral_comp_preimage hSm
        (hh.enorm.pow_const 2)
      rw [← h₂]
      refine lintegral_congr fun g => ?_
      simp only [h, weight_inv]
    have h₂ (g : Aˣ) : ‖h g‖ₑ ^ 2 = ENNReal.ofReal (C ^ (16 * (q + 1))) *
        ENNReal.ofReal (weight g ^ (16 * (q + 1))) := by
      have h₀ : 0 ≤ C * weight g :=
        mul_nonneg (zero_le_one.trans hC) (zero_le_one.trans (one_le_weight g))
      rw [Real.enorm_eq_ofReal (pow_nonneg h₀ _), ← ENNReal.ofReal_pow (pow_nonneg h₀ _), ← pow_mul,
        ← ENNReal.ofReal_mul (pow_nonneg (zero_le_one.trans hC) _), ← mul_pow]
      congr 2
      ring
    rw [h₁]
    simp only [h₂]
    rw [lintegral_const_mul _ (f := fun g => ENNReal.ofReal (weight g ^ (16 * (q + 1))))
      ((hw.pow _).measurable.ennreal_ofReal)]
    exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top hint)
  have hν₀ : ν ≠ 0 := fun h => isOpen_univ.measure_ne_zero ν univ_nonempty (by rw [h]; rfl)
  have hBS (s : Aˣ) (hs : s ∈ S) : (C * weight s) ^ (8 * (q + 1)) ≤ B ((s⁻¹ : Aˣ) : Aˣ ⧸ Λ) := by
    have h₁ := hBh s⁻¹ (by rwa [Set.inv_mem_inv])
    simpa only [h, weight_inv] using h₁
  have hCw (g : Aˣ) : weight g ≤ C * weight g :=
    le_mul_of_one_le_left (zero_le_one.trans (one_le_weight g)) hC
  have hCw₁ (g : Aˣ) : 1 ≤ C * weight g := (one_le_weight g).trans (hCw g)
  constructor
  · intro η hη hηΓ
    obtain ⟨τ, hτ, ζ, hζ, h₁⟩ := exists_invariant_add_d_of_growth
        (Z := {z | ∃ r hr, z = scalarUnit r hr})
      hν₀ e hn hcone f (fun γ => (mem_scaledGroup f).2 ⟨γ, 0, by rw [zpow_zero, mul_one]⟩) c
      (scaledGroup_le f) (by
        rintro _ ⟨r, hr, rfl⟩ γ y hy
        rw [act_scalarUnit, hχs r hr y hy]) hS (H := fun s : S => weight (s : Aˣ))
      (fun s => one_le_weight _) T (fun g => hT g g.2.1)
      (fun γ hγ j => have ⟨C', hC', h⟩ := hχ γ hγ j; ⟨C', hC', fun g => h g g.2.1⟩) hB
      (fun s => (pow_le_pow_left₀ (zero_le_one.trans (one_le_weight _)) (hCw _) _).trans
        ((pow_le_pow_right₀ (hCw₁ _) (by omega)).trans (hBS s s.2))) hη hηΓ
    obtain ⟨τ', hτ', hτ₁, θ, hθ, h₂⟩ := N.exists_basic_add_d hτ
      fun ζ hζ => d_eq_zero_of_invariant hζ
    refine ⟨τ', hτ', hτ₁, θ + ζ, add_mem (fun γ => ?_) hζ, by rw [h₁, h₂, map_add, add_assoc]⟩
    have h₃ := hθ (f γ⁻¹) (hN _)
    refine ext fun a ha => ?_
    refine (((action A).comap f).formsρ_apply (1 : Γ →* (E →L[ℝ] E)) γ θ ha).trans
      (Eq.trans ?_ (congrArg (fun ζ : smoothForms E (cone A) q => ζ.1 a) h₃))
    exact (pull_apply _ _ _ ha).symm
  · intro τ hτ hτ₁ ζ hζ h₁
    have hu (g : Aˣ) (hg : g ∈ S) : N.unit g ∈ R := hRs _ _ g hg.1
    have hwu (g : Aˣ) : weight (N.unit g) = weight g := weight_scalarUnit_mul _ g
    have hH (g : Aˣ) : C * weight g ≤ (C * weight g) ^ 2 := le_self_pow₀ (hCw₁ g) two_ne_zero
    refine eq_zero_of_eq_d_of_growth (H := fun g => (C * weight g) ^ 2) (p := q + 1) hν₀ N hA hcone
        f
      hN c (scaledGroup_le f) hS (fun g _ => one_le_pow₀ (hCw₁ g))
          (fun g _ => congrArg (fun w => (C * w) ^ 2) (hwu g))
      (fun g _ => (hC₂ g).trans (hH g)) T (fun g hg => hT _ (hu g hg)) (fun γ hγ j => ?_)
      (fun g _ j => ?_) hB (fun s hs => ?_) hτ hτ₁ hζ h₁
    · obtain ⟨C', hC', h⟩ := hχ γ hγ j
      refine ⟨C', hC', fun g hg => (h _ (hu g hg)).trans (mul_le_mul_of_nonneg_left ?_ hC')⟩
      rw [hwu]
      exact pow_le_pow_left₀ (zero_le_one.trans (one_le_weight g)) ((hCw g).trans (hH g)) j
    · rw [pow_mul]
      exact pow_le_pow_left₀ (sq_nonneg _) (pow_le_pow_left₀ (norm_nonneg _) (hC₁ g) 2) _
    · rw [← pow_mul]
      exact (pow_le_pow_right₀ (hCw₁ s) (by omega)).trans (hBS s hs)

end MathlibExt.SquareIntegrableForms
