import QOU.Transcendental.MathlibExt.CutoffExistence.IsProperlyDiscontinuousIsOpenDiffSaturation

/-!
# A properly discontinuous action has a cutoff function

Let a group `Γ` act by smooth maps on an open subset `U` of a finite-dimensional real vector
space.  Suppose that the action is properly discontinuous: for each compact subset `K` of `U`,
only finitely many `g` satisfy `gK ∩ K ≠ ∅`.  Then the action has a cutoff function.  Stabilisers
may be nontrivial; they are finite.

Let `K₀ ⊆ K₁ ⊆ ⋯` be an exhaustion of `U` by compact sets, each in the interior of the next.
Proper discontinuity makes `ΓKₙ` closed in `U`.  So there is a smooth function `bₙ ≥ 0` with
compact support in `U ∖ ΓKₙ` that is positive on `Kₙ₊₂ ∖ Γ int(Kₙ₊₁)`.  The sum `f` of the `bₙ`
is locally finite, each orbit meets `{f > 0}`, and the translates of `f` are locally finite.
Dividing `f` by the sum of its translates gives the cutoff function.

* `SmoothForms.SmoothAction.IsProperlyDiscontinuous`: proper discontinuity.
* `SmoothForms.Cutoff.ofBump`: the cutoff function obtained by dividing `f` by the sum of its
  translates.
* `SmoothForms.SmoothAction.IsProperlyDiscontinuous.nonempty_cutoff`: existence.

Archimedean step: T3 `SmoothForms.SmoothAction.IsProperlyDiscontinuous.nonempty_cutoff`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U)

namespace Cutoff

variable {A} {f : E → ℝ}

/-- A nonnegative smooth function whose translates are locally finite, and which is not zero on
any orbit, gives a cutoff function on division by the sum of its translates. -/
noncomputable def ofBump (hf : ContDiffOn ℝ ∞ f U) (h₀ : ∀ x, 0 ≤ f x)
    (hl : ∀ x ∈ U, ∃ V ∈ 𝓝 x, {g : Γ | ∃ y ∈ V, y ∈ U ∧ f (A.act g⁻¹ y) ≠ 0}.Finite)
    (hpos : ∀ x ∈ U, ∃ g, f (A.act g x) ≠ 0) : Cutoff A :=
  have h₁ (x : E) (hx : x ∈ U) : 0 < A.translateSum f x := by
    obtain ⟨V, hV, hfin⟩ := hl x hx
    exact SetAction.translateSum_pos h₀
      (hfin.subset fun γ hγ => ⟨x, mem_of_mem_nhds hV, hx, hγ⟩) (hpos x hx)
  { χ x := f x / A.translateSum f x
    contDiffOn := hf.div (contDiffOn_finsum U.isOpen
      (fun g => hf.comp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)) hl)
      fun _ hx => (h₁ _ hx).ne'
    locallyFinite x hx := by
      obtain ⟨V, hV, hfin⟩ := hl x hx
      refine ⟨V, hV, hfin.subset ?_⟩
      rintro g ⟨y, hy, hyU, hg⟩
      exact ⟨y, hy, hyU, fun h => hg (by rw [h, zero_div])⟩
    sum_eq_one x hx := by
      have h : ∀ g : Γ, f (A.act g⁻¹ x) / A.translateSum f (A.act g⁻¹ x) =
          (A.translateSum f x)⁻¹ • f (A.act g⁻¹ x) := fun g => by
        rw [SetAction.translateSum_act g⁻¹ hx, smul_eq_mul, div_eq_inv_mul]
      rw [finsum_congr h, ← smul_finsum]
      exact inv_mul_cancel₀ (h₁ _ hx).ne' }

end Cutoff

/-- A properly discontinuous smooth action on an open subset of a finite-dimensional space has a
cutoff function. -/
theorem SmoothAction.IsProperlyDiscontinuous.nonempty_cutoff [FiniteDimensional ℝ E]
    {A : SmoothAction Γ U} (hA : A.IsProperlyDiscontinuous) : Nonempty (Cutoff A) := by
  haveI := FiniteDimensional.proper_real E
  obtain ⟨K, hK, hKU, hKi, hK₁, hKx⟩ := exists_exhaustion U.isOpen
  have hmono : Monotone K := monotone_nat_of_le_succ fun n => (hKi n).trans interior_subset
  have hO (n : ℕ) : ∃ O, IsOpen O ∧ K (n + 2) \ A.saturation (interior (K (n + 1))) ⊆ O ∧
      closure O ⊆ (U : Set E) \ A.saturation (K n) ∧ IsCompact (closure O) :=
    exists_open_between_and_isCompact_closure
      ((hK _).diff (SmoothAction.isOpen_saturation isOpen_interior))
      (hA.isOpen_diff_saturation (hK n) (hKU n))
      (diff_subset_diff (hKU _) (SetAction.saturation_mono (hKi n)))
  choose O hOo hKO hOU hOc using hO
  choose b hbO hbs hbr using fun n => IsOpen.exists_contDiff_support_eq (n := ⊤) (hOo n)
  have hb₀ (n : ℕ) (x : E) : 0 ≤ b n x := (hbr n (mem_range_self x)).1
  have hbK {n m : ℕ} {x : E} (hx : x ∈ A.saturation (K m)) (hb : b n x ≠ 0) : n < m := by
    by_contra h
    have hxO : x ∈ O n := by rw [← hbO n]; exact hb
    exact (hOU n (subset_closure hxO)).2 (SetAction.saturation_mono (hmono (not_lt.1 h)) hx)
  have hnhds {x : E} (hx : x ∈ U) : ∃ m, K m ∈ 𝓝 x := by
    obtain ⟨m, hm⟩ := hKx x hx
    exact ⟨m + 1, mem_interior_iff_mem_nhds.1 (hKi m hm)⟩
  refine ⟨Cutoff.ofBump (f := fun x => ∑ᶠ n, b n x) ?_ (fun x => finsum_nonneg fun n => hb₀ n x)
    (fun x hx => ?_) (fun x hx => ?_)⟩
  · refine contDiffOn_finsum U.isOpen (fun n => (hbs n).contDiffOn) fun x hx => ?_
    obtain ⟨m, hm⟩ := hnhds hx
    refine ⟨K m, hm, (finite_lt_nat m).subset ?_⟩
    rintro n ⟨y, hy, -, hn⟩
    exact hbK (SetAction.subset_saturation (hKU m) hy) hn
  · obtain ⟨m, hm⟩ := hnhds hx
    have hC : IsCompact (⋃ n ∈ Finset.range m, closure (O n)) :=
      (Finset.range m).isCompact_biUnion fun n _ => hOc n
    have hfin := hA _ (hC.union (hK m)) (union_subset
      (iUnion₂_subset fun n _ => (hOU n).trans diff_subset) (hKU m))
    refine ⟨K m, hm, (hfin.preimage inv_injective.injOn).subset ?_⟩
    rintro g ⟨y, hy, hyU, hg⟩
    obtain ⟨n, hn⟩ : ∃ n, b n (A.act g⁻¹ y) ≠ 0 := by
      by_contra h
      exact hg ((finsum_congr fun n => not_not.1 (not_exists.1 h n)).trans finsum_zero)
    have hnm := hbK ((SetAction.act_mem_saturation g⁻¹ hyU).2
      (SetAction.subset_saturation (hKU m) hy)) hn
    refine ⟨y, Or.inr hy, Or.inl (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 hnm, subset_closure ?_⟩)⟩
    rw [← hbO n]
    exact hn
  · have hex : {n | x ∈ A.saturation (K n)}.Nonempty := by
      obtain ⟨n, hn⟩ := hKx x hx
      exact ⟨n, SetAction.subset_saturation (hKU n) hn⟩
    obtain ⟨m, hm, hmin⟩ := wellFounded_lt.has_min _ hex
    obtain ⟨n, rfl⟩ : ∃ n, m = n + 2 := by
      refine Nat.exists_eq_add_of_le' ?_
      by_contra h
      obtain ⟨-, g, hg⟩ := SetAction.saturation_mono (hmono (Nat.lt_succ.1 (not_le.1 h))) hm
      rw [hK₁] at hg
      exact hg
    obtain ⟨-, g, hg⟩ := hm
    refine ⟨g, ?_⟩
    have hxn : x ∉ A.saturation (K (n + 1)) := fun h => hmin _ h (by omega)
    have hgO : b n (A.act g x) ≠ 0 := by
      change A.act g x ∈ Function.support (b n)
      rw [hbO n]
      exact hKO n ⟨hg, fun h => hxn (SetAction.saturation_mono interior_subset
        ((SetAction.act_mem_saturation g hx).1 h))⟩
    have hfin : (Function.support fun k => b k (A.act g x)).Finite :=
      (finite_lt_nat (n + 2)).subset fun k hk =>
        hbK (SetAction.subset_saturation (hKU _) hg) hk
    exact (finsum_pos (fun k => hb₀ k _) ⟨n, (hb₀ n _).lt_of_ne' hgO⟩ hfin).ne'

end MathlibExt.SmoothForms
