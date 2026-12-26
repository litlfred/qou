import QOU.Transcendental.MathlibExt.SiegelCutoff.ExistsNormIteratedFDerivBumpSumLe

/-!
# A cutoff function of controlled growth from reduction theory

Suppose that finitely many translates of a Siegel set meet each orbit of a group `Γ`, and that only
finitely many elements of `Γ` map one of these translates to another one that it meets.  Then the
sum of the bump functions of the translates gives a cutoff function whose derivatives grow at most
like a power of the norm.

* `GramCoordinates.bumpSum`: the sum of the bump functions.
* `GramCoordinates.exists_cutoff_growth`: the cutoff function.

Archimedean step: T3 `GramCoordinates.exists_cutoff_growth`
-/

namespace MathlibExt.GramCoordinates

open Set SmoothForms HermitianSquares
open scoped ContDiff Topology

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ} {A : Type}
  [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))
  {Γ : Type} [Group Γ] (f : Γ →* Aˣ) (F : Finset Aˣ) (β : ContDiffBump (0 : ℝ))

variable {F β}

include hπ hs

/-- **A cutoff function of controlled growth.**  Suppose that each point of the cone has a translate
under `Γ` in one of finitely many translates `t S` of the Siegel set, and that only finitely many
elements of `Γ` carry a point of `t S'` to a point of `t' S'`, for a larger Siegel set.  Then there
is a cutoff function that is invariant under homotheties, whose derivatives on the Siegel sets grow
at most like powers of `‖g‖ ‖g⁻¹‖`. -/
theorem exists_cutoff_growth
    (hcover : ∀ g : Aˣ, ∃ γ, ∃ t ∈ F, IsSiegel π β.rIn (pt (t⁻¹ * (f γ⁻¹ * g)) : Herm A))
    (hfin : ∀ t ∈ F, ∀ t' ∈ F, {γ | ∃ g : Aˣ, IsSiegel π β.rOut (pt (t⁻¹ * g) : Herm A) ∧
      IsSiegel π β.rOut (pt (t'⁻¹ * (f γ⁻¹ * g)) : Herm A)}.Finite) :
    ∃ (c : Cutoff ((action A).comap f)) (T : Finset Γ),
      (∀ g : {g : Aˣ // ∃ t ∈ F, IsSiegel π β.rIn (pt (t⁻¹ * g) : Herm A)},
        ∀ᶠ y in 𝓝 ((action A).act (g : Aˣ) 1), ∀ γ ∉ T, c.χ ((action A).act (f γ⁻¹) y) = 0) ∧
      (∀ γ ∈ T, ∀ j, ∃ C, 0 ≤ C ∧
        ∀ g : {g : Aˣ // ∃ t ∈ F, IsSiegel π β.rIn (pt (t⁻¹ * g) : Herm A)},
        ‖iteratedFDeriv ℝ j (fun y => c.χ ((action A).act (f γ⁻¹) ((action A).act (g : Aˣ) y))) 1‖ ≤
          C * (‖((g : Aˣ) : A)‖ * ‖(((g : Aˣ)⁻¹ : Aˣ) : A)‖) ^ j) ∧
      ∀ r : ℝ, r ≠ 0 → ∀ x ∈ cone A, ∀ γ, c.χ ((action A).act (f γ⁻¹) (r • x)) =
        c.χ ((action A).act (f γ⁻¹) x) := by
  let b : Herm A → ℝ := bumpSum (π := π) F β
  have hb : ContDiffOn ℝ ∞ b (cone A) := contDiffOn_bumpSum hπ hs
  have hact (γ : Γ) (g : Aˣ) : (action A).act (f γ) (pt g) = pt (f γ * g) := act_pt _ _
  -- a point near which the bump function is positive lies in the larger Siegel set
  have hfin' : {γ | ∃ t ∈ F, ∃ t' ∈ F, ∃ g : Aˣ, IsSiegel π β.rOut (pt (t⁻¹ * g) : Herm A) ∧
      IsSiegel π β.rOut (pt (t'⁻¹ * (f γ⁻¹ * g)) : Herm A)}.Finite := by
    refine (F.finite_toSet.biUnion fun t ht => F.finite_toSet.biUnion fun t' ht' =>
      hfin t ht t' ht').subset ?_
    rintro γ ⟨t, ht, t', ht', h⟩
    exact mem_iUnion₂.2 ⟨t, ht, mem_iUnion₂.2 ⟨t', ht', h⟩⟩
  have hT {g : Aˣ} (hg : ∃ t ∈ F, IsSiegel π β.rIn (pt (t⁻¹ * g) : Herm A)) :
      ∀ᶠ y in 𝓝 (pt g), y ∈ cone A ∧ ∀ γ, b ((action A).act (f γ⁻¹) y) ≠ 0 → γ ∈
          hfin'.toFinset := by
    obtain ⟨t, ht, h⟩ := hg
    have hgU : pt g ∈ cone A := (action A).mapsTo g one_mem_squares
    have h₁ : 0 < b (pt g) := zero_lt_one.trans_le (one_le_bumpSum ht (by rwa [act_pt]))
    filter_upwards [(cone A).isOpen.mem_nhds hgU, (hb.continuousOn.continuousAt
      ((cone A).isOpen.mem_nhds hgU)).eventually (lt_mem_nhds h₁)] with y hy hyb
    refine ⟨hy, fun γ hγ => ?_⟩
    obtain ⟨k, rfl⟩ := exists_eq_pt hy
    obtain ⟨t₁, ht₁, h₂⟩ := exists_isSiegel_of_bumpSum_ne_zero hyb.ne'
    obtain ⟨t₂, ht₂, h₃⟩ := exists_isSiegel_of_bumpSum_ne_zero hγ
    rw [act_pt] at h₂ h₃
    rw [act_pt] at h₃
    exact hfin'.mem_toFinset.2 ⟨t₁, ht₁, t₂, ht₂, k, h₂, h₃⟩
  have hl : ∀ x ∈ cone A, ∃ V ∈ 𝓝 x,
      {γ : Γ | ∃ y ∈ V, y ∈ cone A ∧ b (((action A).comap f).act γ⁻¹ y) ≠ 0}.Finite := by
    intro x hx
    obtain ⟨g, rfl⟩ := exists_eq_pt hx
    obtain ⟨γ₀, t, ht, h⟩ := hcover g
    have hc : ContinuousAt ((action A).act (f γ₀⁻¹)) (pt g) :=
      (((action A).contDiffOn _).continuousOn).continuousAt ((cone A).isOpen.mem_nhds hx)
    have h₁ := hT (g := f γ₀⁻¹ * g) ⟨t, ht, h⟩
    rw [← act_pt] at h₁
    refine ⟨_, hc.eventually h₁, (hfin'.toFinset.finite_toSet.image (γ₀ * ·)).subset ?_⟩
    rintro γ ⟨y, hy, hyU, hγ⟩
    refine ⟨γ₀⁻¹ * γ, hy.2 _ ?_, mul_inv_cancel_left _ _⟩
    rw [mul_inv_rev, inv_inv, ← (action A).mul_act _ _ _ hyU, ← map_mul, mul_inv_cancel_right]
    exact hγ
  have hpos : ∀ x ∈ cone A, ∃ γ, b (((action A).comap f).act γ x) ≠ 0 := by
    intro x hx
    obtain ⟨g, rfl⟩ := exists_eq_pt hx
    obtain ⟨γ, t, ht, h⟩ := hcover g
    refine ⟨γ⁻¹, (zero_lt_one.trans_le (one_le_bumpSum ht ?_)).ne'⟩
    change IsSiegel π β.rIn ((action A).act t⁻¹ ((action A).act (f γ⁻¹) (pt g)) : Herm A)
    rwa [act_pt, act_pt]
  have hsm {r : ℝ} (hr : r ≠ 0) {x : Herm A} (hx : x ∈ cone A) (g : Aˣ) :
      b ((action A).act g (r • x)) = b ((action A).act g x) := by
    refine Finset.sum_congr rfl fun t _ => ?_
    have h₁ (g : Aˣ) (x : Herm A) : (action A).act g (r • x) = r • (action A).act g x :=
      map_smul (sandwich (g : A) (star (g : A))) r x
    rw [h₁, h₁]
    refine siegelBump_smul hπ β hr ?_
    obtain ⟨k, hk⟩ := exists_eq_pt ((action A).mapsTo t⁻¹ ((action A).mapsTo g hx))
    rw [hk, coe_pt]
    exact (k * star k).isUnit
  let X : Type := {g : Aˣ // ∃ t ∈ F, IsSiegel π β.rIn (pt (t⁻¹ * g) : Herm A)}
  have hδ (g : X) : 1 ≤ ((action A).comap f).translateSum b ((action A).act (g : Aˣ) 1) := by
    obtain ⟨g, t, ht, h⟩ := g
    have h₁ : 1 ≤ b ((action A).act (f 1⁻¹) (pt g)) := by
      refine one_le_bumpSum ht ?_
      rwa [inv_one, map_one, act_pt, act_pt, one_mul]
    refine h₁.trans (single_le_finsum (f := fun γ => b ((action A).act (f γ⁻¹) (pt g))) (1 : Γ)
      (hfin'.toFinset.finite_toSet.subset fun γ hγ => ?_) fun γ => bumpSum_nonneg _)
    exact (hT ⟨t, ht, h⟩).self_of_nhds.2 γ hγ
  obtain ⟨h₁, h₂⟩ := Cutoff.growth_ofBump (A := (action A).comap f) (X := X)
    (a := fun g => (action A).act (g : Aˣ)) (o := (1 : Herm A))
    (H := fun g => ‖((g : Aˣ) : A)‖ * ‖(((g : Aˣ)⁻¹ : Aˣ) : A)‖) hb (fun x => bumpSum_nonneg x) hl
        hpos
    (fun g => one_le_norm_mul_norm_inv _)
    (fun g => ((action A).contDiffOn _).contDiffAt ((cone A).isOpen.mem_nhds one_mem_squares))
    (fun g => (action A).mapsTo _ one_mem_squares) hfin'.toFinset
    (fun g => (hT g.2).mono fun y hy γ hγ => not_not.1 (mt (hy.2 γ) hγ))
    (fun γ _ j => (exists_norm_iteratedFDeriv_bumpSum_le hπ hs (f γ⁻¹) j).imp
      fun _ h => ⟨h.1, fun g => h.2 g⟩) zero_lt_one hδ
  refine ⟨_, _, h₁, h₂, fun r hr x hx γ => ?_⟩
  change b ((action A).act (f γ⁻¹) (r • x)) /
      ((action A).comap f).translateSum b ((action A).act (f γ⁻¹) (r • x)) =
    b ((action A).act (f γ⁻¹) x) /
      ((action A).comap f).translateSum b ((action A).act (f γ⁻¹) x)
  rw [hsm hr hx]
  refine congrArg _ (finsum_congr fun δ => ?_)
  change b ((action A).act (f δ⁻¹) ((action A).act (f γ⁻¹) (r • x))) =
    b ((action A).act (f δ⁻¹) ((action A).act (f γ⁻¹) x))
  have h₃ : (action A).act (f γ⁻¹) (r • x) = r • (action A).act (f γ⁻¹) x :=
    map_smul (sandwich (f γ⁻¹ : A) (star (f γ⁻¹ : A))) r x
  rw [h₃, hsm hr ((action A).mapsTo _ hx)]

end MathlibExt.GramCoordinates
