import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.Algebra.Ring.Pi
import Mathlib.Algebra.GroupWithZero.Action.Defs
import Mathlib.Algebra.Group.Subgroup.Map

/-!
# Conformal invariance at the jet horizon: the unit-action statement

Sibling of `prop:horizon-conformal-invariance` and `prop:qou-is-ccc`.  The sections of
`A_k` form an `𝒪(U)`-module and `A_0` a submodule (the hypothesis of the statements);
all that the argument uses is the action of the unit group `G = 𝒪(U)ˣ` on the
additive group `M` of sections of `A_k`, and that `A_0` is an additive subgroup `N`
stable under that action.  Rescaling `N` by a unit `λ` does not change it, hence not
the quotient `M ⧸ N`; and a section times a unit vanishes at a point exactly when the
section does, so the horizon ideal and its zero locus are unchanged.

Ref: [penrose2010]
-/

namespace QOU

/-- Rescaling a unit-stable additive subgroup by a unit leaves it unchanged. -/
theorem addSubgroup_map_unit_smul_eq {G M : Type*} [Group G] [AddCommGroup M]
    [DistribMulAction G M] (N : AddSubgroup M) (hN : ∀ (g : G) (x : M), x ∈ N → g • x ∈ N)
    (g : G) : N.map (DistribMulAction.toAddMonoidHom M g) = N := by
  ext x
  simp only [AddSubgroup.mem_map, DistribMulAction.toAddMonoidHom_apply]
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact hN g y hy
  · intro hx
    exact ⟨g⁻¹ • x, hN g⁻¹ x hx, by rw [smul_inv_smul]⟩

/-- **Conformal invariance at the jet horizon.**  `G` plays `𝒪(U)ˣ`, `M` the sections
    of `A_k`, `N` the sections of `A_0`, `g` the unit `λ`.  (1) `λ N = N`; (2) hence
    `M ⧸ λ N` and `M ⧸ N` are the same quotient; (3) membership in `N` is unchanged by
    `λ`; (4) for functions on a set `X` with values in a commutative ring `R`, a unit
    multiple of `s` vanishes at `x` iff `s` does. -/
theorem horizon_conformal_invariance_statement {G M : Type*} [Group G] [AddCommGroup M]
    [DistribMulAction G M] (N : AddSubgroup M) (hN : ∀ (g : G) (x : M), x ∈ N → g • x ∈ N)
    (g : G) :
    N.map (DistribMulAction.toAddMonoidHom M g) = N ∧
      (M ⧸ N.map (DistribMulAction.toAddMonoidHom M g)) = (M ⧸ N) ∧
      (∀ x : M, g • x ∈ N ↔ x ∈ N) ∧
      (∀ (R X : Type) [CommRing R] (lam s : X → R), IsUnit lam → ∀ x : X,
        (lam * s) x = 0 ↔ s x = 0) := by
  have hmap := addSubgroup_map_unit_smul_eq N hN g
  refine ⟨hmap, by rw [hmap], fun x => ⟨fun h => ?_, hN g x⟩, ?_⟩
  · simpa using hN g⁻¹ _ h
  · intro R X _ lam s hlam x
    have hx : IsUnit (lam x) := hlam.map (Pi.evalRingHom (fun _ : X => R) x)
    obtain ⟨v, hv⟩ := hx
    simp only [Pi.mul_apply, ← hv]
    constructor
    · intro h
      have := congrArg (fun y => (↑v⁻¹ : R) * y) h
      simpa [← mul_assoc] using this
    · intro h
      rw [h, mul_zero]

/-- **Horizon-local CCC conditions** (`prop:qou-is-ccc`, CCC-1 and CCC-3).  CCC-1:
    rescaling the degree-0 subgroup `N` by a unit leaves it, and so the boundary quotient
    `M ⧸ N`, unchanged.  CCC-3: in the boundary quotient every degree-0 section is zero,
    and two sections have the same boundary datum exactly when they differ by a degree-0
    section, so no degree-0 difference crosses the boundary. -/
theorem qou_is_ccc_statement {G M : Type*} [Group G] [AddCommGroup M]
    [DistribMulAction G M] (N : AddSubgroup M) (hN : ∀ (g : G) (x : M), x ∈ N → g • x ∈ N)
    (g : G) :
    N.map (DistribMulAction.toAddMonoidHom M g) = N ∧
      (∀ x ∈ N, (QuotientAddGroup.mk x : M ⧸ N) = 0) ∧
      (∀ x y : M, (QuotientAddGroup.mk x : M ⧸ N) = QuotientAddGroup.mk y ↔ -x + y ∈ N) :=
  ⟨addSubgroup_map_unit_smul_eq N hN g,
   fun _ hx => (QuotientAddGroup.eq_zero_iff _).2 hx,
   fun _ _ => QuotientAddGroup.eq⟩

end QOU
