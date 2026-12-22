import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Topology.Compactness.SigmaCompact
import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic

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

section Sum

variable {E G ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup G]
  [NormedSpace ℝ G] {U : Set E}

/-- A locally finite sum of functions that are smooth on an open set is smooth there. -/
theorem contDiffOn_finsum (hU : IsOpen U) {f : ι → E → G} (hf : ∀ i, ContDiffOn ℝ ∞ (f i) U)
    (h : ∀ x ∈ U, ∃ V ∈ 𝓝 x, {i | ∃ y ∈ V, y ∈ U ∧ f i y ≠ 0}.Finite) :
    ContDiffOn ℝ ∞ (fun x => ∑ᶠ i, f i x) U := by
  intro x hx
  obtain ⟨V, hV, hfin⟩ := h x hx
  have hsum : ContDiffAt ℝ ∞ (fun y => ∑ i ∈ hfin.toFinset, f i y) x :=
    ContDiffAt.sum fun i _ => (hf i).contDiffAt (hU.mem_nhds hx)
  refine (hsum.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [hV, hU.mem_nhds hx] with y hy hyU
  refine finsum_eq_sum_of_support_subset _ fun i hi => ?_
  rw [Finite.coe_toFinset]
  exact ⟨y, hy, hyU, hi⟩

/-- An open subset of a finite-dimensional space is exhausted by compact sets, each in the
interior of the next.  The first two are taken to be empty. -/
theorem exists_exhaustion [FiniteDimensional ℝ E] (hU : IsOpen U) :
    ∃ K : ℕ → Set E, (∀ n, IsCompact (K n)) ∧ (∀ n, K n ⊆ U) ∧ (∀ n, K n ⊆ interior (K (n + 1))) ∧
      K 1 = ∅ ∧ ∀ x ∈ U, ∃ n, x ∈ K n := by
  haveI := FiniteDimensional.proper_real E
  haveI : LocallyCompactSpace U := hU.locallyCompactSpace
  let K : CompactExhaustion U := default
  refine ⟨fun n => match n with
    | 0 => ∅
    | 1 => ∅
    | n + 2 => (↑) '' K n, ?_, ?_, ?_, rfl, fun x hx => ?_⟩
  · rintro (_ | _ | n)
    exacts [isCompact_empty, isCompact_empty, (K.isCompact n).image continuous_subtype_val]
  · rintro (_ | _ | n)
    exacts [empty_subset _, empty_subset _, Subtype.coe_image_subset _ _]
  · rintro (_ | _ | n)
    · exact empty_subset _
    · exact empty_subset _
    · refine (image_mono (K.subset_interior_succ n)).trans (interior_maximal
        (image_mono interior_subset) (hU.isOpenMap_subtype_val _ isOpen_interior))
  · obtain ⟨n, hn⟩ := K.exists_mem ⟨x, hx⟩
    exact ⟨n + 2, _, hn, rfl⟩

end Sum

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U)

namespace SmoothAction

theorem act_inv_act (g : Γ) {x : E} (hx : x ∈ U) : A.act g⁻¹ (A.act g x) = x := by
  rw [← A.mul_act _ _ x hx, inv_mul_cancel, A.one_act x hx]

theorem act_act_inv (g : Γ) {x : E} (hx : x ∈ U) : A.act g (A.act g⁻¹ x) = x := by
  rw [← A.mul_act _ _ x hx, mul_inv_cancel, A.one_act x hx]

/-- The action is properly discontinuous: a compact subset of `U` meets only finitely many of its
translates. -/
def IsProperlyDiscontinuous : Prop :=
  ∀ K : Set E, IsCompact K → K ⊆ U → {g : Γ | ∃ x ∈ K, A.act g x ∈ K}.Finite

/-- The points of `U` whose orbit meets `S`. -/
def saturation (S : Set E) : Set E :=
  {x | x ∈ U ∧ ∃ g, A.act g x ∈ S}

variable {A}

theorem subset_saturation {S : Set E} (hS : S ⊆ U) : S ⊆ A.saturation S := fun x hx =>
  ⟨hS hx, 1, by rwa [A.one_act x (hS hx)]⟩

theorem saturation_mono {S T : Set E} (h : S ⊆ T) : A.saturation S ⊆ A.saturation T :=
  fun _ hx => ⟨hx.1, hx.2.imp fun _ hg => h hg⟩

theorem act_mem_saturation {S : Set E} (g : Γ) {x : E} (hx : x ∈ U) :
    A.act g x ∈ A.saturation S ↔ x ∈ A.saturation S := by
  constructor
  · rintro ⟨-, h, hh⟩
    exact ⟨hx, h * g, by rwa [A.mul_act _ _ x hx]⟩
  · rintro ⟨-, h, hh⟩
    exact ⟨A.mapsTo g hx, h * g⁻¹, by rwa [A.mul_act _ _ _ (A.mapsTo g hx), A.act_inv_act g hx]⟩

theorem isOpen_saturation {S : Set E} (hS : IsOpen S) : IsOpen (A.saturation S) := by
  have h : A.saturation S = ⋃ g, (U : Set E) ∩ A.act g ⁻¹' S := by
    ext x
    simp [saturation]
  rw [h]
  exact isOpen_iUnion fun g => (A.contDiffOn g).continuousOn.isOpen_inter_preimage U.isOpen hS

theorem IsProperlyDiscontinuous.isOpen_diff_saturation [FiniteDimensional ℝ E]
    (hA : A.IsProperlyDiscontinuous) {K : Set E} (hK : IsCompact K) (hKU : K ⊆ U) :
    IsOpen ((U : Set E) \ A.saturation K) := by
  haveI := FiniteDimensional.proper_real E
  rw [isOpen_iff_mem_nhds]
  rintro x ⟨hx, hxK⟩
  obtain ⟨N, hN, hxN, hNU⟩ := exists_compact_subset U.isOpen hx
  have hfin := hA (N ∪ K) (hN.union hK) (union_subset hNU hKU)
  have hopen : IsOpen (⋂ g ∈ hfin.toFinset, (U : Set E) ∩ A.act g ⁻¹' Kᶜ) :=
    isOpen_biInter_finset fun g _ =>
      (A.contDiffOn g).continuousOn.isOpen_inter_preimage U.isOpen hK.isClosed.isOpen_compl
  have hmem : x ∈ ⋂ g ∈ hfin.toFinset, (U : Set E) ∩ A.act g ⁻¹' Kᶜ :=
    mem_iInter₂.2 fun g _ => ⟨hx, fun h => hxK ⟨hx, g, h⟩⟩
  filter_upwards [hopen.mem_nhds hmem, isOpen_interior.mem_nhds hxN] with y hy hyN
  refine ⟨hNU (interior_subset hyN), ?_⟩
  rintro ⟨-, g, hg⟩
  exact (mem_iInter₂.1 hy g (hfin.mem_toFinset.2
    ⟨y, Or.inl (interior_subset hyN), Or.inr hg⟩)).2 hg

end SmoothAction

namespace Cutoff

variable {A} {f : E → ℝ}

/-- The sum of the translates of a function. -/
noncomputable def translateSum (A : SmoothAction Γ U) (f : E → ℝ) (x : E) : ℝ :=
  ∑ᶠ g : Γ, f (A.act g⁻¹ x)

theorem translateSum_act (g : Γ) {x : E} (hx : x ∈ U) :
    translateSum A f (A.act g x) = translateSum A f x := by
  refine Eq.trans (finsum_congr fun γ => ?_) (finsum_comp_equiv (Equiv.mulLeft g⁻¹))
  rw [Equiv.coe_mulLeft, mul_inv_rev, inv_inv, A.mul_act _ _ x hx]

variable (hf : ContDiffOn ℝ ∞ f U) (h₀ : ∀ x, 0 ≤ f x)
  (hl : ∀ x ∈ U, ∃ V ∈ 𝓝 x, {g : Γ | ∃ y ∈ V, y ∈ U ∧ f (A.act g⁻¹ y) ≠ 0}.Finite)
  (hpos : ∀ x ∈ U, ∃ g, f (A.act g x) ≠ 0)

include h₀ hl hpos in
theorem translateSum_pos {x : E} (hx : x ∈ U) : 0 < translateSum A f x := by
  obtain ⟨V, hV, hfin⟩ := hl x hx
  obtain ⟨g, hg⟩ := hpos x hx
  refine finsum_pos' (fun γ => h₀ _) ⟨g⁻¹, ?_⟩
    (hfin.subset fun γ hγ => ⟨x, mem_of_mem_nhds hV, hx, hγ⟩)
  rw [inv_inv]
  exact (h₀ _).lt_of_ne' hg

/-- A nonnegative smooth function whose translates are locally finite, and which is not zero on
any orbit, gives a cutoff function on division by the sum of its translates. -/
noncomputable def ofBump : Cutoff A where
  χ x := f x / translateSum A f x
  contDiffOn := hf.div (contDiffOn_finsum U.isOpen
    (fun g => hf.comp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)) hl)
    fun _ hx => (translateSum_pos h₀ hl hpos hx).ne'
  locallyFinite x hx := by
    obtain ⟨V, hV, hfin⟩ := hl x hx
    refine ⟨V, hV, hfin.subset ?_⟩
    rintro g ⟨y, hy, hyU, hg⟩
    exact ⟨y, hy, hyU, fun h => hg (by rw [h, zero_div])⟩
  sum_eq_one x hx := by
    have h : ∀ g : Γ, f (A.act g⁻¹ x) / translateSum A f (A.act g⁻¹ x) =
        (translateSum A f x)⁻¹ • f (A.act g⁻¹ x) := fun g => by
      rw [translateSum_act g⁻¹ hx, smul_eq_mul, div_eq_inv_mul]
    rw [finsum_congr h, ← smul_finsum]
    exact inv_mul_cancel₀ (translateSum_pos h₀ hl hpos hx).ne'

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
      (diff_subset_diff (hKU _) (SmoothAction.saturation_mono (hKi n)))
  choose O hOo hKO hOU hOc using hO
  choose b hbO hbs hbr using fun n => (hOo n).exists_smooth_support_eq
  have hb₀ (n : ℕ) (x : E) : 0 ≤ b n x := (hbr n (mem_range_self x)).1
  have hbK {n m : ℕ} {x : E} (hx : x ∈ A.saturation (K m)) (hb : b n x ≠ 0) : n < m := by
    by_contra h
    have hxO : x ∈ O n := by rw [← hbO n]; exact hb
    exact (hOU n (subset_closure hxO)).2 (SmoothAction.saturation_mono (hmono (not_lt.1 h)) hx)
  have hnhds {x : E} (hx : x ∈ U) : ∃ m, K m ∈ 𝓝 x := by
    obtain ⟨m, hm⟩ := hKx x hx
    exact ⟨m + 1, mem_interior_iff_mem_nhds.1 (hKi m hm)⟩
  refine ⟨Cutoff.ofBump (f := fun x => ∑ᶠ n, b n x) ?_ (fun x => finsum_nonneg fun n => hb₀ n x)
    (fun x hx => ?_) (fun x hx => ?_)⟩
  · refine contDiffOn_finsum U.isOpen (fun n => (hbs n).contDiffOn) fun x hx => ?_
    obtain ⟨m, hm⟩ := hnhds hx
    refine ⟨K m, hm, (finite_lt_nat m).subset ?_⟩
    rintro n ⟨y, hy, -, hn⟩
    exact hbK (SmoothAction.subset_saturation (hKU m) hy) hn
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
    have hnm := hbK ((SmoothAction.act_mem_saturation g⁻¹ hyU).2
      (SmoothAction.subset_saturation (hKU m) hy)) hn
    refine ⟨y, Or.inr hy, Or.inl (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 hnm, subset_closure ?_⟩)⟩
    rw [← hbO n]
    exact hn
  · classical
    have hex : ∃ n, x ∈ A.saturation (K n) := by
      obtain ⟨n, hn⟩ := hKx x hx
      exact ⟨n, SmoothAction.subset_saturation (hKU n) hn⟩
    obtain ⟨n, hn⟩ : ∃ n, Nat.find hex = n + 2 := by
      refine Nat.exists_eq_add_of_le' ?_
      by_contra h
      obtain ⟨-, g, hg⟩ := SmoothAction.saturation_mono (hmono (Nat.lt_succ.1 (not_le.1 h)))
        (Nat.find_spec hex)
      rw [hK₁] at hg
      exact hg
    obtain ⟨-, g, hg⟩ := hn ▸ Nat.find_spec hex
    refine ⟨g, ?_⟩
    have hxn : x ∉ A.saturation (K (n + 1)) := Nat.find_min hex (by omega)
    have hgO : b n (A.act g x) ≠ 0 := by
      change A.act g x ∈ Function.support (b n)
      rw [hbO n]
      exact hKO n ⟨hg, fun h => hxn (SmoothAction.saturation_mono interior_subset
        ((SmoothAction.act_mem_saturation g hx).1 h))⟩
    have hfin : (Function.support fun k => b k (A.act g x)).Finite :=
      (finite_lt_nat (n + 2)).subset fun k hk =>
        hbK (SmoothAction.subset_saturation (hKU _) hg) hk
    exact (finsum_pos' (fun k => hb₀ k _) ⟨n, (hb₀ n _).lt_of_ne' hgO⟩ hfin).ne'

end MathlibExt.SmoothForms
