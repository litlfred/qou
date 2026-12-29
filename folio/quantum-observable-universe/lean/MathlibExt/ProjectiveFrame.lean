import Mathlib.Algebra.Module.Submodule.Pointwise
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.Data.Finite.Perm

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A linear map that fixes a projective frame is a scalar

Bean qou-6pib. Over any commutative ring `R`, let `v` be a finite linearly independent family in a
module `M`, and let `r w = ∑ᵢ cᵢ vᵢ` with every `cᵢ` a nonzerodivisor. If each `vᵢ` and `w` is an
eigenvector of `f`, all the eigenvalues agree (`eigenvalue_eq`). If moreover every element of `M` has
an `M`-regular multiple in the span of `v`, then `f` is that scalar (`eq_smul`).

**Why.** Apply `f` to the relation and compare the coefficients of `vᵢ`: `cᵢ λᵢ = cᵢ μ`.

So the group that preserves a finite set `B` of lines containing a frame acts on `B` with only
scalars in the kernel (`exists_smul_of_mem_ker`), and the scalars have index at most `|B|!` in
it (`index_ker_dvd`). For `M = R²` and `R` a domain, the scalar statement is
`QOU.Mass.BranchLocusStabiliser.scalar_of_three_eigenlines`; the action on `B` packages
`Stab(B) ↪ Sym(B)`, which `QOU.MassTheory.MoebiusThreePointRigidity` left in prose.
-/

namespace ProjectiveFrame

open Submodule
open scoped Pointwise

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι]

/-- The eigenvalues of `f` on the lines of a frame agree. -/
theorem eigenvalue_eq {v : ι → M} (hv : LinearIndependent R v) (f : M →ₗ[R] M) {a : ι → R}
    (ha : ∀ i, f (v i) = a i • v i) {w : M} {r : R} {c : ι → R} (hc : ∀ i, IsLeftRegular (c i))
    (hw : r • w = ∑ i, c i • v i) {μ : R} (hμ : f w = μ • w) (i : ι) : a i = μ := by
  have h1 : ∑ i, (c i * a i - c i * μ) • v i = 0 := by
    have h2 : f (r • w) = μ • (r • w) := by rw [map_smul, hμ, smul_comm]
    rw [hw, map_sum, Finset.smul_sum] at h2
    simp only [sub_smul, Finset.sum_sub_distrib, sub_eq_zero]
    simpa only [map_smul, ha, smul_smul, mul_comm μ] using h2
  exact hc i (sub_eq_zero.1 (Fintype.linearIndependent_iff.1 hv _ h1 i))

/-- A linear map that fixes the lines of a frame is a scalar. -/
theorem eq_smul {v : ι → M} (hv : LinearIndependent R v) (f : M →ₗ[R] M) {a : ι → R}
    (ha : ∀ i, f (v i) = a i • v i) {w : M} {r : R} {c : ι → R} (hc : ∀ i, IsLeftRegular (c i))
    (hw : r • w = ∑ i, c i • v i) {μ : R} (hμ : f w = μ • w)
    (hspan : ∀ m : M, ∃ s : R, IsSMulRegular M s ∧ s • m ∈ span R (Set.range v)) (m : M) :
    f m = μ • m := by
  obtain ⟨s, hs, hm⟩ := hspan m
  refine hs ?_
  change s • f m = s • μ • m
  rw [← map_smul, smul_comm s μ]
  generalize s • m = y at hm
  induction hm using span_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; rw [ha, eigenvalue_eq hv f ha hc hw hμ]
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, hx, hy, smul_add]
  | smul t x _ hx => rw [map_smul, hx, smul_comm]

omit [Fintype ι] in
/-- A map preserving the line of `x` has `x` as an eigenvector. -/
theorem exists_eigenvalue {g : M ≃ₗ[R] M} {x : M} (h : g • span R {x} = span R {x}) :
    ∃ a : R, g x = a • x := by
  have : g x ∈ span R {x} := by
    rw [← h]; exact smul_mem_pointwise_smul x g _ (mem_span_singleton_self x)
  obtain ⟨a, ha⟩ := mem_span_singleton.1 this
  exact ⟨a, ha.symm⟩

/-- The action on a set `B` of submodules that contains the lines of a frame has only scalars in its
kernel. -/
theorem exists_smul_of_forall_fixed {B : Set (Submodule R M)} {v : ι → M}
    (hv : LinearIndependent R v) (hvB : ∀ i, span R {v i} ∈ B) {w : M} (hwB : span R {w} ∈ B)
    {r : R} {c : ι → R} (hc : ∀ i, IsLeftRegular (c i)) (hw : r • w = ∑ i, c i • v i)
    (hspan : ∀ m : M, ∃ s : R, IsSMulRegular M s ∧ s • m ∈ span R (Set.range v))
    {g : M ≃ₗ[R] M} (hg : ∀ L ∈ B, g • L = L) : ∃ μ : R, ∀ m, g m = μ • m := by
  choose a ha using fun i => exists_eigenvalue (hg _ (hvB i))
  obtain ⟨μ, hμ⟩ := exists_eigenvalue (hg _ hwB)
  exact ⟨μ, eq_smul hv g.toLinearMap ha hc hw hμ hspan⟩

section Stabiliser

variable {G X : Type*} [Group G] [MulAction G X]

/-- The permutations of `B` induced by the elements of `G` that preserve `B`. -/
def stabHom (B : Set X) : MulAction.stabilizer G B →* Equiv.Perm B where
  toFun g := (MulAction.toPerm (g : G)).subtypePerm fun x => by
    rw [MulAction.toPerm_apply, ← Set.mem_inv_smul_set_iff,
      MulAction.mem_stabilizer_iff.1 (inv_mem g.2)]
  map_one' := by ext x; simp
  map_mul' g h := by ext x; simp [mul_smul]

/-- An element is in the kernel exactly when it fixes every point of `B`. -/
theorem mem_ker_stabHom {B : Set X} {g : MulAction.stabilizer G B} :
    g ∈ (stabHom B).ker ↔ ∀ x ∈ B, (g : G) • x = x := by
  rw [MonoidHom.mem_ker, Equiv.ext_iff, Subtype.forall]
  exact forall₂_congr fun x hx => Subtype.ext_iff

/-- The kernel of the action on a finite set `B` has index dividing `|B|!` in the stabiliser. -/
theorem index_ker_dvd (B : Set X) [Finite B] :
    (stabHom (G := G) B).ker.index ∣ (Nat.card B).factorial := by
  rw [Subgroup.index_ker, ← Nat.card_perm]
  exact Subgroup.card_subgroup_dvd_card _

end Stabiliser

/-- **The packaging of `Stab(B) ↪ Sym(B)`.** For a set `B` of submodules containing the lines of a
frame, the linear automorphisms that preserve `B` and act trivially on it are scalars. -/
theorem exists_smul_of_mem_ker {B : Set (Submodule R M)} {v : ι → M}
    (hv : LinearIndependent R v) (hvB : ∀ i, span R {v i} ∈ B) {w : M} (hwB : span R {w} ∈ B)
    {r : R} {c : ι → R} (hc : ∀ i, IsLeftRegular (c i)) (hw : r • w = ∑ i, c i • v i)
    (hspan : ∀ m : M, ∃ s : R, IsSMulRegular M s ∧ s • m ∈ span R (Set.range v))
    {g : MulAction.stabilizer (M ≃ₗ[R] M) B} (hg : g ∈ (stabHom B).ker) :
    ∃ μ : R, ∀ m, (g : M ≃ₗ[R] M) m = μ • m :=
  exists_smul_of_forall_fixed hv hvB hwB hc hw hspan (mem_ker_stabHom.1 hg)

end ProjectiveFrame
