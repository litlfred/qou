import QOU.Confinement.LieRankEquiv
import MathlibExt.LieRankBaseChange

/-!
# Lie algebras with a semilinear involution: descent along a quadratic extension

Let `L = K ⊕ K ω` be a quadratic extension with Galois involution `σ` (`σ ω = −ω`), and let
`𝔤 ⊆ End_L(V)` be an `L`-Lie subalgebra with a `σ`-semilinear involutive Lie automorphism `θ`
(`θ (c A) = σ c · θ A`, `θ ⁅A, B⁆ = ⁅θ A, θ B⁆`, `θ ∘ θ = id`, `θ 𝔤 ⊆ 𝔤`). The fixed points
`𝔤^θ` form a Lie algebra over `K`, and

* `descentEquiv : L ⊗[K] 𝔤^θ ≃ₗ⁅L⁆ 𝔤`, `a ⊗ x ↦ a x`, with inverse
  `A ↦ 1 ⊗ (A + θ A)/2 + ω ⊗ (A − θ A)/(2ω)`;
* `rank_fixed : rank K 𝔤^θ = rank L 𝔤` (`LieAlgebra.rank_baseChange`).

Compact forms: `θ A = −A†` on `𝔰𝔩(V)` gives the compact `𝔰𝔲(V)`; coordinatewise conjugation on
`𝔰𝔬(B)` for a form with coefficients in `K` gives the compact `𝔰𝔬`.

Tier: proved.
-/

open Module LieAlgebra TensorProduct

namespace QOU.Atomicity.QuadraticDescentLie

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

variable {K L : Type u} [Field K] [Field L] [Algebra K L] (σ : L ≃ₐ[K] L)
variable {V : Type u} [AddCommGroup V] [Module L V]

/-- A `σ`-semilinear involutive Lie automorphism of `End_L(V)`, kept as data plus laws. -/
structure SemilinearInvolution where
  /-- The map. -/
  toFun : Module.End L V → Module.End L V
  map_add : ∀ A B, toFun (A + B) = toFun A + toFun B
  map_smul : ∀ (c : L) A, toFun (c • A) = σ c • toFun A
  map_lie : ∀ A B, toFun ⁅A, B⁆ = ⁅toFun A, toFun B⁆
  invol : ∀ A, toFun (toFun A) = A

variable {σ} (θ : SemilinearInvolution σ (V := V)) (𝔤 : LieSubalgebra L (Module.End L V))
  (h𝔤 : ∀ A ∈ 𝔤, θ.toFun A ∈ 𝔤)

theorem SemilinearInvolution.map_zero : θ.toFun 0 = 0 := by
  have := θ.map_smul 0 0
  rwa [zero_smul, _root_.map_zero, zero_smul] at this

theorem SemilinearInvolution.map_neg (A : Module.End L V) : θ.toFun (-A) = -θ.toFun A := by
  rw [← neg_one_smul L A, θ.map_smul, _root_.map_neg, map_one, neg_one_smul]

theorem SemilinearInvolution.map_sub (A B : Module.End L V) :
    θ.toFun (A - B) = θ.toFun A - θ.toFun B := by
  rw [sub_eq_add_neg, θ.map_add, θ.map_neg, ← sub_eq_add_neg]

variable [Module K V] [IsScalarTower K L V]

theorem smul_eq_algebraMap_smul (c : K) (A : Module.End L V) :
    c • A = algebraMap K L c • A :=
  LinearMap.ext fun v => by simp only [LinearMap.smul_apply, algebraMap_smul]

/-- **The fixed points** `𝔤^θ`, a Lie algebra over `K`. -/
def fixed : LieSubalgebra K (Module.End L V) where
  carrier := {A | A ∈ 𝔤 ∧ θ.toFun A = A}
  add_mem' := by
    rintro A B ⟨hA, tA⟩ ⟨hB, tB⟩
    exact ⟨𝔤.add_mem hA hB, by rw [θ.map_add, tA, tB]⟩
  zero_mem' := ⟨𝔤.zero_mem, θ.map_zero⟩
  smul_mem' := by
    rintro c A ⟨hA, tA⟩
    refine ⟨?_, ?_⟩
    · rw [smul_eq_algebraMap_smul]; exact 𝔤.smul_mem _ hA
    · rw [smul_eq_algebraMap_smul, θ.map_smul, AlgEquiv.commutes, tA]
  lie_mem' := by
    rintro A B ⟨hA, tA⟩ ⟨hB, tB⟩
    exact ⟨𝔤.lie_mem hA hB, by rw [θ.map_lie, tA, tB]⟩

theorem mem_fixed {A : Module.End L V} : A ∈ fixed θ 𝔤 ↔ A ∈ 𝔤 ∧ θ.toFun A = A := Iff.rfl

/-- `a ⊗ x ↦ a x`. -/
noncomputable def phiLin : L ⊗[K] fixed θ 𝔤 →ₗ[L] Module.End L V :=
  (fixed θ 𝔤).toSubmodule.subtype.liftBaseChange L

@[simp] theorem phiLin_tmul (a : L) (x : fixed θ 𝔤) :
    phiLin θ 𝔤 (a ⊗ₜ x) = a • (x : Module.End L V) := rfl

theorem phiLin_lie (s t : L ⊗[K] fixed θ 𝔤) :
    phiLin θ 𝔤 ⁅s, t⁆ = ⁅phiLin θ 𝔤 s, phiLin θ 𝔤 t⁆ := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | add s s' hs hs' => rw [add_lie, map_add, hs, hs', map_add, add_lie]
  | tmul a x =>
    induction t using TensorProduct.induction_on with
    | zero => erw [lie_zero, map_zero]
    | add t t' ht ht' =>
      have := lie_add (a ⊗ₜ[K] x) t t'
      erw [this, map_add, ht, ht', map_add, lie_add]
    | tmul c y =>
      rw [LieAlgebra.ExtendScalars.bracket_tmul, phiLin_tmul, phiLin_tmul, phiLin_tmul,
        LieSubalgebra.coe_bracket, smul_lie, lie_smul, smul_smul]

theorem phiLin_mem (t : L ⊗[K] fixed θ 𝔤) : phiLin θ 𝔤 t ∈ 𝔤 := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add s t hs ht => rw [map_add]; exact add_mem hs ht
  | tmul a x => rw [phiLin_tmul]; exact 𝔤.smul_mem a x.2.1

/-- `a ⊗ x ↦ a x`, as a Lie algebra map `L ⊗[K] 𝔤^θ → 𝔤`. -/
noncomputable def phi : L ⊗[K] fixed θ 𝔤 →ₗ⁅L⁆ 𝔤 where
  toFun t := ⟨phiLin θ 𝔤 t, phiLin_mem θ 𝔤 t⟩
  map_add' s t := Subtype.ext (map_add _ s t)
  map_smul' c t := Subtype.ext (map_smul _ c t)
  map_lie' {s t} := Subtype.ext (phiLin_lie θ 𝔤 s t)

variable (ω : L) (hω : σ ω = -ω)
  (hspan : ∀ z : L, ∃ p q : K, z = algebraMap K L p + algebraMap K L q * ω)

include hspan in
theorem exists_decomp (t : L ⊗[K] fixed θ 𝔤) :
    ∃ x y : fixed θ 𝔤, t = 1 ⊗ₜ x + ω ⊗ₜ y := by
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, 0, by simp⟩
  | add s t hs ht =>
    obtain ⟨x, y, rfl⟩ := hs
    obtain ⟨x', y', rfl⟩ := ht
    exact ⟨x + x', y + y', by simp only [TensorProduct.tmul_add]; abel⟩
  | tmul a z =>
    obtain ⟨p, q, rfl⟩ := hspan a
    refine ⟨p • z, q • z, ?_⟩
    have e1 : (algebraMap K L p) ⊗ₜ[K] z = (1 : L) ⊗ₜ (p • z) := by
      rw [Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
    have e2 : (algebraMap K L q * ω) ⊗ₜ[K] z = ω ⊗ₜ (q • z) := by
      rw [← Algebra.smul_def, TensorProduct.smul_tmul]
    rw [TensorProduct.add_tmul, e1, e2]

include hω hspan in
theorem phi_injective (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) : Function.Injective (phi θ 𝔤) := by
  suffices Function.Injective ((phi θ 𝔤 : L ⊗[K] fixed θ 𝔤 →ₗ[L] 𝔤)) from this
  refine (injective_iff_map_eq_zero _).mpr fun t ht => ?_
  obtain ⟨x, y, rfl⟩ := exists_decomp θ 𝔤 ω hspan t
  have h0 : (x : Module.End L V) + ω • (y : Module.End L V) = 0 := by
    have := congrArg Subtype.val ht
    simpa [phi] using this
  have hd := congrArg θ.toFun h0
  rw [θ.map_add, θ.map_smul, x.2.2, y.2.2, hω, neg_smul, θ.map_zero] at hd
  have hy : (2 * ω) • (y : Module.End L V) = 0 := by
    rw [mul_smul, two_smul]
    calc ω • (y : Module.End L V) + ω • (y : Module.End L V)
        = ((x : Module.End L V) + ω • y) - ((x : Module.End L V) + -(ω • y)) := by abel
      _ = 0 := by rw [h0, hd, sub_zero]
  have hy0 : y = 0 := Subtype.ext ((smul_eq_zero.mp hy).resolve_left (mul_ne_zero h2 hω0))
  have hx0 : x = 0 := by
    apply Subtype.ext
    simpa [hy0] using h0
  simp [hx0, hy0]

include hω h𝔤 in
theorem phi_surjective (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) : Function.Surjective (phi θ 𝔤) := by
  rintro ⟨A, hA⟩
  have hs2 : σ (2⁻¹ : L) = 2⁻¹ := by rw [map_inv₀, map_ofNat]
  have hs2w : σ (2 * ω)⁻¹ = -(2 * ω)⁻¹ := by
    rw [map_inv₀, map_mul, map_ofNat, hω, mul_neg, inv_neg]
  let x : fixed θ 𝔤 := ⟨(2⁻¹ : L) • (A + θ.toFun A),
    𝔤.smul_mem _ (𝔤.add_mem hA (h𝔤 A hA)), by
      rw [θ.map_smul, θ.map_add, θ.invol, hs2, add_comm]⟩
  let y : fixed θ 𝔤 := ⟨(2 * ω)⁻¹ • (A - θ.toFun A),
    𝔤.smul_mem _ (𝔤.sub_mem hA (h𝔤 A hA)), by
      rw [θ.map_smul, θ.map_sub, θ.invol, hs2w, neg_smul, ← smul_neg, neg_sub]⟩
  refine ⟨1 ⊗ₜ x + ω ⊗ₜ y, Subtype.ext ?_⟩
  change phiLin θ 𝔤 (1 ⊗ₜ x + ω ⊗ₜ y) = A
  rw [map_add, phiLin_tmul, phiLin_tmul, one_smul]
  change (2⁻¹ : L) • (A + θ.toFun A) + ω • (2 * ω)⁻¹ • (A - θ.toFun A) = A
  rw [smul_smul, mul_inv_rev, ← mul_assoc, mul_inv_cancel₀ hω0, one_mul, ← smul_add,
    show A + θ.toFun A + (A - θ.toFun A) = (2 : L) • A by rw [two_smul]; abel,
    smul_smul, inv_mul_cancel₀ h2, one_smul]

/-- **`L ⊗[K] 𝔤^θ ≅ 𝔤`**. -/
noncomputable def descentEquiv (h𝔤 : ∀ A ∈ 𝔤, θ.toFun A ∈ 𝔤) (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) :
    L ⊗[K] fixed θ 𝔤 ≃ₗ⁅L⁆ 𝔤 :=
  LieEquiv.ofBijective (phi θ 𝔤)
    ⟨phi_injective θ 𝔤 ω hω hspan hω0 h2, phi_surjective θ 𝔤 h𝔤 ω hω hω0 h2⟩

instance instFiniteFixed [Module.Finite K L] [Module.Finite L V] :
    Module.Finite K (fixed θ 𝔤) := by
  haveI : Module.Finite K (Module.End L V) := Module.Finite.trans L _
  exact Module.Finite.of_injective (fixed θ 𝔤).toSubmodule.subtype Subtype.val_injective

include hω hspan in
/-- **`rank 𝔤^θ = rank 𝔤`.** -/
theorem rank_fixed [Infinite K] [Module.Finite K L] [Module.Finite L V]
    (h𝔤 : ∀ A ∈ 𝔤, θ.toFun A ∈ 𝔤) (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) :
    rank K (fixed θ 𝔤) = rank L 𝔤 := by
  haveI : Infinite L := Infinite.of_injective _ (algebraMap K L).injective
  rw [← rank_baseChange K L (fixed θ 𝔤) (algebraMap K L).injective,
    LieRank.rank_eq_of_equiv (descentEquiv θ 𝔤 ω hω hspan h𝔤 hω0 h2)]

end QOU.Atomicity.QuadraticDescentLie
