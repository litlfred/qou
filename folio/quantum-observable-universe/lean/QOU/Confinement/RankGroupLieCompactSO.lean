import QOU.Confinement.QuadraticDescentLie
import QOU.Confinement.SkewAdjointRankHyperbolic
import QOU.Confinement.RankGroupLieCharTwo
import Mathlib.Tactic.Module

/-!
# `rank G = rank Lie G` for the compact special orthogonal groups `SO(2m)`

Let `L = K ⊕ K ω` with `ω² = −1` and Galois involution `σ` (`σ ω = −ω`), and let `V` be an
`L`-space with basis `b` indexed by `l ⊕ l` (`uₖ = b (inl k)`, `vₖ = b (inr k)`). The form
`B = b.toDual` is `Σ xᵢ yᵢ`. Coordinatewise conjugation `A ↦ Ā` is a `σ`-semilinear involutive
Lie automorphism of `End_L(V)` preserving `𝔰𝔬(B)`; its fixed points are the compact `𝔰𝔬(2m)` over
`K` (real skew-symmetric matrices, in coordinates).

* `isHyperbolic`: over `L`, `eₖ = (uₖ + ω vₖ)/2`, `fₖ = uₖ − ω vₖ` is a hyperbolic basis for `B`.
* `rank_so`: `rank 𝔰𝔬_K = m`, from `QuadraticDescentLie.rank_fixed` and
  `SkewAdjointRankHyperbolic.rank_eq_card_of_infinite`.
* `soToral`: the Lie algebra of the rotation torus `Σ tₖ Jₖ` (`Jₖ uₖ = vₖ`, `Jₖ vₖ = −uₖ`),
  of dimension `m`.
* `rankGroupEqRankLie_so`: T4 for the compact `SO(2m)`.

Coordinates are read through `Basis.constr` and `Basis.coord`, with no matrices.

Tier: proved.
-/

open Module LieAlgebra TensorProduct
open QOU.Atomicity.QuadraticDescentLie QOU.Atomicity.SkewAdjointRankHyperbolic

namespace QOU.Atomicity.RankGroupLieCompactSO

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

variable {K L : Type u} [Field K] [Field L] [Algebra K L] (σ : L ≃ₐ[K] L)
variable {V : Type u} [AddCommGroup V] [Module L V]
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι L V)

/-- Coordinatewise conjugation in the basis `b`. -/
noncomputable def bar (A : Module.End L V) : Module.End L V :=
  b.constr L fun j => ∑ i, σ (b.coord i (A (b j))) • b i

theorem coord_bar (A : Module.End L V) (i j : ι) :
    b.coord i (bar σ b A (b j)) = σ (b.coord i (A (b j))) := by
  simp only [bar, Basis.constr_basis, map_sum, map_smul, Basis.coord_apply, Basis.repr_self,
    smul_eq_mul, Finsupp.single_apply]
  rw [Finset.sum_eq_single i (fun k _ hk => by simp [hk]) (by simp)]
  simp

omit [Fintype ι] [DecidableEq ι] in
theorem ext_coord {A B : Module.End L V} (h : ∀ i j, b.coord i (A (b j)) = b.coord i (B (b j))) :
    A = B :=
  b.ext fun j => b.ext_elem fun i => h i j

/-- Coordinatewise conjugation as a `σ`-semilinear involutive Lie automorphism. -/
noncomputable def barInv (hσ : ∀ z, σ (σ z) = z) : SemilinearInvolution σ (V := V) where
  toFun := bar σ b
  map_add A B := ext_coord b fun i j => by
    simp only [LinearMap.add_apply, map_add, coord_bar]
  map_smul c A := ext_coord b fun i j => by
    simp only [LinearMap.smul_apply, map_smul, coord_bar, smul_eq_mul, map_mul]
  map_lie A B := by
    have hmul : ∀ A B : Module.End L V, bar σ b (A * B) = bar σ b A * bar σ b B := fun A B =>
      ext_coord b fun i j => by
        rw [coord_bar, RankGroupLieCharTwo.coord_mul_basis, RankGroupLieCharTwo.coord_mul_basis,
          map_sum]
        exact Finset.sum_congr rfl fun k _ => by rw [coord_bar, coord_bar, map_mul]
    have hsub : ∀ A B : Module.End L V, bar σ b (A - B) = bar σ b A - bar σ b B := fun A B =>
      ext_coord b fun i j => by
        simp only [LinearMap.sub_apply, map_sub, coord_bar]
    rw [Ring.lie_def, Ring.lie_def, hsub, hmul, hmul]
  invol A := ext_coord b fun i j => by rw [coord_bar, coord_bar, hσ]

/-- The form `Σ xᵢ yᵢ` in the basis `b`. -/
noncomputable abbrev form : LinearMap.BilinForm L V := b.toDual

omit [Fintype ι] in
theorem form_symm (x y : V) : form b y x = form b x y := by
  have : (form b).flip = form b := LinearMap.ext_basis b b fun i j => by
    show b.toDual (b j) (b i) = b.toDual (b i) (b j)
    rw [Basis.toDual_apply_left, Basis.toDual_apply_left,
      Basis.repr_self, Basis.repr_self, Finsupp.single_apply, Finsupp.single_apply]
    by_cases h : i = j
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  exact (LinearMap.congr_fun₂ this x y)

omit [Fintype ι] in
/-- **Skew-adjointness for `Σ xᵢ yᵢ` in coordinates**: `Aⱼᵢ = −Aᵢⱼ`. -/
theorem mem_so_iff (A : Module.End L V) :
    A ∈ skewAdjointLieSubalgebra (form b) ↔ ∀ i j, b.coord j (A (b i)) = -b.coord i (A (b j)) := by
  change A ∈ (form b).skewAdjointSubmodule ↔ _
  rw [LinearMap.mem_skewAdjointSubmodule]
  change (∀ x y, form b (A x) y = form b x ((-A) y)) ↔ _
  constructor
  · intro h i j
    have := h (b i) (b j)
    rwa [LinearMap.neg_apply, map_neg, Basis.toDual_apply_left, Basis.toDual_apply_right] at this
  · intro h x y
    have : (form b).compl₁₂ A LinearMap.id = (form b).compl₂ (-A) :=
      LinearMap.ext_basis b b fun i j => by
        rw [LinearMap.compl₁₂_apply, LinearMap.compl₂_apply, LinearMap.id_apply,
          LinearMap.neg_apply, map_neg, Basis.toDual_apply_left, Basis.toDual_apply_right]
        exact h i j
    exact LinearMap.congr_fun₂ this x y

theorem bar_mem_so (hσ : ∀ z, σ (σ z) = z) (A : Module.End L V)
    (hA : A ∈ skewAdjointLieSubalgebra (form b)) :
    (barInv σ b hσ).toFun A ∈ skewAdjointLieSubalgebra (form b) := by
  rw [mem_so_iff] at hA ⊢
  intro i j
  change b.coord j (bar σ b A (b i)) = -b.coord i (bar σ b A (b j))
  rw [coord_bar, coord_bar, hA, map_neg]

omit [Fintype ι] in
theorem form_nondegenerate : (form b).Nondegenerate := by
  refine ⟨fun x hx => b.ext_elem fun i => ?_, fun x hx => b.ext_elem fun i => ?_⟩
  · rw [map_zero, Finsupp.zero_apply, ← Basis.toDual_apply_left]
    exact hx (b i)
  · rw [map_zero, Finsupp.zero_apply, ← Basis.toDual_apply_right]
    exact hx (b i)


section Generic

variable (hσ : ∀ z, σ (σ z) = z)

theorem bar_mul (A B : Module.End L V) : bar σ b (A * B) = bar σ b A * bar σ b B :=
  ext_coord b fun i j => by
    rw [coord_bar, RankGroupLieCharTwo.coord_mul_basis, RankGroupLieCharTwo.coord_mul_basis,
      map_sum]
    exact Finset.sum_congr rfl fun k _ => by rw [coord_bar, coord_bar, map_mul]

theorem bar_one : bar σ b (1 : Module.End L V) = 1 :=
  ext_coord b fun i j => by
    rw [coord_bar]
    simp only [Module.End.one_apply, Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]
    split_ifs <;> simp

/-- **The compact orthogonal group**: real units preserving `Σ xᵢ yᵢ`, of determinant `1`. -/
def SOc : Subgroup (Module.End L V)ˣ where
  carrier := {u | bar σ b (u : Module.End L V) = u ∧
    (∀ x y, form b ((u : Module.End L V) x) ((u : Module.End L V) y) = form b x y) ∧
    LinearMap.det (u : Module.End L V) = 1}
  one_mem' := ⟨by simpa using bar_one σ b, fun x y => rfl, by simp⟩
  mul_mem' := by
    rintro u v ⟨hu, fu, du⟩ ⟨hv, fv, dv⟩
    refine ⟨?_, fun x y => ?_, by simp [du, dv]⟩
    · simp only [Units.val_mul, bar_mul, hu, hv]
    · simp only [Units.val_mul, Module.End.mul_apply, fu, fv]
  inv_mem' := by
    rintro u ⟨hu, fu, du⟩
    have hb : bar σ b ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) * u = 1 := by
      rw [← hu, ← bar_mul, Units.inv_mul, bar_one]
    refine ⟨?_, fun x y => ?_, ?_⟩
    · calc bar σ b ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V)
          = bar σ b ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) * (u * u⁻¹ : (Module.End L V)ˣ) := by
            simp
        _ = ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) := by
            rw [Units.val_mul, ← mul_assoc, hb, one_mul]
    · have := fu (((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) x)
        (((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) y)
      rw [← Module.End.mul_apply, ← Module.End.mul_apply, Units.mul_inv, Module.End.one_apply,
        Module.End.one_apply] at this
      exact this.symm
    · have := map_mul LinearMap.det (u : Module.End L V)
        ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V)
      rw [Units.mul_inv, map_one, du, one_mul] at this
      exact this.symm

variable [Module K V] [IsScalarTower K L V]

/-- **The compact `𝔰𝔬` over `K`**: real skew-symmetric endomorphisms. -/
noncomputable abbrev so : LieSubalgebra K (Module.End L V) :=
  fixed (barInv σ b hσ) (skewAdjointLieSubalgebra (form b))

end Generic

section Hyperbolic

variable {l : Type*} [Fintype l] [DecidableEq l] (c : Basis (l ⊕ l) L V) (ω : L)

/-- `uₖ ↦ (uₖ + ω vₖ)/2`, `vₖ ↦ uₖ − ω vₖ`. -/
noncomputable def toHyp : Module.End L V :=
  c.constr L (Sum.elim (fun k => (2⁻¹ : L) • (c (.inl k) + ω • c (.inr k)))
    (fun k => c (.inl k) - ω • c (.inr k)))

/-- The inverse of `toHyp`. -/
noncomputable def ofHyp : Module.End L V :=
  c.constr L (Sum.elim (fun k => c (.inl k) + (2⁻¹ : L) • c (.inr k))
    (fun k => -ω • (c (.inl k) - (2⁻¹ : L) • c (.inr k))))

variable (hω2 : ω * ω = -1) (h2 : (2 : L) ≠ 0)
include hω2 h2

omit [Fintype l] [DecidableEq l] in
theorem toHyp_ofHyp : toHyp c ω * ofHyp c ω = 1 := by
  refine c.ext fun i => ?_
  rcases i with k | k
  · simp only [Module.End.mul_apply, ofHyp, toHyp, Basis.constr_basis, Sum.elim_inl, map_add,
      map_smul, Sum.elim_inr, Module.End.one_apply]
    linear_combination (norm := module) (inv_mul_cancel₀ h2) • c (.inl k)
  · simp only [Module.End.mul_apply, ofHyp, toHyp, Basis.constr_basis, Sum.elim_inl,
      map_smul, map_sub, map_neg, Sum.elim_inr, Module.End.one_apply, neg_smul]
    linear_combination (norm := module)
      ((-1 : L) * hω2 + (-(ω * ω)) * (inv_mul_cancel₀ h2)) • c (.inr k)

omit [Fintype l] [DecidableEq l] in
theorem ofHyp_toHyp : ofHyp c ω * toHyp c ω = 1 := by
  refine c.ext fun i => ?_
  rcases i with k | k
  · simp only [Module.End.mul_apply, ofHyp, toHyp, Basis.constr_basis, Sum.elim_inl, map_add,
      map_smul, Sum.elim_inr, Module.End.one_apply, neg_smul]
    linear_combination (norm := module)
      ((-(2⁻¹ : L)) * hω2 + inv_mul_cancel₀ h2) • c (.inl k) + ((2⁻¹ * 2⁻¹ : L) * hω2) • c (.inr k)
  · simp only [Module.End.mul_apply, ofHyp, toHyp, Basis.constr_basis, Sum.elim_inl,
      map_smul, map_sub, Sum.elim_inr, Module.End.one_apply, neg_smul]
    linear_combination (norm := module)
      hω2 • c (.inl k) + ((-(2⁻¹ : L)) * hω2 + inv_mul_cancel₀ h2) • c (.inr k)

/-- **The hyperbolic basis** `eₖ = (uₖ + ω vₖ)/2`, `fₖ = uₖ − ω vₖ`. -/
noncomputable def hypBasis : Basis (l ⊕ l) L V :=
  c.map (LinearEquiv.ofLinear (toHyp c ω) (ofHyp c ω) (toHyp_ofHyp c ω hω2 h2)
    (ofHyp_toHyp c ω hω2 h2))

omit hω2 h2 in
theorem toHyp_basis (i : l ⊕ l) : toHyp c ω (c i) = Sum.elim
    (fun k => (2⁻¹ : L) • (c (.inl k) + ω • c (.inr k))) (fun k => c (.inl k) - ω • c (.inr k)) i := by
  simp [toHyp]

omit [Fintype l] [DecidableEq l] in
theorem hypBasis_apply (i : l ⊕ l) : hypBasis c ω hω2 h2 i = toHyp c ω (c i) := by
  simp [hypBasis]

theorem isHyperbolic : IsHyperbolic (form c) 1 (hypBasis c ω hω2 h2) := by
  have hB : ∀ i j, form c (c i) (c j) = if i = j then 1 else 0 := fun i j => by
    show c.toDual (c i) (c j) = _
    rw [Basis.toDual_apply]
  refine ⟨fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_⟩ <;>
  · simp only [hypBasis_apply, toHyp_basis, Sum.elim_inl, Sum.elim_inr, map_add, map_sub, map_smul,
      LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, hB, Sum.inl.injEq,
      Sum.inr.injEq, reduceCtorEq, if_false, smul_eq_mul]
    by_cases hij : i = j
    · simp only [hij, if_true]
      first
      | linear_combination (2⁻¹ : L) * hω2
      | linear_combination (-(2⁻¹ : L)) * hω2 + inv_mul_cancel₀ h2
      | linear_combination (2⁻¹ : L) * 2⁻¹ * hω2
      | linear_combination hω2
    · simp [hij]


/-- **`rank 𝔰𝔬(B_L) = m`** over `L`. -/
theorem rank_soL [Module.Finite L V] [Infinite L] :
    rank L (skewAdjointLieSubalgebra (form c)) = Fintype.card l :=
  rank_eq_card_of_infinite h2 (form_nondegenerate c) (isHyperbolic c ω hω2 h2) (by norm_num)
    (fun x y => by rw [one_mul, form_symm])


end Hyperbolic


section Compact

variable [Module K V] [IsScalarTower K L V]
variable {l : Type*} [Fintype l] [DecidableEq l] (c : Basis (l ⊕ l) L V) (hσ : ∀ z, σ (σ z) = z)
  (ω : L) (hω : σ ω = -ω) (hω2 : ω * ω = -1) (h2 : (2 : L) ≠ 0)
  (hspan : ∀ z : L, ∃ p q : K, z = algebraMap K L p + algebraMap K L q * ω)

include hω hω2 h2 hspan in
/-- **`rank 𝔰𝔬(2m) = m`** for the compact form. -/
theorem rank_so [Infinite K] [Module.Finite K L] [Module.Finite L V] :
    rank K (so σ c hσ) = Fintype.card l := by
  haveI : Infinite L := Infinite.of_injective _ (algebraMap K L).injective
  have hω0 : ω ≠ 0 := by
    rintro rfl
    rw [zero_mul] at hω2
    exact one_ne_zero (neg_eq_zero.mp hω2.symm)
  rw [rank_fixed (barInv σ c hσ) _ ω hω hspan (bar_mem_so σ c hσ) hω0 h2]
  exact rank_soL c ω hω2 h2

/-- The rotation vector field `t ↦ Σ tₖ Jₖ` on the basis: `uₖ ↦ tₖ vₖ`, `vₖ ↦ −tₖ uₖ`. -/
noncomputable def rotVec : (l → K) →ₗ[K] (l ⊕ l → V) where
  toFun t := Sum.elim (fun k => algebraMap K L (t k) • c (.inr k))
    (fun k => -(algebraMap K L (t k) • c (.inl k)))
  map_add' t s := by
    funext i; rcases i with k | k <;> simp [add_smul]; abel
  map_smul' a t := by
    funext i; rcases i with k | k <;> simp [mul_smul, smul_neg]

/-- `t ↦ Σ tₖ Jₖ`, the Lie algebra of the rotation torus. -/
noncomputable def rotLin : (l → K) →ₗ[K] Module.End L V :=
  ((c.constr L : (l ⊕ l → V) ≃ₗ[L] Module.End L V).toLinearMap.restrictScalars K) ∘ₗ rotVec c

theorem rotLin_basis (t : l → K) (i : l ⊕ l) : rotLin c t (c i) = rotVec c t i := by
  simp [rotLin]

theorem rotLin_injective : Function.Injective (rotLin c (K := K)) := by
  intro t s h
  funext k
  have := congrArg (fun A : Module.End L V => c.coord (.inr k) (A (c (.inl k)))) h
  simp only [rotLin_basis, rotVec, LinearMap.coe_mk, AddHom.coe_mk, Sum.elim_inl, map_smul,
    Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one] at this
  exact (algebraMap K L).injective this

/-- **The Lie algebra of the rotation torus** of `SO(2m)`. -/
noncomputable def soToral : Submodule K (Module.End L V) := LinearMap.range (rotLin c (K := K))

theorem finrank_soToral : finrank K (soToral c (K := K)) = Fintype.card l := by
  rw [soToral, LinearMap.finrank_range_of_inj (rotLin_injective c), Module.finrank_fintype_fun_eq_card]

/-- Rank datum of `SO(2m)`: the dimension of the Lie algebra of the rotation torus. -/
noncomputable def soGroupRank : AlgebraicGroupRank (SOc σ c) := ⟨finrank K (soToral c (K := K))⟩

include hω hω2 h2 hspan in
/-- **T4 for the compact `SO(2m)`** (infinite `K`, `2 ≠ 0`, `ω² = −1`). -/
theorem rankGroupEqRankLie_so [Infinite K] [Module.Finite K L] [Module.Finite L V] :
    @RankGroupEqRankLie K (so σ c hσ) (SOc σ c) _ _ _ _ _ _ (soGroupRank σ c) := by
  refine @RankGroupEqRankLie.mk K (so σ c hσ) (SOc σ c) _ _ _ _ _ _ (soGroupRank σ c) ?_
  change finrank K (soToral c (K := K)) = _
  rw [finrank_soToral, rank_so σ c hσ ω hω hω2 h2 hspan]


end Compact


end QOU.Atomicity.RankGroupLieCompactSO
