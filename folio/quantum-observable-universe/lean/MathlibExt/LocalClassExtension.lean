import MathlibExt.CompactVanishing
import MathlibExt.RelativeCycleLift
import QOU.Transcendental.MathlibExt.SimplexImageClosed

/-!
# Local classes extend to a neighbourhood

Let `X` be a Hausdorff space and `A ⊆ X` any subset. Every class of `H_i(X, X ∖ A)` is the
restriction of a class of `H_i(X, X ∖ K)` for all `K ⊇ A` inside one open neighbourhood of `A`
(`exists_open_lift`). So `A` is good (`MathlibExt.CompactVanishing.Good`) as soon as each of its
neighbourhoods contains a finite cover of `A` by members of a class of good closed sets closed under
intersection, each restricting injectively to a point of `A` (`good_of_approx`).

**Why.** A class relative to `X ∖ A` is a chain whose boundary consists of finitely many simplices
that miss `A`. Their images are closed, so the complement of the images is an open neighbourhood `W`
of `A`, and the same chain is a relative cycle for every `K ⊆ W`. If the given class restricts to `0`
at the points of `A`, then its extension to the union of the cover vanishes on each member, because
it vanishes at the chosen point, hence at every point, hence altogether.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LocalClassExtension

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularNaturality
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CompactVanishing

variable {k : Type} [CommRing k] {X : Type} [TopologicalSpace X] [T2Space X]

/-- The image of a singular simplex. -/
def img {m : ℕ} (σ : C(MathlibExt.LinearSimplices.Δ m, X)) : Set X := range σ

/-- **A class relative to the complement of `A` extends to a neighbourhood of `A`.** -/
theorem exists_open_lift {A : Set X} {i : ℕ} (α : relHS k X Aᶜ i) :
    ∃ W : Set X, IsOpen W ∧ A ⊆ W ∧ ∀ (K : Set X) (hAK : A ⊆ K), K ⊆ W →
      ∃ β : relHS k X Kᶜ i, restrictHS k hAK i β = α := by
  obtain ⟨m, b, hb, h⟩ := RelativeCycleLift.exists_lift α
  have hb' := (Finsupp.mem_supported k _).1 hb
  refine ⟨(⋃ σ ∈ b.support, img σ)ᶜ, ?_, ?_, fun K hAK hK => h _ (le_compl k hAK) ?_⟩
  · exact (b.support.finite_toSet.isClosed_biUnion fun σ _ =>
      SimplexImageClosed.isClosed_range σ).isOpen_compl
  · intro x hx hmem
    obtain ⟨σ, hσ, hxσ⟩ := mem_iUnion₂.1 hmem
    obtain ⟨_, hσA⟩ := hb' hσ
    exact hσA hxσ hx
  · refine (Finsupp.mem_supported k _).2 fun σ hσ => ⟨(), fun x hx hxK => ?_⟩
    exact hK hxK (mem_iUnion₂.2 ⟨σ, hσ, hx⟩)

variable {n : ℕ} {𝒞 : Set (Set X)}

/-- **Goodness passes to sets with good neighbourhoods.** -/
theorem good_of_approx (hcl : ∀ A ∈ 𝒞, IsClosed A) (hint : ∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ∩ B ∈ 𝒞)
    (hgood : ∀ A ∈ 𝒞, Good k n A) {A : Set X}
    (happ : ∀ W, IsOpen W → A ⊆ W → ∃ (s : Finset X) (f : X → Set X), A ⊆ ⋃ x ∈ s, f x ∧
      ∀ x ∈ s, x ∈ A ∧ f x ∈ 𝒞 ∧ f x ⊆ W ∧ ∃ hx : x ∈ f x,
        Function.Injective (restrictHS k (singleton_subset_iff.2 hx) (n + 1))) : Good k n A := by
  have key : ∀ {i : ℕ} (α : relHS k X Aᶜ i), ∃ (s : Finset X) (f : X → Set X)
      (hA : A ⊆ ⋃ x ∈ s, f x), (∀ x ∈ s, x ∈ A ∧ f x ∈ 𝒞 ∧ ∃ hx : x ∈ f x,
        Function.Injective (restrictHS k (singleton_subset_iff.2 hx) (n + 1))) ∧
      ∃ β, restrictHS k hA i β = α := fun α => by
    obtain ⟨W, hW, hAW, hlift⟩ := exists_open_lift α
    obtain ⟨s, f, hA, hf⟩ := happ W hW hAW
    exact ⟨s, f, hA, fun x hx => ⟨(hf x hx).1, (hf x hx).2.1, (hf x hx).2.2.2⟩,
      hlift _ hA (iUnion₂_subset fun x hx => (hf x hx).2.2.1)⟩
  refine ⟨fun i hi => ModuleCat.isZero_iff_subsingleton.2 (subsingleton_of_forall_eq 0 fun α => ?_),
    fun α hα => ?_⟩
  · obtain ⟨s, f, hA, hf, β, rfl⟩ := key α
    have hK := good_biUnion hcl hint hgood s f fun x hx => (hf x hx).2.1
    rw [(ModuleCat.isZero_iff_subsingleton.1 (hK.1 i hi)).elim β 0, map_zero]
  · obtain ⟨s, f, hA, hf, β, rfl⟩ := key α
    have hK := good_biUnion hcl hint hgood s f fun x hx => (hf x hx).2.1
    rw [hK.2 β fun y hy => ?_, map_zero]
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 hy
    obtain ⟨hxA, -, hxf, hinj⟩ := hf x hx
    have h0 : restrictHS k (subset_biUnion_of_mem (u := f) hx) (n + 1) β = 0 := hinj (by
      rw [restrict_restrict, map_zero, ← hα x hxA, restrict_restrict]
      rfl)
    have := restrict_restrict (singleton_subset_iff.2 hyx) (subset_biUnion_of_mem (u := f) hx)
      (n + 1) β
    rw [h0, map_zero] at this
    exact this.symm

end MathlibExt.LocalClassExtension

end
