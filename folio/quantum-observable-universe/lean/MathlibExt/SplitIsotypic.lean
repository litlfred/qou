/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Matrix.Basis
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Algebra.Equiv
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.LinearAlgebra.Pi

/-!
# Isotypic decomposition for a split semisimple algebra, over a commutative ring

Let `A` be an `R`-algebra together with an `R`-algebra isomorphism (a *Wedderburn split*)
`W : A ≃ₐ[R] Π i, Matrix (n i) (n i) R`, and let `ρ : A →ₐ[R] Module.End R V` be a
representation on an arbitrary `R`-module `V`. Write
`E i k l = ρ (W.symm (Pi.single i (Matrix.single k l 1)))` for the matrix units acting on `V`,
fix a base index `b i : n i` in each block, and put `M i = range (E i (b i) (b i))`,
the *multiplicity space* of block `i`.

This file proves:

* `isotypicEquiv` (**decomposition**): `Φ : (Π i, n i → M i) ≃ₗ[R] V`,
  `Φ f = ∑ i, ∑ k, E i k (b i) (f i k)`;
* `rep_isotypicEquiv` (**equivariance**):
  `ρ a (Φ f) = Φ (fun i k ↦ ∑ l, W a i k l • f i l)`,
  i.e. `a` acts on the block index through the matrix `W a i` and trivially on `M i`;
* `commutant_mapsTo`, `commutant_isotypicEquiv` (**the commutant acts on multiplicities**):
  an endomorphism `T` commuting with `ρ` preserves each `M i` and
  `T (Φ f) = Φ (fun i k ↦ T|_{M i} (f i k))`;
* `commutantEquiv` (**double centraliser**): restriction gives an `R`-algebra isomorphism
  `Subalgebra.centralizer R (Set.range ρ) ≃ₐ[R] Π i, Module.End R (M i)`, with inverse
  `g ↦ Φ ∘ (apply g i pointwise) ∘ Φ⁻¹` (`commutantEquiv_symm_apply`).

## Base ring

Everything here is over a commutative ring `R` only: there is no `Field` binder in this file
and no semisimplicity or freeness assumption on `V`. The Wedderburn split `W` is taken as a
hypothesis; all the structure comes from the matrix-unit relations
`E i k l ∘ E j k' l' = [i = j ∧ l = k'] E i k l'` and `∑ i, ∑ k, E i k k = 1`, which are
transported from `Π i, Matrix (n i) (n i) R` through `W`.

-- Ref: R. Goodman, N. R. Wallach, *Symmetry, Representations, and Invariants*, GTM 255,
--   Springer 2009, Thm 4.1.13 (double commutant theorem) and §4.1.4 (isotypic decomposition).
-- Ref: C. W. Curtis, I. Reiner, *Methods of Representation Theory I*, Wiley 1981, §3D
--   (double centralizer theorem).
-/

namespace Module.SplitIsotypic

open Matrix

noncomputable section

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ι → Type*} [∀ i, Fintype (n i)]
  [∀ i, DecidableEq (n i)]

/-! ### Matrix units in `A` -/

section Units

variable (W : A ≃ₐ[R] (Π i, Matrix (n i) (n i) R))

/-- The matrix unit `e^{(i)}_{k l} ∈ A`, the preimage under the Wedderburn split `W` of the
elementary matrix `Matrix.single k l 1` in block `i`. -/
def unitA (i : ι) (k l : n i) : A := W.symm (Pi.single i (Matrix.single k l 1))

omit [Fintype ι] in
@[simp] lemma W_unitA (i : ι) (k l : n i) :
    W (unitA W i k l) = Pi.single i (Matrix.single k l 1) := by
  simp [unitA]

omit [Fintype ι] in
lemma unitA_mul_unitA_same (i : ι) (k l m : n i) :
    unitA W i k l * unitA W i l m = unitA W i k m := by
  apply W.injective
  rw [map_mul, W_unitA, W_unitA, W_unitA, ← Pi.single_mul, single_mul_single_same, mul_one]

omit [Fintype ι] in
lemma unitA_mul_unitA_of_ne (i : ι) (k l l' m : n i) (h : l ≠ l') :
    unitA W i k l * unitA W i l' m = 0 := by
  apply W.injective
  rw [map_mul, W_unitA, W_unitA, ← Pi.single_mul, map_zero]
  simp [h]

omit [Fintype ι] in
lemma unitA_mul_unitA_of_ne_block {i j : ι} (h : i ≠ j) (k l : n i) (k' l' : n j) :
    unitA W i k l * unitA W j k' l' = 0 := by
  apply W.injective
  rw [map_mul, W_unitA, W_unitA, map_zero]
  funext x
  rw [Pi.mul_apply, Pi.zero_apply]
  by_cases hx : x = i
  · subst hx; rw [Pi.single_eq_of_ne h, mul_zero]
  · rw [Pi.single_eq_of_ne hx, zero_mul]

lemma sum_unitA_diag : ∑ i, ∑ k, unitA W i k k = 1 := by
  apply W.injective
  rw [map_sum, map_one]
  conv_rhs => rw [← Finset.univ_sum_single (1 : Π i, Matrix (n i) (n i) R)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum]
  simp only [W_unitA]
  have h1 : (1 : Matrix (n i) (n i) R) = ∑ k, Matrix.single k k 1 := by
    ext p q
    simp only [Matrix.sum_apply, Matrix.single, Matrix.of_apply, Matrix.one_apply, ite_and]
    rw [Finset.sum_ite_eq' Finset.univ p]
    simp
  rw [Pi.one_apply, h1]
  exact (map_sum (AddMonoidHom.single (fun i => Matrix (n i) (n i) R) i) _ _).symm

omit [Fintype ι] in
lemma mul_unitA (a : A) (j : ι) (k' m : n j) :
    a * unitA W j k' m = ∑ k, W a j k k' • unitA W j k m := by
  apply W.injective
  rw [map_mul, map_sum, W_unitA]
  simp only [map_smul, W_unitA]
  funext x
  rw [Pi.mul_apply, Finset.sum_apply]
  by_cases hx : x = j
  · subst hx
    simp only [Pi.single_eq_same, Pi.smul_apply]
    ext p q
    simp only [Matrix.mul_apply, Matrix.sum_apply, Matrix.smul_apply, Matrix.single,
      Matrix.of_apply]
    by_cases hm : m = q <;> simp [hm]
  · simp [Pi.single_eq_of_ne hx]

end Units

/-! ### Matrix units acting on `V`, and the multiplicity spaces -/

variable (W : A ≃ₐ[R] (Π i, Matrix (n i) (n i) R))
  {V : Type*} [AddCommGroup V] [Module R V] (ρ : A →ₐ[R] Module.End R V)

/-- The matrix unit `E i k l = ρ (e^{(i)}_{k l})` acting on `V`. -/
def E (i : ι) (k l : n i) : Module.End R V := ρ (unitA W i k l)

omit [Fintype ι] in
/-- Matrix-unit relation on `V`, matching indices: `E i k l ∘ E i l m = E i k m`. -/
lemma E_E_same (i : ι) (k l m : n i) (v : V) :
    E W ρ i k l (E W ρ i l m v) = E W ρ i k m v := by
  rw [E, E, E, ← Module.End.mul_apply, ← map_mul, unitA_mul_unitA_same]

omit [Fintype ι] in
/-- Matrix-unit relation on `V`, mismatched inner indices:
`E i k l ∘ E i l' m = 0` if `l ≠ l'`. -/
lemma E_E_of_ne (i : ι) (k l l' m : n i) (h : l ≠ l') (v : V) :
    E W ρ i k l (E W ρ i l' m v) = 0 := by
  rw [E, E, ← Module.End.mul_apply, ← map_mul, unitA_mul_unitA_of_ne W i k l l' m h, map_zero,
    LinearMap.zero_apply]

omit [Fintype ι] in
/-- Matrix units of different blocks annihilate each other on `V`. -/
lemma E_E_of_ne_block {i j : ι} (h : i ≠ j) (k l : n i) (k' l' : n j) (v : V) :
    E W ρ i k l (E W ρ j k' l' v) = 0 := by
  rw [E, E, ← Module.End.mul_apply, ← map_mul, unitA_mul_unitA_of_ne_block W h, map_zero,
    LinearMap.zero_apply]

/-- The diagonal matrix units resolve the identity of `V`: `∑ i, ∑ k, E i k k = 1`. -/
lemma sum_E_diag (v : V) : ∑ i, ∑ k, E W ρ i k k v = v := by
  have := congrArg (fun T : Module.End R V => T v) (congrArg ρ (sum_unitA_diag W))
  simpa [map_sum, LinearMap.sum_apply, E] using this

omit [Fintype ι] in
/-- `ρ a` acting after a matrix unit: `ρ a ∘ E j k' m = ∑ k, (W a j k k') • E j k m`. -/
lemma rep_E (a : A) (j : ι) (k' m : n j) (v : V) :
    ρ a (E W ρ j k' m v) = ∑ k, W a j k k' • E W ρ j k m v := by
  rw [E, ← Module.End.mul_apply, ← map_mul, mul_unitA, map_sum, LinearMap.sum_apply]
  simp [E]

variable (b : ∀ i, n i)

/-- The multiplicity space of block `i`: the range of the diagonal matrix unit
`E i (b i) (b i)`. -/
def M (i : ι) : Submodule R V := LinearMap.range (E W ρ i (b i) (b i))

omit [Fintype ι] in
/-- `E i (b i) k v` lies in the multiplicity space `M i`. -/
lemma E_mem_M (i : ι) (k : n i) (v : V) : E W ρ i (b i) k v ∈ M W ρ b i :=
  ⟨E W ρ i (b i) k v, E_E_same W ρ i _ _ _ v⟩

omit [Fintype ι] in
/-- `E i (b i) (b i)` is the identity on `M i`. -/
lemma E_of_mem_M {i : ι} {x : V} (hx : x ∈ M W ρ b i) : E W ρ i (b i) (b i) x = x := by
  obtain ⟨w, rfl⟩ := hx
  exact E_E_same W ρ i _ _ _ w

/-! ### The decomposition -/

/-- **Isotypic decomposition.** For a representation `ρ` of an algebra `A` with a Wedderburn
split `W : A ≃ₐ[R] Π i, Matrix (n i) (n i) R` over a commutative ring `R`, the map
`Φ f = ∑ i, ∑ k, E i k (b i) (f i k)` is an `R`-linear isomorphism
`(Π i, n i → M i) ≃ₗ[R] V`; its inverse is `v ↦ (i, k) ↦ E i (b i) k v`. -/
def isotypicEquiv : (Π i, n i → M W ρ b i) ≃ₗ[R] V where
  toFun f := ∑ i, ∑ k, E W ρ i k (b i) (f i k)
  map_add' f g := by simp [Finset.sum_add_distrib]
  map_smul' c f := by simp [Finset.smul_sum]
  invFun v i k := ⟨E W ρ i (b i) k v, E_mem_M W ρ b i k v⟩
  left_inv f := by
    funext i k
    apply Subtype.ext
    simp only [map_sum]
    rw [Finset.sum_eq_single i]
    · rw [Finset.sum_eq_single k]
      · rw [E_E_same, E_of_mem_M W ρ b (f i k).2]
      · intro k' _ hk'
        exact E_E_of_ne W ρ i _ _ _ _ (Ne.symm hk') _
      · simp
    · intro j _ hj
      exact Finset.sum_eq_zero fun k' _ => E_E_of_ne_block W ρ (Ne.symm hj) _ _ _ _ _
    · simp
  right_inv v := by
    simp only [E_E_same]
    exact sum_E_diag W ρ v

/-- The defining formula `Φ f = ∑ i, ∑ k, E i k (b i) (f i k)`. -/
@[simp] lemma isotypicEquiv_apply (f : Π i, n i → M W ρ b i) :
    isotypicEquiv W ρ b f = ∑ i, ∑ k, E W ρ i k (b i) (f i k) := rfl

/-- The inverse decomposition: `(Φ⁻¹ v) i k = E i (b i) k v`. -/
@[simp] lemma isotypicEquiv_symm_apply_coe (v : V) (i : ι) (k : n i) :
    ((isotypicEquiv W ρ b).symm v i k : V) = E W ρ i (b i) k v := rfl

/-- **Equivariance of the decomposition.** Under `Φ = isotypicEquiv`, an element `a : A` acts
on the block index through the matrix `W a i` and trivially on the multiplicity space:
`ρ a (Φ f) = Φ (fun i k ↦ ∑ l, W a i k l • f i l)`. -/
theorem rep_isotypicEquiv (a : A) (f : Π i, n i → M W ρ b i) :
    ρ a (isotypicEquiv W ρ b f) =
      isotypicEquiv W ρ b (fun i k => ∑ l, W a i k l • f i l) := by
  simp only [isotypicEquiv_apply, map_sum, rep_E, Submodule.coe_sum, Submodule.coe_smul,
    map_smul]
  refine Finset.sum_congr rfl fun i _ => ?_
  exact Finset.sum_comm

/-- Equivariance read through `Φ⁻¹`: the multiplicity coordinates of `ρ a v` are obtained by
applying the matrix `W a i` to the block index. -/
theorem isotypicEquiv_symm_rep (a : A) (v : V) :
    (isotypicEquiv W ρ b).symm (ρ a v) =
      fun i k => ∑ l, W a i k l • (isotypicEquiv W ρ b).symm v i l := by
  conv_lhs => rw [← (isotypicEquiv W ρ b).apply_symm_apply v, rep_isotypicEquiv,
    LinearEquiv.symm_apply_apply]

/-! ### The commutant -/

omit [Fintype ι] in
/-- **The commutant preserves the multiplicity spaces.** An endomorphism commuting with every
`ρ a` maps each `M i` into itself. -/
theorem commutant_mapsTo {T : Module.End R V} (hT : ∀ a, ρ a * T = T * ρ a) (i : ι) :
    ∀ x ∈ M W ρ b i, T x ∈ M W ρ b i := by
  rintro _ ⟨w, rfl⟩
  refine ⟨T w, ?_⟩
  change (ρ _ * T) w = (T * ρ _) w
  rw [hT]

/-- **The commutant acts on the multiplicities only.** If `T` commutes with every `ρ a`, then
`T (Φ f) = Φ (fun i k ↦ T|_{M i} (f i k))`. -/
theorem commutant_isotypicEquiv {T : Module.End R V} (hT : ∀ a, ρ a * T = T * ρ a)
    (f : Π i, n i → M W ρ b i) :
    T (isotypicEquiv W ρ b f) =
      isotypicEquiv W ρ b
        (fun i k => T.restrict (commutant_mapsTo W ρ b hT i) (f i k)) := by
  simp only [isotypicEquiv_apply, map_sum, LinearMap.restrict_coe_apply]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => ?_
  change (T * ρ _) _ = (ρ _ * T) _
  rw [hT]

/-- The endomorphism `Φ ∘ (apply g i pointwise) ∘ Φ⁻¹` of `V` built from a family
`g i ∈ End (M i)`. -/
def ofMultiplicity (g : Π i, Module.End R (M W ρ b i)) : Module.End R V where
  toFun v := isotypicEquiv W ρ b (fun i k => g i ((isotypicEquiv W ρ b).symm v i k))
  map_add' v w := by
    rw [← map_add]; congr 1; funext i k; simp
  map_smul' c v := by
    rw [RingHom.id_apply, ← map_smul]; congr 1; funext i k; simp

/-- The defining formula of `ofMultiplicity`. -/
lemma ofMultiplicity_apply (g : Π i, Module.End R (M W ρ b i)) (v : V) :
    ofMultiplicity W ρ b g v =
      isotypicEquiv W ρ b (fun i k => g i ((isotypicEquiv W ρ b).symm v i k)) := rfl

/-- `Φ ∘ (apply g i pointwise) ∘ Φ⁻¹` commutes with every `ρ a`. -/
lemma ofMultiplicity_mem (g : Π i, Module.End R (M W ρ b i)) :
    ofMultiplicity W ρ b g ∈ Subalgebra.centralizer R (Set.range ρ) := by
  rw [Subalgebra.mem_centralizer_iff]
  rintro _ ⟨a, rfl⟩
  ext v
  rw [Module.End.mul_apply, Module.End.mul_apply, ofMultiplicity_apply, ofMultiplicity_apply,
    rep_isotypicEquiv, isotypicEquiv_symm_rep]
  congr 1
  funext i k
  simp

/-- `Φ⁻¹` of an element of `M i`: it is concentrated in block `i`, index `b i`. -/
lemma isotypicEquiv_symm_of_mem (i : ι) (x : M W ρ b i) :
    (isotypicEquiv W ρ b).symm (x : V) = Pi.single i (Pi.single (b i) x) := by
  funext j k
  apply Subtype.ext
  rw [isotypicEquiv_symm_apply_coe]
  by_cases hj : j = i
  · subst hj
    rw [Pi.single_eq_same]
    by_cases hk : k = b j
    · subst hk; rw [Pi.single_eq_same, E_of_mem_M W ρ b x.2]
    · rw [Pi.single_eq_of_ne hk, ← E_of_mem_M W ρ b x.2, E_E_of_ne W ρ j _ _ _ _ hk]
      rfl
  · rw [Pi.single_eq_of_ne hj, ← E_of_mem_M W ρ b x.2, E_E_of_ne_block W ρ hj]
    rfl

/-- **Double centraliser.** Restriction to the multiplicity spaces is an `R`-algebra isomorphism
from the commutant of `ρ(A)` onto `Π i, End_R (M i)`. Its inverse sends `g` to
`Φ ∘ (apply g i pointwise) ∘ Φ⁻¹` (`commutantEquiv_symm_apply`). -/
def commutantEquiv :
    Subalgebra.centralizer R (Set.range ρ) ≃ₐ[R] (Π i, Module.End R (M W ρ b i)) where
  toFun T i := (T : Module.End R V).restrict
    (commutant_mapsTo W ρ b (fun a => (Subalgebra.mem_centralizer_iff R).mp T.2 _ ⟨a, rfl⟩) i)
  invFun g := ⟨ofMultiplicity W ρ b g, ofMultiplicity_mem W ρ b g⟩
  left_inv T := by
    apply Subtype.ext
    ext v
    change ofMultiplicity W ρ b _ v = _
    rw [ofMultiplicity_apply]
    conv_rhs => rw [← (isotypicEquiv W ρ b).apply_symm_apply v,
      commutant_isotypicEquiv W ρ b
        (fun a => (Subalgebra.mem_centralizer_iff R).mp T.2 _ ⟨a, rfl⟩)]
  right_inv g := by
    funext i
    ext x
    rw [LinearMap.restrict_coe_apply]
    change ofMultiplicity W ρ b g x = _
    rw [ofMultiplicity_apply, isotypicEquiv_symm_of_mem, isotypicEquiv_apply,
      Finset.sum_eq_single i, Finset.sum_eq_single (b i)]
    · simp [E_of_mem_M W ρ b (g i x).2]
    · intro k _ hk
      simp [Pi.single_eq_of_ne hk]
    · simp
    · intro j _ hj
      simp [Pi.single_eq_of_ne hj]
    · simp
  map_mul' S T := by
    funext i
    ext x
    rfl
  map_add' S T := by
    funext i
    ext x
    rfl
  commutes' r := by
    funext i
    ext x
    simp [Algebra.algebraMap_eq_smul_one]

/-- The forward map of `commutantEquiv` is restriction of `T` to `M i`. -/
@[simp] lemma commutantEquiv_apply_coe (T : Subalgebra.centralizer R (Set.range ρ)) (i : ι)
    (x : M W ρ b i) : (commutantEquiv W ρ b T i x : V) = (T : Module.End R V) x := rfl

/-- The inverse of `commutantEquiv`: `g ↦ Φ ∘ (apply g i pointwise) ∘ Φ⁻¹`. -/
lemma commutantEquiv_symm_apply (g : Π i, Module.End R (M W ρ b i)) (v : V) :
    ((commutantEquiv W ρ b).symm g : Module.End R V) v =
      isotypicEquiv W ρ b (fun i k => g i ((isotypicEquiv W ρ b).symm v i k)) := rfl

end

end Module.SplitIsotypic
