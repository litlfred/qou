import MathlibExt.Sl2HighestWeight
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.LinearCombination

/-!
# The Clebsch–Gordan decomposition `V(m) ⊗ V(n) ≅ ⊕_{k ≤ min(m,n)} V(m + n − 2k)`

Over any commutative ring `R` in which `1, …, 2(m+n)+2` are units (`UnitsUpTo`):

* `hwVec R m n k = Σ_{i ≤ k} a_{k,i} v_i ⊗ v_{k−i}`, with integral coefficients
  `a_{k,i} = (−1)ⁱ (n−k+1)⋯(n−k+i) · (m−i)⋯(m−k+1)`, is a highest-weight vector of weight
  `m + n − 2k` (`tv_e_hwVec`, `tv_h_hwVec`), and generates a copy `cgIncl` of `V(m + n − 2k)`;
* `cgMap : ⊕_{k ≤ min(m,n)} V(m + n − 2k) → V(m) ⊗ V(n)` is a map of `sl₂`-modules
  (`cgMap_intertwines`), injective because the summands have distinct Casimir eigenvalues
  `N(N+2)` (`cgMap_injective`), and surjective by induction on the weight, using the
  rising-factorial Vandermonde identity (`cgMap_surjective`);
* for `m = n` the swap acts on the summand `V(2n − 2k)` by `(−1)ᵏ` (`comm_cgIncl`), with no unit
  hypothesis.

`su2_clebsch_gordan` collects these as the cited statement. In spin labels `V_j = V(2j)`.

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

lemma tv_h_tn (m n i j : ℕ) :
    (TV R m n).h (tn R m n i j) = ((m : R) + n - 2 * (i + j)) • tn R m n i j := by
  simp only [TV, Rep.tensor_h, LinearMap.add_apply, tn, LinearMap.rTensor_tmul,
    LinearMap.lTensor_tmul, v_h, hV_vn, smul_tmul', tmul_smul]
  rw [← add_tmul, ← add_smul]
  congr 2; ring

lemma tv_f_tn (m n i j : ℕ) :
    (TV R m n).f (tn R m n i j) =
      ((i : R) + 1) • tn R m n (i + 1) j + ((j : R) + 1) • tn R m n i (j + 1) := by
  simp only [TV, Rep.tensor_f, LinearMap.add_apply, tn, LinearMap.rTensor_tmul,
    LinearMap.lTensor_tmul, v_f, fV_vn, smul_tmul', tmul_smul]

lemma tv_e_tn (m n i j : ℕ) :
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

theorem tv_e_hwVec (m n k : ℕ) (hkm : k ≤ m) (hkn : k ≤ n) :
    (TV R m n).e (hwVec R m n k) = 0 := by
  unfold hwVec
  simp only [map_sum, map_smul, tv_e_tn, smul_add, Finset.sum_add_distrib]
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

theorem tv_h_hwVec (m n k : ℕ) :
    (TV R m n).h (hwVec R m n k) = ((m : R) + n - 2 * k) • hwVec R m n k := by
  unfold hwVec
  simp only [map_sum, map_smul, tv_h_tn, Finset.smul_sum]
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

lemma tv_f_filt (m n p : ℕ) {x} (hx : x ∈ filt R m n p) : (TV R m n).f x ∈ filt R m n (p + 1) := by
  have : filt R m n p ≤ (filt R m n (p + 1)).comap (TV R m n).f := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, j, hij, rfl⟩
    simp only [SetLike.mem_coe, Submodule.mem_comap, tv_f_tn]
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

lemma tv_f_pow_filt (m n p r : ℕ) {x} (hx : x ∈ filt R m n p) :
    ((TV R m n).f ^ r) x ∈ filt R m n (p + r) := by
  induction r with
  | zero => simpa using hx
  | succ r ih => rw [pow_succ', Module.End.mul_apply, ← add_assoc]; exact tv_f_filt m n _ ih

lemma hwVec_mem_filt (m n k : ℕ) : hwVec R m n k ∈ filt R m n k :=
  Submodule.sum_mem _ fun i hi => Submodule.smul_mem _ _ (tn_mem_filt (by simp at hi; omega))

/-! ### The copy of `V(m + n − 2k)` generated by `w_k` -/

/-- Natural numbers up to `B` are units. -/
def UnitsUpTo (R : Type*) [CommRing R] (B : ℕ) : Prop := ∀ k : ℕ, 0 < k → k ≤ B → IsUnit (k : R)

lemma UnitsUpTo.mono {B B' : ℕ} (h : UnitsUpTo R B) (hB : B' ≤ B) : UnitsUpTo R B' :=
  fun k hk hkB => h k hk (hkB.trans hB)

theorem tv_f_pow_hwVec (m n k : ℕ) (hkm : k ≤ m) (hkn : k ≤ n)
    (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    ((TV R m n).f ^ (m + n - 2 * k + 1)) (hwVec R m n k) = 0 := by
  set N := m + n - 2 * k with hN
  set ρ := TV R m n
  have he : ρ.e (hwVec R m n k) = 0 := tv_e_hwVec m n k hkm hkn
  have hh : ρ.h (hwVec R m n k) = (N : R) • hwVec R m n k := by
    rw [tv_h_hwVec, hN, Nat.cast_sub (by omega)]; push_cast; ring_nf
  refine ρ.eq_zero_of_highest_weight (μ := (N : R) - 2 * (N + 1)) ?_ ?_ (m + n + 1) ?_ ?_
  · rw [ρ.e_f_pow_succ he hh]; simp
  · rw [ρ.h_f_pow hh]; push_cast; ring_nf
  · rw [← Module.End.mul_apply, ← pow_add]
    have := tv_f_pow_filt (R := R) m n k (N + 1 + (m + n + 1)) (hwVec_mem_filt m n k)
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
  refine (TV R m n).hwMap_intertwines (tv_e_hwVec m n k hkm hkn) ?_
    (tv_f_pow_hwVec m n k hkm hkn hu) (fun j hj hjN => hu j hj (by omega))
  rw [tv_h_hwVec, Nat.cast_sub (by omega)]; push_cast; ring_nf

/-! ### The Casimir -/

section Casimir

variable {M : Type*} [AddCommGroup M] [Module R M] {N' : Type*} [AddCommGroup N'] [Module R N']

/-- The Casimir `4fe + h² + 2h` (that is, `2(ef + fe) + h²`). -/
def Rep.cas (ρ : Rep R M) : Module.End R M := (4 : R) • (ρ.f * ρ.e) + ρ.h * ρ.h + (2 : R) • ρ.h

lemma Intertwines.cas_apply {ρ : Rep R M} {σ : Rep R N'} {φ : M →ₗ[R] N'}
    (hφ : Intertwines ρ σ φ) (x : M) : φ (ρ.cas x) = σ.cas (φ x) := by
  have he : ∀ y, φ (ρ.e y) = σ.e (φ y) := fun y => LinearMap.congr_fun hφ.e y
  have hf : ∀ y, φ (ρ.f y) = σ.f (φ y) := fun y => LinearMap.congr_fun hφ.f y
  have hh : ∀ y, φ (ρ.h y) = σ.h (φ y) := fun y => LinearMap.congr_fun hφ.h y
  simp only [Rep.cas, LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, map_add,
    map_smul, he, hf, hh]

lemma cas_V (N : ℕ) (v : Fin (N + 1) → R) : (V (R := R) N).cas v = ((N : R) * (N + 2)) • v := by
  funext i
  obtain ⟨i, hi⟩ := i
  simp only [Rep.cas, LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, v_e, v_f,
    v_h, Pi.add_apply, Pi.smul_apply, smul_eq_mul, fV_apply, eV_apply, hV_apply]
  split_ifs with h1 h2
  · have : (⟨i - 1 + 1, by omega⟩ : Fin (N + 1)) = ⟨i, hi⟩ := Fin.ext (by simp; omega)
    rw [this, Nat.cast_sub (by omega)]; push_cast; ring
  · omega
  · have : i = 0 := by omega
    subst this; simp; ring

/-- If `φ : V(N) → M` intertwines, `eˡ φ(v_l) = N(N−1)⋯(N−l+1) φ(v_0)`. -/
lemma Intertwines.e_pow_single {ρ : Rep R M} {N : ℕ} {φ : (Fin (N + 1) → R) →ₗ[R] M}
    (hφ : Intertwines (V N) ρ φ) (l : ℕ) (hl : l ≤ N) :
    (ρ.e ^ l) (φ (Pi.single ⟨l, by omega⟩ 1)) = (N.descFactorial l : R) • φ (Pi.single 0 1) := by
  induction l with
  | zero => simp
  | succ l ih =>
    have he : ∀ y, φ (eV N y) = ρ.e (φ y) := fun y => LinearMap.congr_fun hφ.e y
    rw [pow_succ, Module.End.mul_apply, ← he, eV_single, dif_pos (by simp)]
    simp only [map_smul]
    rw [show (⟨l + 1 - 1, by omega⟩ : Fin (N + 1)) = ⟨l, by omega⟩ from Fin.ext (by simp),
      ih (by omega), smul_smul, Nat.descFactorial_succ, Nat.cast_mul, Nat.cast_sub (by omega)]
    congr 1; push_cast; ring


end Casimir

/-! ### Injectivity -/

variable (R) in
/-- The coordinate of `t_{ij}` in `V(m) ⊗ V(n)`. -/
noncomputable def coordT (m n : ℕ) (i : Fin (m + 1)) (j : Fin (n + 1)) :
    (Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R) →ₗ[R] R :=
  TensorProduct.lift ((LinearMap.mul R R).compl₁₂ (LinearMap.proj i) (LinearMap.proj j))

lemma coordT_tn (m n a b : ℕ) (i : Fin (m + 1)) (j : Fin (n + 1)) :
    coordT R m n i j (tn R m n a b) =
      (if a = i.val then 1 else 0) * (if b = j.val then 1 else 0) := by
  simp [coordT, tn, vn_apply]

lemma coordT_hwVec (m n k : ℕ) (hkn : k ≤ n) :
    coordT R m n 0 ⟨k, by omega⟩ (hwVec R m n k) = (m.descFactorial k : R) := by
  unfold hwVec
  rw [map_sum, Finset.sum_eq_single 0]
  · simp [coordT_tn, hwCoef]
  · intro i _ hi; simp [coordT_tn, hi]
  · simp

lemma isUnit_descFactorial {B : ℕ} (hu : UnitsUpTo R B) {N l : ℕ} (hl : l ≤ N) (hN : N ≤ B) :
    IsUnit (N.descFactorial l : R) := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [Nat.descFactorial_succ, Nat.cast_mul]
    exact (hu _ (by omega) (by omega)).mul (ih (by omega))

lemma isUnit_natCast_sub {B : ℕ} (hu : UnitsUpTo R B) {a b : ℕ} (hab : a ≠ b) (ha : a ≤ B)
    (hb : b ≤ B) : IsUnit ((a : R) - b) := by
  rcases lt_or_gt_of_ne hab with h | h
  · have : (a : R) - b = -((b - a : ℕ) : R) := by rw [Nat.cast_sub h.le]; ring
    rw [this]; exact (hu _ (by omega) (by omega)).neg
  · rw [← Nat.cast_sub h.le]; exact hu _ (by omega) (by omega)

theorem cgIncl_injective (m n k : ℕ) (hkm : k ≤ m) (hkn : k ≤ n)
    (hu : UnitsUpTo R (2 * (m + n) + 2)) : Function.Injective (cgIncl R m n k) := by
  set N := m + n - 2 * k with hN
  have hint := cgIncl_intertwines m n k hkm hkn hu
  have hh : ∀ y, cgIncl R m n k (hV N y) = (TV R m n).h (cgIncl R m n k y) :=
    fun y => LinearMap.congr_fun hint.h y
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro y hy
  have hx : ∀ l ∈ (Finset.univ : Finset (Fin (N + 1))),
      cgIncl R m n k (Pi.single l (y l)) = 0 := by
    refine eq_zero_of_sum_eigen (TV R m n).h (fun l : Fin (N + 1) => (N : R) - 2 * l.val)
      Finset.univ ?_ _ ?_ ?_
    · intro i _ j _ hij
      have : (N : R) - 2 * i.val - (N - 2 * j.val) = ((2 * j.val : ℕ) : R) - ((2 * i.val : ℕ) : R) := by
        push_cast; ring
      rw [this]
      exact isUnit_natCast_sub hu (fun h => hij (Fin.ext (by omega))) (by omega) (by omega)
    · intro l _
      rw [← hh, show Pi.single l (y l) = y l • (Pi.single l 1 : Fin (N + 1) → R) by
        rw [← Pi.single_smul, smul_eq_mul, mul_one], map_smul, hV_single, smul_comm, map_smul,
        map_smul]
    · rw [← map_sum, Finset.univ_sum_single]; exact hy
  funext l
  have h0 := hx l (Finset.mem_univ _)
  rw [show Pi.single l (y l) = y l • (Pi.single l 1 : Fin (N + 1) → R) by
    rw [← Pi.single_smul, smul_eq_mul, mul_one], map_smul] at h0
  have h1 := congrArg (fun z => coordT R m n 0 ⟨k, by omega⟩ (((TV R m n).e ^ l.val) z)) h0
  have hl : (Pi.single l 1 : Fin (N + 1) → R) = Pi.single ⟨l.val, by omega⟩ 1 := rfl
  simp only [map_smul, map_zero] at h1
  rw [hl, hint.e_pow_single l.val (by omega), map_smul] at h1
  have h00 : cgIncl R m n k (Pi.single 0 1) = hwVec R m n k := by
    simp [cgIncl, Rep.hwMap_single]
  rw [h00, coordT_hwVec m n k hkn, smul_eq_mul, smul_eq_mul] at h1
  have hu1 := isUnit_descFactorial hu (N := N) (l := l.val) (by omega) (by omega)
  have hu2 := isUnit_descFactorial hu (N := m) (l := k) hkm (by omega)
  have h2 : y l * ((N.descFactorial l.val : R) * (m.descFactorial k : R)) = 0 := by
    simpa using h1
  exact (hu1.mul hu2).mul_left_eq_zero.mp h2

/-! ### The direct sum `⊕_{k ≤ min(m,n)} V(m + n − 2k)` and the Clebsch–Gordan map -/

/-- The product of a family of `sl₂`-modules. -/
def Rep.pi {ι : Type*} {Mi : ι → Type*} [∀ i, AddCommGroup (Mi i)] [∀ i, Module R (Mi i)]
    (ρ : ∀ i, Rep R (Mi i)) : Rep R (∀ i, Mi i) :=
  Rep.ofApply (LinearMap.pi fun i => (ρ i).e ∘ₗ LinearMap.proj i)
    (LinearMap.pi fun i => (ρ i).f ∘ₗ LinearMap.proj i)
    (LinearMap.pi fun i => (ρ i).h ∘ₗ LinearMap.proj i)
    (fun x => funext fun i => by simp [(ρ i).ef_apply])
    (fun x => funext fun i => by simp [(ρ i).he_apply])
    (fun x => funext fun i => by simp [(ρ i).hf_apply])

variable (R) in
/-- `⊕_{k ≤ min(m,n)} V(m + n − 2k)`. -/
abbrev CGDom (m n : ℕ) := (k : Fin (min m n + 1)) → (Fin (m + n - 2 * k.val + 1) → R)

variable (R) in
/-- The `sl₂`-module `⊕_{k ≤ min(m,n)} V(m + n − 2k)`. -/
def cgDomRep (m n : ℕ) : Rep R (CGDom R m n) := Rep.pi fun k => V (m + n - 2 * k.val)

variable (R) in
/-- The Clebsch–Gordan map `⊕_{k ≤ min(m,n)} V(m + n − 2k) → V(m) ⊗ V(n)`. -/
noncomputable def cgMap (m n : ℕ) : CGDom R m n →ₗ[R] (Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R) :=
  ∑ k : Fin (min m n + 1), (cgIncl R m n k.val).comp (LinearMap.proj k)

lemma cgMap_apply (m n : ℕ) (y : CGDom R m n) :
    cgMap R m n y = ∑ k : Fin (min m n + 1), cgIncl R m n k.val (y k) := by
  simp [cgMap]

theorem cgMap_intertwines (m n : ℕ) (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    Intertwines (cgDomRep R m n) (TV R m n) (cgMap R m n) := by
  have hk : ∀ k : Fin (min m n + 1), k.val ≤ m ∧ k.val ≤ n := fun k => by
    have := k.isLt; constructor <;> omega
  have hI := fun k : Fin (min m n + 1) => cgIncl_intertwines (R := R) m n k.val (hk k).1 (hk k).2 hu
  refine ⟨?_, ?_, ?_⟩ <;> refine LinearMap.ext fun y => ?_ <;>
    simp only [LinearMap.comp_apply, cgMap_apply, map_sum]
  · exact Finset.sum_congr rfl fun k _ => LinearMap.congr_fun (hI k).e (y k)
  · exact Finset.sum_congr rfl fun k _ => LinearMap.congr_fun (hI k).f (y k)
  · exact Finset.sum_congr rfl fun k _ => LinearMap.congr_fun (hI k).h (y k)

theorem cgMap_injective (m n : ℕ) (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    Function.Injective (cgMap R m n) := by
  have hk : ∀ k : Fin (min m n + 1), k.val ≤ m ∧ k.val ≤ n := fun k => by
    have := k.isLt; constructor <;> omega
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro y hy
  have hx : ∀ k ∈ (Finset.univ : Finset (Fin (min m n + 1))), cgIncl R m n k.val (y k) = 0 := by
    refine eq_zero_of_sum_eigen (TV R m n).cas
      (fun k : Fin (min m n + 1) => ((m + n - 2 * k.val : ℕ) : R) * ((m + n - 2 * k.val : ℕ) + 2))
      Finset.univ ?_ _ ?_ ?_
    · intro i _ j _ hij
      have hi := hk i; have hj := hk j
      have : ((m + n - 2 * i.val : ℕ) : R) * ((m + n - 2 * i.val : ℕ) + 2) -
          ((m + n - 2 * j.val : ℕ) : R) * ((m + n - 2 * j.val : ℕ) + 2) =
          (((m + n - 2 * i.val : ℕ) : R) - ((m + n - 2 * j.val : ℕ) : R)) *
            ((m + n - 2 * i.val + (m + n - 2 * j.val) + 2 : ℕ) : R) := by
        push_cast; ring
      rw [this]
      refine (isUnit_natCast_sub hu ?_ (by omega) (by omega)).mul (hu _ (by omega) (by omega))
      intro h; exact hij (Fin.ext (by omega))
    · intro k _
      rw [← (cgIncl_intertwines (R := R) m n k.val (hk k).1 (hk k).2 hu).cas_apply, cas_V,
        map_smul]
    · rw [← cgMap_apply]; exact hy
  funext k
  exact cgIncl_injective m n k.val (hk k).1 (hk k).2 hu
    ((hx k (Finset.mem_univ _)).trans (map_zero _).symm)

/-! ### Surjectivity -/

/-- Vandermonde for rising factorials: `(x+y)^{(p)} = Σ_{i+j=p} C(p,i) x^{(i)} y^{(j)}`. -/
theorem _root_.Nat.ascFactorial_add_eq_sum (x y : ℕ) : ∀ p : ℕ,
    (x + y).ascFactorial p =
      ∑ ij ∈ Finset.antidiagonal p, p.choose ij.1 * (x.ascFactorial ij.1 * y.ascFactorial ij.2)
  | 0 => by simp
  | p + 1 => by
    have hs := Finset.sum_antidiagonal_choose_succ_mul (R := ℕ)
      (fun i j => x.ascFactorial i * y.ascFactorial j) p
    simp only [Nat.cast_id] at hs
    rw [hs, Nat.ascFactorial_succ, ascFactorial_add_eq_sum x y p, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun ij hij => ?_
    rw [Finset.mem_antidiagonal] at hij
    rw [Nat.choose_symm_of_eq_add hij.symm, Nat.ascFactorial_succ, Nat.ascFactorial_succ]
    have : x + y + p = (x + ij.1) + (y + ij.2) := by omega
    rw [this]; ring

lemma isUnit_ascFactorial {B : ℕ} (hu : UnitsUpTo R B) {x l : ℕ} (hx : 0 < x) (hB : x + l ≤ B + 1) :
    IsUnit (x.ascFactorial l : R) := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [Nat.ascFactorial_succ, Nat.cast_mul]
    exact (hu _ (by omega) (by omega)).mul (ih (by omega))

lemma isUnit_factorial {B : ℕ} (hu : UnitsUpTo R B) {p : ℕ} (hp : p ≤ B) :
    IsUnit (p.factorial : R) := by
  rw [← Nat.descFactorial_self]; exact isUnit_descFactorial hu le_rfl hp

lemma isUnit_choose {B : ℕ} (hu : UnitsUpTo R B) {p q : ℕ} (hq : q ≤ p) (hp : p ≤ B) :
    IsUnit (p.choose q : R) := by
  have h := isUnit_factorial hu hp
  rw [← Nat.choose_mul_factorial_mul_factorial hq, Nat.cast_mul, Nat.cast_mul, mul_assoc] at h
  exact isUnit_of_mul_isUnit_left h

lemma vn_val (m : ℕ) (i : Fin (m + 1)) : vn R m i.val = Pi.single i 1 := by
  simp [vn, i.is_le]

/-- `V(m) ⊗ V(n)` is spanned by the `t_{ij}`. -/
lemma mem_of_tn_mem (m n : ℕ) (S : Submodule R ((Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R)))
    (h : ∀ i j, tn R m n i j ∈ S) (x) : x ∈ S := by
  induction x using TensorProduct.induction_on with
  | zero => exact S.zero_mem
  | tmul x y =>
    rw [pi_eq_sum_univ' x, pi_eq_sum_univ' y, TensorProduct.sum_tmul]
    refine S.sum_mem fun i _ => ?_
    rw [TensorProduct.tmul_sum]
    refine S.sum_mem fun j _ => ?_
    rw [TensorProduct.smul_tmul_smul]
    refine S.smul_mem _ ?_
    have := h i.val j.val
    rwa [tn, vn_val, vn_val] at this
  | add x y hx hy => exact S.add_mem hx hy

theorem cgMap_surjective (m n : ℕ) (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    Function.Surjective (cgMap R m n) := by
  set S := LinearMap.range (cgMap R m n)
  have hI := cgMap_intertwines (R := R) m n hu
  have hf : ∀ x ∈ S, (TV R m n).f x ∈ S := by
    rintro _ ⟨y, rfl⟩
    exact ⟨(cgDomRep R m n).f y, LinearMap.congr_fun hI.f y⟩
  have hw : ∀ k, k ≤ m → k ≤ n → hwVec R m n k ∈ S := by
    intro k hkm hkn
    refine ⟨Pi.single (⟨k, by omega⟩ : Fin (min m n + 1)) (Pi.single 0 1), ?_⟩
    rw [cgMap_apply, Finset.sum_eq_single (⟨k, by omega⟩ : Fin (min m n + 1))]
    · simp [cgIncl, Rep.hwMap_single]
    · intro b _ hb; simp [Pi.single_eq_of_ne hb]
    · simp
  have hB : ∀ k, 0 < k → k ≤ m + n + 1 → IsUnit (k : R) := fun k hk hkB => hu k hk (by omega)
  -- level by level
  have main : ∀ p, ∀ i, i ≤ p → tn R m n i (p - i) ∈ S := by
    intro p
    induction p using Nat.strong_induction_on with
    | _ p ih =>
    by_cases hpmn : m + n < p
    · intro i _
      by_cases him : m < i
      · simp [tn, vn_eq_zero him]
      · simp [tn, vn_eq_zero (show n < p - i by omega)]
    -- the chain `t_{i,p−i} ≡ (−1)ⁱ C(p,i) t_{0,p}`
    have hprev : ∀ i, i + 1 ≤ p → tn R m n i (p - (i + 1)) ∈ S := fun i hi => by
      have := ih (p - 1) (by omega) i (by omega)
      rwa [show p - 1 - i = p - (i + 1) by omega] at this
    have Q : ∀ i, i ≤ p →
        tn R m n i (p - i) - ((-1 : R) ^ i * (p.choose i : R)) • tn R m n 0 p ∈ S := by
      intro i
      induction i with
      | zero => intro _; simp
      | succ i ihi =>
        intro hip
        have h1 := hf _ (hprev i hip)
        rw [tv_f_tn, show p - (i + 1) + 1 = p - i by omega] at h1
        have h2 := ihi (by omega)
        have hc : ((i : R) + 1) * ((-1 : R) ^ (i + 1) * (p.choose (i + 1) : R)) =
            -(((p - i : ℕ) : R) * ((-1 : R) ^ i * (p.choose i : R))) := by
          have := congrArg (fun z : ℕ => (z : R)) (Nat.choose_succ_right_eq p i)
          push_cast at this
          rw [pow_succ]
          linear_combination (-(-1 : R) ^ i) * this
        have h3 : ((i : R) + 1) • (tn R m n (i + 1) (p - (i + 1)) -
            ((-1 : R) ^ (i + 1) * (p.choose (i + 1) : R)) • tn R m n 0 p) ∈ S := by
          have e : ((i : R) + 1) • (tn R m n (i + 1) (p - (i + 1)) -
              ((-1 : R) ^ (i + 1) * (p.choose (i + 1) : R)) • tn R m n 0 p) =
              (((i : R) + 1) • tn R m n (i + 1) (p - (i + 1)) +
                ((p - (i + 1) : ℕ) + 1 : R) • tn R m n i (p - i)) -
              ((p - (i + 1) : ℕ) + 1 : R) • (tn R m n i (p - i) -
                ((-1 : R) ^ i * (p.choose i : R)) • tn R m n 0 p) := by
            rw [smul_sub, smul_smul, smul_sub, smul_smul, hc,
              show ((p - (i + 1) : ℕ) : R) + 1 = ((p - i : ℕ) : R) by
                rw [show p - i = (p - (i + 1)) + 1 by omega]; push_cast; ring]
            module
          rw [e]
          exact S.sub_mem h1 (S.smul_mem _ h2)
        have hu1 : IsUnit ((i : R) + 1) := by exact_mod_cast hB (i + 1) (by omega) (by omega)
        exact (Submodule.smul_mem_iff_of_isUnit S hu1).mp h3
    have h0 : tn R m n 0 p ∈ S := by
      by_cases hpn : n < p
      · simp [tn, vn_eq_zero hpn]
      by_cases hpm : m < p
      · have h := Q (m + 1) (by omega)
        rw [show tn R m n (m + 1) (p - (m + 1)) = 0 by
          simp [tn, vn_eq_zero (show m < m + 1 by omega)], zero_sub, neg_mem_iff] at h
        have hu' : IsUnit ((-1 : R) ^ (m + 1) * (p.choose (m + 1) : R)) :=
          ((isUnit_neg_one (α := R)).pow _).mul (isUnit_choose hu (by omega) (by omega))
        exact (Submodule.smul_mem_iff_of_isUnit S hu').mp h
      · have hwp := hw p (by omega) (by omega)
        set c := ∑ i ∈ Finset.range (p + 1), hwCoef R m n p i * ((-1 : R) ^ i * (p.choose i : R))
        have hsum : hwVec R m n p - c • tn R m n 0 p =
            ∑ i ∈ Finset.range (p + 1), hwCoef R m n p i •
              (tn R m n i (p - i) - ((-1 : R) ^ i * (p.choose i : R)) • tn R m n 0 p) := by
          simp only [hwVec, c, smul_sub, Finset.sum_sub_distrib, Finset.sum_smul, smul_smul]
        have hmem : c • tn R m n 0 p ∈ S := by
          have hs : (∑ i ∈ Finset.range (p + 1), hwCoef R m n p i •
              (tn R m n i (p - i) - ((-1 : R) ^ i * (p.choose i : R)) • tn R m n 0 p)) ∈ S :=
            S.sum_mem fun i hi => S.smul_mem _ (Q i (by have := Finset.mem_range.mp hi; omega))
          have := S.sub_mem hwp hs
          rw [← hsum, sub_sub_cancel] at this
          exact this
        have hval : c = (((n - p + 1) + (m - p + 1)).ascFactorial p : R) := by
          rw [Nat.ascFactorial_add_eq_sum, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
            Nat.cast_sum]
          refine Finset.sum_congr rfl fun i hi => ?_
          have hip : i ≤ p := by simp at hi; omega
          have hd : (m - i).descFactorial (p - i) = (m - p + 1).ascFactorial (p - i) := by
            rw [← Nat.add_descFactorial_eq_ascFactorial]; congr 1; omega
          have h1 : ((-1 : R) ^ i) * (-1) ^ i = 1 := by rw [← mul_pow]; simp
          simp only [hwCoef, hd, Nat.cast_mul]
          linear_combination ((n - p + 1).ascFactorial i : R) *
            ((m - p + 1).ascFactorial (p - i) : R) * (p.choose i : R) * h1
        have hcu : IsUnit c := by
          rw [hval]; exact isUnit_ascFactorial hu (by omega) (by omega)
        exact (Submodule.smul_mem_iff_of_isUnit S hcu).mp hmem
    intro i hi
    have := S.add_mem (Q i hi) (S.smul_mem ((-1 : R) ^ i * (p.choose i : R)) h0)
    rwa [sub_add_cancel] at this
  have hall : ∀ i j, tn R m n i j ∈ S := fun i j => by
    have := main (i + j) i (by omega)
    rwa [Nat.add_sub_cancel_left] at this
  intro x
  exact LinearMap.mem_range.mp (mem_of_tn_mem m n S hall x)

/-! ### The theorem, and the symmetric and alternating parts when `m = n` -/

/-- **Clebsch–Gordan.** Over a commutative ring in which `1, …, 2(m+n)+2` are units,
`cgMap : ⊕_{k ≤ min(m,n)} V(m + n − 2k) → V(m) ⊗ V(n)` is an isomorphism of `sl₂`-modules. -/
theorem clebsch_gordan (m n : ℕ) (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    ∃ Φ : CGDom R m n ≃ₗ[R] (Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R),
      Intertwines (cgDomRep R m n) (TV R m n) Φ.toLinearMap ∧ ∀ y, Φ y = cgMap R m n y :=
  ⟨LinearEquiv.ofBijective _ ⟨cgMap_injective m n hu, cgMap_surjective m n hu⟩,
    cgMap_intertwines m n hu, fun _ => rfl⟩

lemma hwCoef_reflect (n k i : ℕ) (hkn : k ≤ n) (hik : i ≤ k) :
    hwCoef R n n k (k - i) = (-1) ^ k * hwCoef R n n k i := by
  unfold hwCoef
  have h1 : (n - k + 1).ascFactorial (k - i) = (n - i).descFactorial (k - i) := by
    rw [← Nat.add_descFactorial_eq_ascFactorial]; congr 1; omega
  have h2 : (n - (k - i)).descFactorial (k - (k - i)) = (n - k + 1).ascFactorial i := by
    rw [← Nat.add_descFactorial_eq_ascFactorial, show k - (k - i) = i by omega]; congr 1; omega
  rw [h1, h2]
  have hsq : ((-1 : R) ^ i) * (-1) ^ i = 1 := by rw [← mul_pow]; simp
  have hk : ((-1 : R) ^ k) = (-1) ^ (k - i) * (-1) ^ i := by
    rw [← pow_add, Nat.sub_add_cancel hik]
  have h3 : ((-1 : R) ^ (k - i)) = (-1) ^ k * (-1) ^ i := by
    calc ((-1 : R) ^ (k - i)) = (-1) ^ (k - i) * ((-1) ^ i * (-1) ^ i) := by rw [hsq, mul_one]
      _ = (-1) ^ k * (-1) ^ i := by rw [hk]; ring
  rw [h3]; ring

lemma comm_tn (n i j : ℕ) :
    TensorProduct.comm R (Fin (n + 1) → R) (Fin (n + 1) → R) (tn R n n i j) = tn R n n j i := rfl

lemma comm_hwVec (n k : ℕ) (hkn : k ≤ n) :
    TensorProduct.comm R (Fin (n + 1) → R) (Fin (n + 1) → R) (hwVec R n n k) =
      (-1 : R) ^ k • hwVec R n n k := by
  unfold hwVec
  rw [map_sum, Finset.smul_sum, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hik : i ≤ k := by have := Finset.mem_range.mp hi; omega
  rw [map_smul, comm_tn, show k + 1 - 1 - i = k - i by omega, show k - (k - i) = i by omega,
    hwCoef_reflect n k i hkn hik, smul_smul]

/-- **The symmetric and alternating parts.** In `V(n) ⊗ V(n)` the swap acts on the summand
`V(2n − 2k)` by `(−1)ᵏ`: the summand lies in `Sym²` when `k` is even and in `Λ²` when `k` is odd.
No unit hypothesis is needed. -/
theorem comm_cgIncl (n k : ℕ) (hkn : k ≤ n) (v : Fin (n + n - 2 * k + 1) → R) :
    TensorProduct.comm R (Fin (n + 1) → R) (Fin (n + 1) → R) (cgIncl R n n k v) =
      (-1 : R) ^ k • cgIncl R n n k v := by
  have hc := tensor_comm_intertwines (V (R := R) n)
  have hfc : ∀ x l, TensorProduct.comm R _ _ (((TV R n n).f ^ l) x) =
      ((TV R n n).f ^ l) (TensorProduct.comm R _ _ x) := by
    intro x l
    induction l with
    | zero => rfl
    | succ l ih =>
      rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, ← ih]
      exact LinearMap.congr_fun hc.f _
  simp only [cgIncl, Rep.hwMap, Fintype.linearCombination_apply, map_sum, map_smul, hfc,
    comm_hwVec n k hkn, Finset.smul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  module

/-- **Clebsch–Gordan for `SU(2)`, as cited** [fulton-harris1991, Lecture 11, §11.2]. For spins
`j = m/2` and `j' = n/2`, `V_j ⊗ V_{j'} ≅ ⊕_{k=|j−j'|}^{j+j'} V_k` as `sl₂`-modules over any
commutative ring in which `1, …, 2(m+n)+2` are units (e.g. `ℚ`, `ℝ`, `ℂ`); and for `j = j'`
(here `m`) the swap acts on the summand `V(2m − 2k)` by `(−1)ᵏ`, so it lies in `Sym²(V_j)` when
`k` is even and in `Λ²(V_j)` when `k` is odd. -/
theorem su2_clebsch_gordan (m n : ℕ) (hu : UnitsUpTo R (2 * (m + n) + 2)) :
    (∃ Φ : CGDom R m n ≃ₗ[R] (Fin (m + 1) → R) ⊗[R] (Fin (n + 1) → R),
      Intertwines (cgDomRep R m n) (TV R m n) Φ.toLinearMap ∧ ∀ y, Φ y = cgMap R m n y) ∧
    ∀ k, k ≤ m → ∀ v : Fin (m + m - 2 * k + 1) → R,
      TensorProduct.comm R (Fin (m + 1) → R) (Fin (m + 1) → R) (cgIncl R m m k v) =
        (-1 : R) ^ k • cgIncl R m m k v :=
  ⟨clebsch_gordan m n hu, fun k hk v => comm_cgIncl m k hk v⟩

end Sl2Mod
