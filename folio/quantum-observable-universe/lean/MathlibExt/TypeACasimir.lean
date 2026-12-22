import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Commute
import Mathlib.Tactic.NoncommRing

/-!
# The Casimir element of `𝔰𝔩_{n+1}` from the Chevalley–Serre relations

Let `e_i, f_i, h_i` (`i < n`) be elements of a ring that satisfy the Chevalley–Serre relations of
type `A_n`. The root vectors

  `x_{i,i+1} = e_i`, `x_{i,j+1} = [x_{ij}, e_j]`,  `y_{i,i+1} = f_i`, `y_{i,j+1} = [f_j, y_{ij}]`

correspond to the matrix units `E_{ij}` and `E_{ji}`, `i < j`. Let `Y = ∑_{i<j} y_{ij} x_{ij}`,
the Casimir element without its Cartan part.

**Theorem** (`casimirY_f`). `[Y, f_k] = f_k h_k` for `k < n`.

The brackets `[x_{ij}, f_k]` and `[y_{ij}, f_k]` are those of matrix units (`x_f`, `y_f`). Each
root vector other than `f_k` then contributes twice to `[Y, f_k]`, with opposite signs, and the
pair `(k, k+1)` leaves `f_k h_k`. The Serre relations enter only in the vanishing of
`[y_{ij}, f_k]` for `i ≤ k < j`, where a factor `2` has to be cancelled.

The indices run over `ℕ`; put `e_i = f_i = 0` for `i ≥ n`.

-- Ref: [humphreys1972introduction] Humphreys, "Introduction to Lie Algebras", §6.2, §22.1
-/

namespace TypeACasimir

/-- The Chevalley–Serre relations of type `A_n` used here. -/
structure Rel {R : Type*} [Ring R] (n : ℕ) (e f h : ℕ → R) : Prop where
  ef : ∀ i j, i ≠ j → e i * f j - f j * e i = 0
  ef' : ∀ i, e i * f i - f i * e i = h i
  he_far : ∀ k j, k < n → j + 1 < k → e j * h k - h k * e j = 0
  he_left : ∀ j, j + 1 < n → e j * h (j + 1) - h (j + 1) * e j = e j
  he_right : ∀ k, k < n → h k * e (k + 1) - e (k + 1) * h k = - e (k + 1)
  ee : ∀ i j, i + 1 < j → Commute (e i) (e j)
  ff : ∀ i j, i + 1 < j → Commute (f i) (f j)
  serre₁ : ∀ i, Commute (f (i + 1) * f i - f i * f (i + 1)) (f i)
  serre₂ : ∀ i, Commute (f (i + 1) * f i - f i * f (i + 1)) (f (i + 1))
  two : ∀ r : R, r + r = 0 → r = 0

variable {R : Type*} [Ring R]

/-- The positive root vector `x_{ij}`, zero unless `i < j`. -/
def x (e : ℕ → R) (i : ℕ) : ℕ → R
  | 0 => 0
  | j + 1 => if i = j then e j else if i < j then x e i j * e j - e j * x e i j else 0

/-- The negative root vector `y_{ij}`, zero unless `i < j`. -/
def y (f : ℕ → R) (i : ℕ) : ℕ → R
  | 0 => 0
  | j + 1 => if i = j then f j else if i < j then f j * y f i j - y f i j * f j else 0

variable {e f h : ℕ → R}

lemma x_self (i : ℕ) : x e i (i + 1) = e i := by simp [x]
lemma y_self (i : ℕ) : y f i (i + 1) = f i := by simp [y]
lemma x_succ {i j : ℕ} (hij : i < j) : x e i (j + 1) = x e i j * e j - e j * x e i j := by
  simp [x, hij, hij.ne]
lemma y_succ {i j : ℕ} (hij : i < j) : y f i (j + 1) = f j * y f i j - y f i j * f j := by
  simp [y, hij, hij.ne]
lemma x_zero {i j : ℕ} (hij : j ≤ i) : x e i j = 0 := by
  cases j with
  | zero => rfl
  | succ j => simp [x, show i ≠ j by omega, show ¬ i < j by omega]

/-- An element that commutes with `e_m` for `i ≤ m < j` commutes with `x_{ij}`. -/
lemma x_commute {z : R} {i : ℕ} (j : ℕ) (hz : ∀ m, i ≤ m → m < j → Commute (e m) z) :
    Commute (x e i j) z := by
  induction j with
  | zero => exact Commute.zero_left z
  | succ j ih =>
    have ih := ih fun m h1 h2 => hz m h1 (by omega)
    unfold x
    split_ifs with h1 h2
    · exact hz j h1.le (by omega)
    · have := hz j h2.le (by omega)
      exact (ih.mul_left this).sub_left (this.mul_left ih)
    · exact Commute.zero_left z

lemma y_commute {z : R} {i : ℕ} (j : ℕ) (hz : ∀ m, i ≤ m → m < j → Commute (f m) z) :
    Commute (y f i j) z := by
  induction j with
  | zero => exact Commute.zero_left z
  | succ j ih =>
    have ih := ih fun m h1 h2 => hz m h1 (by omega)
    unfold y
    split_ifs with h1 h2
    · exact hz j h1.le (by omega)
    · have := hz j h2.le (by omega)
      exact (this.mul_left ih).sub_left (ih.mul_left this)
    · exact Commute.zero_left z

section
variable {n : ℕ} (H : Rel n e f h)
include H

lemma x_h {i j : ℕ} (hij : i < j) (hj : j < n) : x e i j * h j - h j * x e i j = x e i j := by
  obtain ⟨j, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
  rcases (show i ≤ j by omega).eq_or_lt with rfl | hlt
  · rw [x_self]; exact H.he_left i hj
  · have h1 : x e i j * h (j + 1) = h (j + 1) * x e i j :=
      x_commute j fun m _ hm => sub_eq_zero.mp (H.he_far (j + 1) m hj (by omega))
    have h2 := H.he_left j hj
    rw [x_succ hlt]
    have key : (x e i j * e j - e j * x e i j) * h (j + 1)
          - h (j + 1) * (x e i j * e j - e j * x e i j)
        = x e i j * (e j * h (j + 1) - h (j + 1) * e j)
          - (e j * h (j + 1) - h (j + 1) * e j) * x e i j
          + (x e i j * h (j + 1) - h (j + 1) * x e i j) * e j
          - e j * (x e i j * h (j + 1) - h (j + 1) * x e i j) := by noncomm_ring
    rw [key, h2, h1]; simp

/-- `[x_{ij}, f_k]`, as for matrix units. -/
lemma x_f {k : ℕ} (hk : k < n) (i j : ℕ) :
    x e i j * f k - f k * x e i j = (if j = k + 1 then x e i k else 0)
      - (if i = k then x e (k + 1) j else 0) + (if i = k ∧ j = k + 1 then h k else 0) := by
  induction j with
  | zero => simp [x]
  | succ j ih =>
    rcases lt_trichotomy i j with hij | rfl | hij
    · have key : (x e i j * e j - e j * x e i j) * f k - f k * (x e i j * e j - e j * x e i j)
          = (x e i j * f k - f k * x e i j) * e j - e j * (x e i j * f k - f k * x e i j)
            + (x e i j * (e j * f k - f k * e j) - (e j * f k - f k * e j) * x e i j) := by
        noncomm_ring
      rw [x_succ hij, key, ih]
      by_cases hjk : j = k
      · subst hjk
        rw [H.ef', x_h H hij hk]
        simp [hij.ne]
      · rw [H.ef j k hjk]
        by_cases hj : j = k + 1
        · subst hj
          by_cases hik : i = k
          · subst hik
            rw [x_zero (le_refl i), x_zero (le_refl (i + 1)), x_self (i + 1)]
            simpa using H.he_right i hk
          · have : x e i k * e (k + 1) = e (k + 1) * x e i k :=
              x_commute k fun m _ hm => H.ee m (k + 1) (by omega)
            simp [hik, this]
        · by_cases hik : i = k
          · subst hik
            rw [x_succ (show i + 1 < j by omega)]
            simp [hj, hjk]; abel
          · simp [hj, hjk, hik]
    · rw [x_self]
      by_cases hik : i = k
      · subst hik
        rw [H.ef', x_zero le_rfl, x_zero le_rfl]; simp
      · rw [H.ef i k hik]; simp [hik]
    · rw [x_zero (show j + 1 ≤ i by omega)]
      by_cases h1 : j = k
      · subst h1
        rw [x_zero hij.le]; simp [show i ≠ j by omega]
      · by_cases h2 : i = k
        · subst h2
          rw [x_zero (show j + 1 ≤ i + 1 by omega)]; simp [h1]
        · simp [h1, h2]

lemma y_f_last {i k : ℕ} (hik : i ≤ k) : Commute (y f i (k + 1)) (f k) := by
  rcases hik.eq_or_lt with rfl | hlt
  · rw [y_self]
  obtain ⟨k, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  rw [y_succ hlt]
  rcases (show i ≤ k by omega).eq_or_lt with rfl | hlt'
  · rw [y_self]; exact H.serre₂ i
  · have hZ : y f i k * f (k + 1) = f (k + 1) * y f i k :=
      y_commute k fun m _ hm => H.ff m (k + 1) (by omega)
    have hS := H.serre₂ k
    rw [y_succ hlt']
    have key : f (k + 1) * (f k * y f i k - y f i k * f k)
          - (f k * y f i k - y f i k * f k) * f (k + 1)
        = (f (k + 1) * f k - f k * f (k + 1)) * y f i k
          - y f i k * (f (k + 1) * f k - f k * f (k + 1))
          + ((y f i k * f (k + 1) - f (k + 1) * y f i k) * f k
          - f k * (y f i k * f (k + 1) - f (k + 1) * y f i k)) := by noncomm_ring
    rw [key, hZ, sub_self, zero_mul, mul_zero, sub_self, add_zero]
    exact (hS.mul_left hZ).sub_left (Commute.mul_left hZ hS)

lemma y_f_mid {i k : ℕ} (hik : i ≤ k) {j : ℕ} (hj : k + 1 < j) : Commute (y f i j) (f k) := by
  induction j, hj using Nat.le_induction with
  | base =>
    rw [y_succ (show i < k + 1 by omega)]
    rcases hik.eq_or_lt with rfl | hlt
    · rw [y_self]; exact H.serre₁ i
    · have hC : f k * y f i (k + 1) - y f i (k + 1) * f k = 0 :=
        sub_eq_zero.mpr (y_f_last H hik).eq.symm
      have hA : f k * (f (k + 1) * f k - f k * f (k + 1))
          - (f (k + 1) * f k - f k * f (k + 1)) * f k = 0 :=
        sub_eq_zero.mpr (H.serre₁ k).eq.symm
      have h0 : f (k + 1) * y f i k - y f i k * f (k + 1) = 0 :=
        sub_eq_zero.mpr (y_commute k fun m _ hm => H.ff m (k + 1) (by omega)).eq.symm
      rw [y_succ hlt] at hC ⊢
      set A := f (k + 1)
      set B := f k
      set Z := y f i k
      refine (sub_eq_zero.mp (H.two _ ?_))
      have key : ((A * (B * Z - Z * B) - (B * Z - Z * B) * A) * B
            - B * (A * (B * Z - Z * B) - (B * Z - Z * B) * A))
          + ((A * (B * Z - Z * B) - (B * Z - Z * B) * A) * B
            - B * (A * (B * Z - Z * B) - (B * Z - Z * B) * A))
          = -(B * (B * (A * Z - Z * A) - (A * Z - Z * A) * B)
              - (B * (A * Z - Z * A) - (A * Z - Z * A) * B) * B)
            - ((B * (A * B - B * A) - (A * B - B * A) * B) * Z
              - Z * (B * (A * B - B * A) - (A * B - B * A) * B))
            - (A * (B * (B * Z - Z * B) - (B * Z - Z * B) * B)
              - (B * (B * Z - Z * B) - (B * Z - Z * B) * B) * A) := by noncomm_ring
      rw [key, h0, hA, hC]; simp
  | succ j hj ih =>
    have hj : k + 1 < j := hj
    have hc : Commute (f j) (f k) := (H.ff k j (by omega)).symm
    rw [y_succ (show i < j by omega)]
    exact (hc.mul_left ih).sub_left (ih.mul_left hc)

lemma y_f_first {k j : ℕ} (hj : k + 1 < j) :
    y f (k + 1) j * f k - f k * y f (k + 1) j = y f k j := by
  induction j, hj using Nat.le_induction with
  | base => rw [y_succ (show k < k + 1 by omega), y_self, y_self]
  | succ j hj ih =>
    have hj : k + 1 < j := hj
    have hc : f j * f k = f k * f j := (H.ff k j (by omega)).symm
    rw [y_succ hj, y_succ (show k < j by omega), ← ih]
    have key : (f j * y f (k + 1) j - y f (k + 1) j * f j) * f k
          - f k * (f j * y f (k + 1) j - y f (k + 1) j * f j)
        = f j * (y f (k + 1) j * f k - f k * y f (k + 1) j)
          - (y f (k + 1) j * f k - f k * y f (k + 1) j) * f j
          + ((f j * f k - f k * f j) * y f (k + 1) j
          - y f (k + 1) j * (f j * f k - f k * f j)) := by noncomm_ring
    rw [key, hc]; simp

/-- `[y_{ij}, f_k]`, as for matrix units. -/
lemma y_f (k : ℕ) {i j : ℕ} (hij : i < j) :
    y f i j * f k - f k * y f i j = (if i = k + 1 then y f k j else 0)
      - (if j = k then y f i (k + 1) else 0) := by
  by_cases h1 : i = k + 1
  · subst h1
    rw [y_f_first H hij]; simp [show j ≠ k by omega]
  by_cases h2 : j = k
  · subst h2
    rw [y_succ hij]; simp [h1]
  rw [if_neg h1, if_neg h2, sub_zero, sub_eq_zero]
  change Commute _ _
  rcases lt_or_ge k i with h3 | h3
  · exact y_commute j fun m hm _ => (H.ff k m (by omega)).symm
  rcases lt_or_ge j k with h4 | h4
  · exact y_commute j fun m _ hm => H.ff m k (by omega)
  rcases (show k + 1 ≤ j by omega).eq_or_lt with rfl | h5
  · exact y_f_last H h3
  · exact y_f_mid H h3 h5

end

/-- `Y = ∑_{i<j≤n} y_{ij} x_{ij}`. -/
def casimirY (n : ℕ) (e f : ℕ → R) : R :=
  ∑ i ∈ Finset.range (n + 1), ∑ j ∈ Finset.range (n + 1), y f i j * x e i j

/-- **The Casimir element of type `A_n`.** `[Y, f_k] = f_k h_k`. -/
theorem casimirY_f {n : ℕ} (H : Rel n e f h) {k : ℕ} (hk : k < n) :
    casimirY n e f * f k - f k * casimirY n e f = f k * h k := by
  have term : ∀ i j, y f i j * x e i j * f k - f k * (y f i j * x e i j)
      = (if j = k + 1 then y f i (k + 1) * x e i k else 0)
        - (if i = k then y f k j * x e (k + 1) j else 0)
        + (if i = k then (if j = k + 1 then f k * h k else 0) else 0)
        + ((if i = k + 1 then y f k j * x e (k + 1) j else 0)
        - (if j = k then y f i (k + 1) * x e i k else 0)) := by
    intro i j
    have key : y f i j * x e i j * f k - f k * (y f i j * x e i j)
        = y f i j * (x e i j * f k - f k * x e i j)
          + (y f i j * f k - f k * y f i j) * x e i j := by noncomm_ring
    have e1 : y f i j * (x e i j * f k - f k * x e i j)
        = (if j = k + 1 then y f i (k + 1) * x e i k else 0)
          - (if i = k then y f k j * x e (k + 1) j else 0)
          + (if i = k then (if j = k + 1 then f k * h k else 0) else 0) := by
      rw [x_f H hk]
      by_cases h1 : i = k <;> by_cases h2 : j = k + 1
      · subst h1; subst h2; simp [y_self, x_zero]
      · subst h1; simp [h2]
      · subst h2; simp [h1]
      · simp [h1, h2]
    have e2 : (y f i j * f k - f k * y f i j) * x e i j
        = (if i = k + 1 then y f k j * x e (k + 1) j else 0)
          - (if j = k then y f i (k + 1) * x e i k else 0) := by
      rcases lt_or_ge i j with hij | hij
      · rw [y_f H k hij, sub_mul, ite_mul, ite_mul, zero_mul]
        congr 1
        · split_ifs with h1
          · rw [h1]
          · rfl
        · split_ifs with h1
          · rw [h1]
          · rfl
      · rw [x_zero hij, mul_zero]
        have h1 : (if i = k + 1 then y f k j * x e (k + 1) j else 0) = 0 := by
          split_ifs with h
          · rw [x_zero (h ▸ hij), mul_zero]
          · rfl
        have h2 : (if j = k then y f i (k + 1) * x e i k else 0) = 0 := by
          split_ifs with h
          · rw [x_zero (h ▸ hij), mul_zero]
          · rfl
        rw [h1, h2, sub_zero]
    rw [key, e1, e2]
  have m1 : k ∈ Finset.range (n + 1) := by simp; omega
  have m2 : k + 1 ∈ Finset.range (n + 1) := by simp; omega
  unfold casimirY
  simp only [Finset.sum_mul, Finset.mul_sum]
  rw [← Finset.sum_sub_distrib]
  simp only [← Finset.sum_sub_distrib]
  simp only [term, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  have s1 : ∀ g : ℕ → R, ∀ c ∈ Finset.range (n + 1),
      ∑ i ∈ Finset.range (n + 1), ∑ j ∈ Finset.range (n + 1), (if j = c then g i else 0)
        = ∑ i ∈ Finset.range (n + 1), g i := fun g c hc =>
    Finset.sum_congr rfl fun i _ => by rw [Finset.sum_ite_eq' _ c (fun _ => g i), if_pos hc]
  have s2 : ∀ g : ℕ → R, ∀ c ∈ Finset.range (n + 1),
      ∑ i ∈ Finset.range (n + 1), ∑ j ∈ Finset.range (n + 1), (if i = c then g j else 0)
        = ∑ j ∈ Finset.range (n + 1), g j := fun g c hc => by
    rw [Finset.sum_eq_single_of_mem c hc fun i _ hi => by simp [hi]]
    simp
  rw [s1 _ _ m2, s1 _ _ m1, s2 _ _ m1, s2 _ _ m2,
    s2 (fun j => if j = k + 1 then f k * h k else 0) _ m1, Finset.sum_ite_eq' _ (k + 1), if_pos m2]
  abel

end TypeACasimir
