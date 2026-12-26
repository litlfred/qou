import MathlibExt.LocalMayerVietoris

/-!
# Classes determined by their restrictions to points

For a closed subset `K` of a space `X`, a commutative ring `k` and a degree `n + 1`, `Good K` says that
`H_i(X, X ∖ K) = 0` for `i > n + 1`, and that a class of `H_{n+1}(X, X ∖ K)` whose restriction to
every point of `K` vanishes is `0`. Given a class `μ x ∈ H_{n+1}(X, X ∖ x)` at each point, `Extends K`
says that some class of `H_{n+1}(X, X ∖ K)` restricts to `μ x` for every `x ∈ K`.

Both pass to unions: if `A`, `B`, `A ∩ B` are good then so is `A ∪ B` (`good_union`), and if `A ∩ B` is
good and `μ` extends over `A` and over `B`, it extends over `A ∪ B` (`extends_union`). So both hold for
finite unions of members of a class of closed sets closed under intersection, as soon as they hold
for the members (`good_biUnion`, `extends_biUnion`).

**Why.** These are the two halves of Mayer–Vietoris (`MathlibExt.LocalMayerVietoris`). For finite
unions, `(A₁ ∪ … ∪ A_m) ∩ A` is the union of the `m` members `Aᵢ ∩ A`, so induction on the number of
members applies to it as well.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CompactVanishing

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularNaturality
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.LocalMayerVietoris

variable (k : Type) [CommRing k] {X : Type} [TopologicalSpace X] (n : ℕ)

/-- `H_i(X, X ∖ K)` vanishes above degree `n + 1`, and is detected on points in degree `n + 1`. -/
def Good (K : Set X) : Prop :=
  (∀ i, n + 1 < i → IsZero (relHS k X Kᶜ i)) ∧
    ∀ α : relHS k X Kᶜ (n + 1),
      (∀ (x : X) (hx : x ∈ K), restrictHS k (singleton_subset_iff.2 hx) (n + 1) α = 0) → α = 0

variable {k n}

/-- Restriction composes, on elements. -/
theorem restrict_restrict {A B C : Set X} (hAB : A ⊆ B) (hBC : B ⊆ C) (i : ℕ) (α : relHS k X Cᶜ i) :
    restrictHS k hAB i (restrictHS k hBC i α) = restrictHS k (hAB.trans hBC) i α := by
  rw [← ConcreteCategory.comp_apply, restrictHS_restrictHS]

theorem Good.eq {K : Set X} (hK : Good k n K) {α β : relHS k X Kᶜ (n + 1)}
    (h : ∀ (x : X) (hx : x ∈ K), restrictHS k (singleton_subset_iff.2 hx) (n + 1) α =
      restrictHS k (singleton_subset_iff.2 hx) (n + 1) β) : α = β :=
  sub_eq_zero.1 (hK.2 _ fun x hx => by rw [map_sub, h x hx, sub_self])

/-- A set is good if restriction to one of its points is an isomorphism and the local homology there
vanishes above degree `n + 1`. -/
theorem good_of_isIso {K : Set X} {x : X} (hx : x ∈ K)
    (hiso : ∀ i, IsIso (restrictHS k (singleton_subset_iff.2 hx) i))
    (hz : ∀ i, n + 1 < i → IsZero (relHS k X {x}ᶜ i)) : Good k n K :=
  ⟨fun i hi => haveI := hiso i
    IsZero.of_iso (hz i hi) (asIso (restrictHS k (singleton_subset_iff.2 hx) i)),
  fun _ hα => haveI := hiso (n + 1)
    (ConcreteCategory.bijective_of_isIso (restrictHS k (singleton_subset_iff.2 hx) (n + 1))).1
      ((hα x hx).trans (map_zero _).symm)⟩

/-- The empty set is good: `H_i(X, X) = 0`. -/
theorem good_empty : Good k n (∅ : Set X) := by
  have h : ∀ i, IsZero (relHS k X (∅ : Set X)ᶜ i) := fun i => by
    rw [compl_empty]
    exact MathlibExt.SingularPairs.isZero_rel_univ k X i
  exact ⟨fun i _ => h i, fun _ _ => (ModuleCat.isZero_iff_subsingleton.1 (h _)).elim _ _⟩

theorem good_union {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (gA : Good k n A)
    (gB : Good k n B) (gAB : Good k n (A ∩ B)) : Good k n (A ∪ B) := by
  refine ⟨fun i hi => ModuleCat.isZero_iff_subsingleton.2 (subsingleton_of_forall_eq 0 fun α => ?_),
    fun α hα => ?_⟩
  · exact eq_zero_of_union hA hB (gAB.1 _ (hi.trans (Nat.lt_succ_self i))) α
      ((ModuleCat.isZero_iff_subsingleton.1 (gA.1 i hi)).elim _ _)
      ((ModuleCat.isZero_iff_subsingleton.1 (gB.1 i hi)).elim _ _)
  · refine eq_zero_of_union hA hB (gAB.1 _ (Nat.lt_succ_self _)) α (gA.2 _ fun x hx => ?_)
      (gB.2 _ fun x hx => ?_)
    · rw [restrict_restrict]; exact hα x (Or.inl hx)
    · rw [restrict_restrict]; exact hα x (Or.inr hx)

omit [TopologicalSpace X] in
/-- The union over a finite set with one more index. -/
theorem biUnion_cons {ι : Type*} (f : ι → Set X) (a : ι) (s : Finset ι) (ha : a ∉ s) :
    ⋃ i ∈ Finset.cons a s ha, f i = f a ∪ ⋃ i ∈ s, f i := by
  ext x; simp

omit [TopologicalSpace X] in
/-- Intersection distributes over a finite union. -/
theorem inter_biUnion {ι : Type*} (f : ι → Set X) (A : Set X) (s : Finset ι) :
    A ∩ ⋃ i ∈ s, f i = ⋃ i ∈ s, A ∩ f i := by
  ext x; simp

section unions

variable {𝒞 : Set (Set X)} (hcl : ∀ A ∈ 𝒞, IsClosed A) (hint : ∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ∩ B ∈ 𝒞)
  (hgood : ∀ A ∈ 𝒞, Good k n A)

include hcl hint hgood in
/-- A finite union of members of a class of good closed sets, closed under intersection, is good. -/
theorem good_biUnion {ι : Type*} (s : Finset ι) (f : ι → Set X) (hf : ∀ i ∈ s, f i ∈ 𝒞) :
    Good k n (⋃ i ∈ s, f i) := by
  induction s using Finset.cons_induction generalizing f with
  | empty => simpa using good_empty
  | cons a s ha ih =>
    have hs : ∀ i ∈ s, f i ∈ 𝒞 := fun i hi => hf i (Finset.mem_cons_of_mem hi)
    have h₀ : f a ∈ 𝒞 := hf a (Finset.mem_cons_self a s)
    rw [biUnion_cons]
    refine good_union (hcl _ h₀) (s.finite_toSet.isClosed_biUnion fun i hi => hcl _ (hs i hi))
      (hgood _ h₀) (ih f hs) ?_
    rw [inter_biUnion]
    exact ih _ fun i hi => hint _ h₀ _ (hs i hi)

variable (μ : ∀ x : X, relHS k X {x}ᶜ (n + 1))

/-- Some class on `K` restricts to `μ x` at every point `x` of `K`. -/
def Extends (K : Set X) : Prop :=
  ∃ α : relHS k X Kᶜ (n + 1),
    ∀ (x : X) (hx : x ∈ K), restrictHS k (singleton_subset_iff.2 hx) (n + 1) α = μ x

variable {μ}

theorem Extends.mono {A B : Set X} (h : A ⊆ B) (hB : Extends μ B) : Extends μ A := by
  obtain ⟨β, hβ⟩ := hB
  exact ⟨restrictHS k h _ β, fun x hx => by rw [restrict_restrict]; exact hβ x (h hx)⟩

theorem extends_union {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (gAB : Good k n (A ∩ B))
    (eA : Extends μ A) (eB : Extends μ B) : Extends μ (A ∪ B) := by
  obtain ⟨α, hα⟩ := eA
  obtain ⟨β, hβ⟩ := eB
  obtain ⟨γ, hγA, hγB⟩ := exists_union hA hB α β (gAB.eq fun x hx => by
    rw [restrict_restrict, restrict_restrict, hα x hx.1, hβ x hx.2])
  refine ⟨γ, fun x hx => ?_⟩
  rcases hx with hx | hx
  · rw [← hα x hx, ← hγA, restrict_restrict]
  · rw [← hβ x hx, ← hγB, restrict_restrict]

theorem extends_empty : Extends μ (∅ : Set X) := ⟨0, fun _ hx => hx.elim⟩

include hcl hint hgood in
theorem extends_biUnion {ι : Type*} (s : Finset ι) (f : ι → Set X) (hf : ∀ i ∈ s, f i ∈ 𝒞)
    (he : ∀ i ∈ s, Extends μ (f i)) : Extends μ (⋃ i ∈ s, f i) := by
  induction s using Finset.cons_induction with
  | empty => simpa using extends_empty
  | cons a s ha ih =>
    have hs : ∀ i ∈ s, f i ∈ 𝒞 := fun i hi => hf i (Finset.mem_cons_of_mem hi)
    have h₀ : f a ∈ 𝒞 := hf a (Finset.mem_cons_self a s)
    rw [biUnion_cons]
    refine extends_union (hcl _ h₀) (s.finite_toSet.isClosed_biUnion fun i hi => hcl _ (hs i hi))
      ?_ (he a (Finset.mem_cons_self a s)) (ih hs fun i hi => he i (Finset.mem_cons_of_mem hi))
    rw [inter_biUnion]
    exact good_biUnion hcl hint hgood s _ fun i hi => hint _ h₀ _ (hs i hi)

end unions

end MathlibExt.CompactVanishing

end
