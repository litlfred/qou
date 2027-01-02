import QOU.Confinement.RankGroupLieCompactSO

/-!
# `rank G = rank Lie G` for the compact symplectic groups `Sp(m)`

Let `L = K ⊕ K ω` with `ω² = −1` and Galois involution `σ`, and let `V` be an `L`-space with
basis `c` indexed by `l ⊕ l` (`eₖ = c (inl k)`, `fₖ = c (inr k)`). Let `J` be the real map
`eₖ ↦ fₖ`, `fₖ ↦ −eₖ` and `B x y = Σ (J x)ᵢ yᵢ` the standard symplectic form, for which `c` is
already hyperbolic. The map `θ A = −J Ā J` (coordinatewise conjugation `Ā`, `J² = −1`) is a
`σ`-semilinear involutive Lie automorphism of `End_L(V)` preserving `𝔰𝔭(B)`; its fixed points are
the compact `𝔰𝔭(m) = 𝔲(m, ℍ)` over `K`.

* `rank_sp`: `rank 𝔰𝔭(m) = m`, from `QuadraticDescentLie.rank_fixed` and
  `SkewAdjointRankHyperbolic.rank_eq_card_of_infinite` (with `c = −1`).
* `spToral`: the Lie algebra of the torus `eₖ ↦ ω tₖ eₖ`, `fₖ ↦ −ω tₖ fₖ`, of dimension `m`.
* `rankGroupEqRankLie_sp`: T4 for the compact `Sp(m)`.

Coordinates are read through `Basis.constr` and `Basis.coord`, with no matrices.

Tier: proved.
-/

open Module LieAlgebra
open QOU.Atomicity.QuadraticDescentLie QOU.Atomicity.SkewAdjointRankHyperbolic
  QOU.Atomicity.RankGroupLieCompactSO

namespace QOU.Atomicity.RankGroupLieCompactSp

universe u

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {K L : Type u} [Field K] [Field L] [Algebra K L] (σ : L ≃ₐ[K] L)
variable {V : Type u} [AddCommGroup V] [Module L V]
variable {l : Type*} [Fintype l] [DecidableEq l] (c : Basis (l ⊕ l) L V)

section Form

/-- The real complex structure `eₖ ↦ fₖ`, `fₖ ↦ −eₖ`. -/
noncomputable def J : Module.End L V :=
  c.constr L (Sum.elim (fun k => c (.inr k)) (fun k => -c (.inl k)))

omit [Fintype l] [DecidableEq l] in
theorem J_inl (k : l) : J c (c (.inl k)) = c (.inr k) := by simp [J]

omit [Fintype l] [DecidableEq l] in
theorem J_inr (k : l) : J c (c (.inr k)) = -c (.inl k) := by simp [J]

omit [Fintype l] [DecidableEq l] in
theorem J_mul_J : J c * J c = -1 :=
  c.ext fun i => by rcases i with k | k <;> simp [J_inl, J_inr]

omit [Fintype l] [DecidableEq l] in
theorem J_J (x : V) : J c (J c x) = -x := by
  have := congrArg (fun A : Module.End L V => A x) (J_mul_J c)
  simpa using this

omit [Fintype l] in
theorem form_J_J (x y : V) : form c (J c x) (J c y) = form c x y := by
  have : (form c).compl₁₂ (J c) (J c) = form c := LinearMap.ext_basis c c fun i j => by
    rw [LinearMap.compl₁₂_apply]
    rcases i with i | i <;> rcases j with j | j <;>
      simp [J_inl, J_inr, form, Basis.toDual_apply]
  exact LinearMap.congr_fun₂ this x y

theorem bar_J : bar σ c (J c) = J c :=
  ext_coord c fun i j => by
    rw [coord_bar]
    rcases j with k | k <;>
      simp only [J_inl, J_inr, Basis.coord_apply, map_neg, Basis.repr_self,
        Finsupp.single_apply] <;>
      split_ifs <;> simp

/-- The standard symplectic form `B x y = Σ (J x)ᵢ yᵢ`. -/
noncomputable def Bsp : LinearMap.BilinForm L V := form c ∘ₗ J c

omit [Fintype l] in
theorem Bsp_apply (x y : V) : Bsp c x y = form c (J c x) y := rfl

omit [Fintype l] in
theorem Bsp_skew (x y : V) : Bsp c y x = -1 * Bsp c x y := by
  rw [Bsp_apply, Bsp_apply, ← form_J_J c (J c y) x, J_J, map_neg, LinearMap.neg_apply, form_symm,
    neg_one_mul]

omit [Fintype l] in
theorem Bsp_nondegenerate : (Bsp c).Nondegenerate := by
  have hl : (Bsp c).SeparatingLeft := by
    intro x hx
    have h0 : J c x = 0 := (form_nondegenerate c).1 _ fun y => hx y
    have := J_J c x
    rw [h0, map_zero] at this
    exact neg_eq_zero.mp this.symm
  exact ⟨hl, fun x hx => hl x fun y => by rw [Bsp_skew, hx, mul_zero]⟩

omit [Fintype l] in
theorem isHyperbolic : IsHyperbolic (Bsp c) (-1) c := by
  refine ⟨fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_⟩ <;>
    by_cases hij : i = j <;> simp [Bsp_apply, J_inl, J_inr, form, Basis.toDual_apply, hij]

/-- **`rank 𝔰𝔭(B_L) = m`** over `L`. -/
theorem rank_spL [Module.Finite L V] [Infinite L] (h2 : (2 : L) ≠ 0) :
    rank L (skewAdjointLieSubalgebra (Bsp c)) = Fintype.card l :=
  rank_eq_card_of_infinite h2 (Bsp_nondegenerate c) (isHyperbolic c) (by norm_num) (Bsp_skew c)

omit [Fintype l] in
theorem mem_sp_iff (A : Module.End L V) :
    A ∈ skewAdjointLieSubalgebra (Bsp c) ↔
      ∀ x y, form c (J c (A x)) y = -form c (J c x) (A y) := by
  change A ∈ (Bsp c).skewAdjointSubmodule ↔ _
  rw [LinearMap.mem_skewAdjointSubmodule]
  change (∀ x y, Bsp c (A x) y = Bsp c x ((-A) y)) ↔ _
  simp only [Bsp_apply, LinearMap.neg_apply, map_neg]

end Form

section Theta

variable (hσ : ∀ z, σ (σ z) = z)

/-- `θ A = −J Ā J`. -/
noncomputable def theta (A : Module.End L V) : Module.End L V := -(J c * bar σ c A * J c)

include hσ in
theorem bar_add (A B : Module.End L V) : bar σ c (A + B) = bar σ c A + bar σ c B :=
  (barInv σ c hσ).map_add A B

include hσ in
theorem bar_smul (z : L) (A : Module.End L V) : bar σ c (z • A) = σ z • bar σ c A :=
  (barInv σ c hσ).map_smul z A

include hσ in
theorem bar_neg (A : Module.End L V) : bar σ c (-A) = -bar σ c A :=
  (barInv σ c hσ).map_neg A

include hσ in
theorem bar_bar (A : Module.End L V) : bar σ c (bar σ c A) = A :=
  (barInv σ c hσ).invol A

omit [Fintype l] [DecidableEq l] in
theorem J_sandwich (X Y : Module.End L V) :
    (J c * X * J c) * (J c * Y * J c) = -(J c * (X * Y) * J c) := by
  calc (J c * X * J c) * (J c * Y * J c) = J c * X * (J c * J c) * Y * J c := by noncomm_ring
    _ = -(J c * (X * Y) * J c) := by rw [J_mul_J]; noncomm_ring

/-- `θ` as a `σ`-semilinear involutive Lie automorphism. -/
noncomputable def thetaInv : SemilinearInvolution σ (V := V) where
  toFun := theta σ c
  map_add A B := by simp only [theta, bar_add σ c hσ, mul_add, add_mul, neg_add]
  map_smul z A := by
    simp only [theta, bar_smul σ c hσ, mul_smul_comm, smul_mul_assoc, smul_neg]
  map_lie A B := by
    have hsub : bar σ c (A * B - B * A) = bar σ c A * bar σ c B - bar σ c B * bar σ c A := by
      rw [sub_eq_add_neg, bar_add σ c hσ, bar_neg σ c hσ, bar_mul, bar_mul, ← sub_eq_add_neg]
    simp only [theta, Ring.lie_def, hsub, neg_mul_neg, J_sandwich]
    noncomm_ring
  invol A := by
    simp only [theta, bar_neg σ c hσ, bar_mul, bar_J, bar_bar σ c hσ]
    calc -(J c * -(J c * A * J c) * J c) = (J c * J c) * A * (J c * J c) := by noncomm_ring
      _ = A := by rw [J_mul_J]; simp

theorem J_theta (A : Module.End L V) (v : V) :
    J c (theta σ c A v) = bar σ c (A * J c) v := by
  simp only [theta, LinearMap.neg_apply, map_neg, Module.End.mul_apply, bar_mul, bar_J, J_J,
    neg_neg]

theorem theta_apply (A : Module.End L V) (v : V) :
    theta σ c A v = -J c (bar σ c (A * J c) v) := by
  rw [← J_theta, J_J, neg_neg]

theorem form_bar_left (X : Module.End L V) (i j : l ⊕ l) :
    form c (bar σ c X (c i)) (c j) = σ (form c (X (c i)) (c j)) := by
  rw [Basis.toDual_apply_left, Basis.toDual_apply_left, ← Basis.coord_apply, ← Basis.coord_apply,
    coord_bar]

theorem form_bar_right (X : Module.End L V) (i j : l ⊕ l) :
    form c (c i) (bar σ c X (c j)) = σ (form c (c i) (X (c j))) := by
  rw [Basis.toDual_apply_right, Basis.toDual_apply_right, ← Basis.coord_apply,
    ← Basis.coord_apply, coord_bar]

theorem theta_mem_sp (A : Module.End L V) (hA : A ∈ skewAdjointLieSubalgebra (Bsp c)) :
    (thetaInv σ c hσ).toFun A ∈ skewAdjointLieSubalgebra (Bsp c) := by
  change theta σ c A ∈ _
  rw [mem_sp_iff] at hA ⊢
  have key : ∀ x y, form c (A (J c x)) y = form c x (A (J c y)) := by
    intro x y
    rw [← form_J_J c (A (J c x)) y, hA, J_J, map_neg, LinearMap.neg_apply, neg_neg]
  have : (form c).compl₁₂ (J c * theta σ c A) LinearMap.id =
      -((form c).compl₁₂ (J c) (theta σ c A)) :=
    LinearMap.ext_basis c c fun i j => by
      simp only [LinearMap.compl₁₂_apply, LinearMap.neg_apply, Module.End.mul_apply,
        LinearMap.id_apply, J_theta]
      rw [theta_apply, map_neg, neg_neg, form_J_J, form_bar_left, form_bar_right]
      exact congrArg σ (key (c i) (c j))
  intro x y
  have := LinearMap.congr_fun₂ this x y
  simpa only [LinearMap.compl₁₂_apply, LinearMap.neg_apply, Module.End.mul_apply,
    LinearMap.id_apply] using this

variable [Module K V] [IsScalarTower K L V]

/-- **The compact `𝔰𝔭(m)` over `K`**: `A ∈ 𝔰𝔭(B)` with `J Ā = A J`. -/
noncomputable abbrev sp : LieSubalgebra K (Module.End L V) :=
  fixed (thetaInv σ c hσ) (skewAdjointLieSubalgebra (Bsp c))

variable (ω : L) (hω : σ ω = -ω) (hω2 : ω * ω = -1) (h2 : (2 : L) ≠ 0)
  (hspan : ∀ z : L, ∃ p q : K, z = algebraMap K L p + algebraMap K L q * ω)

omit [Module K V] [IsScalarTower K L V] in
include hω2 in
theorem omega_ne_zero : ω ≠ 0 := by
  rintro rfl
  rw [zero_mul] at hω2
  exact one_ne_zero (neg_eq_zero.mp hω2.symm)

include hω hω2 h2 hspan in
/-- **`rank 𝔰𝔭(m) = m`** for the compact form. -/
theorem rank_sp [Infinite K] [Module.Finite K L] [Module.Finite L V] :
    rank K (sp σ c hσ) = Fintype.card l := by
  haveI : Infinite L := Infinite.of_injective _ (algebraMap K L).injective
  rw [rank_fixed (thetaInv σ c hσ) _ ω hω hspan (theta_mem_sp σ c hσ)
    (omega_ne_zero ω hω2) h2]
  exact rank_spL c h2

/-- The torus vector field: `eₖ ↦ ω tₖ eₖ`, `fₖ ↦ −ω tₖ fₖ`. -/
noncomputable def rotVec : (l → K) →ₗ[K] (l ⊕ l → V) where
  toFun t := Sum.elim (fun k => (algebraMap K L (t k) * ω) • c (.inl k))
    (fun k => -((algebraMap K L (t k) * ω) • c (.inr k)))
  map_add' t s := by
    funext i; rcases i with k | k <;> simp [add_mul, add_smul]; abel
  map_smul' a t := by
    funext i; rcases i with k | k <;> simp [mul_assoc, mul_smul, smul_neg]

/-- `t ↦ diag(ω t, −ω t)`, the Lie algebra of the maximal torus of `Sp(m)`. -/
noncomputable def rotLin : (l → K) →ₗ[K] Module.End L V :=
  ((c.constr L : (l ⊕ l → V) ≃ₗ[L] Module.End L V).toLinearMap.restrictScalars K) ∘ₗ
    rotVec c ω

theorem rotLin_basis (t : l → K) (i : l ⊕ l) : rotLin c ω t (c i) = rotVec c ω t i := by
  simp [rotLin]

include hω2 in
theorem rotLin_injective : Function.Injective (rotLin c ω (K := K)) := by
  intro t s h
  funext k
  have := congrArg (fun A : Module.End L V => c.coord (.inl k) (A (c (.inl k)))) h
  simp only [rotLin_basis, rotVec, LinearMap.coe_mk, AddHom.coe_mk, Sum.elim_inl, map_smul,
    Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one] at this
  exact (algebraMap K L).injective (mul_right_cancel₀ (omega_ne_zero ω hω2) this)

/-- **The Lie algebra of the maximal torus** of `Sp(m)`. -/
noncomputable def spToral : Submodule K (Module.End L V) := LinearMap.range (rotLin c ω (K := K))

include hω2 in
theorem finrank_spToral : finrank K (spToral c ω (K := K)) = Fintype.card l := by
  rw [spToral, LinearMap.finrank_range_of_inj (rotLin_injective c ω hω2),
    Module.finrank_fintype_fun_eq_card]

omit [Module K V] [IsScalarTower K L V] in
/-- **The compact `Sp(m)`**: units preserving `B` with `J ū = u J`. -/
def SpC : Subgroup (Module.End L V)ˣ where
  carrier := {u | J c * (u : Module.End L V) = bar σ c u * J c ∧
    ∀ x y, Bsp c ((u : Module.End L V) x) ((u : Module.End L V) y) = Bsp c x y}
  one_mem' := ⟨by simp [bar_one], fun x y => rfl⟩
  mul_mem' := by
    rintro u v ⟨hu, fu⟩ ⟨hv, fv⟩
    refine ⟨?_, fun x y => ?_⟩
    · rw [Units.val_mul, bar_mul]
      calc J c * (↑u * ↑v) = (J c * u) * v := (mul_assoc _ _ _).symm
        _ = (bar σ c u * J c) * v := by rw [hu]
        _ = bar σ c u * (J c * v) := mul_assoc _ _ _
        _ = bar σ c u * (bar σ c v * J c) := by rw [hv]
        _ = bar σ c u * bar σ c v * J c := (mul_assoc _ _ _).symm
    · simp only [Units.val_mul, Module.End.mul_apply, fu, fv]
  inv_mem' := by
    rintro u ⟨hu, fu⟩
    have hb : bar σ c ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) * bar σ c u = 1 := by
      rw [← bar_mul, Units.inv_mul, bar_one]
    refine ⟨?_, fun x y => ?_⟩
    · symm
      calc bar σ c ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) * J c
          = bar σ c ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) * J c *
              ((u * u⁻¹ : (Module.End L V)ˣ) : Module.End L V) := by simp
        _ = bar σ c ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) * (J c * u) *
              ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) := by
            rw [Units.val_mul]; noncomm_ring
        _ = (bar σ c ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) * bar σ c u) * J c *
              ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) := by rw [hu]; noncomm_ring
        _ = J c * ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) := by rw [hb, one_mul]
    · have := fu (((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) x)
        (((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) y)
      rw [← Module.End.mul_apply, ← Module.End.mul_apply, Units.mul_inv, Module.End.one_apply,
        Module.End.one_apply] at this
      exact this.symm

/-- Rank datum of `Sp(m)`: the dimension of the Lie algebra of the maximal torus. -/
noncomputable def spGroupRank : AlgebraicGroupRank (SpC σ c) :=
  ⟨finrank K (spToral c ω (K := K))⟩

include hω hω2 h2 hspan in
/-- **T4 for the compact `Sp(m)`** (infinite `K`, `2 ≠ 0`, `ω² = −1`). -/
theorem rankGroupEqRankLie_sp [Infinite K] [Module.Finite K L] [Module.Finite L V] :
    @RankGroupEqRankLie K (sp σ c hσ) (SpC σ c) _ _ _ _ _ _ (spGroupRank σ c ω) := by
  refine @RankGroupEqRankLie.mk K (sp σ c hσ) (SpC σ c) _ _ _ _ _ _ (spGroupRank σ c ω) ?_
  change finrank K (spToral c ω (K := K)) = _
  rw [finrank_spToral c ω hω2, rank_sp σ c hσ ω hω hω2 h2 hspan]

end Theta

end QOU.Atomicity.RankGroupLieCompactSp
