import MathlibExt.LocalSmallChains
import MathlibExt.ManifoldLocalHomology
import QOU.Transcendental.MathlibExt.SingularLebesgueLocal

/-!
# Mayer–Vietoris for homology relative to the complement of a closed set

For closed subsets `A`, `B` of a space `X` and any commutative ring `k`, the restriction maps of
`H_i(X, X ∖ -)` satisfy:

* `eq_zero_of_union`: if `H_{i+1}(X, X ∖ (A ∩ B)) = 0`, a class of `H_i(X, X ∖ (A ∪ B))` whose
  restrictions to `A` and to `B` vanish is `0`;
* `exists_union`: classes of `H_{i+1}(X, X ∖ A)` and `H_{i+1}(X, X ∖ B)` with the same restriction
  to `A ∩ B` are the restrictions of one class of `H_{i+1}(X, X ∖ (A ∪ B))`.

**Why.** This is `MathlibExt.RelativeMayerVietoris` for the chains in the open sets `X ∖ A` and
`X ∖ B`, whose union is `X ∖ (A ∩ B)` and whose intersection is `X ∖ (A ∪ B)`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LocalMayerVietoris

open Set CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.SingularNaturality MathlibExt.TripleChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.RelativeMayerVietoris
  MathlibExt.LocalSmallChains

variable (k : Type) [CommRing k] {X : Type} [TopologicalSpace X] {A B : Set X}

/-- Excision for the open sets `X ∖ A`, `X ∖ B` inside their union `X ∖ (A ∩ B)`. -/
theorem quasiIso_compl (hA : IsClosed A) (hB : IsClosed B) :
    QuasiIso (relMap (le_compl k (subset_union_right : B ⊆ A ∪ B))
      (le_compl k (inter_subset_left : A ∩ B ⊆ A))) := by
  have hN : ∀ n, (onSetCpx k (inS (A ∪ B)ᶜ)).N n =
      (onSetCpx k ((inS Bᶜ).inf (inS Aᶜ))).N n := fun n =>
    (two_sets_eq k (fun σ => by rw [compl_union, subset_inter_iff, and_comm]) n).symm
  haveI h1 := relMap_quasiIso_of_eq₂ k hN (Q := onSetCpx k (inS Aᶜ)) fun _ => rfl
  haveI h2 := quasiIso_excision (k := k) (A := inS Aᶜ) (B := inS Bᶜ) (V := inS (A ∩ B)ᶜ)
    (fun _ ⟨_, h⟩ => ⟨(), h.trans (compl_subset_compl.2 inter_subset_left)⟩)
    (fun _ ⟨_, h⟩ => ⟨(), h.trans (compl_subset_compl.2 inter_subset_right)⟩)
    (fun {n} σ ⟨_, h⟩ => by
      obtain ⟨r, hr⟩ := SingularLebesgueLocal.exists_leb_of_range
        (U := fun b : Bool => cond b Aᶜ Bᶜ) σ fun t => by
          rcases not_and_or.1 (h ⟨t, rfl⟩) with ha | hb
          · exact ⟨true, hA.isOpen_compl.mem_nhds ha⟩
          · exact ⟨false, hB.isOpen_compl.mem_nhds hb⟩
      refine ⟨r, fun a v hv => ?_⟩
      obtain ⟨b, hb⟩ := hr a v hv
      cases b
      · exact Or.inl ⟨(), hb⟩
      · exact Or.inr ⟨(), hb⟩)
  have h := relMap_comp (fun n => (hN n).le) (fun n => le_refl ((onSetCpx k (inS Aᶜ)).N n))
    (le_inf_left (k := k) (inS Bᶜ) (inS Aᶜ)) (le_compl k (inter_subset_left : A ∩ B ⊆ A))
  rw [show relMap (le_compl k (subset_union_right : B ⊆ A ∪ B))
    (le_compl k (inter_subset_left : A ∩ B ⊆ A)) = _ from h.symm]
  infer_instance

variable {k}

/-- **Mayer–Vietoris, injectivity.** If `H_{i+1}(X, X ∖ (A ∩ B)) = 0`, a class of
`H_i(X, X ∖ (A ∪ B))` that restricts to `0` on `A` and on `B` is `0`. -/
theorem eq_zero_of_union (hA : IsClosed A) (hB : IsClosed B) {i : ℕ}
    (hz : IsZero (relHS k X (A ∩ B)ᶜ (i + 1))) (x : relHS k X (A ∪ B)ᶜ i)
    (hxA : restrictHS k subset_union_left i x = 0)
    (hxB : restrictHS k subset_union_right i x = 0) : x = 0 := by
  haveI := quasiIso_compl k hA hB
  exact eq_zero_of_restrict (le_compl k subset_union_left) (le_compl k subset_union_right)
    (le_compl k inter_subset_left) (le_compl k inter_subset_right) (onSet_le_top _)
    (fun z => (ModuleCat.isZero_iff_subsingleton.1 hz).elim z 0) x hxA hxB

/-- **Mayer–Vietoris, gluing.** Classes on `A` and on `B` that agree on `A ∩ B` come from a class on
`A ∪ B`. -/
theorem exists_union (hA : IsClosed A) (hB : IsClosed B) {i : ℕ} (α : relHS k X Aᶜ (i + 1))
    (β : relHS k X Bᶜ (i + 1)) (h : restrictHS k (inter_subset_left : A ∩ B ⊆ A) (i + 1) α =
      restrictHS k (inter_subset_right : A ∩ B ⊆ B) (i + 1) β) :
    ∃ γ : relHS k X (A ∪ B)ᶜ (i + 1), restrictHS k subset_union_left (i + 1) γ = α ∧
      restrictHS k subset_union_right (i + 1) γ = β := by
  haveI := quasiIso_compl k hA hB
  exact exists_glue (le_compl k subset_union_left) (le_compl k subset_union_right)
    (le_compl k inter_subset_left) (le_compl k inter_subset_right) (onSet_le_top _) α β h

end MathlibExt.LocalMayerVietoris

end
