import MathlibExt.QuantumCasimir.FiniteType
import MathlibExt.WeylSimplicity

/-!
# The Cartan matrix of type `A_m`

`finType_cartanA`: the Cartan matrix of `𝔰𝔩_{m+1}` is of finite type.

*Proof.* `a_{ij} = Σ_c B_{ic} B_{jc}` with `B_{ic} = δ_{c,i} − δ_{c,i+1}`, `c = 0, …, m`. So `Σ n_i a_{ij} n_j = Σ_c (Σ_i n_i B_{ic})²`, and
if all `Σ_i n_i B_{ic}` vanish then `n = 0`, by induction on the index. ∎

-- Ref: [humphreys1972introduction] J. E. Humphreys, Introduction to Lie algebras and representation theory, §11.4.
-/

set_option autoImplicit false

namespace QuantumWeight

open QWt

/-- `B_{ic} = δ_{c,i} − δ_{c,i+1}`: the simple root `α_i` in the coordinates `ε_c`. -/
def rootCoord {m : ℕ} (i : Fin m) (c : Fin (m + 1)) : ℤ := (if c = i.castSucc then 1 else 0) - if c = i.succ then 1 else 0

theorem cartanA_eq {m : ℕ} (i j : Fin m) : cartanA m i j = rootCoord j i.castSucc - rootCoord j i.succ := by
  simp only [cartanA, rootCoord, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
  split_ifs <;> omega

theorem sum_rootCoord_mul {m : ℕ} (i : Fin m) (f : Fin (m + 1) → ℤ) : ∑ c, rootCoord i c * f c = f i.castSucc - f i.succ := by
  simp only [rootCoord, sub_mul, ite_mul, one_mul, zero_mul, Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem finType_cartanA (m : ℕ) : FinType (cartanA m) fun _ => 1 where
  diag i := if_pos rfl
  pos_d _ := one_pos
  symm i j := by
    simp only [cartanA, Nat.cast_one, one_mul]
    split_ifs <;> omega
  pos n hn := by
    let y : Fin (m + 1) → ℤ := fun c => ∑ i, n i * rootCoord i c
    have h1 : ∀ i, ∑ j, cartanA m i j * n j = y i.castSucc - y i.succ := fun i => by
      simp only [cartanA_eq, mul_comm _ (n _), mul_sub, Finset.sum_sub_distrib, y]
    have h2 : ∑ i, (((1 : ℕ) : ℤ)) * (n i * ∑ j, cartanA m i j * n j) = ∑ c, y c * y c := by
      have h3 : ∀ c, y c * y c = ∑ i, n i * (rootCoord i c * y c) := fun c => by
        conv_lhs => rw [show y c = ∑ i, n i * rootCoord i c from rfl]
        rw [Finset.sum_mul]
        exact Finset.sum_congr rfl fun i _ => by rw [mul_assoc]
      simp only [h3]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [h1, ← Finset.mul_sum, sum_rootCoord_mul, Nat.cast_one, one_mul]
    rw [h2]
    refine lt_of_le_of_ne (Finset.sum_nonneg fun c _ => mul_self_nonneg _) fun h0 => hn ?_
    have h3 : ∀ c, y c = 0 := fun c =>
      mul_self_eq_zero.1 ((Finset.sum_eq_zero_iff_of_nonneg fun c _ => mul_self_nonneg _).1 h0.symm c (Finset.mem_univ _))
    have h4 : ∀ (r : ℕ) (hr : r < m), n ⟨r, hr⟩ = 0 := fun r => by
      induction r using Nat.strong_induction_on with
      | _ r ih =>
        intro hr
        have h5 := h3 (Fin.castSucc ⟨r, hr⟩)
        change ∑ i, n i * rootCoord i _ = 0 at h5
        rw [Finset.sum_eq_single_of_mem ⟨r, hr⟩ (Finset.mem_univ _) fun i _ hi => ?_] at h5
        · simpa [rootCoord, Fin.ext_iff] using h5
        · by_cases h : (i : ℕ) + 1 = r
          · rw [show i = ⟨i, i.2⟩ from rfl, ih i (by omega), zero_mul]
          · have h6 : r ≠ (i : ℕ) := fun e => hi (Fin.ext e.symm)
            simp [rootCoord, Fin.ext_iff, h6, Ne.symm h]
    exact funext fun i => h4 i i.2

theorem cartanA_nonpos {m : ℕ} (i j : Fin m) (h : i ≠ j) : cartanA m i j ≤ 0 := by
  rw [cartanA, if_neg fun e => h (Fin.ext e)]
  split_ifs <;> decide

end QuantumWeight
