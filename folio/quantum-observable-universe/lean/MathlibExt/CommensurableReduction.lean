import Mathlib.GroupTheory.Commensurable
import Mathlib.GroupTheory.Coset.Card
import Mathlib.Data.Set.Finite.Lattice

/-!
# Reduction theory for commensurable groups

Let a group `G` act on a set `X`, let `S` be a subset of `X`, and let `H` and `H'` be commensurable
subgroups of `G`.  If finitely many translates of `S` by elements of `G` meet each orbit of `H`,
then the same is true of `H'`.  If for all `x, y ∈ G` only finitely many `h ∈ H` satisfy `x h y S ∩
S ≠ ∅`, then the same is true of `H'`.

* `CommensurableReduction.exists_finset_cover`: the covering property.
* `CommensurableReduction.finite_meet`: the finiteness property.
-/

namespace MathlibExt.CommensurableReduction

variable {G X : Type*} [Group G] [MulAction G X] {H H' : Subgroup G}

/-- Finitely many right cosets of the intersection cover the group. -/
theorem exists_finset_mul (h : H'.relIndex H ≠ 0) :
    ∃ D : Finset G, ∀ g ∈ H, ∃ k ∈ H', ∃ d ∈ D, g = k * d := by
  have : (H'.subgroupOf H).FiniteIndex := ⟨h⟩
  refine ⟨(Set.finite_range fun q : H ⧸ H'.subgroupOf H => ((q.out : H) : G)⁻¹).toFinset,
    fun g hg => ?_⟩
  let q : H ⧸ H'.subgroupOf H := ((⟨g, hg⟩⁻¹ : H) : H ⧸ H'.subgroupOf H)
  have h₁ : (q.out)⁻¹ * (⟨g, hg⟩⁻¹ : H) ∈ H'.subgroupOf H := QuotientGroup.eq.1 q.out_eq
  refine ⟨((q.out)⁻¹ * (⟨g, hg⟩⁻¹ : H) : H)⁻¹, H'.inv_mem h₁, _,
    (Set.Finite.mem_toFinset _).2 ⟨q, rfl⟩, ?_⟩
  simp

theorem exists_finset_cover (h : H'.Commensurable H) {S : Set X} {F : Finset G}
    (hF : ∀ x : X, ∃ g ∈ H, ∃ t ∈ F, t⁻¹ • g⁻¹ • x ∈ S) :
    ∃ F' : Finset G, ∀ x : X, ∃ g ∈ H', ∃ t ∈ F', t⁻¹ • g⁻¹ • x ∈ S := by
  obtain ⟨D, hD⟩ := exists_finset_mul (H' := H') (H := H) (by haveI := h.1; exact Subgroup.relIndex_ne_zero)
  refine ⟨(D.finite_toSet.image2 (· * ·) F.finite_toSet).toFinset, fun x => ?_⟩
  obtain ⟨g, hg, t, ht, hx⟩ := hF x
  obtain ⟨k, hk, d, hd, rfl⟩ := hD g hg
  refine ⟨k, hk, d * t, (Set.Finite.mem_toFinset _).2 (Set.mem_image2_of_mem hd ht), ?_⟩
  rwa [mul_inv_rev, mul_smul, ← mul_smul d⁻¹, ← mul_inv_rev]

theorem finite_meet (h : H'.Commensurable H) {S : Set X}
    (hS : ∀ a b : G, {g | g ∈ H ∧ ∃ x ∈ S, a • g • b • x ∈ S}.Finite) (a b : G) :
    {g | g ∈ H' ∧ ∃ x ∈ S, a • g • b • x ∈ S}.Finite := by
  obtain ⟨D, hD⟩ := exists_finset_mul (H' := H) (H := H') (by haveI := h.2; exact Subgroup.relIndex_ne_zero)
  refine (D.finite_toSet.biUnion fun d _ => (hS a (d * b)).image (· * d)).subset ?_
  rintro g ⟨hg, x, hx, hgx⟩
  obtain ⟨k, hk, d, hd, rfl⟩ := hD g hg
  refine Set.mem_iUnion₂.2 ⟨d, hd, k, ⟨hk, x, hx, ?_⟩, rfl⟩
  rwa [mul_smul d b, ← mul_smul k d]

/-- The covering property, for the action through a homomorphism to a monoid. -/
theorem exists_finset_cover_hom {M : Type*} [Monoid M] (φ : G →* M) (h : H'.Commensurable H)
    {S : Set M} {F : Finset G} (hF : ∀ x : M, ∃ g ∈ H, ∃ t ∈ F, φ t⁻¹ * (φ g⁻¹ * x) ∈ S) :
    ∃ F' : Finset G, ∀ x : M, ∃ g ∈ H', ∃ t ∈ F', φ t⁻¹ * (φ g⁻¹ * x) ∈ S :=
  let _ : MulAction G M := MulAction.compHom M φ
  exists_finset_cover h hF

/-- The finiteness property, for the action through a homomorphism to a monoid. -/
theorem finite_meet_hom {M : Type*} [Monoid M] (φ : G →* M) (h : H'.Commensurable H) {S : Set M}
    (hS : ∀ a b : G, {g | g ∈ H ∧ ∃ x ∈ S, φ a * (φ g * (φ b * x)) ∈ S}.Finite) (a b : G) :
    {g | g ∈ H' ∧ ∃ x ∈ S, φ a * (φ g * (φ b * x)) ∈ S}.Finite :=
  let _ : MulAction G M := MulAction.compHom M φ
  finite_meet h hS a b

end MathlibExt.CommensurableReduction
