import MathlibExt.Sl2HighestWeight
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The Clebsch–Gordan decomposition `V(m) ⊗ V(n) ≅ ⊕_{k ≤ min(m,n)} V(m + n − 2k)`

Work in progress (qou-6fz0): coordinate vectors indexed by `ℕ` and their action, and the
highest-weight vectors `w_k` of `V(m) ⊗ V(n)`.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11, §11.2
-/

namespace Sl2Mod

open TensorProduct

variable (R : Type*) [CommRing R]

/-- The coordinate vector `v_i` of `V(m)`, indexed by `ℕ` and zero for `i > m`. -/
def vn (m i : ℕ) : Fin (m + 1) → R := if h : i ≤ m then Pi.single ⟨i, by omega⟩ 1 else 0

variable {R}

lemma vn_apply (m i : ℕ) (j : Fin (m + 1)) : vn R m i j = if i = j.val then 1 else 0 := by
  unfold vn
  split_ifs with h1 h2 h2
  · simp [Pi.single_apply, h2]
  · simp [Pi.single_apply, Fin.ext_iff]; omega
  · omega
  · rfl

lemma hV_vn (m i : ℕ) : hV (R := R) m (vn R m i) = ((m : R) - 2 * i) • vn R m i := by
  funext j; simp only [hV_apply, vn_apply, Pi.smul_apply, smul_eq_mul]
  split_ifs with h <;> simp [h]

lemma fV_vn (m i : ℕ) : fV (R := R) m (vn R m i) = ((i : R) + 1) • vn R m (i + 1) := by
  funext j; obtain ⟨j, hj⟩ := j
  simp only [fV_apply, vn_apply, Pi.smul_apply, smul_eq_mul]
  split_ifs <;> simp_all <;> omega

lemma eV_vn_zero (m : ℕ) : eV (R := R) m (vn R m 0) = 0 := by
  funext j; obtain ⟨j, hj⟩ := j
  simp only [eV_apply, vn_apply, Pi.zero_apply]
  split_ifs <;> simp_all

lemma eV_vn_succ (m i : ℕ) : eV (R := R) m (vn R m (i + 1)) = ((m : R) - i) • vn R m i := by
  funext j; obtain ⟨j, hj⟩ := j
  simp only [eV_apply, vn_apply, Pi.smul_apply, smul_eq_mul]
  split_ifs <;> simp_all
  all_goals first
    | omega
    | simp [show j = m by omega]

/-! ### `V(m) ⊗ V(n)` -/

variable (R) in
/-- `t_{ij} = v_i ⊗ v_j` in `V(m) ⊗ V(n)`, zero when `i > m` or `j > n`. -/
def tn (m n i j : ℕ) : (Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R) := vn R m i ⊗ₜ vn R n j

variable (R) in
/-- The `sl₂`-module `V(m) ⊗ V(n)`. -/
noncomputable def TV (m n : ℕ) : Rep R ((Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R)) :=
  (V m).tensor (V n)

lemma TV_h_tn (m n i j : ℕ) :
    (TV R m n).h (tn R m n i j) = ((m : R) + n - 2 * (i + j)) • tn R m n i j := by
  simp only [TV, Rep.tensor_h, LinearMap.add_apply, tn, LinearMap.rTensor_tmul,
    LinearMap.lTensor_tmul, v_h, hV_vn, smul_tmul', tmul_smul]
  rw [← add_tmul, ← add_smul]
  congr 2; ring

lemma TV_f_tn (m n i j : ℕ) :
    (TV R m n).f (tn R m n i j) =
      ((i : R) + 1) • tn R m n (i + 1) j + ((j : R) + 1) • tn R m n i (j + 1) := by
  simp only [TV, Rep.tensor_f, LinearMap.add_apply, tn, LinearMap.rTensor_tmul,
    LinearMap.lTensor_tmul, v_f, fV_vn, smul_tmul', tmul_smul]

lemma TV_e_tn (m n i j : ℕ) :
    (TV R m n).e (tn R m n i j) = eV m (vn R m i) ⊗ₜ vn R n j + vn R m i ⊗ₜ eV n (vn R n j) := by
  simp only [TV, Rep.tensor_e, LinearMap.add_apply, tn, LinearMap.rTensor_tmul,
    LinearMap.lTensor_tmul, v_e]

variable (R) in
/-- The coefficient `a_{k,i} = (−1)ⁱ (n−k+1)(n−k+2)⋯(n−k+i) · (m−i)(m−i−1)⋯(m−k+1)` of
`t_{i,k−i}` in the highest-weight vector `w_k`. -/
def hwCoef (m n k i : ℕ) : R :=
  (-1) ^ i * ((n - k + 1).ascFactorial i : ℕ) * ((m - i).descFactorial (k - i) : ℕ)

variable (R) in
/-- The highest-weight vector `w_k = Σ_{i ≤ k} a_{k,i} t_{i,k−i}` of `V(m) ⊗ V(n)`, of weight
`m + n − 2k`. -/
noncomputable def hwVec (m n k : ℕ) : (Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R) :=
  ∑ i ∈ Finset.range (k + 1), hwCoef R m n k i • tn R m n i (k - i)

lemma hwCoef_rec (m n k i : ℕ) (hi : i < k) (hkm : k ≤ m) (hkn : k ≤ n) :
    hwCoef R m n k (i + 1) * ((m : R) - i) + hwCoef R m n k i * ((n : R) - (k - (i + 1) : ℕ)) =
      0 := by
  unfold hwCoef
  have h1 : (n - k + 1).ascFactorial (i + 1) = (n - k + 1 + i) * (n - k + 1).ascFactorial i :=
    Nat.ascFactorial_succ
  have h2 : (m - i).descFactorial (k - i) = (m - i) * (m - (i + 1)).descFactorial (k - (i + 1)) := by
    have e1 : m - i = (m - (i + 1)) + 1 := by omega
    have e2 : k - i = (k - (i + 1)) + 1 := by omega
    rw [e1, e2, Nat.succ_descFactorial_succ]
  rw [h1, h2]
  push_cast [Nat.cast_sub (show k ≤ n by omega), Nat.cast_sub (show i ≤ m by omega),
    Nat.cast_sub (show i + 1 ≤ k by omega), Nat.cast_sub (show i + 1 ≤ m by omega)]
  ring

theorem TV_e_hwVec (m n k : ℕ) (hkm : k ≤ m) (hkn : k ≤ n) :
    (TV R m n).e (hwVec R m n k) = 0 := by
  unfold hwVec
  simp only [map_sum, map_smul, TV_e_tn, smul_add, Finset.sum_add_distrib]
  rw [Finset.sum_range_succ', Finset.sum_range_succ]
  simp only [eV_vn_zero, zero_tmul, tmul_zero, smul_zero, add_zero, Nat.sub_self]
  simp only [eV_vn_succ]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro i hi
  have hik : i < k := by simpa using hi
  rw [show k - i = (k - (i + 1)) + 1 by omega, eV_vn_succ]
  simp only [← smul_tmul', tmul_smul, smul_smul, ← add_smul]
  rw [hwCoef_rec m n k i hik hkm hkn, zero_smul]

end Sl2Mod
