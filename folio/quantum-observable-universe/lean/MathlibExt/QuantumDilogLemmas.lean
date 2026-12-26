import MathlibExt.QuantumDilogFunctionalEquation

/-!
# Kirillov, Lemmas 8 and 9: the quantum dilogarithm and the `q`-exponential

A. N. Kirillov, *Dilogarithm identities* (hep-th/9408113), §2.5.

* **Lemma 8** (`kirillov_lemma_8`). `Li₂(x;q) = log e_q(x)` and
  `Li₂(x;q) + Li₂(x;q⁻¹) = -log(1 - x)`.
* **Lemma 9** (`kirillov_lemma_9`). If `a b = q b a`, then `e_q(b) e_q(a) = e_q(a + b)`, and
  `e_q(a) e_q(b)` equals each of `e_q(b - ba) e_q(a)`, `e_q(a + b - ba)`,
  `e_q(b) e_q(-ba) e_q(a)`, `e_q(b) e_q(a - ba)`.

## Setting

As in `QuantumDilogFunctionalEquation`: the ground ring `K` is commutative, every `1 - qⁿ`,
`n ≥ 1`, is a unit (`u j = 1 - q^{j+1}`), and `a`, `b` are power series without constant term over
any `K`-algebra. Lemma 9 needs nothing else. Lemma 8 speaks of the logarithm, whose series has
the coefficients `(-1)^{n+1}/n`, so there `K` is a `ℚ`-algebra. The logarithm of a series `f` with
constant term `1` is `log f = Σ_{n ≥ 1} (-1)^{n+1} (f - 1)ⁿ/n` (`log`), and `exp` and `log` are
inverse to each other (`exp_log`, `log_exp`).

## Proof

`exp Li₂ = e_q` is `ev_qLi_exp`, so 8 (i) is `log exp = id`. For 8 (ii), compare coefficients:
`1/(1 - qⁿ) + 1/(1 - q⁻ⁿ) = 1`. For Lemma 9, (2.57) and (2.59) are on main; (2.58) and (2.61) are
(2.57) for the pairs `(b - ba, a)` and `(-ba, a)`, and (2.60) adds the pair `(b, -ba)`.
-/

-- Ref: [kirillov1995] Lemma 8 (p. 79) and Lemma 9, eqs. (2.57)–(2.61) (p. 81), §2.5.

set_option autoImplicit false

namespace MathlibExt.QuantumDilog

open PowerSeries Finset

section Logarithm

variable (K : Type*) [CommRing K] [Algebra ℚ K]

/-- `log(1 + X) = Σ_{n ≥ 1} (-1)^{n+1} Xⁿ/n`. -/
def logOneAdd : K⟦X⟧ := PowerSeries.mk fun n => match n with
  | 0 => 0
  | n + 1 => algebraMap ℚ K ((-1) ^ n / (n + 1))

theorem coeff_zero_logOneAdd : coeff 0 (logOneAdd K) = 0 := by rw [logOneAdd, coeff_mk]

theorem ord_logOneAdd : Ord 1 (logOneAdd K) := fun m hm => by
  obtain rfl : m = 0 := by omega
  exact coeff_zero_logOneAdd K

theorem coeff_derivative_logOneAdd (n : ℕ) : coeff n (d⁄dX K (logOneAdd K)) = (-1) ^ n := by
  have h : ((n : ℚ) + 1) ≠ 0 := by positivity
  have h2 : ((n : K) + 1) = algebraMap ℚ K (n + 1) := by simp
  rw [coeff_derivative, logOneAdd, coeff_mk, h2, ← map_mul, div_mul_cancel₀ _ h]
  simp

theorem one_add_X_mul_derivative_logOneAdd : (1 + X) * d⁄dX K (logOneAdd K) = 1 := by
  ext n
  rw [add_mul, one_mul, map_add]
  rcases n with _ | n
  · simp [coeff_derivative_logOneAdd]
  · rw [coeff_succ_X_mul, coeff_derivative_logOneAdd, coeff_derivative_logOneAdd, pow_succ]
    simp

/-- `exp(log(1 + X)) = 1 + X`. -/
theorem ev_logOneAdd_exp : ev (logOneAdd K) (exp K) = 1 + X := by
  rw [← sub_eq_zero]
  refine eq_zero_of_derivative_eq (M := d⁄dX K (logOneAdd K)) ?_ ?_
  · rw [map_sub, ev, coeff_mk, zero_add, sum_range_one, pow_zero, coeff_smul, coeff_exp]; simp
  · rw [map_sub, derivative_ev (ord_logOneAdd K), derivative_exp']
    have h := one_add_X_mul_derivative_logOneAdd K
    have h1 : d⁄dX K (1 + X : K⟦X⟧) = 1 := by simp
    rw [h1]
    linear_combination h

variable {K}

/-- `log f = Σ_{n ≥ 1} (-1)^{n+1} (f - 1)ⁿ/n`, for a series `f` with constant term `1`. -/
noncomputable def log (f : K⟦X⟧) : K⟦X⟧ := ev (f - 1) (logOneAdd K)

omit [Algebra ℚ K] in
theorem ev_add (x : K⟦X⟧) (f g : K⟦X⟧) : ev x (f + g) = ev x f + ev x g := by
  have := ev_sub x (f + g) g
  rw [add_sub_cancel_right] at this
  rw [this, sub_add_cancel]

/-- `exp(log f) = f`. -/
theorem exp_log {f : K⟦X⟧} (hf : coeff 0 f = 1) : ev (log f) (exp K) = f := by
  have h1 : Ord 1 (f - 1) := fun m hm => by
    obtain rfl : m = 0 := by omega
    rw [map_sub, hf]; simp
  rw [log, ev_ev h1 (coeff_zero_logOneAdd K), ev_logOneAdd_exp, ev_add, ev_one, ev_X h1]
  ring

/-- `log(exp g) = g` for a series `g` without constant term. -/
theorem log_exp {g : K⟦X⟧} (hg : Ord 1 g) : log (ev g (exp K)) = g := by
  have h0 : coeff 0 (ev g (exp K)) = 1 := by
    rw [ev, coeff_mk, zero_add, sum_range_one, pow_zero, coeff_smul, coeff_exp]; simp
  have h1 : Ord 1 (log (ev g (exp K))) := ord_ev _ (coeff_zero_logOneAdd K)
  exact ev_injective (by rw [coeff_one_exp]; exact isUnit_one) h1 hg (exp_log h0)

omit [Algebra ℚ K] in
theorem ev_X_left (f : K⟦X⟧) : ev X f = f := by
  ext n
  rw [ev, coeff_mk, map_sum, sum_eq_single n]
  · rw [coeff_smul, coeff_X_pow_self, smul_eq_mul, mul_one]
  · intro k _ hk
    rw [coeff_smul, coeff_X_pow, if_neg (Ne.symm hk), smul_zero]
  · intro h; exact absurd (mem_range.2 (Nat.lt_succ_self n)) h

/-- `-log(1 - X) = Σ_{n ≥ 1} Xⁿ/n`. -/
theorem coeff_neg_log_one_sub_X (n : ℕ) :
    coeff (n + 1) (-log (1 - X : K⟦X⟧)) = algebraMap ℚ K (1 / (n + 1)) := by
  have h : (1 - X - 1 : K⟦X⟧) = (-1 : K) • X := by rw [neg_one_smul]; ring
  rw [log, h, ← coeff_smul_ev, ev_X_left, map_neg, coeff_rescale, logOneAdd, coeff_mk]
  have h2 : ((-1 : K)) ^ (n + 1) = algebraMap ℚ K ((-1) ^ (n + 1)) := by simp
  rw [h2, ← map_mul, ← map_neg]
  congr 1
  rw [pow_succ, mul_neg_one, neg_mul, neg_neg, ← mul_div_assoc, ← pow_add,
    Even.neg_one_pow ⟨n, rfl⟩]

/-- **Kirillov (1995), Lemma 8.** Let `K` be a commutative `ℚ`-algebra in which `1 - qⁿ` is a unit
for every `n ≥ 1`, and `p = q⁻¹`. Then (i) `Li₂(X;q) = log e_q(X)`, and
(ii) `Li₂(X;q) + Li₂(X;q⁻¹) = -log(1 - X)`. (If `1 - qⁿ` is a unit, so is
`1 - q⁻ⁿ = -q⁻ⁿ (1 - qⁿ)`; `v` names these units.)
Cited result: arxiv-hep-th-9408113v2#lemma:8 -/
theorem kirillov_lemma_8 {u v : ℕ → Kˣ} {p q : K} (hpq : p * q = 1)
    (hu : ∀ n, (u n : K) = 1 - q ^ (n + 1)) (hv : ∀ n, (v n : K) = 1 - p ^ (n + 1)) :
    qLi u = log (qExp u) ∧ qLi u + qLi v = -log (1 - X) := by
  have hL : Ord 1 (qLi u) := fun m hm => by
    obtain rfl : m = 0 := by omega
    exact coeff_zero_qLi u
  refine ⟨by rw [← ev_qLi_exp hu, log_exp hL], ?_⟩
  ext n
  rcases n with _ | n
  · have h0 : coeff 0 (log (1 - X : K⟦X⟧)) = 0 :=
      ord_ev _ (coeff_zero_logOneAdd K) 0 one_pos
    rw [map_add, map_neg, h0, coeff_zero_qLi, coeff_zero_qLi]; simp
  · rw [coeff_neg_log_one_sub_X, map_add, qLi, qLi, coeff_mk, coeff_mk]
    have h1 : p ^ (n + 1) * q ^ (n + 1) = 1 := by rw [← mul_pow, hpq, one_pow]
    have h2 : (u n : K) + v n = u n * v n := by rw [hu, hv]; linear_combination -h1
    have h3 : ((u n)⁻¹ : Kˣ) * (u n : K) = 1 := Units.inv_mul _
    have h4 : ((v n)⁻¹ : Kˣ) * (v n : K) = 1 := Units.inv_mul _
    have h5 : (((u n)⁻¹ : Kˣ) : K) + ((v n)⁻¹ : Kˣ) = 1 := by
      linear_combination ((u n)⁻¹ : Kˣ) * ((v n)⁻¹ : Kˣ) * h2
        - (((v n)⁻¹ : Kˣ) : K) * h3 + ((v n)⁻¹ : Kˣ) * (v n : K) * h3 - (((u n)⁻¹ : Kˣ) : K) * h4 + h4
    linear_combination algebraMap ℚ K (1 / (n + 1)) * h5

end Logarithm

/-- **Kirillov (1995), Lemma 9.** Let `a b = q b a`, with `a` and `b` without constant term, over a
commutative ring in which `1 - qⁿ` is a unit for every `n ≥ 1`. Then

* (2.57) `e_q(b) e_q(a) = e_q(a + b)`;
* (2.58) `e_q(a) e_q(b) = e_q(b - ba) e_q(a)`;
* (2.59) `e_q(a) e_q(b) = e_q(a + b - ba)`;
* (2.60) `e_q(a) e_q(b) = e_q(b) e_q(-ba) e_q(a)`;
* (2.61) `e_q(a) e_q(b) = e_q(b) e_q(a - ba)`.

Cited result: arxiv-hep-th-9408113v2#lemma:9 -/
theorem kirillov_lemma_9 {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]
    {u : ℕ → Kˣ} {q : K} (hu : ∀ n, (u n : K) = 1 - q ^ (n + 1)) {a b : A⟦X⟧} (ha : Ord 1 a)
    (hb : Ord 1 b) (h : a * b = q • (b * a)) :
    ev b (qExp u) * ev a (qExp u) = ev (a + b) (qExp u) ∧
    ev a (qExp u) * ev b (qExp u) = ev (b - b * a) (qExp u) * ev a (qExp u) ∧
    ev a (qExp u) * ev b (qExp u) = ev (a + b - b * a) (qExp u) ∧
    ev a (qExp u) * ev b (qExp u) = ev b (qExp u) * ev (-(b * a)) (qExp u) * ev a (qExp u) ∧
    ev a (qExp u) * ev b (qExp u) = ev b (qExp u) * ev (a - b * a) (qExp u) := by
  have hba : Ord 1 (-(b * a)) := by
    have := (hb.mul_right a).sub (hb.mul_right a) |>.sub (hb.mul_right a)
    rwa [sub_self, zero_sub] at this
  have hz : Ord 1 (b - b * a) := hb.sub (hb.mul_right a)
  have h1 : a * -(b * a) = q • (-(b * a) * a) := by
    rw [mul_neg, ← mul_assoc, h, smul_mul_assoc, neg_mul, smul_neg]
  have h2 : -(b * a) * b = q • (b * -(b * a)) := by
    rw [neg_mul, mul_assoc, h, mul_smul_comm, mul_neg, smul_neg]
  have h3 : a * (b - b * a) = q • ((b - b * a) * a) := by
    rw [sub_eq_add_neg, mul_add, add_mul, smul_add, h, h1]
  have e59 := qExp_mul_qExp' hu ha hb h
  have e58 : ev (b - b * a) (qExp u) * ev a (qExp u) = ev (a + b - b * a) (qExp u) := by
    rw [qExp_mul_qExp hu ha hz h3, add_sub_assoc]
  have e60 : ev b (qExp u) * ev (-(b * a)) (qExp u) = ev (b - b * a) (qExp u) := by
    rw [qExp_mul_qExp hu hba hb h2, neg_add_eq_sub]
  have e61 : ev (-(b * a)) (qExp u) * ev a (qExp u) = ev (a - b * a) (qExp u) := by
    rw [qExp_mul_qExp hu ha hba h1, sub_eq_add_neg]
  exact ⟨qExp_mul_qExp hu ha hb h, e59.trans e58.symm, e59, by rw [e60, e59, e58],
    by rw [← e61, ← mul_assoc, e60, e59, e58]⟩

end MathlibExt.QuantumDilog
