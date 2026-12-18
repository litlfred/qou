import MathlibExt.Sl2Modules
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Factorial.Basic

/-!
# Highest-weight vectors of `sl₂`-modules over a commutative ring

For an `sl₂`-module `ρ` on `M` (in the sense of `MathlibExt.Sl2Modules`):

* `eq_zero_of_sum_eigen`: eigenvectors of one endomorphism whose eigenvalues differ pairwise by
  units, and which sum to zero, are all zero;
* `h_f_pow`, `e_f_pow_succ`: if `e w = 0` and `h w = N w` then `h fˡ w = (N − 2l) fˡ w` and
  `e fˡ⁺¹ w = (l+1)(N − l) fˡ w`;
* `eq_zero_of_highest_weight`: a highest-weight vector killed by a power of `f`, whose
  weight makes the scalars `r(μ − r + 1)` units, is zero;
* `hwMap`, `hwMap_intertwines`: a highest-weight vector `w` of weight `N` with `fᴺ⁺¹ w = 0`
  gives a map of `sl₂`-modules `V(N) → M`, `v_l ↦ fˡ w / l!`, when `1, …, N` are units.

Ring-first: units are hypotheses on natural numbers, inverses are `Ring.inverse`, and nothing
assumes a field.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11, §11.1
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

namespace Sl2Mod

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- Eigenvectors of `T` with pairwise unit eigenvalue differences that sum to zero are zero. -/
theorem eq_zero_of_sum_eigen {ι : Type*} [DecidableEq ι] (T : Module.End R M) (lam : ι → R)
    (s : Finset ι) (hd : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (lam i - lam j)) :
    ∀ x : ι → M, (∀ i ∈ s, T (x i) = lam i • x i) → ∑ i ∈ s, x i = 0 → ∀ i ∈ s, x i = 0 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    intro x hx hsum
    have hd' : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (lam i - lam j) := fun i hi j hj =>
      hd i (Finset.mem_insert_of_mem hi) j (Finset.mem_insert_of_mem hj)
    rw [Finset.sum_insert ha] at hsum
    -- apply `T − lam a`
    have hT : ∑ i ∈ s, (lam i - lam a) • x i = 0 := by
      have h1 : T (x a + ∑ i ∈ s, x i) - lam a • (x a + ∑ i ∈ s, x i) = 0 := by
        rw [hsum]; simp
      rw [map_add, map_sum, hx a (Finset.mem_insert_self a s),
        Finset.sum_congr rfl fun i hi => hx i (Finset.mem_insert_of_mem hi), smul_add,
        Finset.smul_sum] at h1
      rw [← h1]
      simp only [sub_smul, Finset.sum_sub_distrib]
      abel
    have hy := ih hd' (fun i => (lam i - lam a) • x i)
      (fun i hi => by
        simp only [map_smul, hx i (Finset.mem_insert_of_mem hi), smul_comm (lam i - lam a)])
      hT
    have hs : ∀ i ∈ s, x i = 0 := fun i hi => by
      have hu := hd i (Finset.mem_insert_of_mem hi) a (Finset.mem_insert_self a s)
        (fun h => ha (h ▸ hi))
      have := hy i hi
      rwa [hu.smul_eq_zero] at this
    intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi
    · simpa [Finset.sum_eq_zero hs] using hsum
    · exact hs i hi

namespace Rep

variable (ρ : Rep R M)

lemma h_f_pow {w : M} {N : R} (hh : ρ.h w = N • w) (l : ℕ) :
    ρ.h ((ρ.f ^ l) w) = (N - 2 * l) • (ρ.f ^ l) w := by
  induction l with
  | zero => simpa using hh
  | succ l ih =>
    rw [pow_succ', Module.End.mul_apply, ρ.hf_apply, ih, map_smul]
    push_cast
    module

lemma e_f_pow_succ {w : M} {N : R} (he : ρ.e w = 0) (hh : ρ.h w = N • w) (l : ℕ) :
    ρ.e ((ρ.f ^ (l + 1)) w) = (((l : R) + 1) * (N - l)) • (ρ.f ^ l) w := by
  induction l with
  | zero => simp [ρ.ef_apply, he, hh]
  | succ l ih =>
    rw [pow_succ', Module.End.mul_apply, ρ.ef_apply, ih, map_smul, ρ.h_f_pow hh,
      ← Module.End.mul_apply, ← pow_succ', ← add_smul]
    congr 1; push_cast; ring

/-- A vector with `e x = 0`, `h x = μ x` and `fᴿ x = 0` is zero when every `r(μ − r + 1)`,
`1 ≤ r ≤ R`, is a unit. -/
lemma eq_zero_of_highest_weight {x : M} {μ : R} (he : ρ.e x = 0) (hh : ρ.h x = μ • x)
    (Rr : ℕ) (hR : (ρ.f ^ Rr) x = 0)
    (hu : ∀ r : ℕ, r < Rr → IsUnit (((r : R) + 1) * (μ - r))) : x = 0 := by
  have key : ∀ k, k ≤ Rr → (ρ.f ^ (Rr - k)) x = 0 := by
    intro k
    induction k with
    | zero => intro _; simpa using hR
    | succ k ih =>
      intro hk
      have h1 := ih (by omega)
      have hr : Rr - k = (Rr - (k + 1)) + 1 := by omega
      rw [hr] at h1
      have h2 := congrArg ρ.e h1
      rw [ρ.e_f_pow_succ he hh, map_zero] at h2
      exact ((hu _ (by omega)).smul_eq_zero).mp h2
  simpa using key Rr le_rfl

end Rep

/-! ### The action of `V(n)` on its coordinate vectors -/

lemma hV_single (n : ℕ) (i : Fin (n + 1)) :
    hV (R := R) n (Pi.single i 1) = ((n : R) - 2 * i.val) • (Pi.single i 1 : Fin (n + 1) → R) := by
  funext j
  obtain ⟨i, hi⟩ := i; obtain ⟨j, hj⟩ := j
  simp only [hV_apply, Pi.single_apply, Fin.mk.injEq, Pi.smul_apply, smul_eq_mul]
  split_ifs <;> simp_all

lemma fV_single (n : ℕ) (i : Fin (n + 1)) :
    fV (R := R) n (Pi.single i 1) =
      if h : i.val < n then ((i.val : R) + 1) • (Pi.single ⟨i.val + 1, by omega⟩ 1 : Fin (n + 1) → R)
      else 0 := by
  funext j
  obtain ⟨i, hi⟩ := i; obtain ⟨j, hj⟩ := j
  simp only [fV_apply, dite_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Pi.single_apply,
    Fin.mk.injEq]
  split_ifs <;> simp_all <;> omega

lemma eV_single (n : ℕ) (i : Fin (n + 1)) :
    eV (R := R) n (Pi.single i 1) =
      if h : 0 < i.val then ((n : R) - i.val + 1) • (Pi.single ⟨i.val - 1, by omega⟩ 1 : Fin (n + 1) → R)
      else 0 := by
  funext j
  obtain ⟨i, hi⟩ := i; obtain ⟨j, hj⟩ := j
  simp only [eV_apply, dite_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Pi.single_apply,
    Fin.mk.injEq]
  split_ifs <;> simp_all <;> first | omega | ring

/-! ### The map `V(N) → M` generated by a highest-weight vector -/

lemma mul_inverse_factorial_succ (k : ℕ) (hu : IsUnit ((k : R) + 1)) :
    ((k : R) + 1) * Ring.inverse ((k + 1).factorial : R) = Ring.inverse (k.factorial : R) := by
  rw [Nat.factorial_succ, Nat.cast_mul, Ring.mul_inverse_rev, mul_left_comm]
  push_cast
  rw [Ring.mul_inverse_cancel _ hu, mul_one]

namespace Rep

/-- `v_l ↦ fˡ w / l!`, the map `V(N) → M` generated by `w`. -/
noncomputable def hwMap (ρ : Rep R M) (w : M) (N : ℕ) : (Fin (N + 1) → R) →ₗ[R] M :=
  Fintype.linearCombination R fun l : Fin (N + 1) =>
    Ring.inverse (l.val.factorial : R) • (ρ.f ^ l.val) w

lemma hwMap_single (ρ : Rep R M) (w : M) (N : ℕ) (l : Fin (N + 1)) :
    ρ.hwMap w N (Pi.single l 1) = Ring.inverse (l.val.factorial : R) • (ρ.f ^ l.val) w := by
  simp [hwMap, Fintype.linearCombination_apply_single]

/-- A highest-weight vector `w` of weight `N` with `fᴺ⁺¹ w = 0` generates a map of
`sl₂`-modules `V(N) → M`, when `1, …, N` are units. -/
theorem hwMap_intertwines (ρ : Rep R M) {w : M} {N : ℕ} (he : ρ.e w = 0)
    (hh : ρ.h w = (N : R) • w) (hf : (ρ.f ^ (N + 1)) w = 0)
    (hu : ∀ k : ℕ, 0 < k → k ≤ N → IsUnit (k : R)) :
    Intertwines (V N) ρ (ρ.hwMap w N) := by
  refine ⟨?_, ?_, ?_⟩ <;> refine (Pi.basisFun R (Fin (N + 1))).ext fun i => ?_ <;>
    simp only [Pi.basisFun_apply, LinearMap.comp_apply, v_e, v_f, v_h]
  · rw [eV_single]
    split_ifs with hi
    · rw [map_smul, hwMap_single, hwMap_single, map_smul]
      obtain ⟨i, hiN⟩ := i
      obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by simp at hi; omega⟩
      simp only [Nat.add_sub_cancel]
      rw [ρ.e_f_pow_succ he hh k, smul_smul, smul_smul, ← mul_inverse_factorial_succ k
        (by exact_mod_cast hu (k + 1) (by omega) (by omega))]
      congr 1; push_cast; ring
    · obtain ⟨i, hiN⟩ := i
      have : i = 0 := by simp at hi; omega
      subst this
      simp [hwMap_single, he]
  · rw [fV_single]
    split_ifs with hi
    · rw [map_smul, hwMap_single, hwMap_single, map_smul, smul_smul,
        mul_inverse_factorial_succ _ (by exact_mod_cast hu (i.val + 1) (by omega) (by omega)),
        ← Module.End.mul_apply, ← pow_succ']
    · have : i.val = N := by omega
      rw [map_zero, hwMap_single, map_smul, ← Module.End.mul_apply, ← pow_succ', this, hf,
        smul_zero]
  · rw [hV_single, map_smul, hwMap_single, map_smul, ρ.h_f_pow hh, smul_comm]

end Rep

end Sl2Mod
