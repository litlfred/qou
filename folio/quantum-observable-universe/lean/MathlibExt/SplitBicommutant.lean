import MathlibExt.SplitIsotypic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.LinearMap
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# The double centraliser theorem for a split algebra over a commutative ring

Let `A` be an algebra over a commutative ring `R` with an isomorphism `W : A ≃ₐ[R] ∏ i, End_R(R^{n i})`,
and let `ρ : A → End_R(V)` be a representation on any module `V`. Let `M i = E^i_{bb} V` be the
multiplicity spaces (`Module.SplitIsotypic`), and suppose that for each block either `E^i_{bb} = 0`, or
the values `φ(E^i_{bb} v)`, `φ ∈ V*`, `v ∈ V`, generate the unit ideal (`Unimodular`). Then:

* `centralizer_centralizer_range`: the centraliser of `End_A(V)` in `End_R(V)` is `ρ(A)`;
* `range_average`: `y ↦ ∑_i ∑_c E^i_{cb} y E^i_{bc}` is a projection of `End_R(V)` onto `End_A(V)`;
* `rangeEquiv`: `ρ(A)` is, as a module, the product of the `End_R(R^{n i})` over the blocks with
  `M i ≠ 0`, so it is free of rank `∑ (n i)²` over those blocks (`finrank_range`).

Over a field the condition holds for every block, and this is the double commutant theorem for a split
semisimple algebra.

Proof. For `y ∈ End_R(V)` the operator `∑_c E_{cb} y E_{bc}` commutes with `A`. If `x` commutes with all
of these, then `z = E_{bk} x E_{lb}` satisfies `z y E_{bb} = E_{bb} y z` for every `y`. With `y = φ(·) u`
this reads `φ(E_{bb} v) z u = φ(z v) E_{bb} u`, so `z` is a multiple of `E_{bb}` as soon as the
`φ(E_{bb} v)` generate `R`.

-- Ref: C. W. Curtis, I. Reiner, *Methods of Representation Theory I*, Wiley 1981, §3D.
-/

set_option autoImplicit false

namespace Module.SplitIsotypic

open Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ι → Type*} [∀ i, Fintype (n i)]
  [∀ i, DecidableEq (n i)] {V : Type*} [AddCommGroup V] [Module R V]
  (W : A ≃ₐ[R] ∀ i, Module.End R (n i → R)) (ρ : A →ₐ[R] Module.End R V) (b : ∀ i, n i)

/-- `W` in coordinates. -/
noncomputable abbrev coords := W.trans (AlgEquiv.piCongrRight fun _ => LinearMap.toMatrixAlgEquiv')

/-- The unit `E^i_{kl}` of the block `i`, as an operator on `V`. -/
noncomputable abbrev U (i : ι) (k l : n i) : Module.End R V := E (coords W) ρ i k l

/-- The coefficients of the operator `f` generate the unit ideal. -/
def Unimodular (f : Module.End R V) : Prop :=
  (1 : R) ∈ Submodule.span R {r | ∃ (φ : V →ₗ[R] R) (v : V), φ (f v) = r}

omit [Fintype ι] in
theorem E_mul_same (i : ι) (k l m : n i) : U W ρ i k l * U W ρ i l m = U W ρ i k m :=
  LinearMap.ext fun v => E_E_same (coords W) ρ i k l m v

omit [Fintype ι] in
theorem E_mul_of_ne (i : ι) {l l' : n i} (k m : n i) (h : l ≠ l') :
    U W ρ i k l * U W ρ i l' m = 0 :=
  LinearMap.ext fun v => E_E_of_ne (coords W) ρ i k l l' m h v

omit [Fintype ι] in
theorem E_mul_of_ne_block {i j : ι} (h : i ≠ j) (k l : n i) (k' l' : n j) :
    U W ρ i k l * U W ρ j k' l' = 0 :=
  LinearMap.ext fun v => E_E_of_ne_block (coords W) ρ h k l k' l' v

theorem sum_E_eq_one : ∑ i, ∑ k, U W ρ i k k = 1 :=
  LinearMap.ext fun v => by simpa [LinearMap.sum_apply] using sum_E_diag (coords W) ρ v

/-- `ρ(a)` in the matrix units. -/
theorem rep_eq_sum (a : A) : ρ a = ∑ i, ∑ l, ∑ k, coords W a i k l • U W ρ i k l := by
  refine LinearMap.ext fun v => ?_
  conv_lhs => rw [← sum_E_diag (coords W) ρ v]
  simp only [map_sum, rep_E, LinearMap.sum_apply, LinearMap.smul_apply]

/-- `∑_c E_{cb} y E_{bc}`. -/
noncomputable def spread (i : ι) (y : Module.End R V) : Module.End R V :=
  ∑ c, U W ρ i c (b i) * y * U W ρ i (b i) c

omit [Fintype ι] in
theorem spread_mul_E (i : ι) (y : Module.End R V) (l m : n i) :
    spread W ρ b i y * U W ρ i l m = U W ρ i l (b i) * y * U W ρ i (b i) m := by
  rw [spread, sum_mul, sum_eq_single l]
  · rw [mul_assoc, E_mul_same]
  · intro c _ hc
    rw [mul_assoc, E_mul_of_ne W ρ i _ _ hc, mul_zero]
  · exact fun h => absurd (mem_univ _) h

omit [Fintype ι] in
theorem E_mul_spread (i : ι) (y : Module.End R V) (k l : n i) :
    U W ρ i k l * spread W ρ b i y = U W ρ i k (b i) * y * U W ρ i (b i) l := by
  rw [spread, mul_sum, sum_eq_single l]
  · rw [← mul_assoc, ← mul_assoc, E_mul_same]
  · intro c _ hc
    rw [← mul_assoc, ← mul_assoc, E_mul_of_ne W ρ i _ _ (Ne.symm hc), zero_mul, zero_mul]
  · exact fun h => absurd (mem_univ _) h

/-- `∑_c E_{cb} y E_{bc}` commutes with `A`. -/
theorem spread_mem (i : ι) (y : Module.End R V) :
    spread W ρ b i y ∈ Subalgebra.centralizer R (Set.range ρ) := by
  rw [Subalgebra.mem_centralizer_iff]
  rintro _ ⟨a, rfl⟩
  rw [rep_eq_sum W ρ a, sum_mul, mul_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [sum_mul, mul_sum]
  refine sum_congr rfl fun l _ => ?_
  rw [sum_mul, mul_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [smul_mul_assoc, mul_smul_comm]
  congr 1
  by_cases h : j = i
  · subst h
    rw [E_mul_spread, spread_mul_E]
  · rw [spread, mul_sum, sum_mul]
    rw [sum_eq_zero fun c _ => by rw [← mul_assoc, ← mul_assoc, E_mul_of_ne_block W ρ h, zero_mul, zero_mul],
      sum_eq_zero fun c _ => by rw [mul_assoc, E_mul_of_ne_block W ρ (Ne.symm h), mul_zero]]

/-- The projection `y ↦ ∑_i ∑_c E^i_{cb} y E^i_{bc}` of `End_R(V)` onto the centraliser of `A`. -/
noncomputable def average : Module.End R V →ₗ[R] Module.End R V where
  toFun y := ∑ i, spread W ρ b i y
  map_add' y z := by simp only [spread, mul_add, add_mul, sum_add_distrib]
  map_smul' r y := by simp only [spread, mul_smul_comm, smul_mul_assoc, smul_sum, RingHom.id_apply]

theorem average_of_mem {y : Module.End R V} (hy : y ∈ Subalgebra.centralizer R (Set.range ρ)) :
    average W ρ b y = y := by
  change ∑ i, spread W ρ b i y = y
  conv_rhs => rw [← mul_one y, ← sum_E_eq_one W ρ, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [spread, mul_sum]
  refine sum_congr rfl fun c _ => ?_
  have h : U W ρ i c (b i) * y = y * U W ρ i c (b i) :=
    (Subalgebra.mem_centralizer_iff R).1 hy _ ⟨_, rfl⟩
  rw [h, mul_assoc, E_mul_same]

theorem range_average :
    LinearMap.range (average W ρ b) = Subalgebra.toSubmodule (Subalgebra.centralizer R (Set.range ρ)) := by
  refine le_antisymm ?_ fun y hy => ⟨y, average_of_mem W ρ b hy⟩
  rintro _ ⟨y, rfl⟩
  exact Subalgebra.sum_mem _ fun i _ => spread_mem W ρ b i y

omit [Fintype ι] in
/-- The element of `A` that is a coordinate projection in one block acts by the diagonal unit. -/
theorem U_diag_eq {a : A} {i : ι} {k : n i}
    (h : W a = Pi.single i (LinearMap.single R (fun _ => R) k ∘ₗ LinearMap.proj k)) :
    U W ρ i k k = ρ a := by
  rw [U, E, unitA, show a = (coords W).symm ((coords W) a) from ((coords W).symm_apply_apply a).symm]
  congr 2
  funext j
  change _ = LinearMap.toMatrixAlgEquiv' (W a j)
  rw [h]
  by_cases hj : j = i
  · subst hj
    rw [Pi.single_eq_same, Pi.single_eq_same]
    ext s t
    rw [LinearMap.toMatrixAlgEquiv'_apply, Matrix.single_apply, LinearMap.comp_apply, LinearMap.proj_apply,
      LinearMap.coe_single, Pi.single_apply t (1 : R) k]
    change (if k = s ∧ k = t then (1 : R) else 0) = (Pi.single k (if k = t then (1 : R) else 0) : n j → R) s
    by_cases h1 : k = s
    · subst h1; simp
    · rw [if_neg fun h => h1 h.1, Pi.single_eq_of_ne (Ne.symm h1)]
  · rw [Pi.single_eq_of_ne hj, Pi.single_eq_of_ne hj, map_zero]

section Bicommutant

variable {W ρ b} {x : Module.End R V}
  (hx : x ∈ Subalgebra.centralizer R
    (Subalgebra.centralizer R (Set.range ρ) : Set (Module.End R V)))

include hx

theorem comm_spread (i : ι) (y : Module.End R V) :
    spread W ρ b i y * x = x * spread W ρ b i y :=
  (Subalgebra.mem_centralizer_iff R).1 hx _ (spread_mem W ρ b i y)

theorem corner_comm (i : ι) (k l : n i) (y : Module.End R V) :
    U W ρ i (b i) k * x * U W ρ i l (b i) * y * U W ρ i (b i) (b i)
      = U W ρ i (b i) (b i) * y * (U W ρ i (b i) k * x * U W ρ i l (b i)) := by
  have h := comm_spread (W := W) (b := b) hx i y
  calc _ = U W ρ i (b i) k * x * (U W ρ i l (b i) * y * U W ρ i (b i) (b i)) := by
        simp only [mul_assoc]
    _ = U W ρ i (b i) k * (x * spread W ρ b i y) * U W ρ i l (b i) := by
        rw [← spread_mul_E W ρ b i y l (b i)]; simp only [mul_assoc]
    _ = U W ρ i (b i) k * spread W ρ b i y * (x * U W ρ i l (b i)) := by
        rw [← h]; simp only [mul_assoc]
    _ = _ := by rw [E_mul_spread]; simp only [mul_assoc]

/-- The corners of `x` are scalars. -/
theorem exists_corner (i : ι) (hu : Unimodular (U W ρ i (b i) (b i))) (k l : n i) :
    ∃ a : R, U W ρ i (b i) k * x * U W ρ i l (b i) = a • U W ρ i (b i) (b i) := by
  set z := U W ρ i (b i) k * x * U W ρ i l (b i) with hz
  have hzE : z * U W ρ i (b i) (b i) = z := by rw [hz, mul_assoc, E_mul_same]
  let I : Submodule R R :=
    { carrier := {r | ∃ a : R, r • z = a • U W ρ i (b i) (b i)}
      add_mem' := by
        rintro r s ⟨a, ha⟩ ⟨c, hc⟩
        exact ⟨a + c, by rw [add_smul, add_smul, ha, hc]⟩
      zero_mem' := ⟨0, by rw [zero_smul, zero_smul]⟩
      smul_mem' := by
        rintro s r ⟨a, ha⟩
        exact ⟨s * a, by rw [smul_eq_mul, mul_smul, mul_smul, ha]⟩ }
  have hI : Submodule.span R {r | ∃ (φ : V →ₗ[R] R) (v : V), φ (U W ρ i (b i) (b i) v) = r} ≤ I := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨φ, v, rfl⟩
    refine ⟨φ (z v), LinearMap.ext fun u => ?_⟩
    have h := LinearMap.congr_fun (corner_comm (W := W) (b := b) hx i k l (φ.smulRight u)) v
    simp only [Module.End.mul_apply, LinearMap.smulRight_apply, map_smul, LinearMap.smul_apply] at h
    exact h
  obtain ⟨a, ha⟩ := hI hu
  exact ⟨a, by rwa [one_smul] at ha⟩

include b in
/-- `x` preserves the blocks. -/
theorem E_mul_mul_E_of_ne {i j : ι} (h : i ≠ j) (k : n i) (l : n j) :
    U W ρ i k k * x * U W ρ j l l = 0 := by
  have h1 := comm_spread (W := W) (b := b) hx i 1
  have e : ∀ m : n i, spread W ρ b i 1 * U W ρ i m m = U W ρ i m m := fun m => by
    rw [spread_mul_E, mul_one, E_mul_same]
  have e' : U W ρ i k k * spread W ρ b i 1 = U W ρ i k k := by
    rw [E_mul_spread, mul_one, E_mul_same]
  have e'' : spread W ρ b i 1 * U W ρ j l l = 0 := by
    rw [spread, sum_mul]
    exact sum_eq_zero fun c _ => by rw [mul_assoc, E_mul_of_ne_block W ρ h, mul_zero]
  rw [← e', mul_assoc (U W ρ i k k), h1, ← mul_assoc, mul_assoc _ (spread W ρ b i 1), e'', mul_zero]

end Bicommutant

/-- **The double centraliser theorem** over a commutative ring. -/
theorem centralizer_centralizer_range
    (hu : ∀ i, U W ρ i (b i) (b i) = 0 ∨ Unimodular (U W ρ i (b i) (b i))) :
    Subalgebra.centralizer R (Subalgebra.centralizer R (Set.range ρ) : Set (Module.End R V))
      = ρ.range := by
  refine le_antisymm (fun x hx => ?_) ?_
  · have hE : ∀ i (k l : n i), U W ρ i k l ∈ ρ.range := fun i k l => ⟨_, rfl⟩
    have h1 : x = ∑ i, ∑ k, ∑ l, U W ρ i k k * x * U W ρ i l l := by
      conv_lhs => rw [← one_mul x, ← mul_one (1 * x), ← sum_E_eq_one W ρ, sum_mul, sum_mul]
      refine sum_congr rfl fun i _ => ?_
      rw [sum_mul, sum_mul]
      refine sum_congr rfl fun k _ => ?_
      rw [mul_sum, sum_eq_single i]
      · rw [mul_sum]
      · intro j _ hj
        rw [mul_sum]
        exact sum_eq_zero fun l _ => E_mul_mul_E_of_ne (b := b) hx (Ne.symm hj) k l
      · exact fun h => absurd (mem_univ _) h
    rw [h1]
    refine Subalgebra.sum_mem _ fun i _ => Subalgebra.sum_mem _ fun k _ =>
      Subalgebra.sum_mem _ fun l _ => ?_
    have h2 : U W ρ i k k * x * U W ρ i l l
        = U W ρ i k (b i) * (U W ρ i (b i) k * x * U W ρ i l (b i)) * U W ρ i (b i) l := by
      rw [← E_mul_same W ρ i k (b i) k, ← E_mul_same W ρ i l (b i) l]
      simp only [mul_assoc]
    rw [h2]
    rcases hu i with h0 | hu
    · rw [← E_mul_same W ρ i k (b i) (b i), h0, mul_zero, zero_mul, zero_mul]
      exact zero_mem _
    · obtain ⟨a, ha⟩ := exists_corner (b := b) hx i hu k l
      rw [ha, mul_smul_comm, smul_mul_assoc, E_mul_same, E_mul_same]
      exact Subalgebra.smul_mem _ (hE i k l) a
  · rintro _ ⟨a, rfl⟩
    rw [Subalgebra.mem_centralizer_iff]
    intro g hg
    exact ((Subalgebra.mem_centralizer_iff R).1 hg _ ⟨a, rfl⟩).symm

/-! ### The image -/

variable (L : ι → Prop) (h0 : ∀ i, ¬ L i → U W ρ i (b i) (b i) = 0)
  (h1 : ∀ i, L i → Unimodular (U W ρ i (b i) (b i)))

include h0 h1 in
/-- `ρ(a) = 0` exactly when the components of `a` in the blocks that occur are `0`. -/
theorem rep_eq_zero_iff (a : A) : ρ a = 0 ↔ ∀ i, L i → W a i = 0 := by
  constructor
  · intro h i hi
    refine LinearMap.toMatrixAlgEquiv'.injective ?_
    rw [map_zero]
    ext k l
    have h2 : U W ρ i (b i) k * ρ a * U W ρ i l (b i) = coords W a i k l • U W ρ i (b i) (b i) := by
      refine LinearMap.ext fun v => ?_
      rw [Module.End.mul_apply, Module.End.mul_apply, rep_E, map_sum, sum_eq_single k]
      · rw [map_smul, E_E_same]; rfl
      · intro c _ hc
        rw [map_smul, E_E_of_ne (coords W) ρ i _ _ _ _ (Ne.symm hc), smul_zero]
      · exact fun h => absurd (mem_univ _) h
    rw [h, mul_zero, zero_mul] at h2
    let I : Submodule R R := LinearMap.ker (LinearMap.mulLeft R (coords W a i k l))
    have hI : Submodule.span R {r | ∃ (φ : V →ₗ[R] R) (v : V), φ (U W ρ i (b i) (b i) v) = r} ≤ I := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨φ, v, rfl⟩
      have h3 := congrArg φ (LinearMap.congr_fun h2 v)
      rw [LinearMap.zero_apply, map_zero, LinearMap.smul_apply, map_smul, smul_eq_mul] at h3
      exact h3.symm
    have h4 : coords W a i k l * 1 = 0 := hI (h1 i hi)
    rwa [mul_one] at h4
  · intro h
    rw [rep_eq_sum W ρ a]
    refine sum_eq_zero fun i _ => sum_eq_zero fun l _ => sum_eq_zero fun k _ => ?_
    by_cases hi : L i
    · have h2 : coords W a i k l = 0 := by
        change LinearMap.toMatrixAlgEquiv' (W a i) k l = 0
        rw [h i hi, map_zero]; rfl
      rw [h2, zero_smul]
    · rw [← E_mul_same W ρ i k (b i) l, ← E_mul_same W ρ i k (b i) (b i), h0 i hi, mul_zero, zero_mul,
        smul_zero]

/-- The components of an element in the blocks of `L`. -/
def blocksOn : A →ₗ[R] ∀ i : {i // L i}, Module.End R (n i → R) :=
  LinearMap.pi fun i => LinearMap.proj i.1 ∘ₗ W.toLinearMap

omit [Fintype ι] [DecidableEq ι] [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)] in
theorem blocksOn_surjective [DecidablePred L] : Function.Surjective (blocksOn W L) := fun y =>
  ⟨W.symm fun i => if h : L i then y ⟨i, h⟩ else 0, funext fun i => by
    change W (W.symm _) i.1 = _
    rw [AlgEquiv.apply_symm_apply, dif_pos i.2]⟩

/-- **The image `ρ(A)`** is the product of the blocks that occur. -/
noncomputable def rangeEquiv [DecidablePred L] :
    LinearMap.range ρ.toLinearMap ≃ₗ[R] ∀ i : {i // L i}, Module.End R (n i → R) :=
  ρ.toLinearMap.quotKerEquivRange.symm.trans <|
    (Submodule.quotEquivOfEq _ _ (by
      ext a
      rw [LinearMap.mem_ker, LinearMap.mem_ker, AlgHom.toLinearMap_apply,
        rep_eq_zero_iff W ρ b L h0 h1]
      exact ⟨fun h => funext fun i => h i.1 i.2, fun h i hi => congrFun h ⟨i, hi⟩⟩)).trans <|
    (blocksOn W L).quotKerEquivOfSurjective (blocksOn_surjective W L)

include h0 h1 in
theorem free_range [DecidablePred L] : Module.Free R (LinearMap.range ρ.toLinearMap) :=
  Module.Free.of_equiv (rangeEquiv W ρ b L h0 h1).symm

include h0 h1 in
theorem finrank_range [DecidablePred L] [Nontrivial R] :
    Module.finrank R (LinearMap.range ρ.toLinearMap)
      = ∑ i : {i // L i}, Fintype.card (n i) ^ 2 := by
  haveI : StrongRankCondition R := commRing_strongRankCondition R
  rw [(rangeEquiv W ρ b L h0 h1).finrank_eq, Module.finrank_pi_fintype]
  exact sum_congr rfl fun i _ => by rw [Module.finrank_linearMap, Module.finrank_fintype_fun_eq_card, sq]

end Module.SplitIsotypic
