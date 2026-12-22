/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Submodule.Range
import Mathlib.LinearAlgebra.Pi

/-!
# Two commuting families of matrix units

Let `E i k l` (blocks `i : ι`, indices `k l : n i`) and `F j k l` (blocks `j : κ`,
indices `k l : p j`) be two families of endomorphisms of an `R`-module `V`, each satisfying the
matrix-unit relations `E i k l ∘ E i' k' l' = [i = i' ∧ l = k'] E i k l'` and `∑ E i k k = 1`,
and suppose every `E` commutes with every `F`. Fix base indices `b i`, `c j` and put
`M i j = range (E i (b i) (b i) ∘ F j (c j) (c j))`. Then

`Φ f = ∑ i j k l, E i k (b i) (F j l (c j) (f i j k l))`

is an isomorphism `(Π i j, n i → p j → M i j) ≃ₗ[R] V` (`pairEquiv`). An endomorphism that acts
on the `E`-units by a matrix and commutes with the `F`-units acts on the first index only
(`pairEquiv_left`); symmetrically for the second index (`pairEquiv_right`).

Read for a representation of `H_{m+m'+1}` restricted to `H_m ⊗ H_{m'}`: `E`, `F` are the
images of the matrix units of the two factors, and this is the basis in which the restriction is
block diagonal with blocks `ρ_μ ⊗ 1` and `1 ⊗ ρ_ν`. Over a commutative ring, no field.

-- Ref: C. W. Curtis, I. Reiner, *Methods of Representation Theory I*, Wiley 1981, §3D.
-/

namespace Module.CommutingUnits

open Finset

variable {R : Type*} [CommRing R] {V : Type*} [AddCommGroup V] [Module R V]
  {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {n : ι → Type*} [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)]
  {p : κ → Type*} [∀ j, Fintype (p j)] [∀ j, DecidableEq (p j)]

/-- The matrix-unit relations for a family of endomorphisms:
`E i k l ∘ E i l m = E i k m`, `E i k l ∘ E i l' m = 0` for `l ≠ l'`, `E i k l ∘ E i' k' l' = 0`
for `i ≠ i'`, and `∑ i k, E i k k = 1`. -/
structure IsUnitFamily (E : ∀ i, n i → n i → Module.End R V) : Prop where
  same : ∀ i (k l m : n i) (v : V), E i k l (E i l m v) = E i k m v
  of_ne : ∀ i (k l l' m : n i), l ≠ l' → ∀ v : V, E i k l (E i l' m v) = 0
  of_ne_block : ∀ {i i' : ι}, i ≠ i' → ∀ (k l : n i) (k' l' : n i') (v : V),
    E i k l (E i' k' l' v) = 0
  sum_apply : ∀ v : V, ∑ i, ∑ k, E i k k v = v

variable {E : ∀ i, n i → n i → Module.End R V} {F : ∀ j, p j → p j → Module.End R V}

variable (E F) (b : ∀ i, n i) (c : ∀ j, p j)

/-- The joint multiplicity space of the pair of blocks `(i, j)`. -/
def M (i : ι) (j : κ) : Submodule R V :=
  LinearMap.range (E i (b i) (b i) * F j (c j) (c j))

variable {E F}
variable (hE : IsUnitFamily E) (hF : IsUnitFamily F)
  (hEF : ∀ i k l j k' l', Commute (E i k l) (F j k' l'))

omit [DecidableEq ι] [DecidableEq κ] [∀ i, DecidableEq (n i)] [∀ j, DecidableEq (p j)] in
include hE hF hEF in
theorem mem_M (i : ι) (j : κ) (k : n i) (l : p j) (v : V) :
    E i (b i) k (F j (c j) l v) ∈ M E F b c i j := by
  refine ⟨E i (b i) k (F j (c j) l v), ?_⟩
  show E i (b i) (b i) (F j (c j) (c j) (E i (b i) k (F j (c j) l v))) = _
  rw [← Module.End.mul_apply (F j _ _), ← (hEF i (b i) k j (c j) (c j)).eq,
    Module.End.mul_apply, hE.same, hF.same]

omit [DecidableEq ι] [DecidableEq κ] [∀ i, DecidableEq (n i)] [∀ j, DecidableEq (p j)] in
include hE hF hEF in
theorem apply_of_mem_M {i : ι} {j : κ} {x : V} (hx : x ∈ M E F b c i j) :
    E i (b i) (b i) (F j (c j) (c j) x) = x := by
  obtain ⟨w, rfl⟩ := hx
  show E i (b i) (b i) (F j (c j) (c j) (E i (b i) (b i) (F j (c j) (c j) w))) = _
  rw [← Module.End.mul_apply (F j _ _), ← (hEF i (b i) (b i) j (c j) (c j)).eq,
    Module.End.mul_apply, hE.same, hF.same]
  rfl

include hE hF hEF in
/-- **The basis of a restriction to two commuting split factors.**
`Φ f = ∑ i j k l, E i k (b i) (F j l (c j) (f i j k l))` is an isomorphism
`(Π i j, n i → p j → M i j) ≃ₗ[R] V`, with inverse `v ↦ E i (b i) k (F j (c j) l v)`. -/
def pairEquiv : (Π i j, n i → p j → M E F b c i j) ≃ₗ[R] V where
  toFun f := ∑ i, ∑ j, ∑ k, ∑ l, E i k (b i) (F j l (c j) (f i j k l))
  map_add' f g := by simp [Finset.sum_add_distrib]
  map_smul' r f := by simp [Finset.smul_sum]
  invFun v i j k l := ⟨E i (b i) k (F j (c j) l v), mem_M b c hE hF hEF i j k l v⟩
  left_inv f := by
    funext i j k l
    apply Subtype.ext
    have swap : ∀ {i' : ι} (k₁ l₁ : n i') {j' : κ} (k₂ l₂ : p j') (x : V),
        F j' k₂ l₂ (E i' k₁ l₁ x) = E i' k₁ l₁ (F j' k₂ l₂ x) := fun k₁ l₁ _ k₂ l₂ x =>
      (congrArg (fun T : Module.End R V => T x) (hEF _ k₁ l₁ _ k₂ l₂).eq).symm
    show E i (b i) k (F j (c j) l (∑ i', ∑ j', ∑ k', ∑ l', _)) = _
    simp only [map_sum, swap]
    rw [Finset.sum_eq_single i (fun i' _ h => by simp [hE.of_ne_block (Ne.symm h)]) (by simp)]
    have hEk : ∀ (k' : n i) (y : V), E i (b i) k (E i k' (b i) y)
        = if k' = k then E i (b i) (b i) y else 0 := by
      intro k' y
      split_ifs with h
      · subst h; exact hE.same _ _ _ _ y
      · exact hE.of_ne _ _ _ _ _ (Ne.symm h) y
    have hFl : ∀ (l' : p j) (y : V), F j (c j) l (F j l' (c j) y)
        = if l' = l then F j (c j) (c j) y else 0 := by
      intro l' y
      split_ifs with h
      · subst h; exact hF.same _ _ _ _ y
      · exact hF.of_ne _ _ _ _ _ (Ne.symm h) y
    simp only [hEk]
    rw [Finset.sum_eq_single j (fun j' _ h => Finset.sum_eq_zero fun k' _ =>
      Finset.sum_eq_zero fun l' _ => by simp [hF.of_ne_block (Ne.symm h)]) (by simp)]
    simp only [hFl, apply_ite (E i (b i) (b i)), map_zero]
    rw [Finset.sum_eq_single k (fun k' _ h => by simp [h]) (by simp)]
    simp only [if_true]
    rw [Finset.sum_eq_single l (fun l' _ h => by simp [h]) (by simp)]
    simp only [if_true]
    exact apply_of_mem_M b c hE hF hEF (f i j k l).2
  right_inv v := by
    have h : ∀ i j k l, E i k (b i) (F j l (c j) (E i (b i) k (F j (c j) l v)))
        = E i k k (F j l l v) := by
      intro i j k l
      rw [← Module.End.mul_apply (F j l _), ← (hEF i (b i) k j l (c j)).eq, Module.End.mul_apply,
        hE.same, hF.same]
    show ∑ i, ∑ j, ∑ k, ∑ l, E i k (b i) (F j l (c j) (E i (b i) k (F j (c j) l v))) = v
    simp only [h]
    conv_rhs => rw [← hE.sum_apply v]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [← map_sum]
    rw [hF.sum_apply]

omit [DecidableEq ι] [DecidableEq κ] in
@[simp] theorem pairEquiv_apply (f : Π i j, n i → p j → M E F b c i j) :
    pairEquiv b c hE hF hEF f = ∑ i, ∑ j, ∑ k, ∑ l, E i k (b i) (F j l (c j) (f i j k l)) := rfl

omit [DecidableEq ι] [DecidableEq κ] in
include hE hF hEF in
/-- **The first factor acts on the first index.** If `T ∘ E i k' m = ∑ k, a i k k' • E i k m`
then `T (Φ f) = Φ (fun i j k l ↦ ∑ k', a i k k' • f i j k' l)`:
the block `ρ_μ(a) ⊗ 1`. -/
theorem pairEquiv_left (T : Module.End R V) (a : ∀ i, n i → n i → R)
    (hT : ∀ i k' m, T * E i k' m = ∑ k, a i k k' • E i k m)
    (f : Π i j, n i → p j → M E F b c i j) :
    T (pairEquiv b c hE hF hEF f)
      = pairEquiv b c hE hF hEF (fun i j k l => ∑ k', a i k k' • f i j k' l) := by
  have hT' : ∀ i k' (y : V), T (E i k' (b i) y) = ∑ k, a i k k' • E i k (b i) y := by
    intro i k' y
    rw [← Module.End.mul_apply, hT, LinearMap.sum_apply]
    rfl
  simp only [pairEquiv_apply, map_sum, hT', Submodule.coe_sum, Submodule.coe_smul, map_smul]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  conv_lhs => arg 2; ext k'; rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  exact Finset.sum_comm

omit [DecidableEq ι] [DecidableEq κ] in
include hE hF hEF in
/-- **The second factor acts on the second index**: the block `1 ⊗ ρ_ν(b)`. -/
theorem pairEquiv_right (T : Module.End R V) (a : ∀ j, p j → p j → R)
    (hT : ∀ j l' m, T * F j l' m = ∑ l, a j l l' • F j l m)
    (hTE : ∀ i k l, Commute T (E i k l)) (f : Π i j, n i → p j → M E F b c i j) :
    T (pairEquiv b c hE hF hEF f)
      = pairEquiv b c hE hF hEF (fun i j k l => ∑ l', a j l l' • f i j k l') := by
  have hT' : ∀ i j (k : n i) l' (y : V), T (E i k (b i) (F j l' (c j) y))
      = ∑ l, a j l l' • E i k (b i) (F j l (c j) y) := by
    intro i j k l' y
    rw [← Module.End.mul_apply, (hTE i k (b i)).eq, Module.End.mul_apply,
      ← Module.End.mul_apply T, hT, LinearMap.sum_apply, map_sum]
    simp only [LinearMap.smul_apply, map_smul]
  simp only [pairEquiv_apply, map_sum, hT', Submodule.coe_sum, Submodule.coe_smul, map_smul]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
    Finset.sum_congr rfl fun k _ => Finset.sum_comm

end Module.CommutingUnits
