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

theorem TV_h_hwVec (m n k : ℕ) :
    (TV R m n).h (hwVec R m n k) = ((m : R) + n - 2 * k) • hwVec R m n k := by
  unfold hwVec
  simp only [map_sum, map_smul, TV_h_tn, Finset.smul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hik : i ≤ k := by simp at hi; omega
  rw [smul_comm, Nat.cast_sub hik]
  congr 2; ring

/-! ### `f` is nilpotent on `V(m) ⊗ V(n)` -/

variable (R) in
/-- The span of the `t_{ij}` with `i + j ≥ p`. -/
def filt (m n p : ℕ) : Submodule R ((Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R)) :=
  Submodule.span R {x | ∃ i j, p ≤ i + j ∧ tn R m n i j = x}

lemma tn_mem_filt {m n p i j : ℕ} (h : p ≤ i + j) : tn R m n i j ∈ filt R m n p :=
  Submodule.subset_span ⟨i, j, h, rfl⟩

lemma TV_f_filt (m n p : ℕ) {x} (hx : x ∈ filt R m n p) : (TV R m n).f x ∈ filt R m n (p + 1) := by
  have : filt R m n p ≤ (filt R m n (p + 1)).comap (TV R m n).f := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, j, hij, rfl⟩
    simp only [SetLike.mem_coe, Submodule.mem_comap, TV_f_tn]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ (tn_mem_filt (by omega)))
      (Submodule.smul_mem _ _ (tn_mem_filt (by omega)))
  exact this hx

lemma vn_eq_zero {m i : ℕ} (h : m < i) : vn R m i = 0 := by
  unfold vn; rw [dif_neg (by omega)]

lemma filt_eq_bot (m n p : ℕ) (hp : m + n < p) : filt R m n p = ⊥ := by
  refine (Submodule.span_eq_bot).mpr ?_
  rintro _ ⟨i, j, hij, rfl⟩
  by_cases hi : m < i
  · simp [tn, vn_eq_zero hi]
  · simp [tn, vn_eq_zero (show n < j by omega)]

lemma TV_f_pow_filt (m n p r : ℕ) {x} (hx : x ∈ filt R m n p) :
    ((TV R m n).f ^ r) x ∈ filt R m n (p + r) := by
  induction r with
  | zero => simpa using hx
  | succ r ih => rw [pow_succ', Module.End.mul_apply, ← add_assoc]; exact TV_f_filt m n _ ih

lemma hwVec_mem_filt (m n k : ℕ) : hwVec R m n k ∈ filt R m n k :=
  Submodule.sum_mem _ fun i hi => Submodule.smul_mem _ _ (tn_mem_filt (by simp at hi; omega))

/-! ### The copy of `V(m + n − 2k)` generated by `w_k` -/

/-- Natural numbers up to `B` are units. -/
def UnitsUpTo (R : Type*) [CommRing R] (B : ℕ) : Prop := ∀ k : ℕ, 0 < k → k ≤ B → IsUnit (k : R)

lemma UnitsUpTo.mono {B B' : ℕ} (h : UnitsUpTo R B) (hB : B' ≤ B) : UnitsUpTo R B' :=
  fun k hk hkB => h k hk (hkB.trans hB)

theorem TV_f_pow_hwVec (m n k : ℕ) (hkm : k ≤ m) (hkn : k ≤ n)
    (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    ((TV R m n).f ^ (m + n - 2 * k + 1)) (hwVec R m n k) = 0 := by
  set N := m + n - 2 * k with hN
  set ρ := TV R m n
  have he : ρ.e (hwVec R m n k) = 0 := TV_e_hwVec m n k hkm hkn
  have hh : ρ.h (hwVec R m n k) = (N : R) • hwVec R m n k := by
    rw [TV_h_hwVec, hN, Nat.cast_sub (by omega)]; push_cast; ring_nf
  refine ρ.eq_zero_of_highest_weight (μ := (N : R) - 2 * (N + 1)) ?_ ?_ (m + n + 1) ?_ ?_
  · rw [ρ.e_f_pow_succ he hh]; simp
  · rw [ρ.h_f_pow hh]; push_cast; ring_nf
  · rw [← Module.End.mul_apply, ← pow_add]
    have := TV_f_pow_filt (R := R) m n k (N + 1 + (m + n + 1)) (hwVec_mem_filt m n k)
    rw [filt_eq_bot m n _ (by omega), Submodule.mem_bot] at this
    rwa [add_comm (m + n + 1)]
  · intro r hr
    have h1 : IsUnit ((r + 1 : ℕ) : R) := hu _ (by omega) (by omega)
    have h2 : IsUnit ((N + 2 + r : ℕ) : R) := hu _ (by omega) (by omega)
    have : ((r : R) + 1) * ((N : R) - 2 * (N + 1) - r) = -(((r + 1 : ℕ) : R) * ((N + 2 + r : ℕ) : R)) := by
      push_cast; ring
    rw [this]
    exact (h1.mul h2).neg

variable (R) in
/-- The map `V(m + n − 2k) → V(m) ⊗ V(n)` generated by `w_k`. -/
noncomputable def cgIncl (m n k : ℕ) :
    (Fin (m + n - 2 * k + 1) → R) →ₗ[R] (Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R) :=
  (TV R m n).hwMap (hwVec R m n k) (m + n - 2 * k)

theorem cgIncl_intertwines (m n k : ℕ) (hkm : k ≤ m) (hkn : k ≤ n)
    (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    Intertwines (V (m + n - 2 * k)) (TV R m n) (cgIncl R m n k) := by
  refine (TV R m n).hwMap_intertwines (TV_e_hwVec m n k hkm hkn) ?_
    (TV_f_pow_hwVec m n k hkm hkn hu) (fun j hj hjN => hu j hj (by omega))
  rw [TV_h_hwVec, Nat.cast_sub (by omega)]; push_cast; ring_nf

end Sl2Mod
