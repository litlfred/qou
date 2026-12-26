/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.StandardMonomial.Minor
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Determinants of mixed Jacobi–Trudi type are eigenvectors of a closure map

Let `C` and `A` be commutative algebras over a commutative ring `R`, `l r : C → A` algebra maps and
`cl : A → C` a linear map with `cl (Y · l X) = cl Y · X`. Let `L`, `Q`, `Y` be sequences of columns in
`A` with

`Y_{j+1} = L_j + b Y_j`, `s² L_j = Q_j + (s² - 1) Y_{j+1}`, `Y_{j+1} = Q_j + s² b Y_j`.

* `sum_replace`: `∑_{j < n} s^{2j} det (L with column j replaced by Q_j) =
  det Q + (∑_{j < n} s^{2j} - 1) det L` (Hadji–Morton, Corollary 2.5).
* `eigen`: if the columns are `L_{ij} = d_i l(m_{ij})` and `Q_{ij} = d_i e_i r(m_{ij})` with units `d_i`,
  and `s^{2j} e_i cl (r m_{ij}) = (α_i + β_j) m_{ij}`, then
  `(∏ e_i) cl (r (det m)) = (∑ α + ∑ β - δ (∑_{j < n} s^{2j} - 1)) det m`
  (the proof of Hadji–Morton, Theorem 3.1).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §2, §3
-/

namespace MathlibExt.MeridianDeterminant

open Finset Equiv Function StandardMonomial

variable {A : Type*} [CommRing A] {n : ℕ}

/-- the determinant of the first `n` columns -/
def D (n : ℕ) (f : ℕ → Fin n → A) : A := dt n fun i => f i

omit [CommRing A] in
theorem restrict_update (f : ℕ → Fin n → A) (k : Fin n) (v : Fin n → A) :
    (fun i : Fin n => update f k v i) = update (fun i : Fin n => f i) k v := by
  funext i
  by_cases h : i = k
  · subst h; simp
  · rw [update_of_ne h, update_of_ne (fun e => h (Fin.ext e))]

theorem D_congr {f g : ℕ → Fin n → A} (h : ∀ i < n, f i = g i) : D n f = D n g :=
  congrArg (dt n) (funext fun i => h i i.2)

/-- adding a multiple of an earlier column -/
theorem D_add_col (f : ℕ → Fin n → A) {p k : ℕ} (hpk : p < k) (c : A) :
    D n (update f k (f k + c • f p)) = D n f := by
  rcases lt_or_ge k n with hk | hk
  · have h := restrict_update f ⟨k, hk⟩ (f k + c • f p)
    have h1 := restrict_update f ⟨k, hk⟩ (f k)
    have h2 := restrict_update f ⟨k, hk⟩ (f p)
    simp only at h h1 h2
    have z : dt n (update (fun i : Fin n => f i) ⟨k, hk⟩ (f p)) = 0 := by
      refine (dt n).map_eq_zero_of_eq _ (i := ⟨p, hpk.trans hk⟩) (j := ⟨k, hk⟩) ?_ ?_
      · rw [update_self, update_of_ne (fun e => hpk.ne (congrArg Fin.val e))]
      · exact fun e => hpk.ne (congrArg Fin.val e)
    rw [D, h, (dt n).map_update_add, (dt n).map_update_smul, z, smul_zero, add_zero, ← h1,
      update_eq_self]
    rfl
  · exact D_congr fun i hi => update_of_ne (by omega) _ _

/-- A tail of columns `X_i` after the column `Y_{j+1}` can be replaced by `Y_{i+1}`. -/
theorem D_tail (X Y : ℕ → Fin n → A) (c : A) (h : ∀ i, Y (i + 1) = X i + c • Y i) (j : ℕ)
    (f : ℕ → Fin n → A) (hj : f j = Y (j + 1)) (hf : ∀ i, j < i → f i = X i) :
    D n f = D n fun i => if i < j then f i else Y (i + 1) := by
  have key : ∀ k, D n f = D n fun i => if j < i ∧ i < j + 1 + k then Y (i + 1) else f i := by
    intro k
    induction k with
    | zero => exact D_congr fun i _ => (if_neg (by omega)).symm
    | succ k ih =>
      rw [ih, ← D_add_col _ (show j + k < j + 1 + k by omega) c]
      refine D_congr fun i _ => ?_
      by_cases hi : i = j + 1 + k
      · subst hi
        have e1 : (if j < j + 1 + k ∧ j + 1 + k < j + 1 + k then Y (j + 1 + k + 1)
            else f (j + 1 + k)) = X (j + 1 + k) := (if_neg (by omega)).trans (hf _ (by omega))
        have e2 : (if j < j + k ∧ j + k < j + 1 + k then Y (j + k + 1) else f (j + k)) =
            Y (j + 1 + k) := by
          rcases k with _ | k
          · exact (if_neg (by omega)).trans hj
          · exact (if_pos (by omega)).trans (congrArg Y (by omega))
        refine (update_self ..).trans ((congrArg₂ (fun u v => u + c • v) e1 e2).trans ?_)
        exact ((if_pos (by omega)).trans (h (j + 1 + k))).symm
      · rw [update_of_ne hi]
        by_cases h1 : j < i ∧ i < j + 1 + k
        · rw [if_pos h1, if_pos (by omega)]
        · rw [if_neg h1, if_neg (by omega)]
  rw [key n]
  refine D_congr fun i hi => ?_
  rcases lt_trichotomy i j with h1 | h1 | h1
  · rw [if_neg (by omega), if_pos h1]
  · subst h1; rw [if_neg (by omega), if_neg (by omega), hj]
  · rw [if_pos (by omega), if_neg (by omega)]

section Columns

variable {t b : A} {L Q Y : ℕ → Fin n → A}

/-- **Hadji–Morton, Corollary 2.5.** -/
theorem sum_replace (hL : ∀ j, Y (j + 1) = L j + b • Y j) (hQ : ∀ j, Y (j + 1) = Q j + (t * b) • Y j) :
    ∑ j ∈ range n, t ^ j * D n (update L j (Q j)) =
      D n Q + (∑ j ∈ range n, t ^ j - 1) * D n L := by
  let Δ : ℕ → A := fun j => D n fun i => if i < j then L i else Q i
  have hrel : ∀ j, t • L j = Q j + (t - 1) • Y (j + 1) := by
    intro j
    funext i
    have h1 := congrFun (hL j) i
    have h2 := congrFun (hQ j) i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at *
    linear_combination h2 - t * h1
  have step : ∀ j, j < n → t * Δ (j + 1) - Δ j = t * D n L - D n (update L j (Q j)) := by
    intro j hj
    let f : ℕ → Fin n → A := fun i => if i < j then L i else Q i
    have lin : ∀ g : ℕ → Fin n → A, t * D n (update g j (L j)) =
        D n (update g j (Q j)) + (t - 1) * D n (update g j (Y (j + 1))) := by
      intro g
      have e := fun v => restrict_update g ⟨j, hj⟩ v
      simp only at e
      simp only [D, e]
      rw [← smul_eq_mul, ← (dt n).map_update_smul, hrel, (dt n).map_update_add,
        (dt n).map_update_smul, smul_eq_mul]
    have a1 : D n (update f j (L j)) = Δ (j + 1) := D_congr fun i _ => by
      by_cases h : i = j
      · subst h; rw [update_self, if_pos (by omega)]
      · rw [update_of_ne h]
        by_cases h' : i < j
        · rw [if_pos (by omega)]; exact if_pos h'
        · rw [if_neg (by omega)]; exact if_neg h'
    have a2 : D n (update f j (Q j)) = Δ j := D_congr fun i _ => by
      by_cases h : i = j
      · subst h; rw [update_self, if_neg (by omega)]
      · rw [update_of_ne h]
    have a3 : D n (update f j (Y (j + 1))) = D n (update L j (Y (j + 1))) := by
      rw [D_tail Q Y (t * b) hQ j _ (update_self ..) (fun i hi => by
          rw [update_of_ne (by omega)]; exact if_neg (by omega)),
        D_tail L Y b hL j _ (update_self ..) (fun i hi => update_of_ne (by omega) _ _)]
      refine D_congr fun i _ => ?_
      by_cases h : i < j
      · rw [if_pos h, if_pos h, update_of_ne (by omega), update_of_ne (by omega)]; exact if_pos h
      · rw [if_neg h, if_neg h]
    have l1 := lin f
    have l2 := lin L
    rw [update_eq_self] at l2
    rw [a1, a2, a3] at l1
    linear_combination l1 - l2
  have tele : ∀ m ≤ n, ∑ j ∈ range m, t ^ j * D n (update L j (Q j)) =
      Δ 0 - t ^ m * Δ m + (∑ j ∈ range m, t ^ (j + 1)) * D n L := by
    intro m
    induction m with
    | zero => intro _; simp
    | succ m ih =>
      intro hm
      rw [sum_range_succ, ih (by omega), sum_range_succ]
      linear_combination t ^ m * step m (by omega)
  have h0 : Δ 0 = D n Q := D_congr fun i _ => if_neg (by omega)
  have hn : Δ n = D n L := D_congr fun i hi => if_pos hi
  rw [tele n le_rfl, h0, hn]
  have h1 : ∑ j ∈ range n, t ^ (j + 1) + 1 = ∑ j ∈ range n, t ^ j + t ^ n := by
    have := sum_range_succ' (fun j => t ^ j) n
    rwa [sum_range_succ, pow_zero, eq_comm] at this
  linear_combination D n L * h1

end Columns

/-! ### Applying the closure -/

section Scale

/-- a factor in each row -/
theorem D_rows (d : Fin n → A) (f : ℕ → Fin n → A) :
    D n (fun j i => d i * f j i) = (∏ i, d i) * D n f := by
  rw [D, D, dt_apply, dt_apply, mul_sum]
  exact sum_congr rfl fun σ _ => by rw [prod_mul_distrib, mul_smul_comm]

theorem map_D {B : Type*} [CommRing B] (φ : A →+* B) (f : ℕ → Fin n → A) :
    φ (D n f) = D n fun j i => φ (f j i) := by
  rw [D, D, dt_apply, dt_apply, map_sum]
  exact sum_congr rfl fun σ _ => by rw [map_zsmul, map_prod]

/-- the sum over the columns, with the weights of the rows in one column at a time -/
theorem sum_row_weights (α : Fin n → A) (f : ℕ → Fin n → A) :
    ∑ j ∈ range n, D n (update f j fun i => α i * f j i) = (∑ i, α i) * D n f := by
  rw [← Fin.sum_univ_eq_sum_range (fun j => D n (update f j fun i => α i * f j i))]
  simp only [D, dt_apply]
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun σ _ => ?_
  rw [← smul_sum, mul_smul_comm]
  congr 1
  have h : ∀ j : Fin n, ∏ i, update f j (fun i => α i * f j i) (σ i) i = α (σ.symm j) * ∏ i, f (σ i) i := by
    intro j
    rw [← mul_prod_erase univ _ (mem_univ (σ.symm j)), ← mul_prod_erase univ (fun i => f (σ i) i)
      (mem_univ (σ.symm j)), ← mul_assoc]
    congr 1
    · simp
    · refine prod_congr rfl fun i hi => ?_
      rw [update_of_ne]
      intro e
      exact (mem_erase.1 hi).1 (by rw [← Fin.ext e]; simp)
  rw [sum_congr rfl fun j _ => h j, ← sum_mul, Equiv.sum_comp σ.symm α]

end Scale

section Eigen

variable {R C : Type*} [CommRing R] [CommRing C] [Algebra R C] [Algebra R A]
  {l r : C →ₐ[R] A} {cl : A →ₗ[R] C}

/-- the closure of a determinant in which one column does not come from `C` -/
theorem cl_replace (hcl : ∀ Y X, cl (Y * l X) = cl Y * X) (m : ℕ → Fin n → C) {j : ℕ} (hj : j < n)
    (v : Fin n → A) :
    cl (D n (update (fun j i => l (m j i)) j v)) = D n (update m j fun i => cl (v i)) := by
  rw [D, D, dt_apply, dt_apply, map_sum]
  refine sum_congr rfl fun σ _ => ?_
  rw [map_zsmul]
  congr 1
  obtain ⟨i, hi⟩ := σ.surjective ⟨j, hj⟩
  have hi' : ((σ i : Fin n) : ℕ) = j := congrArg Fin.val hi
  rw [← mul_prod_erase univ _ (mem_univ i), ← mul_prod_erase univ _ (mem_univ i)]
  have e1 : ∏ x ∈ univ.erase i, update (fun j i => l (m j i)) j v (σ x) x =
      l (∏ x ∈ univ.erase i, m (σ x) x) := by
    rw [map_prod]
    refine prod_congr rfl fun x hx => ?_
    rw [update_of_ne]
    intro e
    exact (mem_erase.1 hx).1 (σ.injective (Fin.ext (e.trans hi'.symm)))
  have e2 : ∏ x ∈ univ.erase i, update m j (fun i => cl (v i)) (σ x) x =
      ∏ x ∈ univ.erase i, m (σ x) x := by
    refine prod_congr rfl fun x hx => ?_
    rw [update_of_ne]
    intro e
    exact (mem_erase.1 hx).1 (σ.injective (Fin.ext (e.trans hi'.symm)))
  rw [e1, e2, hcl, hi', update_self, update_self]

/-- **Determinants are eigenvectors** (the proof of Hadji–Morton, Theorem 3.1). -/
theorem eigen (hcl : ∀ Y X, cl (Y * l X) = cl Y * X) {δ : R} (hδ : cl 1 = algebraMap R C δ)
    {t : R} {b : A} {m : ℕ → Fin n → C} {Y : ℕ → Fin n → A} {d : Fin n → Aˣ} {e : Fin n → R}
    (hL : ∀ j i, Y (j + 1) i = d i * l (m j i) + b * Y j i)
    (hQ : ∀ j i, Y (j + 1) i = d i * (e i • r (m j i)) + t • (b * Y j i))
    {α : Fin n → R} {β : ℕ → R}
    (hev : ∀ j i, (t ^ j * e i) • cl (r (m j i)) = (α i + β j) • m j i) :
    (∏ i, e i) • cl (r (D n m)) =
      (∑ i, α i + ∑ j ∈ range n, β j - δ * (∑ j ∈ range n, t ^ j - 1)) • D n m := by
  have h := sum_replace (n := n) (t := algebraMap R A t) (b := b)
    (L := fun j i => d i * l (m j i)) (Q := fun j i => d i * (e i • r (m j i))) (Y := Y)
    (fun j => funext fun i => hL j i)
    (fun j => funext fun i => (hQ j i).trans (by
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Algebra.smul_def, mul_assoc]))
  have hd : IsUnit (∏ i, (d i : A)) := ⟨∏ i, d i, by simp⟩
  have e0 : ∀ j, (update (fun j i => (d i : A) * l (m j i)) j fun i => d i * (e i • r (m j i))) =
      fun j' i => (d i : A) * update (fun j i => l (m j i)) j (fun i => e i • r (m j i)) j' i := by
    intro j
    funext j' i
    by_cases hj : j' = j
    · subst hj; simp
    · rw [update_of_ne hj, update_of_ne hj]
  simp only [e0, D_rows] at h
  have h' : (∏ i, (d i : A)) * ∑ j ∈ range n, algebraMap R A t ^ j *
      D n (update (fun j i => l (m j i)) j fun i => e i • r (m j i)) =
      (∏ i, (d i : A)) * (D n (fun j i => e i • r (m j i)) +
        (∑ j ∈ range n, algebraMap R A t ^ j - 1) * D n fun j i => l (m j i)) := by
    rw [mul_sum, mul_add]
    refine (sum_congr rfl fun j _ => ?_).trans (h.trans ?_) <;> ring
  replace h := congrArg cl (hd.mul_left_cancel h')
  have r1 : D n (fun j i => e i • r (m j i)) = (∏ i, e i) • r (D n m) := by
    have := D_rows (fun i => algebraMap R A (e i)) fun j i => r (m j i)
    have hr : r (D n m) = D n fun j i => r (m j i) := map_D r.toRingHom m
    rw [← map_prod, ← Algebra.smul_def, ← hr] at this
    simpa only [Algebra.smul_def] using this
  have l1 : (D n fun j i => l (m j i)) = l (D n m) := (map_D l.toRingHom m).symm
  have c1 : cl (l (D n m)) = δ • D n m := by
    rw [← one_mul (l _), hcl, hδ, Algebra.smul_def]
  have s1 : (∑ j ∈ range n, algebraMap R A t ^ j - 1) * l (D n m) =
      (∑ j ∈ range n, t ^ j - 1) • l (D n m) := by simp [Algebra.smul_def, map_sum]
  rw [r1, l1, s1, map_add, map_smul, map_smul, c1, map_sum] at h
  have t1 : ∀ j ∈ range n, cl (algebraMap R A t ^ j *
      D n (update (fun j i => l (m j i)) j fun i => e i • r (m j i))) =
      D n (update m j fun i => algebraMap R C (α i) * m j i) + β j • D n m := by
    intro j hj
    have hj' := mem_range.1 hj
    rw [← map_pow, ← Algebra.smul_def, map_smul, cl_replace hcl m hj']
    have ru := fun v => restrict_update m ⟨j, hj'⟩ v
    simp only at ru
    have ev : (algebraMap R C (t ^ j)) • (fun i => cl (e i • r (m j i))) =
        (fun i => algebraMap R C (α i) * m j i) + algebraMap R C (β j) • m j := by
      funext i
      have := hev j i
      simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul, map_smul, ← Algebra.smul_def, smul_smul]
      rw [this, add_smul]
    rw [Algebra.smul_def, ← smul_eq_mul, D, ru, ← (dt n).map_update_smul, ev, (dt n).map_update_add,
      (dt n).map_update_smul, ← ru, ← ru, update_eq_self, smul_eq_mul, ← Algebra.smul_def]
    rfl
  rw [sum_congr rfl t1, sum_add_distrib, sum_row_weights, ← map_sum, ← Algebra.smul_def,
    ← sum_smul] at h
  rw [sub_smul, add_smul, h, mul_comm δ, mul_smul]
  abel

end Eigen

end MathlibExt.MeridianDeterminant
