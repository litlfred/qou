import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Abel

/-!
# Graphs of free modules at level `N - 2`

`X` is the adjacency matrix of a finite graph, with entries in `ℕ`, and `o` is a vertex. The vectors
`cheb X o j = U_j(X) e_o` follow the Chebyshev recursion. `Level X o N` says that they have entries
in `ℕ` for `j < N` and that `cheb X o (N - 1) = 0`.

* `Level.no_affine`: no vector `w` with `X w ≥ 2 w` contains one of these vectors, so the component
  of `o` contains no affine diagram.
* `multiplicities`: if `4 N ∣ j (j + 2)` for every `j` with `(U_j(X) e_o)_o ≠ 0`, then these entries
  are those of type `A`, `D_{even}`, `E₆` or `E₈`.

All computations are over the integers.

-- Ref: [kirillov-ostrik2002] Section 6.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.FusionGraph

open Finset

variable {ι : Type*} [Fintype ι]

/-- The action of a graph with `X i j` edges between `i` and `j` on integer vectors. -/
def act (X : ι → ι → ℕ) (w : ι → ℤ) (i : ι) : ℤ := ∑ j, (X i j : ℤ) * w j

/-- The pairing of integer vectors. -/
def dot (u w : ι → ℤ) : ℤ := ∑ i, u i * w i

/-- The vectors `U_j(X) e_o` for the Chebyshev polynomials `U_j`. -/
def cheb [DecidableEq ι] (X : ι → ι → ℕ) (o : ι) : ℕ → ι → ℤ
  | 0 => Pi.single o 1
  | 1 => act X (Pi.single o 1)
  | j + 2 => fun i => act X (cheb X o (j + 1)) i - cheb X o j i

variable (X : ι → ι → ℕ)

theorem act_add (u w : ι → ℤ) : act X (u + w) = act X u + act X w := by
  funext i; simp [act, mul_add, sum_add_distrib]

theorem act_mono {u w : ι → ℤ} (h : u ≤ w) : act X u ≤ act X w := fun i =>
  sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (h j) (by positivity)

theorem act_smul (k : ℕ) (u : ι → ℤ) : act X (k • u) = k • act X u := by
  funext i; simp only [act, Pi.smul_apply, nsmul_eq_mul, mul_sum]
  exact sum_congr rfl fun j _ => by ring

theorem act_zero : act X (0 : ι → ℤ) = 0 := by funext i; simp [act]

theorem act_nonneg {u : ι → ℤ} (h : 0 ≤ u) : 0 ≤ act X u := by
  have := act_mono X h; rwa [act_zero] at this

theorem dot_comm (u w : ι → ℤ) : dot u w = dot w u := by simp [dot, mul_comm]

theorem dot_add (u w z : ι → ℤ) : dot u (w + z) = dot u w + dot u z := by
  simp [dot, mul_add, sum_add_distrib]

theorem dot_mono {u w z : ι → ℤ} (hu : 0 ≤ u) (h : w ≤ z) : dot u w ≤ dot u z :=
  sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (h i) (hu i)

theorem dot_nonneg {u w : ι → ℤ} (hu : 0 ≤ u) (hw : 0 ≤ w) : 0 ≤ dot u w :=
  sum_nonneg fun i _ => mul_nonneg (hu i) (hw i)

variable {X} in
theorem dot_act (hX : ∀ i j, X i j = X j i) (u w : ι → ℤ) : dot (act X u) w = dot u (act X w) := by
  simp only [dot, act, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [hX j i]; ring

section Dec

variable [DecidableEq ι]

theorem dot_single (u : ι → ℤ) (i : ι) : dot u (Pi.single i 1) = u i := by
  simp [dot, Pi.single_apply]

omit [Fintype ι] in
theorem single_nonneg (i : ι) : (0 : ι → ℤ) ≤ Pi.single i 1 := by
  intro j; by_cases h : j = i
  · subst h; simp
  · simp [h]

omit [Fintype ι] in
/-- A nonzero vector of natural numbers contains a basis vector. -/
theorem exists_single_le {u : ι → ℤ} (h : 0 ≤ u) (h0 : u ≠ 0) :
    ∃ i, (Pi.single i 1 : ι → ℤ) ≤ u := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h0
  refine ⟨i, fun j => ?_⟩
  by_cases hj : j = i
  · subst hj; have := h j; simp only [Pi.zero_apply] at this hi
    simp only [Pi.single_eq_same]; omega
  · simpa [hj] using h j

/-- A vector of natural numbers of square length one is a basis vector. -/
theorem eq_single {u : ι → ℤ} (h : 0 ≤ u) (h1 : dot u u = 1) :
    ∃ i, u = Pi.single i 1 := by
  have h0 : u ≠ 0 := by rintro rfl; simp [dot] at h1
  obtain ⟨i, hi⟩ := exists_single_le h h0
  refine ⟨i, ?_⟩
  by_contra hne
  have hr : 0 ≤ u - Pi.single i 1 := fun j => by simpa using hi j
  obtain ⟨j, hj⟩ := exists_single_le hr (sub_ne_zero.mpr hne)
  have e1 := dot_mono h hi
  have e2 := dot_mono h hj
  have e3 : dot u u = dot u (Pi.single i 1) + dot u (u - Pi.single i 1) := by
    rw [← dot_add]; congr 1; abel
  rw [dot_single] at e1 e2 e3
  have h2 := hi i; have h3 := hj j
  have h4 := single_nonneg i j
  simp only [Pi.single_eq_same, Pi.sub_apply] at h2 h3
  have : 0 ≤ (Pi.single i 1 : ι → ℤ) j := h4
  omega

/-- A vector of natural numbers of square length two is the sum of two different basis vectors. -/
theorem eq_single_add_single {u : ι → ℤ} (h : 0 ≤ u) (h1 : dot u u = 2) :
    ∃ i j, i ≠ j ∧ u = Pi.single i 1 + Pi.single j 1 := by
  have h0 : u ≠ 0 := by rintro rfl; simp [dot] at h1
  obtain ⟨i, hi⟩ := exists_single_le h h0
  have hr : 0 ≤ u - Pi.single i 1 := fun j => by simpa using hi j
  -- the entry at `i` is one
  have hii : u i = 1 := by
    have h2 : u i * u i ≤ dot u u :=
      single_le_sum (f := fun j => u j * u j) (fun j _ => mul_self_nonneg _) (mem_univ i)
    have h3 := hi i
    simp only [Pi.single_eq_same] at h3
    nlinarith
  have hd : dot (u - Pi.single i 1) (u - Pi.single i 1) = 1 := by
    have e : dot u u = dot (u - Pi.single i 1) (u - Pi.single i 1) +
        2 * dot u (Pi.single i 1) - dot (Pi.single i 1) (Pi.single i 1) := by
      simp only [dot, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
      exact sum_congr rfl fun j _ => by simp only [Pi.sub_apply]; ring
    rw [dot_single, dot_single, Pi.single_eq_same, hii, h1] at e
    omega
  obtain ⟨j, hj⟩ := eq_single hr hd
  refine ⟨i, j, ?_, by rw [← hj]; abel⟩
  rintro rfl
  have := congrFun hj i
  simp [hii] at this

end Dec

variable [DecidableEq ι] {X} {o : ι}

/-- The recursion, for a step that is not the first. -/
theorem act_cheb (j : ℕ) : act X (cheb X o (j + 1)) = cheb X o (j + 2) + cheb X o j := by
  funext i; simp [cheb]

theorem act_cheb_zero : act X (cheb X o 0) = cheb X o 1 := rfl

/-- Pairings of the vectors `U_i(X) e_o` are sums of their entries at `o`, by the Clebsch–Gordan
rule. -/
theorem dot_cheb (hX : ∀ i j, X i j = X j i) (i e : ℕ) :
    dot (cheb X o i) (cheb X o (i + e)) = ∑ l ∈ range (i + 1), cheb X o (e + 2 * l) o := by
  induction i using Nat.strong_induction_on generalizing e with
  | h i ih =>
    rcases i with _ | _ | i
    · have h1 := dot_comm (cheb X o 0) (cheb X o (0 + e))
      rw [h1, show cheb X o 0 = Pi.single o 1 from rfl, dot_single]; simp
    · have h1 : dot (cheb X o 1) (cheb X o (1 + e)) =
          dot (cheb X o 0) (act X (cheb X o (e + 1))) := by
        rw [← dot_act hX, act_cheb_zero, add_comm]
      rw [h1, act_cheb, dot_add, dot_comm, dot_comm (cheb X o 0)]
      simp only [show cheb X o 0 = Pi.single o 1 from rfl, dot_single, sum_range_succ, range_zero,
        sum_empty]
      simp only [Nat.mul_zero, Nat.add_zero, Nat.mul_one, zero_add]
      ring
    · have h1 : dot (cheb X o (i + 2)) (cheb X o (i + 2 + e)) + dot (cheb X o i)
          (cheb X o (i + (e + 2))) = dot (cheb X o (i + 1)) (cheb X o (i + 1 + (e + 2))) +
            dot (cheb X o (i + 1)) (cheb X o (i + 1 + e)) := by
        have h2 := dot_act hX (cheb X o (i + 1)) (cheb X o (i + 1 + e + 1))
        rw [act_cheb, act_cheb, dot_comm, dot_add, dot_add, dot_comm _ (cheb X o (i + 2)),
          dot_comm _ (cheb X o i)] at h2
        rw [show i + 2 + e = i + 1 + e + 1 by ring, show i + (e + 2) = i + 1 + e + 1 by ring,
          show i + 1 + (e + 2) = i + 1 + e + 2 by ring]
        exact h2
      rw [ih i (by omega), ih (i + 1) (by omega), ih (i + 1) (by omega)] at h1
      rw [sum_range_succ (fun l => cheb X o (e + 2 * l) o) (i + 2)]
      rw [sum_range_succ (fun l => cheb X o (e + 2 + 2 * l) o) (i + 1)] at h1
      rw [show e + 2 * (i + 2) = e + 2 + 2 * (i + 1) by ring]
      linarith

/-- The hypotheses on the graph of free modules at level `N - 2`: it is symmetric, the first
`N - 1` vectors have entries in the natural numbers, and the next one vanishes. -/
structure Level (X : ι → ι → ℕ) (o : ι) (N : ℕ) : Prop where
  symm : ∀ i j, X i j = X j i
  nonneg : ∀ j < N, 0 ≤ cheb X o j
  top : cheb X o (N - 1) = 0

namespace Level

variable {N : ℕ} (h : Level X o N)

include h

theorem ne_zero (j : ℕ) (hj : j + 1 < N) : cheb X o j ≠ 0 := by
  induction j with
  | zero => intro h0; have := congrFun h0 o; simp [cheb] at this
  | succ j ih =>
    intro h0
    have h1 := act_cheb (X := X) (o := o) j
    rw [h0, act_zero] at h1
    have h2 := h.nonneg (j + 2) hj
    have h3 := h.nonneg j (by omega)
    refine ih (by omega) (le_antisymm (fun i => ?_) h3)
    have h4 := congrFun h1 i
    have h5 := h2 i
    simp only [Pi.zero_apply, Pi.add_apply] at h4 h5 ⊢
    omega

theorem le_act (j : ℕ) (hj : j < N) : cheb X o (j + 1) ≤ act X (cheb X o j) := by
  rcases j with _ | j
  · exact le_rfl
  · intro i
    have h1 : 0 ≤ cheb X o j i := h.nonneg j (by omega) i
    have h2 := congrFun (act_cheb (X := X) (o := o) j) i
    rw [Pi.add_apply] at h2
    change cheb X o (j + 2) i ≤ _
    omega

/-- **No affine diagram.** There is no vector `w` with `X w ≥ 2 w` that contains one of the
vectors `U_j(X) e_o`. -/
theorem no_affine (w : ι → ℤ) (j : ℕ) (hj : j + 1 < N) (hle : cheb X o j ≤ w)
    (hXw : ∀ i, 2 * w i ≤ act X w i) : False := by
  have hv := h.nonneg j (by omega)
  have hw : 0 ≤ w := fun i => (hv i).trans (hle i)
  have hXw' : w + w ≤ act X w := fun i => by have := hXw i; simp only [Pi.add_apply]; omega
  have hpos : 0 < dot w (cheb X o j) := by
    obtain ⟨i, hi⟩ := exists_single_le hv (h.ne_zero j hj)
    have h1 := dot_mono hv hi
    have h2 := dot_mono hv hle
    have h3 := hi i
    rw [dot_single] at h1
    rw [dot_comm _ w] at h2
    simp only [Pi.single_eq_same] at h3
    omega
  have key : ∀ i, i + 1 < N → 0 ≤ dot w (cheb X o i) ∧
      dot w (cheb X o i) ≤ dot w (cheb X o (i + 1)) := by
    intro i
    induction i with
    | zero =>
      intro hi
      have h1 := dot_mono (h.nonneg 0 (by omega)) hXw'
      rw [dot_comm _ (act X w), dot_act h.symm, act_cheb_zero, dot_add, dot_comm _ w] at h1
      have h2 := dot_nonneg hw (h.nonneg 0 (by omega))
      rw [zero_add]
      omega
    | succ i ih =>
      intro hi
      have h2 := ih (by omega)
      have h1 := dot_mono (h.nonneg (i + 1) (by omega)) hXw'
      rw [dot_comm _ (act X w), dot_act h.symm, act_cheb, dot_add, dot_add, dot_comm _ w] at h1
      rw [show i + 1 + 1 = i + 2 from rfl]
      omega
  have mono : ∀ i, j + i < N → 0 < dot w (cheb X o (j + i)) := by
    intro i
    induction i with
    | zero => intro _; exact hpos
    | succ i ih => intro hi; exact (ih (by omega)).trans_le (key (j + i) (by omega)).2
  have h1 := mono (N - 1 - j) (by omega)
  rw [show j + (N - 1 - j) = N - 1 by omega, h.top] at h1
  simp [dot] at h1

/-- If a later vector repeats an earlier one next to the turning point `n`, the vectors run back
and vanish at `2 n + 1`. -/
theorem reflect {n : ℕ} (hn : cheb X o (n + 2) = cheb X o n) (hN : 2 * (n + 1) + 1 < N) :
    N = 2 * (n + 1) + 2 ∧ ∀ i ≤ n + 1, cheb X o (n + 1 + i) = cheb X o (n + 1 - i) := by
  have key : ∀ i ≤ n, cheb X o (n + 1 + i) = cheb X o (n + 1 - i) ∧
      cheb X o (n + 1 + (i + 1)) = cheb X o (n + 1 - (i + 1)) := by
    intro i
    induction i with
    | zero => intro _; exact ⟨rfl, by simpa using hn⟩
    | succ i ih =>
      intro hi
      obtain ⟨h1, h2⟩ := ih (by omega)
      refine ⟨h2, ?_⟩
      have e1 := act_cheb (X := X) (o := o) (n + 1 + i)
      have e2 := act_cheb (X := X) (o := o) (n + 1 - (i + 1 + 1))
      rw [show n + 1 - (i + 1 + 1) + 1 = n + 1 - (i + 1) by omega,
        show n + 1 - (i + 1 + 1) + 2 = n + 1 - i by omega] at e2
      rw [show n + 1 + i + 1 = n + 1 + (i + 1) by ring, h2, e2, h1] at e1
      rw [show n + 1 + (i + 1 + 1) = n + 1 + i + 2 by ring]
      rw [add_comm] at e1
      exact (add_right_cancel e1).symm
  have all : ∀ i ≤ n + 1, cheb X o (n + 1 + i) = cheb X o (n + 1 - i) := by
    intro i hi
    rcases i with _ | i
    · rfl
    · exact (key i (by omega)).2
  refine ⟨?_, all⟩
  have e1 := act_cheb (X := X) (o := o) (2 * n + 1)
  have e2 := all (n + 1) le_rfl
  have e3 := all n (by omega)
  rw [show n + 1 + (n + 1) = 2 * n + 1 + 1 by ring, Nat.sub_self] at e2
  rw [show n + 1 + n = 2 * n + 1 by ring, show n + 1 - n = 1 by omega] at e3
  rw [e2, e3, act_cheb_zero] at e1
  have e4 : cheb X o (2 * n + 1 + 2) = 0 := by simpa using e1
  by_contra hne
  exact h.ne_zero _ (by omega) e4

end Level

/-- **Classification of the graphs of free modules.** If every label `j` that occurs satisfies the
twist condition `4 N ∣ j (j + 2)`, then the multiplicities `U_j(X)_{oo}` are those of type `A`,
`D_{even}`, `E₆` or `E₈`. -/
theorem multiplicities {N : ℕ} (hN : 3 ≤ N) (h : Level X o N)
    (twist : ∀ j, j + 1 < N → cheb X o j o ≠ 0 → 4 * N ∣ j * (j + 2)) :
    (∀ j, j + 1 < N → cheb X o j o = if j = 0 then 1 else 0) ∨
    (N % 4 = 2 ∧ ∀ j, j + 1 < N → cheb X o j o = if j = 0 ∨ j = N - 2 then 1 else 0) ∨
    (N = 12 ∧ ∀ j, j + 1 < N → cheb X o j o = if j = 0 ∨ j = 6 then 1 else 0) ∨
    (N = 30 ∧ ∀ j, j + 1 < N →
      cheb X o j o = if j = 0 ∨ j = 10 ∨ j = 18 ∨ j = 28 then 1 else 0) := by
  have a0 : cheb X o 0 o = 1 := by simp [cheb]
  by_cases hall : ∀ j, j + 1 < N → j ≠ 0 → cheb X o j o = 0
  · left
    intro j hj
    split_ifs with h0
    · rw [h0, a0]
    · exact hall j hj h0
  push_neg at hall
  -- the first nontrivial label is even
  obtain ⟨m, ⟨hmN, hm0, hm⟩, hmin⟩ : ∃ m, (m + 1 < N ∧ m ≠ 0 ∧ cheb X o m o ≠ 0) ∧
      ∀ j < m, ¬ (j + 1 < N ∧ j ≠ 0 ∧ cheb X o j o ≠ 0) := by
    obtain ⟨j, h1, h2, h3⟩ := hall
    induction j using Nat.strong_induction_on with
    | h j ih =>
      by_cases hx : ∃ i < j, i + 1 < N ∧ i ≠ 0 ∧ cheb X o i o ≠ 0
      · obtain ⟨i, hi, h1, h2, h3⟩ := hx; exact ih i hi h1 h2 h3
      · push_neg at hx
        exact ⟨j, ⟨h1, h2, h3⟩, fun i hi ⟨a, b, c⟩ => c (hx i hi a b)⟩
  have small : ∀ j, 0 < j → j < m → cheb X o j o = 0 := fun j h0 hj => by
    by_contra hc; exact hmin j hj ⟨by omega, by omega, hc⟩
  have htw := twist m hmN hm
  obtain ⟨D, rfl⟩ : ∃ D, m = 2 * D := by
    rcases Nat.even_or_odd' m with ⟨D, rfl | rfl⟩
    · exact ⟨D, rfl⟩
    · exfalso
      have h1 : 2 ∣ (2 * D + 1) * (2 * D + 1 + 2) := (Dvd.intro (2 * N) (by ring)).trans htw
      rcases Nat.prime_two.dvd_mul.mp h1 with h2 | h2 <;> omega
  have htw' : N ∣ D * (D + 1) := by
    have e : 2 * D * (2 * D + 2) = 4 * (D * (D + 1)) := by ring
    rw [e] at htw
    exact Nat.dvd_of_mul_dvd_mul_left (by norm_num) htw
  have hD2 : 2 ≤ D := by
    by_contra hc
    obtain rfl : D = 1 := by omega
    have := Nat.le_of_dvd (by norm_num) htw'
    omega
  obtain ⟨e, rfl⟩ : ∃ e, D = e + 2 := ⟨D - 2, by omega⟩
  -- the vectors before the branch point are basis vectors
  have norm : ∀ i ≤ e + 1, dot (cheb X o i) (cheb X o i) = 1 := by
    intro i hi
    have h1 := dot_cheb h.symm (X := X) (o := o) i 0
    rw [Nat.add_zero] at h1
    rw [h1, sum_range_succ', sum_eq_zero]
    · simp [a0]
    · intro l hl
      rw [mem_range] at hl
      exact small _ (by omega) (by omega)
  obtain ⟨b, hb⟩ := eq_single (h.nonneg (e + 1) (by omega)) (norm _ le_rfl)
  have hnormD : dot (cheb X o (e + 2)) (cheb X o (e + 2)) = 1 + cheb X o (2 * (e + 2)) o := by
    have h1 := dot_cheb h.symm (X := X) (o := o) (e + 2) 0
    rw [Nat.add_zero] at h1
    rw [h1, sum_range_succ', sum_range_succ, sum_eq_zero]
    · simp only [Nat.mul_zero, Nat.add_zero, Nat.zero_add, a0]
      rw [add_comm, zero_add]
    · intro l hl
      rw [mem_range] at hl
      exact small _ (by omega) (by omega)
  have hcoef : cheb X o (e + 3) b = cheb X o (2 * (e + 2)) o := by
    have h1 := dot_cheb h.symm (X := X) (o := o) (e + 1) 2
    rw [sum_range_succ, sum_eq_zero, hb, dot_comm, dot_single] at h1
    · rw [show e + 1 + 2 = e + 3 by ring] at h1
      rw [h1, zero_add, show 2 + 2 * (e + 1) = 2 * (e + 2) by ring]
    · intro l hl
      rw [mem_range] at hl
      exact small _ (by omega) (by omega)
  have hcpos : 1 ≤ cheb X o (2 * (e + 2)) o := by
    have := h.nonneg (2 * (e + 2)) (by omega) o
    simp only [Pi.zero_apply] at this; omega
  have nn : ∀ j < N, ∀ i, 0 ≤ cheb X o j i := fun j hj i => h.nonneg j hj i
  have t0 := h.le_act e (by omega)
  have t1 : act X (cheb X o (e + 1)) = cheb X o (e + 2) + cheb X o e := act_cheb e
  have t2 : act X (cheb X o (e + 2)) = cheb X o (e + 3) + cheb X o (e + 1) := act_cheb (e + 1)
  -- the branch point has valence three
  have hc1 : cheb X o (2 * (e + 2)) o = 1 := by
    by_contra hc
    refine h.no_affine (2 • cheb X o (e + 1) + cheb X o e + cheb X o (e + 2)) (e + 1) (by omega)
      (fun i => ?_) (fun i => ?_)
    · have := nn (e + 1) (by omega) i; have := nn e (by omega) i; have := nn (e + 2) (by omega) i
      simp only [Pi.add_apply, Pi.smul_apply, nsmul_eq_mul, Nat.cast_ofNat]; omega
    · have h1 : cheb X o (e + 1) i ≤ act X (cheb X o e) i := t0 i
      have h2 : 2 * cheb X o (e + 1) i ≤ cheb X o (e + 3) i := by
        by_cases hi : i = b
        · subst hi; rw [hcoef, hb]; simp only [Pi.single_eq_same]; omega
        · rw [hb]; simp only [Pi.single_apply, hi, if_false]; exact nn _ (by omega) i
      simp only [act_add, act_smul, t1, t2, Pi.add_apply, Pi.smul_apply, nsmul_eq_mul,
        Nat.cast_ofNat]
      omega
  rw [hc1] at hnormD hcoef
  -- type D: the label found is the last one
  by_cases hNe : N = 2 * (e + 2) + 2
  · right; left
    refine ⟨?_, fun j hj => ?_⟩
    · obtain ⟨k, hk⟩ := htw'
      rw [hNe] at hk
      have h3 : (e + 3) * (e + 2) = (e + 3) * (2 * k) := by
        calc (e + 3) * (e + 2) = (e + 2) * (e + 2 + 1) := by ring
          _ = (e + 3) * (2 * k) := by rw [hk]; ring
      have := Nat.eq_of_mul_eq_mul_left (by omega) h3
      omega
    · split_ifs with h0
      · rcases h0 with rfl | rfl
        · exact a0
        · rw [← hc1]; congr 2; omega
      · exact small j (by omega) (by omega)
  -- otherwise the walk does not turn back at the branch point
  have hz : cheb X o (e + 3) ≠ cheb X o (e + 1) := fun hz =>
    hNe (h.reflect (n := e + 1) hz (by omega)).1
  obtain ⟨e, rfl⟩ : ∃ f, e = f + 1 := ⟨e - 1, by
    rcases Nat.eq_zero_or_pos e with rfl | h0
    · have h1 := Nat.le_of_dvd (by norm_num) htw'; omega
    · omega⟩
  simp only [show e + 1 + 1 = e + 2 from rfl, show e + 1 + 2 = e + 3 from rfl,
    show e + 1 + 3 = e + 4 from rfl] at *
  -- the two other neighbours `x` and `y` of the branch point
  obtain ⟨x, y, hxy, hD⟩ := eq_single_add_single (h.nonneg (e + 3) (by omega)) hnormD
  obtain ⟨zx, zy, hzx, hzy, ex, ey⟩ : ∃ zx zy : ι → ℤ, 0 ≤ zx ∧ 0 ≤ zy ∧
      act X (Pi.single x 1) = cheb X o (e + 2) + zx ∧
      act X (Pi.single y 1) = cheb X o (e + 2) + zy := by
    have hb1 : ∀ s, 1 ≤ cheb X o (e + 3) s →
        0 ≤ act X (Pi.single s 1) - cheb X o (e + 2) := by
      intro s hs i
      have h0 : 0 ≤ act X (Pi.single s 1) i := act_nonneg X (single_nonneg s) i
      by_cases hi : i = b
      · subst hi
        have h1 : act X (Pi.single s 1) i = act X (Pi.single i 1) s := by
          have := dot_act h.symm (Pi.single s 1) (Pi.single i 1)
          rwa [dot_single, dot_comm, dot_single] at this
        have h2 := congrFun t1 s
        have h3 := nn (e + 1) (by omega) s
        rw [hb, Pi.add_apply] at h2
        simp only [Pi.zero_apply, Pi.sub_apply, h1, hb, Pi.single_eq_same]
        omega
      · simpa [hb, hi] using h0
    refine ⟨_, _, hb1 x ?_, hb1 y ?_, by abel, by abel⟩
    · rw [hD]; simp [hxy]
    · rw [hD]; simp [hxy.symm]
  have hsum : cheb X o (e + 4) = cheb X o (e + 2) + zx + zy := by
    rw [hD, act_add, ex, ey] at t2
    have : cheb X o (e + 4) + cheb X o (e + 2) =
        cheb X o (e + 2) + zx + zy + cheb X o (e + 2) := by rw [← t2]; abel
    exact add_right_cancel this
  have t3 : act X (cheb X o (e + 1)) = cheb X o (e + 2) + cheb X o e := act_cheb e
  have t0' : ∀ i, cheb X o (e + 1) i ≤ act X (cheb X o e) i := h.le_act e (by omega)
  -- a neighbour `s` of `x` sees `x`
  have back : ∀ {s x : ι} {u : ι → ℤ}, (∀ i, 0 ≤ u i) → act X (Pi.single x 1) = u →
      1 ≤ u s → ∀ i, (Pi.single x 1 : ι → ℤ) i ≤ act X (Pi.single s 1) i := by
    intro s x u _ hu hs i
    have h0 : 0 ≤ act X (Pi.single s 1) i := act_nonneg X (single_nonneg s) i
    by_cases hi : i = x
    · subst hi
      have := dot_act h.symm (Pi.single s 1) (Pi.single i 1)
      rw [dot_single, dot_comm, dot_single, hu] at this
      rw [this]; simpa using hs
    · simpa [hi] using h0
  have main : ∀ (x y : ι) (zx zy : ι → ℤ), cheb X o (e + 3) = Pi.single x 1 + Pi.single y 1 →
      0 ≤ zx → 0 ≤ zy → act X (Pi.single x 1) = cheb X o (e + 2) + zx →
      act X (Pi.single y 1) = cheb X o (e + 2) + zy →
      cheb X o (e + 4) = cheb X o (e + 2) + zx + zy → zx ≠ 0 →
      (N = 12 ∧ e = 0) ∨ (N = 30 ∧ cheb X o 18 o = 1 ∧ cheb X o 28 o = 1 ∧ e = 2) := by
    clear! x y zx zy
    intro x y zx zy hD hzx hzy ex ey hsum hne
    have pos : ∀ (s : ι) (i : ι), 0 ≤ (Pi.single s 1 : ι → ℤ) i := fun s i => single_nonneg s i
    have nb : ∀ i, 0 ≤ cheb X o (e + 2) i := nn (e + 2) (by omega)
    have np : ∀ i, 0 ≤ cheb X o (e + 1) i := nn (e + 1) (by omega)
    have np' : ∀ i, 0 ≤ cheb X o e i := nn e (by omega)
    have t2' : act X (cheb X o (e + 2)) = Pi.single x 1 + Pi.single y 1 + cheb X o (e + 1) := by
      rw [t1, hD]
    have hzx' : ∀ i, 0 ≤ zx i := hzx
    have hzy' : ∀ i, 0 ≤ zy i := hzy
    have sees : ∀ {s x : ι} {z : ι → ℤ}, 0 ≤ z → act X (Pi.single x 1) = cheb X o (e + 2) + z →
        1 ≤ z s → ∀ i, (Pi.single x 1 : ι → ℤ) i ≤ act X (Pi.single s 1) i := by
      intro s x z hz hx hs
      refine back (fun i => add_nonneg (nb i) (hz i)) hx ?_
      have := nb s; omega
    obtain ⟨s, hs⟩ := exists_single_le hzx hne
    have hs' : ∀ i, (Pi.single s 1 : ι → ℤ) i ≤ zx i := hs
    have hsx := sees hzx ex (by simpa using hs' s)
    -- no second long arm at `y` (affine E6)
    obtain rfl : zy = 0 := by
      by_contra hne'
      obtain ⟨t, ht⟩ := exists_single_le hzy hne'
      have ht' : ∀ i, (Pi.single t 1 : ι → ℤ) i ≤ zy i := ht
      have hty := sees hzy ey (by simpa using ht' t)
      refine h.no_affine (3 • cheb X o (e + 2) + 2 • cheb X o (e + 1) + 2 • Pi.single x 1 +
        2 • Pi.single y 1 + cheb X o e + Pi.single s 1 + Pi.single t 1) (e + 2) (by omega)
        (fun i => ?_) (fun i => ?_) <;>
      · have := nb i; have := np i; have := np' i; have := t0' i; have := hsx i
        have := hty i; have := hs' i; have := ht' i
        have := pos x i; have := pos y i; have := pos s i; have := pos t i
        simp only [act_add, act_smul, t2', t3, ex, ey, Pi.add_apply, Pi.smul_apply, nsmul_eq_mul,
          Nat.cast_ofNat]
        omega
    rw [add_zero] at ey hsum
    -- no branch at `x` (affine D)
    obtain rfl : zx = Pi.single s 1 := by
      by_contra hne'
      have hr : 0 ≤ zx - Pi.single s 1 := fun i => by simpa using hs i
      obtain ⟨t, ht⟩ := exists_single_le hr (sub_ne_zero.mpr hne')
      have ht' : ∀ i, (Pi.single t 1 : ι → ℤ) i + (Pi.single s 1 : ι → ℤ) i ≤ zx i := fun i => by
        have := ht i; simp only [Pi.sub_apply] at this; omega
      have htx := sees (s := t) hzx ex (by
        have := ht' t; have := pos s t; simp only [Pi.single_eq_same] at *; omega)
      refine h.no_affine (cheb X o (e + 1) + Pi.single y 1 + 2 • cheb X o (e + 2) +
        2 • Pi.single x 1 + Pi.single s 1 + Pi.single t 1) (e + 2) (by omega)
        (fun i => ?_) (fun i => ?_) <;>
      · have := nb i; have := np i; have := np' i; have := hsx i
        have := htx i; have := ht' i
        have := pos x i; have := pos y i; have := pos s i; have := pos t i
        simp only [act_add, act_smul, t2', t3, ex, ey, Pi.add_apply, Pi.smul_apply, nsmul_eq_mul,
          Nat.cast_ofNat]
        omega
    clear hs hs' hzx hzy hzx' hzy' hne sees
    rcases Nat.eq_zero_or_pos e with rfl | he0
    · left
      have h1 := Nat.le_of_dvd (by norm_num) htw'
      refine ⟨?_, rfl⟩
      interval_cases N <;> omega
    right
    -- the arm from `o` is short (affine E8)
    have he3 : e ≤ 2 := by
      by_contra hc
      obtain ⟨f, rfl⟩ : ∃ f, e = f + 3 := ⟨e - 3, by omega⟩
      have u1 : act X (cheb X o (f + 3)) = cheb X o (f + 3 + 1) + cheb X o (f + 2) :=
        act_cheb (f + 2)
      have u2 : act X (cheb X o (f + 2)) = cheb X o (f + 3) + cheb X o (f + 1) := act_cheb (f + 1)
      have u3 : act X (cheb X o (f + 1)) = cheb X o (f + 2) + cheb X o f := act_cheb f
      have u4 : ∀ i, cheb X o (f + 1) i ≤ act X (cheb X o f) i := h.le_act f (by omega)
      refine h.no_affine (6 • cheb X o (f + 3 + 2) + 5 • cheb X o (f + 3 + 1) +
        4 • cheb X o (f + 3) + 3 • cheb X o (f + 2) + 2 • cheb X o (f + 1) + cheb X o f +
        4 • Pi.single x 1 + 2 • Pi.single s 1 + 3 • Pi.single y 1) (f + 3 + 2) (by omega)
        (fun i => ?_) (fun i => ?_) <;>
      · have := nb i; have := np i; have := np' i; have := nn (f + 2) (by omega) i
        have := nn (f + 1) (by omega) i; have := nn f (by omega) i
        have := hsx i; have := u4 i
        have := pos x i; have := pos y i; have := pos s i
        simp only [act_add, act_smul, t2', t3, u1, u2, u3, ex, ey, Pi.add_apply, Pi.smul_apply,
          nsmul_eq_mul, Nat.cast_ofNat]
        omega
    -- the arm at `x` has length two (affine E7)
    have es : act X (Pi.single s 1) = Pi.single x 1 := by
      by_contra hne'
      have hr : 0 ≤ act X (Pi.single s 1) - Pi.single x 1 := fun i => by simpa using hsx i
      obtain ⟨t, ht⟩ := exists_single_le hr (sub_ne_zero.mpr hne')
      have ht' : ∀ i, (Pi.single t 1 : ι → ℤ) i + (Pi.single x 1 : ι → ℤ) i ≤
          act X (Pi.single s 1) i := fun i => by
        have := ht i; simp only [Pi.sub_apply] at this; omega
      have hts := back (s := t) (x := s) (act_nonneg X (single_nonneg s)) rfl (by
        have := ht' t; have := pos x t; simp only [Pi.single_eq_same] at *; omega)
      obtain ⟨f, rfl⟩ : ∃ f, e = f + 1 := ⟨e - 1, by omega⟩
      have u1 : act X (cheb X o (f + 1)) = cheb X o (f + 1 + 1) + cheb X o f := act_cheb f
      have u4 : ∀ i, cheb X o (f + 1) i ≤ act X (cheb X o f) i := h.le_act f (by omega)
      refine h.no_affine (4 • cheb X o (f + 1 + 2) + 3 • cheb X o (f + 1 + 1) +
        2 • cheb X o (f + 1) + cheb X o f + 3 • Pi.single x 1 + 2 • Pi.single s 1 +
        Pi.single t 1 + 2 • Pi.single y 1) (f + 1 + 2) (by omega)
        (fun i => ?_) (fun i => ?_) <;>
      · have := nb i; have := np i; have := np' i; have := nn f (by omega) i
        have := hts i; have := ht' i; have := u4 i
        have := pos x i; have := pos y i; have := pos s i; have := pos t i
        simp only [act_add, act_smul, t2', t3, u1, ex, ey, Pi.add_apply, Pi.smul_apply,
          nsmul_eq_mul, Nat.cast_ofNat]
        omega
    have step : ∀ (j : ℕ) (u w v : ι → ℤ), cheb X o j = u → cheb X o (j + 1) = w →
        act X w = u + v → cheb X o (j + 2) = v := by
      intro j u w v h1 h2 h3
      have h4 := act_cheb (X := X) (o := o) j
      rw [h1, h2, h3, add_comm] at h4
      exact (add_right_cancel h4).symm
    obtain rfl | rfl : e = 1 ∨ e = 2 := by omega
    · -- E7 has the wrong Coxeter number
      exfalso
      have h1 := Nat.le_of_dvd (by norm_num) htw'
      obtain rfl : N = 20 := by
        have hN' : 10 < N := by omega
        clear! x y s
        interval_cases N <;> omega
      have a1 : act X (cheb X o 1) = cheb X o 2 + cheb X o 0 := act_cheb 0
      have a00 : act X (cheb X o 0) = cheb X o 1 := rfl
      have a2 : act X (cheb X o 2) = cheb X o 3 + cheb X o 1 := t3
      have a3 : act X (cheb X o 3) = Pi.single x 1 + Pi.single y 1 + cheb X o 2 := t2'
      have ex' : act X (Pi.single x 1) = cheb X o 3 + Pi.single s 1 := ex
      have ey' : act X (Pi.single y 1) = cheb X o 3 := ey
      have v4 : cheb X o 4 = Pi.single x 1 + Pi.single y 1 := hD
      have v5 : cheb X o 5 = cheb X o 3 + Pi.single s 1 := hsum
      have v6 : cheb X o 6 = cheb X o 2 + Pi.single x 1 := step 4 _ _ _ v4 v5 (by
        simp only [act_add, a3, es]; abel)
      have v7 : cheb X o 7 = cheb X o 1 + cheb X o 3 := step 5 _ _ _ v5 v6 (by
        simp only [act_add, a2, ex']; abel)
      have v8 : cheb X o 8 = cheb X o 0 + cheb X o 2 + Pi.single y 1 := step 6 _ _ _ v6 v7 (by
        simp only [act_add, a1, a3]; abel)
      have v9 : cheb X o 9 = cheb X o 1 + cheb X o 3 := step 7 _ _ _ v7 v8 (by
        simp only [act_add, a00, a2, ey']; abel)
      have v10 : cheb X o 10 = cheb X o 2 + Pi.single x 1 := step 8 _ _ _ v8 v9 (by
        simp only [act_add, a1, a3]; abel)
      have v11 : cheb X o 11 = cheb X o 3 + Pi.single s 1 := step 9 _ _ _ v9 v10 (by
        simp only [act_add, a2, ex']; abel)
      have v12 : cheb X o 12 = Pi.single x 1 + Pi.single y 1 := step 10 _ _ _ v10 v11 (by
        simp only [act_add, a3, es]; abel)
      have v13 : cheb X o 13 = cheb X o 3 := step 11 _ _ _ v11 v12 (by
        simp only [act_add, ex', ey'])
      have v14 : cheb X o 14 = cheb X o 2 := step 12 _ _ _ v12 v13 (by
        rw [a3])
      have v15 : cheb X o 15 = cheb X o 1 := step 13 _ _ _ v13 v14 (by
        rw [a2])
      have v16 : cheb X o 16 = cheb X o 0 := step 14 _ _ _ v14 v15 (by
        rw [a1])
      have v17 : cheb X o 17 = 0 := step 15 _ _ _ v15 v16 (by
        rw [a00]; rw [add_zero])
      exact h.ne_zero 17 (by norm_num) v17
    · have h1 := Nat.le_of_dvd (by norm_num) htw'
      have hN' : N = 15 ∨ N = 30 := by
        have hN' : 12 < N := by omega
        clear! x y s
        interval_cases N <;> omega
      have a1 : act X (cheb X o 1) = cheb X o 2 + cheb X o 0 := act_cheb 0
      have a00 : act X (cheb X o 0) = cheb X o 1 := rfl
      have a2 : act X (cheb X o 2) = cheb X o 3 + cheb X o 1 := act_cheb 1
      have a3 : act X (cheb X o 3) = cheb X o 4 + cheb X o 2 := t3
      have a4 : act X (cheb X o 4) = Pi.single x 1 + Pi.single y 1 + cheb X o 3 := t2'
      have ex' : act X (Pi.single x 1) = cheb X o 4 + Pi.single s 1 := ex
      have ey' : act X (Pi.single y 1) = cheb X o 4 := ey
      have v5 : cheb X o 5 = Pi.single x 1 + Pi.single y 1 := hD
      have v6 : cheb X o 6 = cheb X o 4 + Pi.single s 1 := hsum
      have v7 : cheb X o 7 = cheb X o 3 + Pi.single x 1 := step 5 _ _ _ v5 v6 (by
        simp only [act_add, a4, es]; abel)
      have v8 : cheb X o 8 = cheb X o 2 + cheb X o 4 := step 6 _ _ _ v6 v7 (by
        simp only [act_add, a3, ex']; abel)
      have v9 : cheb X o 9 = cheb X o 1 + cheb X o 3 + Pi.single y 1 := step 7 _ _ _ v7 v8 (by
        simp only [act_add, a2, a4]; abel)
      have v10 : cheb X o 10 = cheb X o 0 + cheb X o 2 + cheb X o 4 := step 8 _ _ _ v8 v9 (by
        simp only [act_add, a1, a3, ey']; abel)
      have v11 : cheb X o 11 = cheb X o 1 + cheb X o 3 + Pi.single x 1 := step 9 _ _ _ v9 v10 (by
        simp only [act_add, a00, a2, a4]; abel)
      have v12 : cheb X o 12 = cheb X o 2 + cheb X o 4 + Pi.single s 1 := step 10 _ _ _ v10 v11 (by
        simp only [act_add, a1, a3, ex']; abel)
      have v13 : cheb X o 13 = cheb X o 3 + Pi.single x 1 + Pi.single y 1 :=
        step 11 _ _ _ v11 v12 (by
        simp only [act_add, a2, a4, es]; abel)
      have v14 : cheb X o 14 = cheb X o 4 + cheb X o 4 := step 12 _ _ _ v12 v13 (by
        simp only [act_add, a3, ex', ey']; abel)
      have v15 : cheb X o 15 = cheb X o 3 + Pi.single x 1 + Pi.single y 1 :=
        step 13 _ _ _ v13 v14 (by
        simp only [act_add, a4]; abel)
      rcases hN' with rfl | rfl
      · exfalso
        have h2 := congrFun (v14.symm.trans h.top) b
        rw [Pi.add_apply, show cheb X o 4 = Pi.single b 1 from hb] at h2
        simp at h2
      · have r := (h.reflect (n := 13) (v15.trans v13.symm) (by norm_num)).2
        refine ⟨rfl, ?_, ?_, rfl⟩
        · rw [r 4 (by norm_num)]; exact hc1
        · rw [r 14 (by norm_num)]; exact a0
  -- conclusion
  have fin : (N = 12 ∧ e = 0) ∨ (N = 30 ∧ cheb X o 18 o = 1 ∧ cheb X o 28 o = 1 ∧ e = 2) := by
    by_cases h0 : zx = 0
    · refine main y x zy zx (by rw [hD, add_comm]) hzy hzx ey ex (by rw [hsum]; abel) ?_
      rintro rfl
      exact hz (by rw [hsum, h0]; simp)
    · exact main x y zx zy hD hzx hzy ex ey hsum h0
  right; right
  have zero : ∀ j, j + 1 < N → ¬ 4 * N ∣ j * (j + 2) → cheb X o j o = 0 := fun j hj hd => by
    by_contra hc; exact hd (twist j hj hc)
  rcases fin with ⟨rfl, rfl⟩ | ⟨rfl, h18, h28, rfl⟩
  · left
    refine ⟨rfl, fun j hj => ?_⟩
    split_ifs with h0
    · rcases h0 with rfl | rfl
      · exact a0
      · exact hc1
    · refine zero j hj ?_
      have e6 : ∀ j < 11, ¬ (j = 0 ∨ j = 6) → ¬ 4 * 12 ∣ j * (j + 2) := by decide
      exact e6 j (by omega) h0
  · right
    refine ⟨rfl, fun j hj => ?_⟩
    split_ifs with h0
    · rcases h0 with rfl | rfl | rfl | rfl
      exacts [a0, hc1, h18, h28]
    · refine zero j hj ?_
      have e8 : ∀ j < 29, ¬ (j = 0 ∨ j = 10 ∨ j = 18 ∨ j = 28) →
          ¬ 4 * 30 ∣ j * (j + 2) := by decide
      exact e8 j (by omega) h0

end HeckeTemperleyLieb.FusionGraph
