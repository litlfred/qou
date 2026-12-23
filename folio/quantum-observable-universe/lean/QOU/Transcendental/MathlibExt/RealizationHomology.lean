import QOU.MathlibExt.RealizationHomology.RelIsoToTop

/-!
# Homology of an attachment

A map between two attachments of a simplex that sends the attached simplex to the attached simplex
is an isomorphism on relative homology, for the simplicial sets and for their realizations.

* `TopCat.relIso_of_iso`: a map of pairs that is a homeomorphism near the complement.
* `SSet.IsAttach.relIso_chains`, `SSet.IsAttach.relIso_toTop`.
* `SSet.IsAttach.quasiIso_compare`: the attaching step for the comparison map
  `SSet.compare k K : C(K) ⟶ S(|K|)`.

Archimedean step: T3 `IsAttach.quasiIso_compare`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

open TopCat

variable {k : Type u} [Ring k] {F' K' F K : SSet.{u}} {m : ℕ}

/-- The attaching step. -/
theorem IsAttach.quasiIso_compare {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌}
    (h' : IsAttach f' y') (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f)
    (hq : q.app _ y' = y) (c₁ : QuasiIso (compare k F')) (c₂ : QuasiIso (compare k K'))
    (c₃ : QuasiIso (compare k F)) : QuasiIso (compare k K) := by
  have := h.mono
  have := h'.mono
  have := mono_chains_map (k := k) f h.app_injective
  have := mono_chains_map (k := k) f' h'.app_injective
  have := mono_chains (k := k) (toTop.map f) (toTop_map_injective f)
  have := mono_chains (k := k) (toTop.map f') (toTop_map_injective f')
  have S := relIso_chains (k := k) h' h p q w hq
  have T := relIso_toTop (k := k) h' h p q w hq
  have C := (RelIso.of_quasiIso (compare_naturality (k := k) f') c₁ c₂).comp T
  exact (S.of_comp_left (w' := compare_naturality (k := k) f) C
    (compare_naturality (k := k) q).symm).quasiIso c₃

end SSet
