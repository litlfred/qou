/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.GeomSum

set_option autoImplicit false

/-!
# Unique Habiro expansion, and the `q`-heat kernel in the `(q;q)_n` basis (bean `qou-8ex3`)

Let `R` be a nontrivial commutative ring and `m : ℕ → R[X]` monic. Write `M n = ∏_{k<n} m k`.
Every polynomial has *digits* `a n = rest n %ₘ m n`, where `rest 0 = f` and
`rest (n+1) = rest n /ₘ m n`. Results:

* `eq_digit_sum`: `f = Σ_{n<N} a n · M n + M N · rest N` for every `N`.
* `digits_unique`: if `Σ_{n<N} b n · M n` is divisible by `M N` and `deg b n < deg m n`,
  every `b n` is zero. So the digits are the unique expansion modulo `M N`.
* `digit_eq_of_dvd_sub`: the digit `a n` depends only on `f` modulo `M (n+1)`.
* `completion_expansion_unique`: an element of the completion `lim R[X] / (M N)`, given as a
  compatible family `f N`, has exactly one digit sequence `a` with `deg a n < deg m n` and
  `M N ∣ f N - Σ_{n<N} a n · M n` for all `N`.
* `rest_eq_zero_of_natDegree_lt`, `eq_digit_sum_of_natDegree_lt`: when every `m n` has positive
  degree, a polynomial of degree `d` has digits only for `n ≤ d`, and equals its finite digit sum.

Habiro specialisation: `m n = X ^ (n+1) - 1`, so `M n = ∏_{k<n} (X^(k+1) - 1) = (-1)^n (q;q)_n`,
the completion is Habiro's ring over `R`, and the digits are the unique `(q;q)_n` coefficients
of degree `≤ n` (`habiro_expansion_unique`).

The completion is closed under products (`compatible_mul`, `compatible_pow`), and `q` is a unit
in it: `q^L - 1` with `L = N!` is divisible by every `q^(k+1) - 1`, `k < N`, so
`M N ∣ (q^L - 1)^N ≡ (-1)^N` modulo `q` (`qInv_spec`, `compatible_qInv`). So every Laurent
polynomial `q^(-D) P`, such as the content-Casimir eigenvalue `μ_λ(q) = Σ [c]_q [c+1]_q`, and every
power of it, has a unique Habiro expansion (`laurent_weight_pow_expansion`). The heat kernel
`exp(-s μ_λ) = Σ_k s^{[k]} (-μ_λ)^k`, with `s` formal and `s^{[k]}` its divided powers, therefore
has a unique expansion coefficientwise in `s`.

The weight `exp(-α (q - 1)) = Σ_m α^{[m]} (1 - q)^m`, with `α = μ_λ s_*` formal and
`α^{[m]}` its divided powers, is expanded coefficientwise in `α`: `(1 - q)^m` has an exact finite
Habiro expansion with digits only for `n ≤ m` (`one_sub_X_pow_habiro`). So the coefficient of
`M n` in the kernel is `Σ_{m ≥ n} α^{[m]} h n m`, a sum over `m ≥ n` only, which converges
`α`-adically; `heatKernel_truncation_expansion` gives the exact identity for every truncation
`Σ_{m<K} γ m (1-q)^m` with arbitrary weights `γ m ∈ R`, and its uniqueness.

Ring-first: no fractions, no field. No measured value enters.

-- Ref: [habiro2004cyclotomic] K. Habiro, Cyclotomic completions of polynomial rings
-- Ref: [leitner2026] mechanics-of-the-aether, prop:q-heat-kernel-habiro-expansion
-/

namespace QOU.QBeta.HabiroDigitExpansion

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- Products `M n = ∏_{k<n} m k`. -/
noncomputable def radixProd (m : ℕ → R[X]) (n : ℕ) : R[X] := ∏ k ∈ range n, m k

/-- The successive quotients `rest 0 = f`, `rest (n+1) = rest n /ₘ m n`. -/
noncomputable def rest (m : ℕ → R[X]) (f : R[X]) : ℕ → R[X]
  | 0 => f
  | n + 1 => rest m f n /ₘ m n

/-- The digits `a n = rest n %ₘ m n`. -/
noncomputable def digit (m : ℕ → R[X]) (f : R[X]) (n : ℕ) : R[X] := rest m f n %ₘ m n

theorem radixProd_succ (m : ℕ → R[X]) (n : ℕ) :
    radixProd m (n + 1) = radixProd m n * m n := by
  simp [radixProd, prod_range_succ]

theorem radixProd_succ' (m : ℕ → R[X]) (n : ℕ) :
    radixProd m (n + 1) = m 0 * radixProd (fun k => m (k + 1)) n := by
  simp [radixProd, prod_range_succ', mul_comm]

theorem radixProd_dvd (m : ℕ → R[X]) {a b : ℕ} (h : a ≤ b) : radixProd m a ∣ radixProd m b := by
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le h
  induction c with
  | zero => simp
  | succ c ih => rw [← add_assoc, radixProd_succ]; exact dvd_mul_of_dvd_left (ih (by omega)) _

/-- **Digit expansion (standard).** `f = Σ_{n<N} a n · M n + M N · rest N`. -/
theorem eq_digit_sum (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic) (f : R[X]) (N : ℕ) :
    f = ∑ n ∈ range N, digit m f n * radixProd m n + radixProd m N * rest m f N := by
  induction N with
  | zero => simp [radixProd, rest]
  | succ N ih =>
    rw [sum_range_succ, radixProd_succ]
    have h := modByMonic_add_div (rest m f N) (hm N)
    calc f = ∑ n ∈ range N, digit m f n * radixProd m n + radixProd m N * rest m f N := ih
      _ = ∑ n ∈ range N, digit m f n * radixProd m n +
            radixProd m N * (rest m f N %ₘ m N + m N * (rest m f N /ₘ m N)) := by rw [h]
      _ = _ := by simp only [digit, rest]; ring

variable [Nontrivial R]

theorem digit_degree_lt (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic) (f : R[X]) (n : ℕ) :
    degree (digit m f n) < degree (m n) :=
  degree_modByMonic_lt _ (hm n)

omit [Nontrivial R] in
/-- A monic `p` dividing `a` with `deg a < deg p` forces `a = 0`. -/
theorem eq_zero_of_monic_dvd {p a : R[X]} (hp : p.Monic) (hd : p ∣ a)
    (hl : degree a < degree p) : a = 0 := by
  by_contra h0
  exact hp.not_dvd_of_degree_lt h0 hl hd

omit [Nontrivial R] in
/-- **Uniqueness of digits (standard).** If `M N ∣ Σ_{n<N} b n · M n` and every
`deg b n < deg m n`, then `b n = 0` for `n < N`. -/
theorem digits_unique :
    ∀ (N : ℕ) (m : ℕ → R[X]), (∀ n, (m n).Monic) → ∀ b : ℕ → R[X],
      (∀ n, degree (b n) < degree (m n)) →
      radixProd m N ∣ ∑ n ∈ range N, b n * radixProd m n → ∀ n < N, b n = 0 := by
  intro N
  induction N with
  | zero => intro _ _ _ _ _ n hn; omega
  | succ N ih =>
    intro m hm b hb ⟨g, hg⟩
    set m' : ℕ → R[X] := fun k => m (k + 1)
    have hsum : ∑ n ∈ range (N + 1), b n * radixProd m n =
        b 0 + m 0 * ∑ n ∈ range N, b (n + 1) * radixProd m' n := by
      rw [sum_range_succ', mul_sum]
      simp only [radixProd_succ' m]
      rw [show radixProd m 0 = 1 by simp [radixProd], mul_one, add_comm]
      exact congrArg _ (sum_congr rfl fun n _ => by ring)
    rw [hsum, radixProd_succ'] at hg
    have h0dvd : m 0 ∣ b 0 :=
      ⟨radixProd m' N * g - ∑ n ∈ range N, b (n + 1) * radixProd m' n, by
        rw [mul_sub, ← mul_assoc, ← hg]; ring⟩
    have h0 : b 0 = 0 := eq_zero_of_monic_dvd (hm 0) h0dvd (hb 0)
    rw [h0, zero_add, mul_assoc] at hg
    have hg' : ∑ n ∈ range N, b (n + 1) * radixProd m' n = radixProd m' N * g := by
      have : m 0 * (∑ n ∈ range N, b (n + 1) * radixProd m' n - radixProd m' N * g) = 0 := by
        rw [mul_sub, hg, sub_self]
      exact sub_eq_zero.mp ((hm 0).mul_right_eq_zero_iff.mp this)
    have hrest := ih m' (fun n => hm (n + 1)) (fun n => b (n + 1)) (fun n => hb (n + 1))
      ⟨g, hg'⟩
    intro n hn
    cases n with
    | zero => exact h0
    | succ n => exact hrest n (by omega)

omit [Nontrivial R] in
/-- Two digit sums of bounded degree that agree modulo `M N` have the same digits below `N`. -/
theorem digits_eq_of_dvd (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic) (a b : ℕ → R[X])
    (ha : ∀ n, degree (a n) < degree (m n)) (hb : ∀ n, degree (b n) < degree (m n)) (N : ℕ)
    (h : radixProd m N ∣ ∑ n ∈ range N, a n * radixProd m n - ∑ n ∈ range N, b n * radixProd m n) :
    ∀ n < N, a n = b n := by
  have hd := digits_unique N m hm (fun n => a n - b n)
    (fun n => lt_of_le_of_lt (degree_sub_le _ _) (max_lt (ha n) (hb n)))
    (by rw [← sum_sub_distrib] at h; simpa only [sub_mul] using h)
  exact fun n hn => sub_eq_zero.mp (hd n hn)

/-- **The digit `a n` depends only on `f` modulo `M (n+1)` (standard).** -/
theorem digit_eq_of_dvd_sub (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic) (f g : R[X]) (n : ℕ)
    (h : radixProd m (n + 1) ∣ f - g) : digit m f n = digit m g n := by
  refine digits_eq_of_dvd m hm (digit m f) (digit m g) (digit_degree_lt m hm f)
    (digit_degree_lt m hm g) (n + 1) ?_ n (by omega)
  have ef := eq_digit_sum m hm f (n + 1)
  have eg := eq_digit_sum m hm g (n + 1)
  obtain ⟨c, hc⟩ := h
  exact ⟨c - rest m f (n + 1) + rest m g (n + 1), by linear_combination hc - ef + eg⟩

/-- **Unique expansion in the completion (standard).** A compatible family `f N`
(`M N ∣ f (N+1) - f N`) has exactly one digit sequence. -/
theorem completion_expansion_unique (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic) (f : ℕ → R[X])
    (hf : ∀ N, radixProd m N ∣ f (N + 1) - f N) :
    ∃ a : ℕ → R[X], ((∀ n, degree (a n) < degree (m n)) ∧
        ∀ N, radixProd m N ∣ f N - ∑ n ∈ range N, a n * radixProd m n) ∧
      ∀ b : ℕ → R[X], (∀ n, degree (b n) < degree (m n)) →
        (∀ N, radixProd m N ∣ f N - ∑ n ∈ range N, b n * radixProd m n) → b = a := by
  have tele : ∀ k c, radixProd m k ∣ f (k + c) - f k := by
    intro k c
    induction c with
    | zero => simp
    | succ c ih =>
      have := dvd_trans (radixProd_dvd m (by omega : k ≤ k + c)) (hf (k + c))
      rw [← add_assoc, show f (k + c + 1) - f k = (f (k + c + 1) - f (k + c)) + (f (k + c) - f k)
        by ring]
      exact dvd_add this ih
  refine ⟨fun n => digit m (f (n + 1)) n, ⟨fun n => digit_degree_lt m hm _ n, ?_⟩, ?_⟩
  · intro N
    have hdig : ∀ n ∈ range N, digit m (f (n + 1)) n = digit m (f N) n := by
      intro n hn
      have hn : n + 1 ≤ N := by simpa using hn
      obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le hn
      have := tele (n + 1) c
      rw [← hc] at this
      exact (digit_eq_of_dvd_sub m hm _ _ n this).symm
    show radixProd m N ∣ f N - ∑ n ∈ range N, digit m (f (n + 1)) n * radixProd m n
    rw [sum_congr rfl fun n hn => by rw [hdig n hn]]
    exact ⟨rest m (f N) N, by rw [sub_eq_iff_eq_add']; exact eq_digit_sum m hm _ N⟩
  · intro b hb hbf
    funext n
    have ha : radixProd m (n + 1) ∣ f (n + 1) -
        ∑ k ∈ range (n + 1), digit m (f (n + 1)) k * radixProd m k :=
      ⟨rest m (f (n + 1)) (n + 1), by
        rw [sub_eq_iff_eq_add']; exact eq_digit_sum m hm _ (n + 1)⟩
    have key := digits_eq_of_dvd m hm b (digit m (f (n + 1))) hb (digit_degree_lt m hm _)
      (n + 1) (by
        have := dvd_sub ha (hbf (n + 1))
        rwa [show f (n + 1) - ∑ k ∈ range (n + 1), digit m (f (n + 1)) k * radixProd m k -
            (f (n + 1) - ∑ k ∈ range (n + 1), b k * radixProd m k) =
            ∑ k ∈ range (n + 1), b k * radixProd m k -
              ∑ k ∈ range (n + 1), digit m (f (n + 1)) k * radixProd m k by ring] at this)
      n (by omega)
    exact key

/-! ## Finite expansions of polynomials -/

omit [Nontrivial R] in
/-- With every `m n` of positive degree, `natDegree (rest n) ≤ natDegree f - n`. -/
theorem natDegree_rest_le (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic)
    (hpos : ∀ n, 0 < natDegree (m n)) (f : R[X]) (n : ℕ) :
    natDegree (rest m f n) ≤ natDegree f - n := by
  induction n with
  | zero => simp [rest]
  | succ n ih =>
    simp only [rest]
    rw [natDegree_divByMonic _ (hm n)]
    have := hpos n
    omega

/-- **Finite expansion (standard).** With every `m n` of positive degree, `rest (d+1) = 0` for
`d = natDegree f`. -/
theorem rest_eq_zero_of_natDegree_lt (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic)
    (hpos : ∀ n, 0 < natDegree (m n)) (f : R[X]) (N : ℕ) (hN : natDegree f < N) :
    rest m f N = 0 := by
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt hN
  have hd := natDegree_rest_le m hm hpos f (natDegree f)
  rw [Nat.sub_self] at hd
  have h1 : rest m f (natDegree f + 1) = 0 := by
    simp only [rest]
    rw [divByMonic_eq_zero_iff (hm _)]
    rcases eq_or_ne (rest m f (natDegree f)) 0 with h | h
    · rw [h, degree_zero]; exact bot_lt_iff_ne_bot.mpr (mt degree_eq_bot.mp (hm _).ne_zero)
    · rw [degree_eq_natDegree h, degree_eq_natDegree (hm _).ne_zero]
      exact_mod_cast lt_of_le_of_lt hd (hpos _)
  induction c with
  | zero => simpa using h1
  | succ c ih =>
    rw [show natDegree f + (c + 1) + 1 = (natDegree f + c + 1) + 1 by ring]
    simp only [rest] at ih ⊢
    rw [show natDegree f + c + 1 = natDegree f + (c + 1) by ring, ih (by omega)]
    exact zero_divByMonic _

/-- **Exact finite digit sum (standard).** -/
theorem eq_digit_sum_of_natDegree_lt (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic)
    (hpos : ∀ n, 0 < natDegree (m n)) (f : R[X]) (N : ℕ) (hN : natDegree f < N) :
    f = ∑ n ∈ range N, digit m f n * radixProd m n := by
  have := eq_digit_sum m hm f N
  rwa [rest_eq_zero_of_natDegree_lt m hm hpos f N hN, mul_zero, add_zero] at this

/-- Digits vanish past the degree. -/
theorem digit_eq_zero_of_natDegree_lt (m : ℕ → R[X]) (hm : ∀ n, (m n).Monic)
    (hpos : ∀ n, 0 < natDegree (m n)) (f : R[X]) (n : ℕ) (hn : natDegree f < n) :
    digit m f n = 0 := by
  simp [digit, rest_eq_zero_of_natDegree_lt m hm hpos f n hn]

/-! ## The Habiro basis -/

/-- The Habiro moduli `m n = X^(n+1) - 1`. -/
noncomputable def habiroMod (n : ℕ) : R[X] := X ^ (n + 1) - 1

omit [Nontrivial R] in
theorem habiroMod_monic (n : ℕ) : (habiroMod n : R[X]).Monic := by
  simpa [habiroMod] using monic_X_pow_sub_C (1 : R) (Nat.succ_ne_zero n)

theorem habiroMod_natDegree (n : ℕ) : natDegree (habiroMod n : R[X]) = n + 1 := by
  simpa [habiroMod] using (natDegree_X_pow_sub_C (n := n + 1) (r := (1 : R)))

/-- The polynomial `(q;q)_n = ∏_{k<n} (1 - q^(k+1))`. -/
noncomputable def qPochPoly (n : ℕ) : R[X] := ∏ k ∈ range n, (1 - X ^ (k + 1))

omit [Nontrivial R] in
theorem qPochPoly_eq (n : ℕ) :
    (qPochPoly n : R[X]) = (-1) ^ n * radixProd habiroMod n := by
  simp only [qPochPoly, radixProd, habiroMod]
  rw [show ((-1 : R[X]) ^ n) = ∏ _k ∈ range n, (-1 : R[X]) by simp, ← prod_mul_distrib]
  exact prod_congr rfl fun _ _ => by ring

/-- **Unique Habiro expansion (standard).** In Habiro's completion `lim R[q] / ((q;q)_N)`,
given as a compatible family, there is exactly one coefficient sequence `c n` of degree `≤ n`
with `(q;q)_N ∣ f N - Σ_{n<N} c n (q;q)_n` for all `N`. -/
theorem habiro_expansion_unique (f : ℕ → R[X]) (hf : ∀ N, qPochPoly N ∣ f (N + 1) - f N) :
    ∃ c : ℕ → R[X], ((∀ n, degree (c n) < n + 1) ∧
        ∀ N, qPochPoly N ∣ f N - ∑ n ∈ range N, c n * qPochPoly n) ∧
      ∀ c' : ℕ → R[X], (∀ n, degree (c' n) < n + 1) →
        (∀ N, qPochPoly N ∣ f N - ∑ n ∈ range N, c' n * qPochPoly n) → c' = c := by
  have hdeg : ∀ n, degree (habiroMod n : R[X]) = (n + 1 : ℕ) := fun n => by
    rw [degree_eq_natDegree (habiroMod_monic n).ne_zero, habiroMod_natDegree]
  have hsign : ∀ n, IsUnit ((-1 : R[X]) ^ n) := fun n => (isUnit_neg_one).pow n
  have dvd_iff : ∀ N (p : R[X]), qPochPoly N ∣ p ↔ radixProd habiroMod N ∣ p := by
    intro N p
    rw [qPochPoly_eq]
    exact (hsign N).mul_left_dvd
  -- transport: c n (q;q)_n = ((-1)^n c n) M n
  have hterm : ∀ (c : ℕ → R[X]) N, ∑ n ∈ range N, c n * qPochPoly n =
      ∑ n ∈ range N, ((-1) ^ n * c n) * radixProd habiroMod n := fun c N =>
    sum_congr rfl fun n _ => by rw [qPochPoly_eq]; ring
  obtain ⟨a, ⟨ha, haf⟩, hu⟩ := completion_expansion_unique habiroMod habiroMod_monic f
    (fun N => (dvd_iff N _).mp (hf N))
  have hdeg_sign : ∀ (c : R[X]) n, degree ((-1) ^ n * c) = degree c := fun c n => by
    rcases neg_one_pow_eq_or R[X] n with h | h <;> simp [h]
  refine ⟨fun n => (-1) ^ n * a n, ⟨fun n => ?_, fun N => ?_⟩, fun c' hc' hc'f => ?_⟩
  · rw [hdeg_sign, ← Nat.cast_succ, ← hdeg n]; exact ha n
  · rw [dvd_iff, hterm]
    have : ∀ n, (-1 : R[X]) ^ n * ((-1) ^ n * a n) = a n := fun n => by
      rw [← mul_assoc, ← pow_add, ← two_mul, pow_mul]; simp
    simp only [this]; exact haf N
  · have := hu (fun n => (-1) ^ n * c' n) (fun n => by
      rw [hdeg_sign, hdeg]; exact_mod_cast hc' n) (fun N => by
      rw [← hterm, ← dvd_iff]; exact hc'f N)
    funext n
    have hn := congrFun this n
    simp only at hn ⊢
    rw [← hn, ← mul_assoc, ← pow_add, ← two_mul, pow_mul]; simp

/-! ## The completion is a ring, and `q` is a unit in it -/

/-- A family `f N` is *compatible* when `M N ∣ f (N+1) - f N`: an element of the completion. -/
def Compatible (m : ℕ → R[X]) (f : ℕ → R[X]) : Prop := ∀ N, radixProd m N ∣ f (N + 1) - f N

omit [Nontrivial R] in
theorem compatible_const (m : ℕ → R[X]) (p : R[X]) : Compatible m fun _ => p :=
  fun N => by simp

omit [Nontrivial R] in
theorem compatible_mul (m : ℕ → R[X]) {f g : ℕ → R[X]} (hf : Compatible m f)
    (hg : Compatible m g) : Compatible m fun N => f N * g N := by
  intro N
  rw [show f (N + 1) * g (N + 1) - f N * g N =
    f (N + 1) * (g (N + 1) - g N) + (f (N + 1) - f N) * g N by ring]
  exact dvd_add (dvd_mul_of_dvd_right (hg N) _) (dvd_mul_of_dvd_left (hf N) _)

omit [Nontrivial R] in
theorem compatible_pow (m : ℕ → R[X]) {f : ℕ → R[X]} (hf : Compatible m f) (k : ℕ) :
    Compatible m fun N => f N ^ k := by
  induction k with
  | zero => simpa using compatible_const m 1
  | succ k ih => simpa [pow_succ] using compatible_mul m ih hf

/-- An explicit inverse of `q` modulo `M N`: with `L = N!` and
`p = (q^L - 1)^N - (-1)^N`, it is `-(-1)^N (p /ₘ q)`. -/
noncomputable def qInv (N : ℕ) : R[X] :=
  -((-1) ^ N * (((X ^ N.factorial - 1 : R[X]) ^ N - (-1) ^ N) /ₘ X))

omit [Nontrivial R] in
/-- **`q` is invertible modulo every `(q;q)_N` (standard).** With `L = N!`, every
`q^(k+1) - 1` (`k < N`) divides `q^L - 1`, so `M N ∣ (q^L - 1)^N`, and
`(q^L - 1)^N ≡ (-1)^N` modulo `q`. -/
theorem qInv_spec (N : ℕ) : radixProd habiroMod N ∣ X * (qInv N : R[X]) - 1 := by
  set L := N.factorial
  have hL : 1 ≤ L := Nat.one_le_iff_ne_zero.mpr (Nat.factorial_ne_zero N)
  have hdvd : radixProd habiroMod N ∣ (X ^ L - 1 : R[X]) ^ N := by
    have : ∏ _k ∈ range N, (X ^ L - 1 : R[X]) = (X ^ L - 1) ^ N := by simp
    rw [← this]
    refine prod_dvd_prod_of_dvd _ _ fun k hk => ?_
    have hk : k + 1 ≤ N := by simpa using hk
    obtain ⟨d, hd⟩ := Nat.dvd_factorial (Nat.succ_pos k) hk
    simp only [habiroMod]
    rw [show L = (k + 1) * d from hd]
    exact pow_one_sub_dvd_pow_mul_sub_one _ _ _
  set p : R[X] := (X ^ L - 1) ^ N - (-1) ^ N
  have hXp : (X : R[X]) ∣ p := by
    have h1 := sub_dvd_pow_sub_pow (X ^ L - 1 : R[X]) (-1) N
    rw [show (X ^ L - 1 : R[X]) - -1 = X ^ L by ring] at h1
    exact dvd_trans (dvd_pow_self X (by omega)) h1
  have hv : p = X * (p /ₘ X) := by
    have h := modByMonic_add_div p (monic_X (R := R))
    rw [(modByMonic_eq_zero_iff_dvd monic_X).mpr hXp, zero_add] at h
    exact h.symm
  have hs : ((-1 : R[X]) ^ N) * (-1) ^ N = 1 := by
    rw [← pow_add, ← two_mul, pow_mul]; simp
  have : X * (qInv N : R[X]) - 1 = -((-1) ^ N * ((X ^ L - 1) ^ N)) := by
    change X * -((-1) ^ N * (p /ₘ X)) - 1 = _
    rw [show (X ^ L - 1 : R[X]) ^ N = (-1) ^ N + X * (p /ₘ X) by rw [← hv]; ring]
    linear_combination hs
  rw [this]
  exact (dvd_mul_of_dvd_right hdvd _).neg_right

omit [Nontrivial R] in
/-- **`q⁻¹` is an element of Habiro's completion (standard).** The chosen inverses are
compatible: `u' - u = u (q u' - 1) - u' (q u - 1)`. -/
theorem compatible_qInv : Compatible habiroMod (qInv (R := R)) := by
  intro N
  have h1 := dvd_trans (radixProd_dvd habiroMod (Nat.le_succ N)) (qInv_spec (R := R) (N + 1))
  have h0 := qInv_spec (R := R) N
  rw [show (qInv (N + 1) : R[X]) - qInv N =
    qInv N * (X * qInv (N + 1) - 1) - qInv (N + 1) * (X * qInv N - 1) by ring]
  exact dvd_sub (dvd_mul_of_dvd_right h1 _) (dvd_mul_of_dvd_right h0 _)

/-- **Every power of a Laurent weight has a unique Habiro expansion (standard).** For a
polynomial `P` and `D : ℕ`, the family `w N = (q⁻¹)^D P` represents `q^(-D) P` (it satisfies
`q^D w N ≡ P`), and for each `k` the element `w^k` has exactly one coefficient sequence of degree
`≤ n` in the `(q;q)_n` basis. With `q^(-D) P = -μ_λ(q)` this expands each divided-power
coefficient `(-μ_λ)^k` of the heat kernel `exp(-s μ_λ) = Σ_k s^{[k]} (-μ_λ)^k`. -/
theorem laurent_weight_pow_expansion (P : R[X]) (D k : ℕ) :
    (∀ N, radixProd habiroMod N ∣ X ^ D * ((qInv N : R[X]) ^ D * P) - P) ∧
    ∃ c : ℕ → R[X], ((∀ n, degree (c n) < n + 1) ∧
        ∀ N, qPochPoly N ∣ ((qInv N : R[X]) ^ D * P) ^ k - ∑ n ∈ range N, c n * qPochPoly n) ∧
      ∀ c' : ℕ → R[X], (∀ n, degree (c' n) < n + 1) →
        (∀ N, qPochPoly N ∣ ((qInv N : R[X]) ^ D * P) ^ k -
          ∑ n ∈ range N, c' n * qPochPoly n) → c' = c := by
  refine ⟨fun N => ?_, ?_⟩
  · have h := qInv_spec (R := R) N
    obtain ⟨t, ht⟩ := sub_dvd_pow_sub_pow (X * (qInv N : R[X])) 1 D
    rw [show X ^ D * ((qInv N : R[X]) ^ D * P) - P = ((X * qInv N) ^ D - 1 ^ D) * P by ring, ht]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left h _) _
  · have hc : Compatible habiroMod fun N => ((qInv N : R[X]) ^ D * P) ^ k :=
      compatible_pow _ (compatible_mul _ (compatible_pow _ compatible_qInv D)
        (compatible_const _ P)) k
    exact habiro_expansion_unique _ fun N => by
      rw [qPochPoly_eq]; exact ((isUnit_neg_one).pow N).mul_left_dvd.mpr (hc N)

/-! ## The `q`-heat kernel -/

/-- Habiro digits `h n k` of `(1 - q)^k` (in the basis `M n = ±(q;q)_n`). -/
noncomputable def heatDigit (n k : ℕ) : R[X] := digit habiroMod ((1 - X) ^ k) n

theorem natDegree_one_sub_X_pow_le (k : ℕ) : natDegree ((1 - X : R[X]) ^ k) ≤ k := by
  refine (natDegree_pow_le).trans ?_
  have : natDegree (1 - X : R[X]) ≤ 1 := by
    refine (natDegree_sub_le _ _).trans ?_; simp
  calc k * natDegree (1 - X : R[X]) ≤ k * 1 := Nat.mul_le_mul_left _ this
    _ = k := mul_one k

/-- **`(1 - q)^k` has an exact finite Habiro expansion with digits only for `n ≤ k`
(standard).** -/
theorem one_sub_X_pow_habiro (k : ℕ) :
    (1 - X : R[X]) ^ k = ∑ n ∈ range (k + 1), heatDigit n k * radixProd habiroMod n ∧
      ∀ n, k < n → (heatDigit n k : R[X]) = 0 := by
  have hpos : ∀ n, 0 < natDegree (habiroMod n : R[X]) := fun n => by
    rw [habiroMod_natDegree]; omega
  have hd := natDegree_one_sub_X_pow_le (R := R) k
  refine ⟨eq_digit_sum_of_natDegree_lt habiroMod habiroMod_monic hpos _ _ (by omega),
    fun n hn => digit_eq_zero_of_natDegree_lt habiroMod habiroMod_monic hpos _ n (by omega)⟩

/-- **Truncated heat-kernel expansion (standard).** For weights `γ k ∈ R` (for the heat kernel,
the divided powers `α^{[k]}` of `α = μ_λ s_*`),
`Σ_{k<K} γ k (1 - q)^k = Σ_{n<K} (Σ_{k<K} γ k h n k) M n`, the coefficient of `M n` has degree
`< n + 1`, only `k ≥ n` contribute, and the expansion is unique modulo `M K`. -/
theorem heatKernel_truncation_expansion (γ : ℕ → R) (K : ℕ) :
    (∑ k ∈ range K, C (γ k) * (1 - X) ^ k =
        ∑ n ∈ range K, (∑ k ∈ range K, C (γ k) * heatDigit n k) * radixProd habiroMod n) ∧
      (∀ n k, k < n → (heatDigit n k : R[X]) = 0) ∧
      (∀ n k, degree (heatDigit n k : R[X]) < degree (habiroMod n : R[X])) := by
  refine ⟨?_, fun n k hk => (one_sub_X_pow_habiro k).2 n hk,
    fun n k => digit_degree_lt habiroMod habiroMod_monic _ n⟩
  have hk : ∀ k ∈ range K, (1 - X : R[X]) ^ k =
      ∑ n ∈ range K, heatDigit n k * radixProd habiroMod n := by
    intro k hkK
    have hkK : k < K := by simpa using hkK
    rw [(one_sub_X_pow_habiro k).1]
    rw [← sum_range_add_sum_Ico _ (show k + 1 ≤ K by omega)]
    rw [sum_eq_zero (s := Ico (k + 1) K) fun n hn => by
      rw [(one_sub_X_pow_habiro k).2 n (by simp at hn; omega), zero_mul], add_zero]
  rw [sum_congr rfl fun k hkK => by rw [hk k hkK]]
  simp only [mul_sum, sum_mul]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

end QOU.QBeta.HabiroDigitExpansion
