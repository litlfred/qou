import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorLinkPushOff

/-!
# Composing pushes off the boundary

Toward the collar push of bean `qou-uw6b`. A *push on `S`* (`PushOn U S K φ`) is a smooth
injective self-map `φ` of `M` that

* keeps the open set `U` (the interior) inside `U`;
* moves each point outside `U` either into `U` or not at all;
* sends every point of `S` into `U`;
* is the identity near every point of `K` (the two loops).

A chart push scaled by a tangential bump is a push on the part of the boundary where the bump
is `1`. Pushes compose (`PushOn.comp`), the sets they clear add up, and so finitely many chart
pushes give one push on their union (`PushOn.biUnion`). If a push exists on every compact set,
the linking numbers in `U` and in `M` agree (`link_iff_of_pushOn`).
-/

set_option autoImplicit false
open Set Filter Topology TopologicalSpace
open scoped Manifold
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- `φ` pushes the points of `S` into `U`, keeps `U`, and is the identity near `K`. -/
structure PushOn (U S K : Set M) (φ : M → M) : Prop where
  smooth : ContMDiff I I 1 φ
  inj : Function.Injective φ
  keep : MapsTo φ U U
  outside : ∀ x, x ∉ U → φ x ∈ U ∨ φ x = x
  into : ∀ x ∈ S, φ x ∈ U
  fix : ∀ x ∈ K, φ =ᶠ[𝓝 x] id

namespace PushOn

variable {U K : Set M}

lemma id' : PushOn I U ∅ K id where
  smooth := contMDiff_id
  inj := Function.injective_id
  keep := mapsTo_id U
  outside := fun _ _ => Or.inr rfl
  into := fun _ h => h.elim
  fix := fun _ _ => EventuallyEq.rfl

lemma mono {S S' : Set M} {φ : M → M} (h : PushOn I U S K φ) (hS : S' ⊆ S) :
    PushOn I U S' K φ :=
  { h with into := fun x hx => h.into x (hS hx) }

/-- Two pushes compose, and the composite clears both sets. -/
lemma comp {S₁ S₂ : Set M} {φ₁ φ₂ : M → M} (h₁ : PushOn I U S₁ K φ₁)
    (h₂ : PushOn I U S₂ K φ₂) : PushOn I U (S₁ ∪ S₂) K (φ₂ ∘ φ₁) where
  smooth := h₂.smooth.comp h₁.smooth
  inj := h₂.inj.comp h₁.inj
  keep := h₂.keep.comp h₁.keep
  outside := fun x hx => by
    rcases h₁.outside x hx with h | h
    · exact Or.inl (h₂.keep h)
    · simp only [Function.comp_apply, h]; exact h₂.outside x hx
  into := fun x hx => by
    by_cases hU : x ∈ U
    · exact h₂.keep (h₁.keep hU)
    rcases hx with hx | hx
    · exact h₂.keep (h₁.into x hx)
    · rcases h₁.outside x hU with h | h
      · exact h₂.keep h
      · simp only [Function.comp_apply, h]; exact h₂.into x hx
  fix := fun x hx => by
    have e₁ := h₁.fix x hx
    have e₂ := h₂.fix x hx
    filter_upwards [e₁, e₂] with y hy₁ hy₂
    simp only [Function.comp_apply, hy₁, id, hy₂]

/-- Finitely many pushes compose to a push on the union of their sets. -/
lemma biUnion {ι : Type*} (s : Finset ι) (S : ι → Set M) (φ : ι → M → M)
    (h : ∀ i ∈ s, PushOn I U (S i) K (φ i)) :
    ∃ ψ : M → M, PushOn I U (⋃ i ∈ s, S i) K ψ := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨id, by simpa using (id' : PushOn I U ∅ K id)⟩
  | insert j s hj ih =>
    obtain ⟨ψ, hψ⟩ := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    refine ⟨φ j ∘ ψ, ?_⟩
    have := hψ.comp (h j (Finset.mem_insert_self j s))
    refine this.mono ?_
    intro x hx
    simp only [Finset.mem_insert, mem_iUnion, exists_prop] at hx
    obtain ⟨i, hi, hx⟩ := hx
    rcases hi with rfl | hi
    · exact Or.inr hx
    · exact Or.inl (mem_biUnion hi hx)

end PushOn

variable (U : Opens M)

/-- **Pushes on compact sets make the linking numbers in `U` and in `M` agree.** The set `K`
holds the points of the two loops. -/
theorem link_iff_of_pushOn (μ : ThreeForm I M) {a b : ℝ → U} {n : ℤ}
    (hpush : ∀ S : Set M, IsCompact S → ∃ φ : M → M,
      PushOn I (U : Set M) S
        ((fun s => (a s : M)) '' Icc 0 1 ∪ (fun t => (b t : M)) '' Icc 0 1) φ) :
    Link (restrictForm μ U) a b n ↔ Link μ (Subtype.val ∘ a) (Subtype.val ∘ b) n := by
  refine ⟨link_val U μ, fun h => ?_⟩
  obtain ⟨hab, G, X, hG, hS, hX, hn⟩ := h
  have hcpt : IsCompact (G '' Metric.closedBall (0 : ℂ) 1) :=
    (isCompact_closedBall 0 1).image_of_continuousOn hG.cont
  obtain ⟨φ, hφ⟩ := hpush _ hcpt
  have ha : ∀ s ∈ Icc (0 : ℝ) 1, φ (a s) = a s := fun s hs =>
    (hφ.fix _ (Or.inl ⟨s, hs, rfl⟩)).eq_of_nhds
  have hb : ∀ t ∈ Icc (0 : ℝ) 1, φ =ᶠ[𝓝 (b t : M)] id := fun t ht =>
    hφ.fix _ (Or.inr ⟨t, ht, rfl⟩)
  obtain ⟨hG', hS', hX', hsum⟩ := link_comp_pushOff μ hφ.smooth hφ.inj ha hb hG hS hX
  refine link_restrict U μ hab hG' (fun w hw => ?_) hS' hX' (hsum.trans hn)
  exact hφ.into _ ⟨w, hw, rfl⟩

end MathlibExt.KhesinClosed
