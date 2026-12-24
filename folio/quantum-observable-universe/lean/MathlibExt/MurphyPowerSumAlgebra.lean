/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Algebra.Algebra.Hom

set_option autoImplicit false

/-!
# Newton's identity and negative braid words

The algebra behind Morton's formula for the power sums of the Murphy operators.

* `newton h`: the power sums determined by complete symmetric functions `h` through
  `m h_m = ∑_{k=1}^m P_k h_{m-k}`, in any ring (this is `∑ P_m t^m / m = log H(t)` without
  denominators).
* `newton_twist`: if `L(t) = (1 - b t) Y(t)` and `b` commutes with `Y`, then `P_m(L) = P_m(Y) - b^m`.
* `Neg s u N g`: the elements `g_0, …, g_{N-1}` satisfy the relations of the inverse generators of a
  Hecke algebra with `(σ - s)(σ + u) = 0`, `s u = 1`.
* `Gam`: the sum `∑ u^k g_{k-1} ⋯ g_0` that raises a row idempotent by one strand (`Neg.eig`).
* `Vee`: the sum of negative transposition braids, `1 - (s - u) Vee` being the braid in which the
  first strand passes once around the others; its trace against a row idempotent is `trace_vee`.

-- Ref: [arxiv-math-0102098v1] Morton, Skein theory and the Murphy operators, §3.1
-/

namespace MathlibExt.MurphySeries

open Finset

/-! ### Newton -/
section Newton

/-- The power sums `P_m = m h_m - ∑_{k<m} P_k h_{m-k}`; `P_0 = 0`. -/
def newton {A : Type*} [Ring A] (h : ℕ → A) : ℕ → A
  | m => m • h m - ∑ k : Fin m, newton h k * h (m - k)

theorem newton_zero {A : Type*} [Ring A] (h : ℕ → A) : newton h 0 = 0 := by
  rw [newton]; simp

theorem newton_sum {A : Type*} [Ring A] (h : ℕ → A) (h0 : h 0 = 1) (m : ℕ) :
    ∑ k ∈ range (m + 1), newton h k * h (m - k) = m • h m := by
  rw [sum_range_succ, Nat.sub_self, h0, mul_one, newton, ← Fin.sum_univ_eq_sum_range
    (fun k => newton h k * h (m - k))]
  abel

theorem newton_map {A B : Type*} [Ring A] [Ring B] (f : A →+* B) (h : ℕ → A) (m : ℕ) :
    newton (fun j => f (h j)) m = f (newton h m) := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    rw [newton, newton, map_sub, map_nsmul, map_sum]
    congr 1
    exact sum_congr rfl fun k _ => by rw [ih k k.2, map_mul]

theorem newton_unique {A : Type*} [Ring A] (h P : ℕ → A) (h0 : h 0 = 1)
    (hP : ∀ m, ∑ k ∈ range (m + 1), P k * h (m - k) = m • h m) (m : ℕ) : P m = newton h m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    have h1 := hP m
    rw [← newton_sum h h0 m, sum_range_succ, sum_range_succ, Nat.sub_self, h0, mul_one,
      mul_one, sum_congr rfl fun k hk => by rw [ih k (mem_range.1 hk)]] at h1
    exact add_left_cancel h1

/-- Multiplying the generating series by `1 - b t` subtracts `b ^ m` from the `m`-th power sum. -/
theorem newton_twist {A : Type*} [Ring A] (Y L : ℕ → A) (b : A) (hY : Y 0 = 1) (hL : L 0 = 1)
    (hb : ∀ j, Commute b (Y j)) (hr : ∀ j, L (j + 1) = Y (j + 1) - b * Y j) (m : ℕ) :
    newton L m = newton Y m - (if m = 0 then 0 else b ^ m) := by
  symm
  refine newton_unique L (fun m => newton Y m - (if m = 0 then 0 else b ^ m)) hL ?_ m
  intro m
  have hn : ∀ k, Commute b (newton Y k) := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      rw [newton]
      refine ((hb k).smul_right k).sub_right (Commute.sum_right _ _ _ fun i _ => ?_)
      exact (ih i i.2).mul_right (hb _)
  rcases m with _ | m
  · simp [newton_zero]
  have e1 : ∑ k ∈ range (m + 2), newton Y k * L (m + 1 - k) =
      (m + 1) • Y (m + 1) - b * (m • Y m) := by
    rw [sum_range_succ, Nat.sub_self, hL, mul_one]
    have : ∀ k ∈ range (m + 1), newton Y k * L (m + 1 - k) =
        newton Y k * Y (m + 1 - k) - b * (newton Y k * Y (m - k)) := by
      intro k hk
      have hk' : k ≤ m := Nat.lt_succ_iff.1 (mem_range.1 hk)
      rw [Nat.sub_add_comm hk', hr, mul_sub, ← mul_assoc, ← mul_assoc, (hn k).eq]
    rw [sum_congr rfl this, sum_sub_distrib, ← mul_sum, newton_sum Y hY,
      ← newton_sum Y hY (m + 1), sum_range_succ _ (m + 1), Nat.sub_self, hY, mul_one]
    abel
  have e2 : ∑ k ∈ range (m + 2), (if k = 0 then 0 else b ^ k) * L (m + 1 - k) = b * Y m := by
    have key : ∀ n, n ≤ m → ∑ k ∈ range (n + 1), (if k = 0 then 0 else b ^ k) * L (m + 1 - k) =
        b * Y m - b ^ (n + 1) * Y (m - n) := by
      intro n
      induction n with
      | zero => intro _; simp
      | succ n ih =>
        intro hn'
        rw [sum_range_succ, ih (by omega), if_neg (by omega)]
        have : m + 1 - (n + 1) = (m - (n + 1)) + 1 := by omega
        rw [this, hr, show m - (n + 1) + 1 = m - n by omega, pow_succ b (n + 1)]
        noncomm_ring
    rw [sum_range_succ, key m le_rfl, Nat.sub_self, Nat.sub_self, hL, hY, if_neg (by omega)]
    simp
  simp only [sub_mul, sum_sub_distrib]
  rw [e1, e2, hr, add_smul, one_smul, add_smul, one_smul, smul_sub, mul_smul_comm]
  abel

end Newton

/-! ### Braid words -/
section Words

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- the scalar `1 + u² + … + u^{2(n-1)}` -/
def cc (u : R) : ℕ → R
  | 0 => 0
  | n + 1 => 1 + u ^ 2 * cc u n

/-- the braid relations below `N` for the negative crossings `g`. -/
structure Neg (s u : R) (N : ℕ) (g : ℕ → A) : Prop where
  su : s * u = 1
  sq : ∀ i < N, g i * g i = 1 - (s - u) • g i
  braid : ∀ i, i + 1 < N → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1)
  comm : ∀ i j, i + 2 ≤ j → j < N → g i * g j = g j * g i

/-- `Gam u g k n = ∑_{j ≤ n} u ^ j g_{k+j-1} ⋯ g_k`. -/
def Gam (u : R) (g : ℕ → A) : ℕ → ℕ → A
  | _, 0 => 1
  | k, n + 1 => 1 + u • (Gam u g (k + 1) n * g k)

/-- The sum of the `n` negative transposition braids that start at strand `k`. -/
def Vee (g : ℕ → A) : ℕ → ℕ → A
  | _, 0 => 0
  | k, n + 1 => g k + g k * Vee g (k + 1) n * g k

variable {s u : R} {N : ℕ} {g : ℕ → A}

theorem Neg.comm_Gam (H : Neg s u N g) (i n : ℕ) : ∀ k, i + 2 ≤ k → k + n ≤ N →
    g i * Gam u g k n = Gam u g k n * g i := by
  induction n with
  | zero => intro k _ _; simp [Gam]
  | succ n ih =>
    intro k hk hn
    rw [Gam, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, ← mul_assoc,
      ih (k + 1) (by omega) (by omega), mul_assoc, H.comm i k hk (by omega)]
    simp [mul_assoc]

/-- `Gam` turns an eigenvector of the later crossings into one of all crossings. -/
theorem Neg.eig (H : Neg s u N g) (n : ℕ) : ∀ (k : ℕ) (h : A), k + n ≤ N →
    (∀ j, k < j → j < k + n → g j * h = u • h) → ∀ i, k ≤ i → i < k + n →
    g i * (Gam u g k n * h) = u • (Gam u g k n * h) := by
  induction n with
  | zero => intro k h _ _ i h1 h2; omega
  | succ n ih =>
    intro k h hN hh i h1 h2
    have e : Gam u g k (n + 1) * h = h + u • (Gam u g (k + 1) n * (g k * h)) := by
      rw [Gam, add_mul, one_mul, smul_mul_assoc, mul_assoc]
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · have hsu := H.su
      have q : g k * (g k * h) = h - (s - u) • (g k * h) := by
        rw [← mul_assoc, H.sq k (by omega), sub_mul, one_mul, smul_mul_assoc]
      have q' : g k * (h + u • (g k * h)) = u • (h + u • (g k * h)) := by
        rw [mul_add, mul_smul_comm, q]
        have : u * (s - u) = 1 - u * u := by linear_combination hsu
        rw [smul_sub, smul_smul, this, smul_add, smul_smul, sub_smul, one_smul]; abel
      rcases n with _ | n
      · rw [e]; simpa [Gam] using q'
      · have e' : Gam u g k (n + 1 + 1) * h = (h + u • (g k * h)) +
            (u * u) • (Gam u g (k + 2) n * (g (k + 1) * (g k * h))) := by
          rw [e, Gam, add_mul, one_mul, smul_mul_assoc, smul_add, smul_smul, mul_assoc]; abel
        have t : g k * (Gam u g (k + 2) n * (g (k + 1) * (g k * h))) =
            u • (Gam u g (k + 2) n * (g (k + 1) * (g k * h))) := by
          have b : g k * (g (k + 1) * (g k * h)) = u • (g (k + 1) * (g k * h)) := by
            rw [← mul_assoc, ← mul_assoc, H.braid k (by omega), mul_assoc, mul_assoc,
              hh (k + 1) (by omega) (by omega), mul_smul_comm, mul_smul_comm]
          rw [← mul_assoc, H.comm_Gam k n (k + 2) le_rfl (by omega), mul_assoc, b, mul_smul_comm]
        rw [e', mul_add, q', mul_smul_comm, t, smul_add u (h + _), smul_comm (u * u)]
    · rw [e, mul_add, mul_smul_comm, hh i h1 h2, ih (k + 1) (g k * h) (by omega) ?_ i h1 (by omega),
        smul_add, smul_comm]
      intro j hj hj'
      rw [← mul_assoc, ← H.comm k j (by omega) (by omega), mul_assoc, hh j (by omega) (by omega),
        mul_smul_comm]

/-- On a right eigenvector `Gam` is the scalar `cc`. -/
theorem mul_Gam (n : ℕ) : ∀ (k : ℕ) (h : A), (∀ j, k ≤ j → j < k + n → h * g j = u • h) →
    h * Gam u g k n = cc u (n + 1) • h := by
  induction n with
  | zero => intro k h _; simp [Gam, cc]
  | succ n ih =>
    intro k h hh
    rw [Gam, mul_add, mul_one, mul_smul_comm, ← mul_assoc,
      ih (k + 1) h (fun j h1 h2 => hh j (by omega) (by omega)), smul_mul_assoc,
      hh k le_rfl (by omega)]
    simp only [cc]
    module

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- `Gam` is cyclic for a functional that is cyclic in its crossings. -/
theorem trace_Gam (F : A →ₗ[R] M) (n : ℕ) : ∀ k, (∀ j, k ≤ j → j < k + n → ∀ w,
    F (g j * w) = F (w * g j)) → ∀ w, F (Gam u g k n * w) = F (w * Gam u g k n) := by
  induction n with
  | zero => intro k _ w; simp [Gam]
  | succ n ih =>
    intro k hF w
    rw [Gam, add_mul, mul_add, map_add, map_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm,
      map_smul, map_smul, mul_assoc, ih (k + 1) (fun j h1 h2 => hF j (by omega) (by omega)),
      mul_assoc, hF k le_rfl (by omega), mul_assoc]

/-- The trace of `Gam` against a row idempotent. -/
theorem trace_Gam_mul (F : A →ₗ[R] M) (n : ℕ) (h : A)
    (hF : ∀ j, 0 < j → j < n + 1 → ∀ w, F (g j * w) = F (w * g j))
    (hh : ∀ j, 0 < j → j < n + 1 → h * g j = u • h) :
    F (Gam u g 0 (n + 1) * h) = F h + (u * cc u (n + 1)) • F (g 0 * h) := by
  rw [Gam, add_mul, one_mul, map_add, smul_mul_assoc, map_smul, mul_assoc,
    trace_Gam F n 1 (fun j h1 h2 => hF j h1 (by omega)), mul_assoc,
    mul_Gam n 1 h (fun j h1 h2 => hh j h1 (by omega)), mul_smul_comm, map_smul, smul_smul]

/-- the negative crossings `σ_i⁻¹ = σ_i - (s - u)` of a representation of the Hecke algebra -/
def negOf (s u : R) (n : ℕ) (a : Fin n → A) (i : ℕ) : A :=
  if hi : i < n then a ⟨i, hi⟩ - (s - u) • 1 else 0

theorem Neg.of (hsu : s * u = 1) (n : ℕ) (a : Fin n → A)
    (hq : ∀ i, a i * a i = (s - u) • a i + 1)
    (hb : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
      a i * a ⟨(i : ℕ) + 1, hi⟩ * a i = a ⟨(i : ℕ) + 1, hi⟩ * a i * a ⟨(i : ℕ) + 1, hi⟩)
    (hc : ∀ i j : Fin n, (j : ℕ) + 2 ≤ (i : ℕ) → a i * a j = a j * a i) :
    Neg s u n (negOf s u n a) where
  su := hsu
  sq i hi := by
    have q := hq ⟨i, hi⟩
    simp only [negOf, hi, dif_pos]
    rw [sub_mul, mul_sub, q]
    simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, smul_smul]
    abel
  braid i hi := by
    have q := hq ⟨i, by omega⟩
    have q' := hq ⟨i + 1, hi⟩
    have b := hb ⟨i, by omega⟩ hi
    simp only [negOf, hi, (by omega : i < n), dif_pos]
    set x := a ⟨i, by omega⟩
    set y := a ⟨i + 1, hi⟩
    have key : ∀ x y : A, x * x = (s - u) • x + 1 →
        (x - (s - u) • 1) * (y - (s - u) • 1) * (x - (s - u) • 1) =
          x * y * x - (s - u) • (x * y + y * x) + ((s - u) ^ 2) • (x + y) -
            ((s - u) + (s - u) ^ 3) • 1 := by
      intro x y hx
      have : (x - (s - u) • 1) * (y - (s - u) • 1) * (x - (s - u) • 1) =
          x * y * x - (s - u) • (x * y + y * x) - (s - u) • (x * x) +
            ((s - u) ^ 2) • (x + x + y) - ((s - u) ^ 3) • 1 := by
        simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
        module
      rw [this, hx]; module
    rw [key x y q, key y x q', b, add_comm (x * y), add_comm x y]
  comm i j hij hj := by
    have c := hc ⟨j, hj⟩ ⟨i, by omega⟩ hij
    simp only [negOf, hj, (by omega : i < n), dif_pos]
    simp only [sub_mul, mul_sub, c, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module

/-- Words of length `l` in the `g j` with `a ≤ j < b`. -/
inductive Word {A : Type*} [Ring A] (g : ℕ → A) (a b : ℕ) : ℕ → A → Prop
  | one : Word g a b 0 1
  | mul {l : ℕ} {w : A} (j : ℕ) (h1 : a ≤ j) (h2 : j < b) (hw : Word g a b l w) :
      Word g a b (l + 1) (g j * w)

theorem Word.mono {a b a' l : ℕ} {w : A} (hw : Word g a b l w) (h : a' ≤ a) :
    Word g a' b l w := by
  induction hw with
  | one => exact .one
  | mul j h1 h2 _ ih => exact .mul j (h.trans h1) h2 ih

theorem Word.snoc {a b l : ℕ} {w : A} (hw : Word g a b l w) (j : ℕ) (h1 : a ≤ j) (h2 : j < b) :
    Word g a b (l + 1) (w * g j) := by
  induction hw with
  | one => simpa using Word.mul (g := g) j h1 h2 .one
  | mul i hi hi' _ ih => rw [mul_assoc]; exact .mul i hi hi' ih

theorem Word.eig {a b l : ℕ} {w h : A} (hw : Word g a b l w)
    (hh : ∀ j, a ≤ j → j < b → g j * h = u • h) : w * h = u ^ l • h := by
  induction hw with
  | one => simp
  | mul j h1 h2 _ ih => rw [mul_assoc, ih, mul_smul_comm, hh j h1 h2, smul_smul, pow_succ]

theorem Word.eig_right {a b l : ℕ} {w h : A} (hw : Word g a b l w)
    (hh : ∀ j, a ≤ j → j < b → h * g j = u • h) : h * w = u ^ l • h := by
  induction hw with
  | one => simp
  | mul j h1 h2 _ ih =>
    rw [← mul_assoc, hh j h1 h2, smul_mul_assoc, ih, smul_smul, pow_succ, mul_comm]

theorem Word.trace {a b l : ℕ} {w : A} (hw : Word g a b l w) (F : A →ₗ[R] M)
    (hF : ∀ j, a ≤ j → j < b → ∀ x, F (g j * x) = F (x * g j)) (x : A) :
    F (w * x) = F (x * w) := by
  induction hw generalizing x with
  | one => simp
  | mul j h1 h2 _ ih => rw [mul_assoc, hF j h1 h2, mul_assoc, ih, mul_assoc]

theorem Neg.comm_word (H : Neg s u N g) {i a l : ℕ} (ha : i + 2 ≤ a) {w : A}
    (hw : Word g a N l w) : g i * w = w * g i := by
  induction hw with
  | one => simp
  | mul j h1 h2 _ ih => rw [← mul_assoc, H.comm i j (by omega) h2, mul_assoc, ih, mul_assoc]

/-- `Vee` as a sum of conjugates of `g k` by words in the later crossings. -/
theorem Neg.vee_eq (H : Neg s u N g) (n : ℕ) : ∀ k, k + n ≤ N → ∃ x y : ℕ → A,
    (∀ l < n, Word g (k + 1) N l (x l) ∧ Word g (k + 1) N l (y l)) ∧
    Vee g k n = ∑ l ∈ range n, x l * g k * y l := by
  induction n with
  | zero => intro k _; exact ⟨1, 1, by omega, by simp [Vee]⟩
  | succ n ih =>
    intro k hk
    obtain ⟨x, y, hw, e⟩ := ih (k + 1) (by omega)
    refine ⟨fun l => l.casesOn 1 fun l => x l * g (k + 1),
      fun l => l.casesOn 1 fun l => g (k + 1) * y l, ?_, ?_⟩
    · intro l hl
      rcases l with _ | l
      · exact ⟨.one, .one⟩
      · exact ⟨((hw l (by omega)).1.mono (by omega)).snoc _ le_rfl (by omega),
          .mul _ le_rfl (by omega) ((hw l (by omega)).2.mono (by omega))⟩
    · rw [Vee, e, sum_range_succ', mul_sum, sum_mul, add_comm]
      congr 1
      · refine sum_congr rfl fun l hl => ?_
        have hl := mem_range.1 hl
        calc g k * (x l * g (k + 1) * y l) * g k
            = (g k * x l) * g (k + 1) * (y l * g k) := by noncomm_ring
          _ = x l * (g k * g (k + 1) * g k) * y l := by
              rw [H.comm_word le_rfl (hw l hl).1, ← H.comm_word le_rfl (hw l hl).2]; noncomm_ring
          _ = _ := by rw [H.braid k (by omega)]; noncomm_ring
      · simp

theorem cc_eq (n : ℕ) : cc u n = ∑ l ∈ range n, u ^ l * u ^ l := by
  induction n with
  | zero => simp [cc]
  | succ n ih =>
    rw [sum_range_succ', cc, ih, mul_sum, add_comm]
    simp only [pow_zero, mul_one]
    congr 1
    exact sum_congr rfl fun l _ => by ring

/-- The trace of `Vee` against a row idempotent. -/
theorem Neg.trace_vee (H : Neg s u N g) (F : A →ₗ[R] M) (h : A)
    (hF : ∀ j, 0 < j → j < N → ∀ w, F (g j * w) = F (w * g j))
    (hh : ∀ j, 0 < j → j < N → g j * h = u • h) (hh' : ∀ j, 0 < j → j < N → h * g j = u • h) :
    F (Vee g 0 N * h) = cc u N • F (g 0 * h) := by
  obtain ⟨x, y, hw, e⟩ := H.vee_eq N 0 (by omega)
  rw [e, sum_mul, map_sum, cc_eq, sum_smul]
  refine sum_congr rfl fun l hl => ?_
  obtain ⟨h1, h2⟩ := hw l (mem_range.1 hl)
  rw [mul_assoc, h2.eig hh, mul_smul_comm, map_smul, mul_assoc, h1.trace F hF, mul_assoc,
    h1.eig_right hh', mul_smul_comm, map_smul, smul_smul]

end Words

end MathlibExt.MurphySeries
