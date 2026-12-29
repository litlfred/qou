/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Positivity
import Mathlib.RingTheory.PowerSeries.Exp

/-!
# Kirillov, Proposition 2: functional equations of the quantum dilogarithm

A. N. Kirillov, *Dilogarithm identities* (hep-th/9408113), §2.5. The quantum dilogarithm is
`Li₂(x;q) = Σ_{n ≥ 1} xⁿ/(n(1-qⁿ))`, and `H(x, y)` is the Campbell–Hausdorff series, `eˣ eʸ = e^{H(x,y)}`. For
`a b = q b a` the proposition says

* (i) `H(Li₂(a;q), Li₂(b;q)) = Li₂(a + b - b a; q)`;
* (ii) `H(Li₂(b;q), Li₂(a;q)) = Li₂(a + b; q)`.

**Erratum.** The source prints `a + b - a b` in (i), eq. (2.64). Its own Lemma 9, eq. (2.59), gives `a + b - b a`, and
the printed form holds only when `b a = 0` (`printed_iff`).

## Setting

`K` is a commutative `ℚ`-algebra in which every `1 - qⁿ`, `n ≥ 1`, is a unit (`u j = 1 - q^{j+1}`), and `A` is any
`K`-algebra. The variables `a, b` are power series over `A` without constant term, so every sum is finite in each degree;
`a = αX`, `b = βX` with `α β = q β α` in `A` is the case of the source.

## Proof

* `ev_qLi_exp`: `exp Li₂(X;q) = e_q(X)`, `e_q(X) = Σ Xⁿ/(q;q)_n`. Both sides solve `f' = Li₂' f`, `f(0) = 1`; for `e_q` this
  follows from `e_q(qX) = (1 - X) e_q(X)`.
* `qExp_mul_qExp`: `e_q(b) e_q(a) = e_q(a + b)`, from Schützenberger's `q`-binomial theorem (`qbinomial`).
* `qExp_mul_qExp'`: `e_q(a) b = b (1 - a) e_q(a)`, so `e_q(a) e_q(b) = e_q(b - b a) e_q(a)`, and the previous step applies to
  `b - b a` and `a`.
* `IsBCH.unique`: the exponential is injective on series without constant term, so `H` is determined by `eˣ eʸ`.

-- Ref: [kirillov1995] Lemma 8, Lemma 9, Proposition 2, §2.5, pp. 79–82
-/

set_option autoImplicit false

namespace MathlibExt.QuantumDilog
open PowerSeries Finset

section Substitution

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- `X^n` divides `x`: the coefficients below degree `n` vanish. -/
def Ord (n : ℕ) (x : A⟦X⟧) : Prop := ∀ m < n, coeff m x = 0

theorem Ord.mul {m n : ℕ} {x y : A⟦X⟧} (hx : Ord m x) (hy : Ord n y) : Ord (m + n) (x * y) := by
  intro k hk
  rw [coeff_mul]
  refine sum_eq_zero fun p hp => ?_
  rw [mem_antidiagonal] at hp
  rcases Nat.lt_or_ge p.1 m with h | h
  · rw [hx _ h, zero_mul]
  · rw [hy p.2 (by omega), mul_zero]

theorem Ord.mono {m n : ℕ} {x : A⟦X⟧} (hx : Ord n x) (h : m ≤ n) : Ord m x := fun k hk => hx k (hk.trans_le h)

theorem Ord.add {n : ℕ} {x y : A⟦X⟧} (hx : Ord n x) (hy : Ord n y) : Ord n (x + y) := fun k hk => by
  rw [map_add, hx k hk, hy k hk, add_zero]

theorem Ord.sub {n : ℕ} {x y : A⟦X⟧} (hx : Ord n x) (hy : Ord n y) : Ord n (x - y) := fun k hk => by
  rw [map_sub, hx k hk, hy k hk, sub_zero]

theorem Ord.mul_right {n : ℕ} {x : A⟦X⟧} (hx : Ord n x) (y : A⟦X⟧) : Ord n (x * y) :=
  hx.mul (n := 0) fun m hm => absurd hm (Nat.not_lt_zero m)

theorem Ord.pow {x : A⟦X⟧} (hx : Ord 1 x) : ∀ n : ℕ, Ord n (x ^ n)
  | 0 => fun m hm => absurd hm (Nat.not_lt_zero m)
  | n + 1 => by rw [pow_succ]; exact (Ord.pow hx n).mul hx

/-- `f(x) = Σ_k f_k x^k` for a series `f` over `K` and `x` without constant term. -/
noncomputable def ev (x : A⟦X⟧) (f : K⟦X⟧) : A⟦X⟧ :=
  PowerSeries.mk fun n => coeff n (∑ k ∈ range (n + 1), coeff k f • x ^ k)

theorem coeff_ev {x : A⟦X⟧} (hx : Ord 1 x) (f : K⟦X⟧) {n N : ℕ} (h : n < N) :
    coeff n (ev x f) = coeff n (∑ k ∈ range N, coeff k f • x ^ k) := by
  rw [ev, coeff_mk]
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt h)
  rw [sum_range_add (fun k => coeff k f • x ^ k) (n + 1) d, map_add]
  rw [map_sum _ _ (range d), sum_eq_zero (s := range d), add_zero]
  intro k _
  rw [coeff_smul, hx.pow _ _ (by omega), smul_zero]

/-- The coefficient of degree `n` of `f(x)` depends on the first `n + 1` coefficients of `f`. -/
theorem coeff_ev_congr {x : A⟦X⟧} {f g : K⟦X⟧} {n : ℕ} (h : ∀ k ≤ n, coeff k f = coeff k g) :
    coeff n (ev x f) = coeff n (ev x g) := by
  rw [ev, ev, coeff_mk, coeff_mk]
  refine congrArg _ (sum_congr rfl fun k hk => ?_)
  rw [h k (Nat.lt_succ_iff.1 (mem_range.1 hk))]

theorem ev_coe {x : A⟦X⟧} (hx : Ord 1 x) (P : Polynomial K) : ev x (P : K⟦X⟧) = Polynomial.aeval x P := by
  ext n
  rw [coeff_ev hx _ (show n < max (n + 1) (P.natDegree + 1) from lt_max_of_lt_left (Nat.lt_succ_self n)),
    Polynomial.aeval_eq_sum_range' (n := max (n + 1) (P.natDegree + 1)) (lt_max_of_lt_right (Nat.lt_succ_self _))]
  simp only [Polynomial.coeff_coe]

theorem coeff_trunc_eq (f : K⟦X⟧) {k n : ℕ} (h : k ≤ n) : coeff k ((trunc (n + 1) f : Polynomial K) : K⟦X⟧) = coeff k f := by
  rw [Polynomial.coeff_coe, coeff_trunc, if_pos (Nat.lt_succ_of_le h)]

theorem ev_mul {x : A⟦X⟧} (hx : Ord 1 x) (f g : K⟦X⟧) : ev x (f * g) = ev x f * ev x g := by
  ext n
  have h1 : coeff n (ev x f * ev x g) = coeff n (ev x ((trunc (n + 1) f : Polynomial K) : K⟦X⟧) * ev x ((trunc (n + 1) g : Polynomial K) : K⟦X⟧)) := by
    rw [coeff_mul, coeff_mul]
    refine sum_congr rfl fun p hp => ?_
    rw [mem_antidiagonal] at hp
    rw [coeff_ev_congr fun k hk => (coeff_trunc_eq f (n := n) (by omega)).symm,
      coeff_ev_congr (n := p.2) fun k hk => (coeff_trunc_eq g (n := n) (by omega)).symm]
  rw [h1, ev_coe hx, ev_coe hx, ← map_mul, ← ev_coe hx]
  refine coeff_ev_congr fun k hk => ?_
  rw [Polynomial.coe_mul, coeff_mul, coeff_mul]
  refine sum_congr rfl fun p hp => ?_
  rw [mem_antidiagonal] at hp
  rw [coeff_trunc_eq f (by omega), coeff_trunc_eq g (by omega)]

theorem ev_one (x : A⟦X⟧) : ev x (1 : K⟦X⟧) = 1 := by
  ext n
  rw [ev, coeff_mk, sum_eq_single 0 (fun k _ hk => by rw [coeff_one, if_neg hk, zero_smul]) (by simp)]
  simp

theorem ev_X {x : A⟦X⟧} (hx : Ord 1 x) : ev x (X : K⟦X⟧) = x := by
  rw [← Polynomial.coe_X, ev_coe hx, Polynomial.aeval_X]

theorem ev_sub (x : A⟦X⟧) (f g : K⟦X⟧) : ev x (f - g) = ev x f - ev x g := by
  ext n; simp only [ev, coeff_mk, map_sub, sub_smul, sum_sub_distrib]

theorem ev_pow {x : A⟦X⟧} (hx : Ord 1 x) (f : K⟦X⟧) (k : ℕ) : ev x (f ^ k) = ev x f ^ k := by
  induction k with
  | zero => rw [pow_zero, pow_zero, ev_one]
  | succ k ih => rw [pow_succ, pow_succ, ev_mul hx, ih]

theorem ord_ev (x : A⟦X⟧) {f : K⟦X⟧} (hf : coeff 0 f = 0) : Ord 1 (ev x f) := fun m hm => by
  obtain rfl : m = 0 := by omega
  rw [ev, coeff_mk, zero_add, sum_range_one, hf, zero_smul, map_zero]

/-- Substitution is associative. -/
theorem ev_ev {x : A⟦X⟧} (hx : Ord 1 x) {g : K⟦X⟧} (hg : coeff 0 g = 0) (f : K⟦X⟧) : ev (ev x g) f = ev x (ev g f) := by
  have hg1 : Ord 1 g := fun m hm => by obtain rfl : m = 0 := by omega
                                       exact hg
  ext n
  have h1 : coeff n (ev x (ev g f)) = coeff n (ev x (∑ k ∈ range (n + 1), coeff k f • g ^ k)) :=
    coeff_ev_congr fun k hk => coeff_ev hg1 f (Nat.lt_succ_of_le hk)
  rw [h1, coeff_ev (ord_ev x hg) f (Nat.lt_succ_self n)]
  refine congrArg _ ?_
  generalize range (n + 1) = s
  have h0 : ev x (0 : K⟦X⟧) = 0 := by ext m; simp [ev]
  have ha : ∀ u v : K⟦X⟧, ev x (u + v) = ev x u + ev x v := fun u v => by
    ext m; simp only [ev, coeff_mk, map_add, add_smul, sum_add_distrib]
  have hs : ∀ (c : K) (u : K⟦X⟧), ev x (c • u) = c • ev x u := fun c u => by
    ext m; simp only [ev, coeff_mk, coeff_smul, smul_eq_mul, mul_smul, ← smul_sum]
  induction s using Finset.induction_on with
  | empty => rw [sum_empty, sum_empty, h0]
  | insert a s has ih => rw [sum_insert has, sum_insert has, ih, ha, hs, ev_pow hx]

/-- If `u x = y u`, then `u f(x) = f(y) u`. -/
theorem ev_semiconj {u x y : A⟦X⟧} (hx : Ord 1 x) (hy : Ord 1 y) (h : SemiconjBy u x y) (f : K⟦X⟧) : u * ev x f = ev y f * u := by
  ext n
  have h1 : coeff n (u * ev x f) = coeff n (u * ∑ k ∈ range (n + 1), coeff k f • x ^ k) := by
    rw [coeff_mul, coeff_mul]
    refine sum_congr rfl fun p hp => ?_
    rw [mem_antidiagonal] at hp
    rw [coeff_ev hx f (show p.2 < n + 1 by omega)]
  have h2 : coeff n (ev y f * u) = coeff n ((∑ k ∈ range (n + 1), coeff k f • y ^ k) * u) := by
    rw [coeff_mul, coeff_mul]
    refine sum_congr rfl fun p hp => ?_
    rw [mem_antidiagonal] at hp
    rw [coeff_ev hy f (show p.1 < n + 1 by omega)]
  rw [h1, h2, mul_sum, sum_mul]
  refine congrArg _ (sum_congr rfl fun k _ => ?_)
  rw [mul_smul_comm, smul_mul_assoc, (h.pow_right k).eq]

/-- A series with non-zero linear term separates elements without constant term. -/
theorem ev_injective {f : K⟦X⟧} (hf : IsUnit (coeff 1 f)) {x y : A⟦X⟧} (hx : Ord 1 x) (hy : Ord 1 y) (h : ev x f = ev y f) : x = y := by
  have key : ∀ n, Ord n (x - y) := by
    intro n
    induction n with
    | zero => exact fun m hm => absurd hm (Nat.not_lt_zero m)
    | succ n ih =>
      have hp : ∀ k, Ord (n + 1) (x ^ (k + 2) - y ^ (k + 2)) := by
        intro k
        induction k with
        | zero =>
          have : x ^ (0 + 2) - y ^ (0 + 2) = x * (x - y) + (x - y) * y := by noncomm_ring
          rw [this]; exact ((hx.mul ih).mono (by omega)).add (ih.mul hy)
        | succ k ihk =>
          have : x ^ (k + 1 + 2) - y ^ (k + 1 + 2) = x ^ (k + 2) * (x - y) + (x ^ (k + 2) - y ^ (k + 2)) * y := by
            rw [pow_succ x (k + 2), pow_succ y (k + 2)]; noncomm_ring
          rw [this]; exact (((hx.pow (k + 2)).mul ih).mono (by omega)).add (ihk.mul_right y)
      intro m hm
      rcases Nat.lt_succ_iff_lt_or_eq.1 hm with hm | rfl
      · exact ih m hm
      have h1 := congrArg (coeff m) h
      rw [coeff_ev hx f (show m < m + 2 by omega), coeff_ev hy f (show m < m + 2 by omega), sum_range_succ', sum_range_succ',
        sum_range_succ', sum_range_succ'] at h1
      have h2 : ∑ k ∈ range m, coeff (k + 1 + 1) f • x ^ (k + 1 + 1) = ∑ k ∈ range m, coeff (k + 1 + 1) f • y ^ (k + 1 + 1)
          + ∑ k ∈ range m, coeff (k + 1 + 1) f • (x ^ (k + 2) - y ^ (k + 2)) := by
        rw [← sum_add_distrib]; exact sum_congr rfl fun k _ => by rw [smul_sub]; abel
      have h3 : coeff m (∑ k ∈ range m, coeff (k + 1 + 1) f • (x ^ (k + 2) - y ^ (k + 2))) = 0 := by
        rw [map_sum]; exact sum_eq_zero fun k _ => by rw [coeff_smul, hp k m (Nat.lt_succ_self m), smul_zero]
      rw [h2] at h1
      simp only [map_add, h3, add_zero, pow_zero, zero_add, pow_one, coeff_smul] at h1
      have h4 : coeff 1 f • (coeff m x - coeff m y) = 0 := by
        rw [smul_sub, sub_eq_zero]
        exact add_left_cancel (add_right_cancel h1)
      rw [map_sub]
      exact (hf.smul_eq_zero).1 h4
  ext n
  have := key (n + 1) n (Nat.lt_succ_self n)
  rwa [map_sub, sub_eq_zero] at this

/-! ### Commuting with `X ↦ qX` and with the derivative -/

variable (q : K)

theorem coeff_rescale_ev (g f : K⟦X⟧) : ev (rescale q g) f = rescale q (ev g f) := by
  ext n
  rw [coeff_rescale, ev, ev, coeff_mk, coeff_mk, map_sum, map_sum, mul_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [coeff_smul, coeff_smul, ← map_pow, coeff_rescale, smul_eq_mul, smul_eq_mul]; ring

theorem derivative_ev {g : K⟦X⟧} (hg : Ord 1 g) (f : K⟦X⟧) : (PowerSeries.derivative (R := K)) (ev g f) = ev g ((PowerSeries.derivative (R := K)) f) * (PowerSeries.derivative (R := K)) g := by
  ext n
  have h1 : coeff n ((PowerSeries.derivative (R := K)) (ev g f)) = coeff n ((PowerSeries.derivative (R := K)) (ev g ((trunc (n + 2) f : Polynomial K) : K⟦X⟧))) := by
    rw [coeff_derivative, coeff_derivative, coeff_ev_congr fun k hk => (coeff_trunc_eq f hk).symm]
  have h2 : coeff n (ev g ((PowerSeries.derivative (R := K)) f) * (PowerSeries.derivative (R := K)) g) =
      coeff n (ev g ((Polynomial.derivative (trunc (n + 2) f) : Polynomial K) : K⟦X⟧) * (PowerSeries.derivative (R := K)) g) := by
    rw [coeff_mul, coeff_mul]
    refine sum_congr rfl fun p hp => ?_
    rw [mem_antidiagonal] at hp
    rw [coeff_ev_congr fun k hk => ?_]
    rw [← derivative_coe, coeff_derivative, coeff_derivative, coeff_trunc_eq f (n := n + 1) (by omega)]
  rw [h1, h2, ev_coe hg, ev_coe hg, Derivation.map_aeval, smul_eq_mul]

end Substitution

section Exponential

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- A solution of `h' = M h` without constant term is zero. -/
theorem eq_zero_of_derivative_eq {M h : K⟦X⟧} (h0 : coeff 0 h = 0) (hh : (PowerSeries.derivative (R := K)) h = M * h) : h = 0 := by
  have key : ∀ n, ∀ m ≤ n, coeff m h = 0 := by
    intro n
    induction n with
    | zero => intro m hm; rwa [Nat.le_zero.1 hm]
    | succ n ih =>
      intro m hm
      rcases Nat.lt_or_eq_of_le hm with hm | rfl
      · exact ih m (Nat.lt_succ_iff.1 hm)
      have h1 := congrArg (coeff n) hh
      rw [coeff_derivative, coeff_mul, sum_eq_zero fun p hp => by
        rw [ih p.2 (by rw [mem_antidiagonal] at hp; omega), mul_zero]] at h1
      have h2 : algebraMap ℚ K (1 / (n + 1)) * ((n : K) + 1) = 1 := by
        have : (algebraMap ℚ K ((n : ℚ) + 1)) = (n : K) + 1 := by simp
        rw [← this, ← map_mul, one_div, inv_mul_cancel₀ (by positivity), map_one]
      calc coeff (n + 1) h = coeff (n + 1) h * ((n : K) + 1) * algebraMap ℚ K (1 / (n + 1)) := by
            rw [mul_assoc, mul_comm ((n : K) + 1), h2, mul_one]
        _ = 0 := by rw [h1, zero_mul]
  ext n; exact key n n le_rfl

theorem derivative_exp' : (PowerSeries.derivative (R := K)) (exp K) = exp K := by
  ext n
  rw [coeff_derivative, coeff_exp, coeff_exp, ← Nat.cast_succ, ← map_natCast (algebraMap ℚ K), ← map_mul]
  congr 1
  rw [Nat.factorial_succ]; push_cast
  have h1 : (n.factorial : ℚ) ≠ 0 := by positivity
  have h2 : (n : ℚ) + 1 ≠ 0 := by positivity
  rw [one_div, one_div, mul_inv, mul_comm ((n : ℚ) + 1)⁻¹, mul_assoc, inv_mul_cancel₀ h2, mul_one]

variable (u : ℕ → Kˣ)

/-- The `q`-exponential `e_q(X) = Σ Xⁿ/(q;q)_n`, where the unit `u j` is `1 - q^{j+1}`. -/
def qExp : K⟦X⟧ := PowerSeries.mk fun n => ((∏ j ∈ range n, (u j)⁻¹ : Kˣ) : K)

/-- The quantum dilogarithm `Li₂(X;q) = Σ_{n ≥ 1} Xⁿ/(n(1-qⁿ))`, where the unit `u j` is `1 - q^{j+1}`. -/
def qLi : K⟦X⟧ := PowerSeries.mk fun n => match n with
  | 0 => 0
  | n + 1 => algebraMap ℚ K (1 / (n + 1)) * ((u n)⁻¹ : Kˣ)

theorem coeff_zero_qLi : coeff 0 (qLi u) = 0 := by rw [qLi, coeff_mk]

theorem coeff_one_qLi : coeff 1 (qLi u) = ((u 0)⁻¹ : Kˣ) := by rw [qLi, coeff_mk]; simp

theorem coeff_derivative_qLi (n : ℕ) : coeff n ((PowerSeries.derivative (R := K)) (qLi u)) = ((u n)⁻¹ : Kˣ) := by
  have h2 : algebraMap ℚ K (1 / (n + 1)) * ((n : K) + 1) = 1 := by
    have : (algebraMap ℚ K ((n : ℚ) + 1)) = (n : K) + 1 := by simp
    rw [← this, ← map_mul, one_div, inv_mul_cancel₀ (by positivity), map_one]
  rw [coeff_derivative, qLi, coeff_mk]
  linear_combination (((u n)⁻¹ : Kˣ) : K) * h2

variable {u} {q : K} (hu : ∀ n, (u n : K) = 1 - q ^ (n + 1))
include hu

omit [Algebra ℚ K] in
theorem coeff_qExp_succ (n : ℕ) : coeff (n + 1) (qExp u) * (1 - q ^ (n + 1)) = coeff n (qExp u) := by
  rw [qExp, coeff_mk, coeff_mk, ← hu, prod_range_succ, ← Units.val_mul, inv_mul_cancel_right]

omit [Algebra ℚ K] in
/-- `e_q(qX) = (1 - X) e_q(X)`. -/
theorem rescale_qExp : rescale q (qExp u) = (1 - X) * qExp u := by
  ext n
  rw [coeff_rescale, sub_mul, one_mul, map_sub]
  rcases n with _ | n
  · simp
  · rw [coeff_succ_X_mul]; linear_combination -coeff_qExp_succ hu n

/-- `e_q' = Li₂' e_q`. -/
theorem derivative_qExp : (PowerSeries.derivative (R := K)) (qExp u) = (PowerSeries.derivative (R := K)) (qLi u) * qExp u := by
  rw [← sub_eq_zero]
  set M := (PowerSeries.derivative (R := K)) (qLi u) with hM
  set G := (PowerSeries.derivative (R := K)) (qExp u) - M * qExp u with hG
  have h1 : ∀ f : K⟦X⟧, (PowerSeries.derivative (R := K)) (rescale q f) = C q * rescale q ((PowerSeries.derivative (R := K)) f) := fun f => by
    ext n; rw [coeff_derivative, coeff_rescale, coeff_C_mul, coeff_rescale, coeff_derivative]; ring
  have h2 : (1 - X) * (M - C q * rescale q M) = 1 := by
    have : M - C q * rescale q M = PowerSeries.mk fun _ => 1 := by
      ext n
      rw [map_sub, coeff_C_mul, coeff_rescale, coeff_derivative_qLi, coeff_mk]
      have := (u n).inv_mul; rw [hu] at this; linear_combination this
    rw [this, mul_comm]; exact mk_one_mul_one_sub_eq_one K
  have h3 : C q * rescale q G = (1 - X) * G := by
    have h4 := h1 (qExp u)
    rw [rescale_qExp hu, Derivation.leibniz, map_sub, Derivation.map_one_eq_zero, derivative_X, smul_eq_mul, smul_eq_mul] at h4
    rw [hG, map_sub, map_mul, rescale_qExp hu]
    linear_combination -h4 + qExp u * h2
  clear_value G
  have h6 : ∀ n, coeff n (X * G) = 0 → coeff n G = 0 := fun n h => by
    have h5 := congrArg (coeff n) h3
    rw [coeff_C_mul, coeff_rescale, sub_mul, one_mul, map_sub, h] at h5
    refine (u n).isUnit.mul_left_cancel ?_
    rw [hu, mul_zero]; linear_combination -h5
  have key : ∀ n, coeff n G = 0 := by
    intro n
    induction n with
    | zero => exact h6 0 (by simp)
    | succ n ih => exact h6 (n + 1) (by rw [coeff_succ_X_mul, ih])
  ext n; rw [key, map_zero]

/-- **Kirillov, Lemma 8 (i)**: `exp Li₂(X;q) = e_q(X)`. -/
theorem ev_qLi_exp : ev (qLi u) (exp K) = qExp u := by
  have hL : Ord 1 (qLi u) := fun m hm => by obtain rfl : m = 0 := by omega
                                            exact coeff_zero_qLi u
  rw [← sub_eq_zero]
  refine eq_zero_of_derivative_eq (M := (PowerSeries.derivative (R := K)) (qLi u)) ?_ ?_
  · rw [map_sub, ev, coeff_mk, zero_add, sum_range_one, pow_zero, coeff_smul, qExp, coeff_mk, coeff_exp]; simp
  · rw [map_sub, derivative_ev hL, derivative_exp', derivative_qExp hu]; ring

end Exponential

section FunctionalEquations

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A] {u : ℕ → Kˣ} {q : K} (hu : ∀ n, (u n : K) = 1 - q ^ (n + 1))

theorem coeff_smul_ev (x : A⟦X⟧) (f : K⟦X⟧) : ev x (rescale q f) = ev (q • x) f := by
  ext n
  rw [ev, ev, coeff_mk, coeff_mk]
  refine congrArg _ (sum_congr rfl fun k _ => ?_)
  rw [coeff_rescale, smul_pow, smul_smul, mul_comm]

/-- Moving `x` past `yⁱ` when `x y = q y x`. -/
theorem mul_pow_of_qcomm {x y : A⟦X⟧} (h : x * y = q • (y * x)) : ∀ i : ℕ, x * y ^ i = q ^ i • (y ^ i * x)
  | 0 => by simp
  | i + 1 => by
    rw [pow_succ, ← mul_assoc, mul_pow_of_qcomm h i, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul, ← mul_assoc, pow_succ]

include hu

/-- **Schützenberger's `q`-binomial theorem** with the `(q;q)` factors divided out. -/
theorem qbinomial {x y : A⟦X⟧} (h : x * y = q • (y * x)) (n : ℕ) :
    coeff n (qExp u) • (x + y) ^ n = ∑ p ∈ antidiagonal n, (coeff p.1 (qExp u) * coeff p.2 (qExp u)) • (y ^ p.1 * x ^ p.2) := by
  induction n with
  | zero => simp [qExp]
  | succ n ih =>
    have hE := coeff_qExp_succ hu
    set E := qExp u with hEdef
    have h1 : (x + y) * (coeff n E • (x + y) ^ n) = (u n : K) • ∑ p ∈ antidiagonal (n + 1), (coeff p.1 E * coeff p.2 E) • (y ^ p.1 * x ^ p.2) := by
      have e1 : ∀ p ∈ antidiagonal (n + 1), (u n : K) • ((coeff p.1 E * coeff p.2 E) • (y ^ p.1 * x ^ p.2))
          = (q ^ p.1 * (1 - q ^ p.2) * (coeff p.1 E * coeff p.2 E)) • (y ^ p.1 * x ^ p.2)
            + ((1 - q ^ p.1) * (coeff p.1 E * coeff p.2 E)) • (y ^ p.1 * x ^ p.2) := by
        intro p hp
        rw [mem_antidiagonal] at hp
        rw [hu, ← hp, smul_smul, ← add_smul, pow_add]; congr 1; ring
      rw [smul_sum, sum_congr rfl e1, sum_add_distrib, Finset.Nat.sum_antidiagonal_succ', Finset.Nat.sum_antidiagonal_succ, ih, add_mul,
        mul_sum, mul_sum]
      simp only [pow_zero, sub_self, mul_zero, zero_mul, zero_smul, zero_add]
      refine congrArg₂ _ (sum_congr rfl fun p _ => ?_) (sum_congr rfl fun p _ => ?_)
      · rw [mul_smul_comm, ← mul_assoc, mul_pow_of_qcomm h, smul_mul_assoc, smul_smul, mul_assoc (y ^ p.1) x, ← pow_succ', ← hE p.2]
        congr 1; ring
      · rw [mul_smul_comm, ← mul_assoc, ← pow_succ', ← hE p.1]
        congr 1; ring
    have h2 : (u n : K) • (coeff (n + 1) E • (x + y) ^ (n + 1)) = (x + y) * (coeff n E • (x + y) ^ n) := by
      rw [mul_smul_comm, ← pow_succ', smul_smul, ← hE n, hu, mul_comm]
    rw [h1] at h2
    have h3 := congrArg (fun z => (((u n)⁻¹ : Kˣ) : K) • z) h2
    simpa only [smul_smul, ← mul_assoc, Units.inv_mul, one_mul, one_smul] using h3

/-- **Kirillov, Lemma 9 (i)**: `e_q(y) e_q(x) = e_q(x + y)` when `x y = q y x`. -/
theorem qExp_mul_qExp {x y : A⟦X⟧} (hx : Ord 1 x) (hy : Ord 1 y) (h : x * y = q • (y * x)) :
    ev y (qExp u) * ev x (qExp u) = ev (x + y) (qExp u) := by
  ext n
  have h1 : coeff n (ev y (qExp u) * ev x (qExp u))
      = coeff n (∑ p ∈ range (n + 1) ×ˢ range (n + 1), (coeff p.1 (qExp u) * coeff p.2 (qExp u)) • (y ^ p.1 * x ^ p.2)) := by
    have e : ∑ p ∈ range (n + 1) ×ˢ range (n + 1), (coeff p.1 (qExp u) * coeff p.2 (qExp u)) • (y ^ p.1 * x ^ p.2)
        = (∑ k ∈ range (n + 1), coeff k (qExp u) • y ^ k) * ∑ k ∈ range (n + 1), coeff k (qExp u) • x ^ k := by
      rw [sum_mul_sum, sum_product]
      exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => (smul_mul_smul_comm _ _ _ _).symm
    rw [e, coeff_mul, coeff_mul]
    refine sum_congr rfl fun p hp => ?_
    rw [mem_antidiagonal] at hp
    rw [coeff_ev hy _ (show p.1 < n + 1 by omega), coeff_ev hx _ (show p.2 < n + 1 by omega)]
  rw [h1, coeff_ev (hx.add hy) _ (Nat.lt_succ_self n), ← sum_filter_add_sum_filter_not _ (fun p => p.1 + p.2 < n + 1), map_add,
    map_sum _ _ (filter _ _), map_sum _ _ (filter _ _), sum_eq_zero (s := filter (fun p => ¬ _) _), add_zero, ← map_sum]
  · refine congrArg _ ?_
    rw [← sum_fiberwise_of_maps_to (g := fun p : ℕ × ℕ => p.1 + p.2) (t := range (n + 1)) fun p hp => mem_range.2 (mem_filter.1 hp).2]
    refine sum_congr rfl fun m hm => ?_
    rw [qbinomial hu h]
    refine sum_congr ?_ fun _ _ => rfl
    ext p
    simp only [mem_filter, mem_product, mem_range, mem_antidiagonal] at hm ⊢
    omega
  · intro p hp
    have := (mem_filter.1 hp).2
    rw [coeff_smul, ((hy.pow p.1).mul (hx.pow p.2)) n (by omega), smul_zero]

/-- `e_q(x) y = y (1 - x) e_q(x)` when `x y = q y x`. -/
theorem qExp_semiconj {x y : A⟦X⟧} (hx : Ord 1 x) (h : x * y = q • (y * x)) :
    SemiconjBy (ev x (qExp u)) y (y - y * x) := by
  have h1 : y * ev (q • x) (qExp u) = ev x (qExp u) * y := by
    ext n
    have h2 : coeff n (y * ev (q • x) (qExp u)) = coeff n (y * ∑ k ∈ range (n + 1), coeff k (qExp u) • (q • x) ^ k) := by
      rw [coeff_mul, coeff_mul]
      refine sum_congr rfl fun p hp => ?_
      rw [mem_antidiagonal] at hp
      rw [coeff_ev (fun m hm => by rw [coeff_smul, hx m hm, smul_zero]) _ (show p.2 < n + 1 by omega)]
    have h3 : coeff n (ev x (qExp u) * y) = coeff n ((∑ k ∈ range (n + 1), coeff k (qExp u) • x ^ k) * y) := by
      rw [coeff_mul, coeff_mul]
      refine sum_congr rfl fun p hp => ?_
      rw [mem_antidiagonal] at hp
      rw [coeff_ev hx _ (show p.1 < n + 1 by omega)]
    rw [h2, h3, mul_sum, sum_mul]
    refine congrArg _ (sum_congr rfl fun k _ => ?_)
    rw [mul_smul_comm, smul_mul_assoc]
    congr 1
    have hs : SemiconjBy y (q • x) x := by rw [SemiconjBy, mul_smul_comm, h]
    exact (hs.pow_right k).eq
  rw [SemiconjBy, ← h1, ← coeff_smul_ev, rescale_qExp hu, ev_mul hx, ev_sub, ev_one, ev_X hx]
  noncomm_ring

/-- **Kirillov, Lemma 9 (ii), eq. (2.59)**: `e_q(x) e_q(y) = e_q(x + y - y x)` when `x y = q y x`. -/
theorem qExp_mul_qExp' {x y : A⟦X⟧} (hx : Ord 1 x) (hy : Ord 1 y) (h : x * y = q • (y * x)) :
    ev x (qExp u) * ev y (qExp u) = ev (x + y - y * x) (qExp u) := by
  have hz : Ord 1 (y - y * x) := hy.sub (hy.mul_right x)
  have h1 : x * (y - y * x) = q • ((y - y * x) * x) := by
    rw [mul_sub, ← mul_assoc, h, sub_mul, smul_sub, smul_mul_assoc]
  rw [ev_semiconj hy hz (qExp_semiconj hu hx h), qExp_mul_qExp hu hx hz h1, add_sub_assoc]

omit hu
variable [Algebra ℚ K]

/-- `h` is the Campbell–Hausdorff series `H(x, y)`: `e^x e^y = e^h`, and `h` has no constant term. -/
def IsBCH (K : Type*) [CommRing K] [Algebra ℚ K] [Algebra K A] (x y h : A⟦X⟧) : Prop :=
  Ord 1 h ∧ ev x (exp K) * ev y (exp K) = ev h (exp K)

theorem coeff_one_exp : coeff 1 (exp K) = 1 := by rw [coeff_exp]; simp

/-- The Campbell–Hausdorff series is unique. -/
theorem IsBCH.unique {x y h h' : A⟦X⟧} (H : IsBCH K x y h) (H' : IsBCH K x y h') : h = h' :=
  ev_injective (by rw [coeff_one_exp]; exact isUnit_one) H.1 H'.1 (H.2.symm.trans H'.2)

include hu

theorem ev_ev_exp {x : A⟦X⟧} (hx : Ord 1 x) : ev (ev x (qLi u)) (exp K) = ev x (qExp u) := by
  rw [ev_ev hx (coeff_zero_qLi u), ev_qLi_exp hu]

/-- **Kirillov, Proposition 2.** Let `a b = q b a`, with `a` and `b` without constant term. Then
(i) `H(Li₂(a;q), Li₂(b;q)) = Li₂(a + b - b a; q)`, and (ii) `H(Li₂(b;q), Li₂(a;q)) = Li₂(a + b; q)`.
The source prints `a b` for `b a` in (i), against its own (2.59); see `printed_iff`.
Cited result: arxiv-hep-th-9408113v2#proposition:2 -/
theorem kirillov_prop_2 {a b : A⟦X⟧} (ha : Ord 1 a) (hb : Ord 1 b) (h : a * b = q • (b * a)) :
    (∀ z, IsBCH K (ev a (qLi u)) (ev b (qLi u)) z ↔ z = ev (a + b - b * a) (qLi u)) ∧
      ∀ z, IsBCH K (ev b (qLi u)) (ev a (qLi u)) z ↔ z = ev (a + b) (qLi u) := by
  have hc : Ord 1 (a + b - b * a) := (ha.add hb).sub (hb.mul_right a)
  have h1 : IsBCH K (ev a (qLi u)) (ev b (qLi u)) (ev (a + b - b * a) (qLi u)) :=
    ⟨ord_ev _ (coeff_zero_qLi u), by rw [ev_ev_exp hu ha, ev_ev_exp hu hb, ev_ev_exp hu hc, qExp_mul_qExp' hu ha hb h]⟩
  have h2 : IsBCH K (ev b (qLi u)) (ev a (qLi u)) (ev (a + b) (qLi u)) :=
    ⟨ord_ev _ (coeff_zero_qLi u), by rw [ev_ev_exp hu ha, ev_ev_exp hu hb, ev_ev_exp hu (ha.add hb), qExp_mul_qExp hu ha hb h]⟩
  exact ⟨fun z => ⟨fun H => H.unique h1, fun H => H ▸ h1⟩, fun z => ⟨fun H => H.unique h2, fun H => H ▸ h2⟩⟩

/-- Formula (2.64) (i) as printed, with `a + b - a b`, holds only when `b a = 0`. -/
theorem printed_iff {a b : A⟦X⟧} (ha : Ord 1 a) (hb : Ord 1 b) (h : a * b = q • (b * a)) :
    IsBCH K (ev a (qLi u)) (ev b (qLi u)) (ev (a + b - a * b) (qLi u)) ↔ b * a = 0 := by
  rw [(kirillov_prop_2 hu ha hb h).1]
  constructor
  · intro e
    have h1 := ev_injective (by rw [coeff_one_qLi]; exact (u 0)⁻¹.isUnit) ((ha.add hb).sub (ha.mul_right b))
      ((ha.add hb).sub (hb.mul_right a)) e
    have h2 : b * a - q • (b * a) = 0 := by rw [← h, sub_eq_zero]; exact (sub_right_injective h1).symm
    have h3 : (u 0 : K) • (b * a) = 0 := by rw [hu, zero_add, pow_one, sub_smul, one_smul, h2]
    exact (u 0).isUnit.smul_eq_zero.1 h3
  · intro e; rw [h, e, smul_zero]

end FunctionalEquations

end MathlibExt.QuantumDilog
