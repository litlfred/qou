import Leitner2005.HAdic.AssociatorNormalised
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Polynomial.RingDivision

/-!
# Drinfeld's Theorem A for a Lie algebra over a field

Bean `qou-0klr`. Let `K` be a commutative domain that contains `ℚ`, for example a field of characteristic zero, `𝔤` a
Lie algebra over `K` with a basis, and `t ∈ 𝔤 ⊗ 𝔤` symmetric and invariant. The tower `K[h]/(h^n)`, `K[h]/(h^n) ⊗ 𝔤` satisfies the hypotheses of `theoremA_tower`
(`theoremA_constant`), so those hypotheses are consistent and the theorem covers the constant deformation `𝔤[[h]]`.

Base ring (§7c): a commutative domain over `ℚ`. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, Theorem A
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open Polynomial

universe u

/-! ## Base change of a Casimir element -/

section BaseChange

variable {K L : Type*} [CommRing K] [LieRing L] [LieAlgebra K L] (S : Type*) [CommRing S] [Algebra K S]

/-- `L → S ⊗ L`, as a `K`-linear map. -/
noncomputable def toExt : L →ₗ[K] S ⊗[K] L := TensorProduct.mk K S L 1

/-- The image of `t ∈ L ⊗ L` in `(S ⊗ L) ⊗ (S ⊗ L)`. -/
noncomputable def casimirExt : L ⊗[K] L →ₗ[K] (S ⊗[K] L) ⊗[S] (S ⊗[K] L) :=
  TensorProduct.lift ((TensorProduct.mk S (S ⊗[K] L) (S ⊗[K] L)).restrictScalars₁₂ K K
    |>.compl₁₂ (toExt S) (toExt S))

theorem casimirExt_tmul (x y : L) :
    casimirExt (K := K) S (x ⊗ₜ[K] y) = ((1 : S) ⊗ₜ[K] x) ⊗ₜ[S] ((1 : S) ⊗ₜ[K] y) := rfl

theorem casimirExt_symm {t : L ⊗[K] L} (hs : TensorProduct.comm K L L t = t) :
    TensorProduct.comm S _ _ (casimirExt S t) = casimirExt (K := K) S t := by
  have h : ∀ T : L ⊗[K] L, TensorProduct.comm S _ _ (casimirExt S T) =
      casimirExt (K := K) S (TensorProduct.comm K L L T) := fun T => by
    induction T using TensorProduct.induction_on with
    | zero => simp
    | tmul x y => rw [TensorProduct.comm_tmul, casimirExt_tmul, casimirExt_tmul, TensorProduct.comm_tmul]
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  rw [h, hs]

theorem casimirExt_invariant {t : L ⊗[K] L} (ht : ∀ x : L, ⁅x, t⁆ = 0) (z : S ⊗[K] L) :
    ⁅z, casimirExt (K := K) S t⁆ = 0 := by
  have h : ∀ (x : L) (T : L ⊗[K] L), ⁅(1 : S) ⊗ₜ[K] x, casimirExt (K := K) S T⁆ = casimirExt S ⁅x, T⁆ := fun x T => by
    induction T using TensorProduct.induction_on with
    | zero => simp
    | tmul a b =>
      rw [casimirExt_tmul, TensorProduct.LieModule.lie_tmul_right, TensorProduct.LieModule.lie_tmul_right, map_add,
        casimirExt_tmul, casimirExt_tmul, LieAlgebra.ExtendScalars.bracket_tmul,
        LieAlgebra.ExtendScalars.bracket_tmul, one_mul]
    | add a b ha hb => rw [map_add, lie_add, ha, hb, lie_add, map_add]
  induction z using TensorProduct.induction_on with
  | zero => exact zero_lie _
  | tmul s x =>
    have e : s ⊗ₜ[K] x = s • ((1 : S) ⊗ₜ[K] x) := by rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [e, smul_lie, h, ht, map_zero, smul_zero]
  | add a b ha hb => rw [add_lie, ha, hb, add_zero]

variable {S} {S' : Type*} [CommRing S'] [Algebra K S']

/-- `S ⊗ L → S' ⊗ L` over a map of `K`-algebras `S → S'`. -/
noncomputable def extLie (f : S →ₐ[K] S') : SemiLieHom (f : S →+* S') (S ⊗[K] L) (S' ⊗[K] L) where
  __ := (LinearMap.rTensor L f.toLinearMap).toAddMonoidHom
  map_smul' r x := by
    change LinearMap.rTensor L f.toLinearMap (r • x) = f r • LinearMap.rTensor L f.toLinearMap x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul s x => simp [TensorProduct.smul_tmul']
    | add a b ha hb => rw [smul_add, map_add, ha, hb, map_add, smul_add]
  map_lie' x y := by
    change LinearMap.rTensor L f.toLinearMap ⁅x, y⁆ =
      ⁅LinearMap.rTensor L f.toLinearMap x, LinearMap.rTensor L f.toLinearMap y⁆
    induction x using TensorProduct.induction_on with
    | zero => rw [zero_lie, map_zero, zero_lie]
    | add a b ha hb => rw [add_lie, map_add, ha, hb, map_add, add_lie]
    | tmul s x =>
      induction y using TensorProduct.induction_on with
      | zero => rw [lie_zero, map_zero, lie_zero]
      | add a b ha hb => rw [lie_add, map_add, ha, hb, map_add, lie_add]
      | tmul r y => simp

theorem extLie_one (f : S →ₐ[K] S') (x : L) : (extLie f).toFun ((1 : S) ⊗ₜ[K] x) = (1 : S') ⊗ₜ[K] x := by
  change LinearMap.rTensor L f.toLinearMap ((1 : S) ⊗ₜ[K] x) = _
  simp

theorem envMap2_casimirExt (f : S →ₐ[K] S') (t : L ⊗[K] L) :
    envMap2 (extLie f) (envelopeTensor (k := S) (L := S ⊗[K] L) (casimirExt S t)) =
      envelopeTensor (k := S') (L := S' ⊗[K] L) (casimirExt S' t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add a b ha hb => rw [map_add, map_add, envMap2_add, ha, hb, map_add, map_add]
  | tmul x y =>
    rw [casimirExt_tmul, casimirExt_tmul, envelopeTensor_tmul, envelopeTensor_tmul, envMap2_tmul, envMap_ι, envMap_ι,
      extLie_one, extLie_one]

end BaseChange

/-! ## Constant deformations over any tower -/

section Extension

variable {K 𝔤 : Type*} [CommRing K] [LieRing 𝔤] [LieAlgebra K 𝔤] {S : ℕ → Type*} [∀ n, CommRing (S n)]
  [∀ n, Algebra K (S n)] [∀ n, Algebra ℚ (S n)]

local notation "U" n => UniversalEnvelopingAlgebra (S n) (S n ⊗[K] 𝔤)

/-- Theorem A for `S n ⊗ 𝔤` over a tower of `K`-algebras `S n`. -/
theorem theoremA_extension {A : Type u} [LinearOrder A] (B : Module.Basis A K 𝔤) {t : 𝔤 ⊗[K] 𝔤}
    (hs : TensorProduct.comm K 𝔤 𝔤 t = t) (ht : ∀ x : 𝔤, ⁅x, t⁆ = 0) (f : ∀ n, S (n + 1) →ₐ[K] S n) (c : ∀ n, S n)
    (hf : ∀ n, f n (c (n + 1)) = c n) (hc : ∀ n, c n ^ n = 0) (hp : ∀ n, n ≠ 0 → (Ideal.span {c n}).IsPrime) :
    ∃ R : ∀ n, ((U n) ⊗[S n] (U n))ˣ,
      (∀ n, (R n : (U n) ⊗[S n] (U n)) = rHalf (casimirExt (S n) t) (n + 2) (c n)) ∧
      ClassifiesSolutions (fun n => extLie (L := 𝔤) (f n)) (fun n => casimirExt (S n) t)
        (fun n => casimirExt_symm (S n) hs) (fun n => casimirExt_invariant (S n) ht) R := by
  have h0 : ∀ n, c n ^ (n + 2) = 0 := fun n => by rw [pow_add, hc, zero_mul]
  have hu : ∀ n, IsUnit (rHalf (casimirExt (S n) t) (n + 2) (c n)) := fun n =>
    isUnit_of_sub_one_mem (h0 n) (rHalf_sub_one _ (Nat.le_add_left 1 (n + 1)) _)
  exact ⟨fun n => (hu n).unit, fun n => (hu n).unit_spec,
    theoremA_tower _ _ _ (fun n => Algebra.TensorProduct.basis (S n) B) (fun n => envMap2_casimirExt (f n) t) hf hc hp
      fun n => (hu n).unit_spec⟩

end Extension

/-! ## The tower `K[h]/(h^n)` -/

section Constant

variable (K : Type*) [CommRing K]

/-- `K[h]/(h^n)`. -/
abbrev Trunc (n : ℕ) : Type _ := K[X] ⧸ Ideal.span {(X : K[X]) ^ n}

/-- `h` in `K[h]/(h^n)`. -/
noncomputable def hbar (n : ℕ) : Trunc K n := Ideal.Quotient.mk _ X

theorem hbar_pow (n : ℕ) : hbar K n ^ n = 0 := by
  rw [hbar, ← map_pow]
  exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton_self _)

/-- `K[h]/(h^(n+1)) → K[h]/(h^n)`. -/
noncomputable def truncMap (n : ℕ) : Trunc K (n + 1) →ₐ[K] Trunc K n :=
  Ideal.Quotient.factorₐ K (Ideal.span_singleton_le_span_singleton.2 (pow_dvd_pow X n.le_succ))

theorem truncMap_hbar (n : ℕ) : truncMap K n (hbar K (n + 1)) = hbar K n := rfl

/-- `h` generates a prime ideal of `K[h]/(h^n)`, for `n ≥ 1` and `K` a domain. -/
theorem hbar_prime [IsDomain K] {n : ℕ} (hn : n ≠ 0) : (Ideal.span {hbar K n}).IsPrime := by
  have e : Ideal.span {hbar K n} = (Ideal.span {(X : K[X])}).map (Ideal.Quotient.mk (Ideal.span {(X : K[X]) ^ n})) := by
    rw [Ideal.map_span, Set.image_singleton]; rfl
  haveI : (Ideal.span {(X : K[X])}).IsPrime := (Ideal.span_singleton_prime X_ne_zero).2 prime_X
  rw [e]
  refine Ideal.map_isPrime_of_surjective Ideal.Quotient.mk_surjective ?_
  rw [Ideal.mk_ker]
  exact Ideal.span_singleton_le_span_singleton.2 (dvd_pow_self X hn)

variable {K} {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra K 𝔤] [Algebra ℚ K]

local notation "U" n => UniversalEnvelopingAlgebra (Trunc K n) (Trunc K n ⊗[K] 𝔤)

/-- **Drinfeld's Theorem A for a Lie algebra `𝔤` over `K`**, with the constant deformation `𝔤[[h]]` and
`R = exp(h t / 2)`: existence, uniqueness up to twist, and the converse. -/
theorem theoremA_constant [IsDomain K] {A : Type u} [LinearOrder A] (B : Module.Basis A K 𝔤) {t : 𝔤 ⊗[K] 𝔤}
    (hs : TensorProduct.comm K 𝔤 𝔤 t = t) (ht : ∀ x : 𝔤, ⁅x, t⁆ = 0) :
    ∃ R : ∀ n, ((U n) ⊗[Trunc K n] (U n))ˣ,
      (∀ n, (R n : (U n) ⊗[Trunc K n] (U n)) = rHalf (casimirExt (Trunc K n) t) (n + 2) (hbar K n)) ∧
      ClassifiesSolutions (fun n => extLie (L := 𝔤) (truncMap K n)) (fun n => casimirExt (Trunc K n) t)
        (fun n => casimirExt_symm (Trunc K n) hs) (fun n => casimirExt_invariant (Trunc K n) ht) R :=
  theoremA_extension B hs ht (truncMap K) (hbar K) (truncMap_hbar K) (hbar_pow K) fun _ => hbar_prime K

end Constant

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
