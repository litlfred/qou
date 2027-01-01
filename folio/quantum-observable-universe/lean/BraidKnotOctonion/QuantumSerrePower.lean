import BraidKnotOctonion.QuantumSerreTensor
import BraidKnotOctonion.BMWMultiCoproduct
import Mathlib.RingTheory.TensorProduct.Free

/-!
# The relations of `U_q(𝔤)` on every tensor power

If operators `e_i`, `f_i`, `k_i^{±1}` on `V` satisfy the relations `IsUq` of `U_q(𝔤)`, so do the
iterated coproducts `multiCop n k_i k_i⁻¹ e_i`, `multiCop n k_i k_i⁻¹ f_i`, `k_i ⊗ ⋯ ⊗ k_i` on
`V^{⊗n}` (`IsUq.power`), for every `n`, including `n = 0`.

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.QuantumSerre

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction QOU.KohnoBCD.BMWTensor

universe u

section Map

variable {ι K A B : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B]

lemma map_qProd (φ : A →ₐ[K] B) (c : ℕ → K) (x y : A) :
    ∀ n, φ (qProd x c n y) = qProd (φ x) c n (φ y)
  | 0 => rfl
  | n + 1 => by
    rw [qProd, qProd, qComm, qComm, map_sub, map_smul, map_mul, map_mul, map_qProd φ c x y n]

lemma map_qSerre (φ : A →ₐ[K] B) (u : Kˣ) (m : ℕ) (x y : A) :
    φ (qSerre u m x y) = qSerre u m (φ x) (φ y) := map_qProd φ _ x y m

/-- The relations are preserved by algebra maps. -/
theorem IsUq.map {s : Kˣ} {C : CartanDatum ι} {e f k k' : ι → A} (h : IsUq s C e f k k')
    (φ : A →ₐ[K] B) :
    IsUq s C (fun i => φ (e i)) (fun i => φ (f i)) (fun i => φ (k i)) (fun i => φ (k' i)) where
  kk' i := by rw [← map_mul, h.kk', map_one]
  k'k i := by rw [← map_mul, h.k'k, map_one]
  kk i j := by rw [← map_mul, h.kk, map_mul]
  ke i j := by rw [← map_mul, h.ke, map_smul, map_mul]
  kf i j := by rw [← map_mul, h.kf, map_smul, map_mul]
  ef i := by rw [← map_mul, ← map_mul, ← map_sub, ← map_smul, h.ef, map_sub, map_mul, map_mul]
  ef_ne i j hij := by rw [← map_mul, h.ef_ne i j hij, map_mul]
  serre_e i j hij := by rw [← map_qSerre, h.serre_e i j hij, map_zero]
  serre_f i j hij := by rw [← map_qSerre, h.serre_f i j hij, map_zero]

lemma qProd_zero_right (x : A) (c : ℕ → K) : ∀ n, qProd x c n 0 = 0
  | 0 => rfl
  | n + 1 => by rw [qProd, qProd_zero_right x c n, qComm, mul_zero, zero_mul, smul_zero, sub_zero]

/-- The trivial representation. -/
theorem IsUq.trivial (s : Kˣ) (C : CartanDatum ι) :
    IsUq s C (0 : ι → A) (0 : ι → A) 1 1 where
  kk' _ := one_mul _
  k'k _ := one_mul _
  kk _ _ := rfl
  ke _ _ := by simp
  kf _ _ := by simp
  ef _ := by simp
  ef_ne _ _ _ := rfl
  serre_e _ _ _ := qProd_zero_right _ _ _
  serre_f _ _ _ := qProd_zero_right _ _ _

end Map

section Operators

variable {ι : Type*} {K : Type u} [CommRing K]

/-- The relations on `M ⊗ V`. -/
theorem IsUq.tensorEnd {M V : Type u} [AddCommGroup M] [Module K M] [AddCommGroup V] [Module K V]
    {s : Kˣ} {C : CartanDatum ι} {e f k k' : ι → Module.End K M} {e₂ f₂ k₂ k₂' : ι → Module.End K V}
    (h : IsUq s C e f k k') (h₂ : IsUq s C e₂ f₂ k₂ k₂') :
    IsUq s C (fun i => TensorProduct.map (k i) (e₂ i) + TensorProduct.map (e i) (k₂' i))
      (fun i => TensorProduct.map (k i) (f₂ i) + TensorProduct.map (f i) (k₂' i))
      (fun i => TensorProduct.map (k i) (k₂ i)) (fun i => TensorProduct.map (k' i) (k₂' i)) := by
  have h1 := (h.tensor h₂).map (Module.endTensorEndAlgHom (R := K) (S := K) (A := K))
  simpa only [map_add, Module.endTensorEndAlgHom_apply, AlgebraTensorModule.map_eq] using h1

variable {V : Type u} [AddCommGroup V] [Module K V]

lemma tens_const_succ (n : ℕ) (k : Module.End K V) :
    tens (n + 1) (fun _ => k) = TensorProduct.map (tens n fun _ => k) k := rfl

lemma multiCop_succ (n : ℕ) (k k' x : Module.End K V) :
    multiCop (n + 1) k k' x =
      TensorProduct.map (tens n fun _ => k) x + TensorProduct.map (multiCop n k k' x) k' := by
  have h1 : TensorProduct.map (multiCop n k k' x) k' = ∑ i : Fin n,
      TensorProduct.map (tens n fun l => if l < i then k else if l = i then x else k') k' :=
    map_sum ((TensorProduct.mapBilinear (RingHom.id K) _ _ _ _).flip k') _ _
  refine (Fin.sum_univ_castSucc _).trans ((add_comm _ _).trans ?_)
  rw [h1]
  congr 1
  · rw [tens_succ]
    congr 1
    · congr 1
      funext l
      exact if_pos (Fin.castSucc_lt_last l)
    · rw [if_neg (lt_irrefl _), if_pos rfl]
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [tens_succ]
    congr 1
    · refine congrArg (tens n) (funext fun l => ?_)
      simp only [Fin.init, Fin.castSucc_lt_castSucc_iff, Fin.castSucc_inj]
    · rw [if_neg (Fin.castSucc_lt_last i).not_gt, if_neg (Fin.castSucc_lt_last i).ne']

/-- **The relations of `U_q(𝔤)` hold on every tensor power.** -/
theorem IsUq.power {s : Kˣ} {C : CartanDatum ι} {e f k k' : ι → Module.End K V}
    (h : IsUq s C e f k k') : ∀ n : ℕ,
    IsUq s C (fun i => multiCop n (k i) (k' i) (e i)) (fun i => multiCop n (k i) (k' i) (f i))
      (fun i => tens n fun _ => k i) (fun i => tens n fun _ => k' i)
  | 0 => IsUq.trivial s C
  | n + 1 => by
    simp only [multiCop_succ, tens_const_succ]
    exact (IsUq.power h n).tensorEnd h

end Operators

end QOU.QuantumSerre
