import QOU.MathlibExt.Stepanov.Nonvanishing
import QOU.MathlibExt.Stepanov.LinearAlgebra

/-!
# Stepanov's method: the size of a level set

`L * #{x | g(x) ^ c = 1} ≤ (K - 1) + (J - 1) * q + (d - 1) * c * m` once the parameters
leave room for the auxiliary polynomial (`card_level_le`).
-/

set_option autoImplicit false

open Polynomial

namespace Polynomial.Stepanov

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

theorem natDegree_auxPoly_le {g : F[X]} {m c K d J : ℕ} (hg : g.natDegree = m)
    (r : Fin d → Fin J → F[X]) (hr : ∀ t j, (r t j).degree < K) :
    (auxPoly g c (Fintype.card F) r).natDegree
      ≤ (K - 1) + (J - 1) * Fintype.card F + (d - 1) * c * m := by
  have hr' : ∀ t j, (r t j).natDegree ≤ K - 1 := fun t j => by
    by_cases h0 : r t j = 0
    · rw [h0, natDegree_zero]; omega
    · have := hr t j
      rw [degree_eq_natDegree h0, Nat.cast_lt] at this
      omega
  refine natDegree_sum_le_of_forall_le _ _ fun t _ => natDegree_mul_le.trans (add_le_add
    (natDegree_sum_le_of_forall_le _ _ fun j _ => natDegree_mul_le.trans (add_le_add (hr' t j)
      ((natDegree_X_pow_le _).trans (Nat.mul_le_mul_right _ (by have := j.2; omega)))))
    (natDegree_pow_le.trans ?_))
  rw [hg, mul_assoc, mul_assoc]
  exact Nat.mul_le_mul_right _ (by have := t.2; omega)

theorem card_level_le {g : F[X]} {m c d K J L : ℕ} (hqc : Fintype.card F = d * c + 1)
    (hK0 : 0 < K) (hKm : K + m ≤ c) (hcop : Nat.Coprime m d) (hg : g.natDegree = m)
    (hg0 : g ≠ 0) (hL : L ≤ Fintype.card F) (hdim : L * (J + K + L * m) < d * (J * K)) :
    L * (Finset.univ.filter fun x => g.eval x ^ c = 1).card
      ≤ (K - 1) + (J - 1) * Fintype.card F + (d - 1) * c * m := by
  obtain ⟨r, hr, ⟨t₀, j₀, hne⟩, hz⟩ :=
    exists_taylorCoeff_eq_zero (c := c) g hK0 hg.le hdim
  have hR : auxPoly g c (Fintype.card F) r ≠ 0 := fun h0 =>
    hne (eq_zero_of_sum_eq_zero hqc hKm hcop hg hg0 r hr h0 t₀ j₀)
  have hc : 0 < c := by omega
  set S := Finset.univ.filter fun x => g.eval x ^ c = 1
  have hdvd : ∏ x ∈ S, (X - C x) ^ L ∣ auxPoly g c (Fintype.card F) r := by
    refine Finset.prod_dvd_of_coprime
      (fun a _ b _ hab => (pairwise_coprime_X_sub_C Function.injective_id hab).pow) fun x hx => ?_
    exact pow_dvd_auxPoly hL r (Finset.mem_filter.1 hx).2 hc hz
  have hdeg := natDegree_le_of_dvd hdvd hR
  rw [natDegree_prod_of_monic _ _ fun x _ => (monic_X_sub_C x).pow L] at hdeg
  simp only [natDegree_pow, natDegree_X_sub_C, mul_one, Finset.sum_const, smul_eq_mul] at hdeg
  rw [mul_comm]
  exact hdeg.trans (natDegree_auxPoly_le hg r hr)

end Polynomial.Stepanov
