import CompactQuantumMetrics.OqSU2PeterWeylStar
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# Invariant forms on a comodule algebra of `O_q(SU(2))` come from the Haar state

Let `A` be an algebra with a coaction `ρ : A → A ⊗ O_q(SU(2))`, that is an algebra in the category of
corepresentations of `SU_q(2)`. It is *haploid* when its only invariant elements are the scalars.
A Frobenius form of `A` in that category is an invariant functional `λ`: `(λ ⊗ id) ρ(a) = λ(a) 1`.

Averaging over the Haar state, `ave a = (id ⊗ h) ρ(a)`, sends `A` to its invariants.

* `form_eq_ave`: in a haploid algebra `λ(a) 1 = λ(1) ave(a)` for every invariant `λ`. So the form is
  the Haar average up to the one scalar `λ(1)`, and two invariant forms with the same value at `1`
  are equal (`form_unique`).
* `form_eq_haar`: for `A = O_q(SU(2))` with `ρ = Δ`, every invariant form is `λ(1) h`.
* `ave_star_mul_self`: `ave(a* a) = ∑_I ℓ_I a_I* a_I`, a sum of squares with positive weights, where
  `ρ(a) = ∑ a_I ⊗ D_I` in the Peter–Weyl basis.
* `form_nonneg_iff`: in a haploid `∗`-algebra an invariant form with `λ(1) = 1` satisfies
  `λ(a* a) ≥ 0` for all `a` if and only if some functional `ω` with `ω(1) = 1` does. The coaction
  carries positivity from an arbitrary state, invariant or not, to the Frobenius form.

The scalars are a commutative ring (ordered for the last two items) in which `q` and every `q^n − 1`,
`n > 0`, are units.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.ComoduleHaar

open TensorProduct
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

variable {K : Type*} [CommRing K] (q : Kˣ) {A : Type*} [Ring A] [Algebra K A]

local notation "O" => OqSU2 K q

/-- `t ↦ (id ⊗ h) t`. -/
noncomputable def haarRight : A ⊗[K] O →ₗ[K] A :=
  (TensorProduct.rid K A).toLinearMap ∘ₗ (haarState q).lTensor A

@[simp] theorem haarRight_tmul (a : A) (x : O) : haarRight q (a ⊗ₜ[K] x) = haarState q x • a := by
  simp [haarRight]

/-- An algebra in the category of corepresentations of `SU_q(2)`. -/
structure ComoduleAlgebra (A : Type*) [Ring A] [Algebra K A] where
  /-- the coaction -/
  ρ : A →ₐ[K] A ⊗[K] O
  coassoc : ∀ a, TensorProduct.assoc K A O O (ρ.toLinearMap.rTensor O (ρ a)) =
    (coprod q).toLinearMap.lTensor A (ρ a)

namespace ComoduleAlgebra

variable {q} (M : ComoduleAlgebra q A)

/-- The Haar average `(id ⊗ h) ρ`. -/
noncomputable def ave : A →ₗ[K] A := haarRight q ∘ₗ M.ρ.toLinearMap

/-- Only the scalars are invariant. -/
def Haploid : Prop := ∀ a : A, M.ρ a = a ⊗ₜ 1 → ∃ r : K, a = r • 1

/-- `λ` is a morphism to the trivial corepresentation. -/
def InvariantForm (l : A →ₗ[K] K) : Prop :=
  ∀ a, TensorProduct.lid K O (l.rTensor O (M.ρ a)) = l a • 1

/-- An invariant form does not see the average: `λ(ave a) = λ(a)`. -/
theorem form_ave {l : A →ₗ[K] K} (hl : M.InvariantForm l) (a : A) : l (M.ave a) = l a := by
  have h : ∀ t : A ⊗[K] O, l (haarRight q t) =
      haarState q (TensorProduct.lid K O (l.rTensor O t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => simp [mul_comm]
  have h1 := h (M.ρ a)
  rw [hl a, map_smul, haarState_one, smul_eq_mul, mul_one] at h1
  exact h1

section Invariant

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

/-- The average is invariant: `ρ(ave a) = ave a ⊗ 1`. -/
theorem ρ_ave (a : A) : M.ρ (M.ave a) = M.ave a ⊗ₜ 1 := by
  have hL : ∀ t : A ⊗[K] O, M.ρ (haarRight q t) =
      haarRight (A := A ⊗[K] O) q (M.ρ.toLinearMap.rTensor O t) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => simp
  have hA : ∀ t : (A ⊗[K] O) ⊗[K] O, haarRight (A := A ⊗[K] O) q t =
      (haarRight (A := O) q).lTensor A (TensorProduct.assoc K A O O t) := by
    intro t
    have e : haarRight (A := A ⊗[K] O) q = (haarRight (A := O) q).lTensor A ∘ₗ
        (TensorProduct.assoc K A O O).toLinearMap := by
      refine TensorProduct.ext_threefold fun u v w => ?_
      simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.assoc_tmul,
        LinearMap.lTensor_tmul, haarRight_tmul, tmul_smul]
    exact LinearMap.congr_fun e t
  have hh : ∀ x : O, haarRight (A := O) q (coprod q x) = haarState q x • 1 :=
    fun x => haarState_leftInvOp q hq x
  have hR : ∀ t : A ⊗[K] O, (haarRight (A := O) q).lTensor A
      ((coprod q).toLinearMap.lTensor A t) = haarRight q t ⊗ₜ 1 := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy, add_tmul]
    | tmul x y => simp [hh, smul_tmul]
  exact (hL _).trans ((hA _).trans ((congrArg _ (M.coassoc a)).trans (hR _)))

/-- **In a haploid algebra every invariant form is the Haar average**, up to its value at `1`:
`λ(a) 1 = λ(1) ave(a)`. -/
theorem form_eq_ave (hM : M.Haploid) {l : A →ₗ[K] K} (hl : M.InvariantForm l) (a : A) :
    l a • (1 : A) = l 1 • M.ave a := by
  obtain ⟨r, hr⟩ := hM _ (M.ρ_ave hq a)
  rw [← M.form_ave hl a, hr, map_smul, smul_smul, smul_eq_mul, mul_comm]

/-- An invariant form on a haploid algebra is determined by its value at `1`. -/
theorem form_unique (hM : M.Haploid) {l l' : A →ₗ[K] K} (hl : M.InvariantForm l)
    (hl' : M.InvariantForm l') (h1 : l 1 = l' 1) : l = l' := by
  ext a
  obtain ⟨r, hr⟩ := hM _ (M.ρ_ave hq a)
  rw [← M.form_ave hl a, ← M.form_ave hl' a, hr, map_smul, map_smul, h1]

end Invariant

/-- A star of a comodule algebra: additive, product-reversing, unital, and respected by the
coaction. -/
structure Star where
  /-- the star -/
  star : A →ₗ[K] A
  star_one : star 1 = 1
  star_mul : ∀ a b, star (a * b) = star b * star a
  ρ_star : ∀ a, M.ρ (star a) = TensorProduct.map star (compactStar q) (M.ρ a)

section Positive

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

/-- The Peter–Weyl components `a_I` of `ρ(a) = ∑ a_I ⊗ D_I`. -/
noncomputable def comp (a : A) : SpinIdx →₀ A :=
  TensorProduct.equivFinsuppOfBasisRight (spinBasis q hq) (M.ρ a)

theorem ρ_eq_sum (a : A) :
    M.ρ a = ∑ I ∈ (M.comp hq a).support, M.comp hq a I ⊗ₜ spinBasis q hq I := by
  have h := (TensorProduct.equivFinsuppOfBasisRight (M := A) (spinBasis q hq)).symm_apply_apply (M.ρ a)
  rw [← LinearEquiv.coe_toLinearMap, TensorProduct.equivFinsuppOfBasisRight_symm] at h
  rw [← h]
  simp [comp, Finsupp.sum]

/-- **The average of a square is a sum of squares**: `ave(a* a) = ∑_I ℓ_I a_I* a_I`. -/
theorem ave_star_mul_self (s : M.Star) (a : A) :
    M.ave (s.star a * a) = ∑ I ∈ (M.comp hq a).support,
      sqLength q I • (s.star (M.comp hq a I) * M.comp hq a I) := by
  have h : M.ave (s.star a * a) = haarRight q (M.ρ (s.star a) * M.ρ a) := by
    rw [← map_mul]; rfl
  rw [h, s.ρ_star, M.ρ_eq_sum hq a, map_sum, Finset.sum_mul_sum, map_sum]
  refine Finset.sum_congr rfl fun I hI => ?_
  rw [map_sum, Finset.sum_eq_single I]
  · rw [TensorProduct.map_tmul, Algebra.TensorProduct.tmul_mul_tmul, haarRight_tmul,
      haarState_star_spinBasis, if_pos rfl]
  · intro J _ hJ
    rw [TensorProduct.map_tmul, Algebra.TensorProduct.tmul_mul_tmul, haarRight_tmul,
      haarState_star_spinBasis, if_neg fun e => hJ e.symm, zero_smul]
  · exact fun h => (h hI).elim

variable [LinearOrder K] [IsStrictOrderedRing K]

include hq in
/-- **The Frobenius form inherits positivity.** On a haploid comodule `∗`-algebra an invariant form
with `λ(1) ≥ 0` is nonnegative on squares as soon as one normalised functional is. -/
theorem form_nonneg (s : M.Star) (hM : M.Haploid) {l : A →ₗ[K] K} (hl : M.InvariantForm l)
    (h1 : 0 ≤ l 1) (ω : A →ₗ[K] K) (hω1 : ω 1 = 1) (hω : ∀ a, 0 ≤ ω (s.star a * a)) (a : A) :
    0 ≤ l (s.star a * a) := by
  have h := congrArg ω (M.form_eq_ave hq hM hl (s.star a * a))
  rw [map_smul, map_smul, hω1, smul_eq_mul, smul_eq_mul, mul_one, M.ave_star_mul_self hq s,
    map_sum] at h
  rw [h]
  refine mul_nonneg h1 (Finset.sum_nonneg fun I _ => ?_)
  rw [map_smul, smul_eq_mul]
  exact mul_nonneg (sqLength_pos q hq I).le (hω _)

include hq in
/-- **Positivity of the normalised Frobenius form is existence of a state.** -/
theorem form_nonneg_iff (s : M.Star) (hM : M.Haploid) {l : A →ₗ[K] K} (hl : M.InvariantForm l)
    (h1 : l 1 = 1) :
    (∀ a, 0 ≤ l (s.star a * a)) ↔
      ∃ ω : A →ₗ[K] K, ω 1 = 1 ∧ ∀ a, 0 ≤ ω (s.star a * a) :=
  ⟨fun h => ⟨l, h1, h⟩, fun ⟨ω, hω1, hω⟩ a =>
    M.form_nonneg hq s hM hl (by rw [h1]; exact zero_le_one) ω hω1 hω a⟩

end Positive

end ComoduleAlgebra

/-! ## The regular coaction -/

/-- `O_q(SU(2))` as an algebra over itself, with `ρ = Δ`. -/
noncomputable def regular : ComoduleAlgebra q (OqSU2 K q) where
  ρ := coprod q
  coassoc := coprod_coassoc_apply q

/-- Its star is the star of `SU_q(2)`. -/
noncomputable def regularStar : (regular q).Star where
  star := compactStar q
  star_one := compactStar_one q
  star_mul := compactStar_mul q
  ρ_star := coprod_compactStar q

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

theorem haar_invariantForm : (regular q).InvariantForm (haarState q) :=
  fun a => haarState_leftConv q hq a

/-- **Every invariant form of the aether `O_q(SU(2))` is `λ(1)` times the Haar state.** -/
theorem form_eq_haar {l : OqSU2 K q →ₗ[K] K} (hl : (regular q).InvariantForm l) (a : OqSU2 K q) :
    l a = l 1 * haarState q a := by
  have h : (regular q).ave a = haarState q a • 1 := haarState_leftInvOp q hq a
  rw [← (regular q).form_ave hl a, h, map_smul, smul_eq_mul, mul_comm]

/-- **The regular algebra is haploid**: an element with `Δ(a) = a ⊗ 1` is the scalar `h(a)`. -/
theorem regular_haploid : (regular q).Haploid := by
  intro a ha
  refine ⟨haarState q a, ?_⟩
  have h : (regular q).ave a = haarState q a • 1 := haarState_leftInvOp q hq a
  rw [← h]
  change a = haarRight q ((regular q).ρ a)
  rw [ha, haarRight_tmul, haarState_one, one_smul]

end QOU.AlgebraicSubstrate.OqSU2.ComoduleHaar
