import MathlibExt.FreeLie.LieSeries
import QOU.LiftingDescent.ShuffleDividedPowers

/-!
# The exponential of a Lie series

A series `S` is a function from words to a commutative ring `R`, with the product `chenSigMul`
(cut the word in two). Bean `qou-7rq3`, for `prop:exponential-of-lie-series`
and `rem:integral-shuffle-lie-denominators`.

* `isShuffleGroupLike_exp`: let `R` have no additive torsion, let `S` be a Lie series, and let `D k`
  be series with `k! D k = S ^ k`. Then `exp S = Σ_k D k` is shuffle group-like. The sum is finite
  at every word, because `S ^ k` vanishes on the words with fewer than `k` letters.
* `exists_not_integer_coeff`: over `ℚ`, the exponential of a nonzero Lie series has a coefficient
  that is not an integer.

The first statement has no fractions: the divided powers `D k` are data. The proof replaces `S` by
a Lie polynomial that agrees with it on the finitely many words involved, and uses that Lie
polynomials are primitive for the coproduct (`MathlibExt/FreeLie`). Ree's theorem
(`MathlibExt.FreeLie.isLieSeries_iff`) says which series the statement is about.
-/

set_option autoImplicit false

namespace QOU.LiftingDescent.LieSeriesExponential

open QOU.Torsion.ChenMultiplicativeIntegralBridge
open MathlibExt.FreeLie (coeff IsLieSeries shuffleSum liePolynomials)

variable {α R : Type*} [CommRing R]

/-! ## Powers of a series -/

/-- The `k`-th power of a series. -/
def sigPow (S : List α → R) : ℕ → List α → R
  | 0 => chenSigOne
  | k + 1 => chenSigMul S (sigPow S k)

/-- The two recursive lists of shuffles in the library agree. -/
theorem shuffles_eq : ∀ u v : List α,
    MathlibExt.Polylog.Symbol.shuffles u v = shuffles u v
  | [], v => by simp [shuffles, MathlibExt.Polylog.Symbol.shuffles]
  | a :: u, [] => by simp [shuffles, MathlibExt.Polylog.Symbol.shuffles]
  | a :: u, b :: v => by
    rw [shuffles, MathlibExt.Polylog.Symbol.shuffles, shuffles_eq u (b :: v),
      shuffles_eq (a :: u) v]

theorem shuffleSum_eq (S : List α → R) (u v : List α) : shuffleSum S u v = shuffleEval S u v := by
  rw [shuffleSum, shuffles_eq, shuffleEval]

theorem sigPow_eq_zero {S : List α → R} (h0 : S [] = 0) : ∀ (k : ℕ) (w : List α),
    w.length < k → sigPow S k w = 0
  | 0, _, h => absurd h (Nat.not_lt_zero _)
  | k + 1, w, h => by
    rw [sigPow, chenSigMul]
    refine Finset.sum_eq_zero fun i hi => ?_
    have hi' := Finset.mem_range.1 hi
    cases i with
    | zero => rw [List.take_zero, h0, zero_mul]
    | succ i =>
      rw [sigPow_eq_zero h0 k _ (by rw [List.length_drop]; omega), mul_zero]

/-- If `S` agrees with the polynomial `p` on all infixes of `w`, then the powers agree at `w`. -/
theorem sigPow_eq_coeff {S : List α → R} {p : FreeAlgebra R α} : ∀ (k : ℕ) (w : List α),
    (∀ t, t <:+: w → coeff t p = S t) → sigPow S k w = coeff w (p ^ k)
  | 0, w, _ => by
    haveI := Classical.decEq α
    rw [pow_zero, MathlibExt.FreeLie.coeff_one]
    cases w <;> simp [sigPow, chenSigOne]
  | k + 1, w, h => by
    rw [pow_succ', MathlibExt.FreeLie.coeff_mul, sigPow, chenSigMul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [h _ (List.take_prefix i w).isInfix, sigPow_eq_coeff k _ fun t ht =>
      h t (ht.trans (List.drop_suffix i w).isInfix)]

theorem length_of_mem_shuffles {u v t : List α} (h : t ∈ shuffles u v) :
    t.length = u.length + v.length := by
  rw [← shuffles_eq] at h
  rw [(MathlibExt.FreeLie.perm_of_mem_shuffles h).length_eq, List.length_append]

theorem shuffleEval_congr {S T : List α → R} {u v : List α} (h : ∀ t ∈ shuffles u v, S t = T t) :
    shuffleEval S u v = shuffleEval T u v :=
  congrArg List.sum (List.map_congr_left h)

/-- The binomial theorem for the powers of a Lie series on shuffles. -/
theorem shuffleEval_sigPow {S : List α → R} (hS : IsLieSeries S) (k : ℕ) (u v : List α) :
    shuffleEval (sigPow S k) u v =
      ∑ i ∈ Finset.range (k + 1), k.choose i • (sigPow S i u * sigPow S (k - i) v) := by
  haveI := Classical.decEq α
  obtain ⟨p, hp, h⟩ := hS (((shuffles u v) ++ [u, v]).flatMap
    fun w => w.tails.flatMap List.inits).toFinset
  have key : ∀ w ∈ shuffles u v ++ [u, v], ∀ t, t <:+: w → coeff t p = S t := by
    intro w hw t ht
    refine h t (List.mem_toFinset.2 (List.mem_flatMap.2 ⟨w, hw, List.mem_flatMap.2 ?_⟩))
    obtain ⟨s, hs, hts⟩ := List.infix_iff_prefix_suffix.1 ht
    exact ⟨s, (List.mem_tails _ _).2 hts, (List.mem_inits _ _).2 hs⟩
  rw [shuffleEval_congr fun t ht => sigPow_eq_coeff k t (key t (List.mem_append_left _ ht)),
    ← shuffleSum_eq, MathlibExt.FreeLie.shuffleSum_coeff_pow
      (MathlibExt.FreeLie.liePolynomials_le_primitives hp)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [sigPow_eq_coeff i u (key u (by simp)), sigPow_eq_coeff (k - i) v (key v (by simp))]

/-! ## The exponential -/

/-- The sum of the divided powers. At a word with `n` letters only the first `n + 1` count. -/
def expSum (D : ℕ → List α → R) (w : List α) : R :=
  ∑ k ∈ Finset.range (w.length + 1), D k w

section Exp

variable [IsAddTorsionFree R] {S : List α → R} {D : ℕ → List α → R}

theorem eq_zero_of_factorial_mul {k : ℕ} {r : R} (h : (k.factorial : R) * r = 0) : r = 0 := by
  rw [← nsmul_eq_mul] at h
  exact (IsAddTorsionFree.nsmul_eq_zero_iff k.factorial_ne_zero).1 h

theorem shuffleEval_dividedPower (hS : IsLieSeries S)
    (hD : ∀ k w, (k.factorial : R) * D k w = sigPow S k w) (k : ℕ) (u v : List α) :
    shuffleEval (D k) u v = ∑ i ∈ Finset.range (k + 1), D i u * D (k - i) v := by
  refine sub_eq_zero.1 (eq_zero_of_factorial_mul (k := k) ?_)
  rw [mul_sub, ← shuffleEval_const_mul, sub_eq_zero]
  simp only [hD]
  rw [shuffleEval_sigPow hS, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ k := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  rw [← hD, ← hD, ← Nat.choose_mul_factorial_mul_factorial hi', nsmul_eq_mul]
  push_cast; ring

/-- **The exponential of a Lie series is shuffle group-like.** Here `D k` is the `k`-th divided
power of `S`, that is, `k! D k = S ^ k`. -/
theorem isShuffleGroupLike_exp (hS : IsLieSeries S)
    (hD : ∀ k w, (k.factorial : R) * D k w = sigPow S k w) : IsShuffleGroupLike (expSum D) := by
  have h0 : S [] = 0 := (MathlibExt.FreeLie.isLieSeries_iff.1 hS).1
  have hz : ∀ k (w : List α), w.length < k → D k w = 0 := fun k w h =>
    eq_zero_of_factorial_mul ((hD k w).trans (sigPow_eq_zero h0 k w h))
  refine ⟨by simpa [expSum, sigPow, chenSigOne] using hD 0 [], fun u v => ?_⟩
  have h1 : shuffleEval (expSum D) u v =
      ∑ k ∈ Finset.range (u.length + v.length + 1), shuffleEval (D k) u v := by
    rw [shuffleEval_congr (T := fun t => ∑ k ∈ Finset.range (u.length + v.length + 1), D k t)
      fun t ht => by rw [expSum, length_of_mem_shuffles ht]]
    induction Finset.range (u.length + v.length + 1) using Finset.cons_induction with
    | empty => simp [shuffleEval]
    | cons a s ha ih => simp only [Finset.sum_cons, shuffleEval_add, ih]
  have h2 : ∀ (w : List α) (N : ℕ), w.length ≤ N →
      expSum D w = ∑ k ∈ Finset.range (N + 1), D k w := fun w N hN =>
    Finset.sum_subset (Finset.range_mono (by omega)) fun k _ hk =>
      hz k w (by rw [Finset.mem_range] at hk; omega)
  rw [h1]
  simp only [shuffleEval_dividedPower hS hD]
  rw [expSum, expSum, Finset.sum_mul_sum]
  rw [Finset.sum_sigma', Finset.sum_sigma']
  symm
  refine Finset.sum_of_injOn (fun x => ⟨x.1 + x.2, x.1⟩) ?_ ?_ ?_ ?_
  · rintro ⟨i, j⟩ _ ⟨i', j'⟩ _ h
    simp only [Sigma.mk.injEq, heq_eq_eq] at h ⊢
    omega
  · rintro ⟨i, j⟩ h
    simp only [Finset.coe_sigma, Set.mem_sigma_iff, Finset.mem_coe, Finset.mem_range] at h ⊢
    omega
  · rintro ⟨k, i⟩ h hn
    simp only [Finset.mem_sigma, Finset.mem_range, Set.mem_image, Finset.coe_sigma,
      Set.mem_sigma_iff, Finset.mem_coe, not_exists, not_and, and_imp] at h hn ⊢
    by_cases hi : u.length < i
    · rw [hz i u hi, zero_mul]
    · have : v.length < k - i := by
        by_contra hj
        refine hn ⟨i, k - i⟩ (by simp only; omega) (by simp only; omega) ?_
        simp only [Sigma.mk.injEq, heq_eq_eq, and_true]; omega
      rw [hz _ v this, mul_zero]
  · rintro ⟨i, j⟩ _
    simp

/-- If the exponential of `S` is `1`, then `S` is zero. -/
theorem eq_zero_of_exp_eq_one (h0 : S [] = 0)
    (hD : ∀ k w, (k.factorial : R) * D k w = sigPow S k w)
    (h : ∀ w, w ≠ [] → expSum D w = 0) (w : List α) : S w = 0 := by
  induction hn : w.length using Nat.strong_induction_on generalizing w with
  | _ n ih =>
    subst hn
    by_cases hw : w = []
    · rw [hw, h0]
    have hlen := List.length_pos_iff.2 hw
    have hk : ∀ k, 2 ≤ k → D k w = 0 := by
      intro k hk
      refine eq_zero_of_factorial_mul ((hD k w).trans ?_)
      obtain ⟨k, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
      rw [sigPow, chenSigMul]
      refine Finset.sum_eq_zero fun i hi => ?_
      have hi' := Finset.mem_range.1 hi
      rcases Nat.lt_or_ge i w.length with hlt | hge
      · rw [ih i hlt (w.take i) (by rw [List.length_take]; omega), zero_mul]
      · rw [sigPow_eq_zero h0 (k + 1) _ (by rw [List.length_drop]; omega), mul_zero]
    have h1 : D 1 w = S w := by
      have h1 := hD 1 w
      rw [Nat.factorial_one, Nat.cast_one, one_mul] at h1
      rw [h1]
      exact mul_chenSigOne S w
    have h2 : D 0 w = 0 := by
      have h2 := hD 0 w
      rw [Nat.factorial_zero, Nat.cast_one, one_mul] at h2
      rw [h2]
      cases w with
      | nil => exact absurd rfl hw
      | cons a w => rfl
    have h3 := h w hw
    obtain ⟨n, hn⟩ : ∃ n, w.length = n + 1 := ⟨w.length - 1, by omega⟩
    rw [expSum, hn, Finset.sum_range_succ', Finset.sum_range_succ',
      Finset.sum_eq_zero fun k _ => hk _ (by omega), h2, zero_add, add_zero, zero_add, h1] at h3
    exact h3

end Exp

/-! ## Denominators -/

/-- The exponential of a rational series without constant term. -/
def expSeries (S : List α → ℚ) : List α → ℚ :=
  expSum fun k w => (k.factorial : ℚ)⁻¹ * sigPow S k w

theorem factorial_mul_inv (S : List α → ℚ) (k : ℕ) (w : List α) :
    (k.factorial : ℚ) * ((k.factorial : ℚ)⁻¹ * sigPow S k w) = sigPow S k w :=
  mul_inv_cancel_left₀ (Nat.cast_ne_zero.2 k.factorial_ne_zero) _

/-- **Exponentials of Lie series have denominators** (`prop:exponential-of-lie-series`).
Over `ℚ`, the exponential of a nonzero Lie series is shuffle group-like and has a coefficient that
is not an integer. -/
theorem exists_not_integer_coeff {S : List α → ℚ} (hS : IsLieSeries S) (hne : S ≠ 0) :
    IsShuffleGroupLike (expSeries S) ∧ ∃ w, ∀ n : ℤ, expSeries S w ≠ n := by
  have hD := factorial_mul_inv S
  have hG : IsShuffleGroupLike (expSeries S) := isShuffleGroupLike_exp hS hD
  refine ⟨hG, ?_⟩
  by_contra hint
  push_neg at hint
  choose E hE using hint
  have hEG : IsShuffleGroupLike E := by
    refine ⟨by exact_mod_cast (hE []).symm.trans hG.1, fun u v => ?_⟩
    have h := hG.2 u v
    rw [hE, hE, shuffleEval_congr fun t _ => hE t] at h
    have h' : shuffleEval (fun t => (E t : ℚ)) u v = ((shuffleEval E u v : ℤ) : ℚ) := by
      simp [shuffleEval, Function.comp_def]
    rw [h'] at h
    exact_mod_cast h
  refine hne (funext fun w => eq_zero_of_exp_eq_one
    (MathlibExt.FreeLie.isLieSeries_iff.1 hS).1 hD (fun w hw => ?_) w)
  obtain ⟨a, v, rfl⟩ := List.exists_cons_of_ne_nil hw
  exact (hE (a :: v)).trans (by rw [hEG.eq_zero_of_int a v, Int.cast_zero])

/-- **Bundle for `prop:exponential-of-lie-series`.** (1) Over a ring without additive torsion, the
sum of the divided powers of a Lie series is shuffle group-like. (2) Over `ℚ`, the exponential of a
nonzero Lie series is shuffle group-like and has a coefficient that is not an integer. -/
theorem exponential_of_lie_series :
    (∀ (R : Type*) [CommRing R] [IsAddTorsionFree R] (S : List α → R) (D : ℕ → List α → R),
      IsLieSeries S → (∀ k w, (k.factorial : R) * D k w = sigPow S k w) →
        IsShuffleGroupLike (expSum D)) ∧
    ∀ S : List α → ℚ, IsLieSeries S → S ≠ 0 →
      IsShuffleGroupLike (expSeries S) ∧ ∃ w, ∀ n : ℤ, expSeries S w ≠ n :=
  ⟨fun _ _ _ _ _ hS hD => isShuffleGroupLike_exp hS hD,
    fun _ hS hne => exists_not_integer_coeff hS hne⟩

end QOU.LiftingDescent.LieSeriesExponential
