import MathlibExt.AffineRelativeChains
import QOU.Transcendental.MathlibExt.SingularLebesgue

/-!
# Excision for singular chains

For a topological space `X` and sets `Z ⊆ A ⊆ X` with `closure Z ⊆ interior A`, the inclusion of
pairs `(X ∖ Z, A ∖ Z) → (X, A)` induces a quasi-isomorphism of relative singular chains with
coefficients in any commutative ring (`excision`; Hatcher, *Algebraic Topology*, Thm. 2.20). The
chains on `X ∖ Z` and `A ∖ Z` are taken as the chains of `X` on the sieves of simplices with image
in `Zᶜ` and in `A ∩ Zᶜ`.

**Why.** The interiors of `A` and `Zᶜ` cover `X`: a point of `closure Z` is interior to `A`, and
any other point has the open neighbourhood `(closure Z)ᶜ ⊆ Zᶜ`. So every singular simplex is
Lebesgue for the two sets (`MathlibExt.SingularLebesgue.exists_leb`, the one archimedean step),
and the algebraic excision `MathlibExt.RelativeChains.excision` applies.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularExcision

open Set MathlibExt.SmallSingularChains MathlibExt.SingularAffine MathlibExt.SingularLebesgue
  MathlibExt.MayerVietorisChains MathlibExt.RelativeChains

universe u

variable (k : Type u) [CommRing k] {X : Type u} [TopologicalSpace X]

/-- The singular simplices with image in `A`. -/
def onS (A : Set X) : Sieve (singular X) := inSets fun _ : Unit => A

/-- **Excision.** If `closure Z ⊆ interior A`, the inclusion of pairs `(X ∖ Z, A ∖ Z) → (X, A)`
is a quasi-isomorphism of relative singular chains: `C^{X∖Z} / C^{A∖Z} → C(X) / C(A)`. -/
theorem excision {A Z : Set X} (h : closure Z ⊆ interior A) :
    QuasiIso (relMap (le_inf_left (k := k) (onS A) (onS Zᶜ)) (onSet_le_top (onS Zᶜ))) := by
  refine MathlibExt.RelativeChains.excision (onS A) (onS Zᶜ) fun σ => ?_
  have hU : ∀ x, ∃ b : Bool, cond b A Zᶜ ∈ nhds x := fun x => by
    by_cases hx : x ∈ closure Z
    · exact ⟨true, mem_interior_iff_mem_nhds.1 (h hx)⟩
    · exact ⟨false, Filter.mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hx)
        (compl_subset_compl.2 subset_closure)⟩
  obtain ⟨r, hr⟩ := exists_leb hU σ
  refine ⟨r, fun a v hv => ?_⟩
  obtain ⟨b, hb⟩ := hr a v hv
  cases b
  · exact Or.inr ⟨(), hb⟩
  · exact Or.inl ⟨(), hb⟩

end MathlibExt.SingularExcision

end
