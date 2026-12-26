import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Finite.Basic

/-!
# Actions of a group on a subset of a type

An action of a group `Γ` on a subset `U` of a type `X`, given by maps `X → X` of which only the
values on `U` matter.  This is convenient when `U` is an open subset of a vector space and the
maps are to be differentiated as functions on that space.

* `SetAction`: the action.
* `SetAction.saturation`: the points of `U` whose orbit meets a given set.
* `SetAction.translateSum`: the sum `∑_g f(g⁻¹ x)` of the translates of a function, which is
  invariant (`SetAction.translateSum_act`).
-/

namespace MathlibExt

open Set

/-- An action of a group on a set `U`.  The maps are given on the ambient type, and only their
values on `U` matter. -/
structure SetAction (Γ : Type*) [Group Γ] {X : Type*} (U : Set X) where
  /-- The map given by a group element. -/
  act : Γ → X → X
  mapsTo (g : Γ) : MapsTo (act g) U U
  one_act (x : X) : x ∈ U → act 1 x = x
  mul_act (g h : Γ) (x : X) : x ∈ U → act (g * h) x = act g (act h x)

namespace SetAction

variable {Γ X : Type*} [Group Γ] {U : Set X} (A : SetAction Γ U)

theorem act_inv_act (g : Γ) {x : X} (hx : x ∈ U) : A.act g⁻¹ (A.act g x) = x := by
  rw [← A.mul_act _ _ x hx, inv_mul_cancel, A.one_act x hx]

theorem act_act_inv (g : Γ) {x : X} (hx : x ∈ U) : A.act g (A.act g⁻¹ x) = x := by
  rw [← A.mul_act _ _ x hx, mul_inv_cancel, A.one_act x hx]

/-- The points of `U` whose orbit meets `S`. -/
def saturation (S : Set X) : Set X :=
  {x | x ∈ U ∧ ∃ g, A.act g x ∈ S}

variable {A}

theorem saturation_eq_iUnion (S : Set X) : A.saturation S = ⋃ g, U ∩ A.act g ⁻¹' S := by
  ext x
  simp [saturation]

theorem subset_saturation {S : Set X} (hS : S ⊆ U) : S ⊆ A.saturation S := fun x hx =>
  ⟨hS hx, 1, by rwa [A.one_act x (hS hx)]⟩

theorem saturation_mono {S T : Set X} (h : S ⊆ T) : A.saturation S ⊆ A.saturation T :=
  fun _ hx => ⟨hx.1, hx.2.imp fun _ hg => h hg⟩

theorem act_mem_saturation {S : Set X} (g : Γ) {x : X} (hx : x ∈ U) :
    A.act g x ∈ A.saturation S ↔ x ∈ A.saturation S := by
  constructor
  · rintro ⟨-, h, hh⟩
    exact ⟨hx, h * g, by rwa [A.mul_act _ _ x hx]⟩
  · rintro ⟨-, h, hh⟩
    exact ⟨A.mapsTo g hx, h * g⁻¹, by rwa [A.mul_act _ _ _ (A.mapsTo g hx), A.act_inv_act g hx]⟩

variable (A) in
/-- The sum of the translates of a function. -/
noncomputable def translateSum {M : Type*} [AddCommMonoid M] (f : X → M) (x : X) : M :=
  ∑ᶠ g : Γ, f (A.act g⁻¹ x)

theorem translateSum_act {M : Type*} [AddCommMonoid M] {f : X → M} (g : Γ) {x : X} (hx : x ∈ U) :
    A.translateSum f (A.act g x) = A.translateSum f x := by
  refine Eq.trans (finsum_congr fun γ => ?_) (finsum_comp_equiv (Equiv.mulLeft g⁻¹))
  rw [Equiv.coe_mulLeft, mul_inv_rev, inv_inv, A.mul_act _ _ x hx]

theorem translateSum_pos {M : Type*} [AddCommMonoid M] [LinearOrder M] [IsOrderedCancelAddMonoid M]
    {f : X → M} (h₀ : ∀ x, 0 ≤ f x) {x : X} (hfin : {g : Γ | f (A.act g⁻¹ x) ≠ 0}.Finite)
    (hpos : ∃ g, f (A.act g x) ≠ 0) : 0 < A.translateSum f x := by
  obtain ⟨g, hg⟩ := hpos
  refine finsum_pos' (fun γ => h₀ _) ⟨g⁻¹, ?_⟩ hfin
  rw [inv_inv]
  exact (h₀ _).lt_of_ne' hg

end SetAction

end MathlibExt
