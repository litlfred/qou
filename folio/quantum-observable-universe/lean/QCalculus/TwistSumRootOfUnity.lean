import QCalculus.GaussBinomSymm
import QCalculus.RogersPolynomialTransform

/-!
# The coloured Jones sums of the trefoil and of `5₂` at a root of unity

Let `q` be an element of a commutative ring with `q ^ N = 1`, `N ≥ 1`, such that `1 - q ^ j` is not a zero divisor for `0 < j < N`
(for instance a root of the cyclotomic polynomial `Φ_N`, with `N` not a zero divisor). Write `p = q⁻¹` and `(x)_n = ∏_{t<n} (1 - x qᵗ)`.
The sums of Habiro and Masbaum for the coloured Jones polynomials at `q` are Kashaev's sums, up to the factor `q`:

* `trefoil_sum`: `q Σ_{i<N} (q)_i² qⁱ = Σ_{k<N} (p; p)_k`.
* `fiveTwo_sum`: `q Σ_{i<N} (q)_i² qⁱ Σ_{j≤i} q^{j²+j} [i; j] = Σ_{l<N} (q)_l² Σ_{k≤l} p^{k(l+1)} / (p; p)_k`. Here `(q)_l / (p; p)_k` is written
  without a division as `(-1)ᵏ q^{k(k+1)/2} (q^{k+1})_{l-k}`.

*Proof.* Put `a = q^{j+1}` and `m = N - 1 - j`, so `a qᵐ = 1`. In both cases the sum over `i = j + r` is `Σ_r [j+r; r] qʳ (a)_r²`. Expand one factor
`(a)_r` in powers of `a` by the `q`-binomial theorem. The sum over `r` is then a terminating `q`-Chu–Vandermonde sum
(`chu_root`), which has the value `bⁿ`. ∎

-- Ref: [masbaum2003], [kashaev1997], [gasper-rahman-2004] (1.5.3)
-/

set_option autoImplicit false

namespace QCalculus.Rogers

open Finset QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist QOU.MathlibExt.GaussBinomSymm

variable {R : Type*} [CommRing R] {q : R}

theorem gaussBinom_step (n s : ℕ) : gaussBinom q n (s + 1) * (1 - q ^ (s + 1)) = gaussBinom q n s * (1 - q ^ (n - s)) := by
  have h1 := gaussBinom_succ_succ q n s
  rw [gaussBinom_succ_succ' q n s] at h1
  linear_combination h1

theorem gaussBinom_diag (J s : ℕ) :
    gaussBinom q (J + s + 1) (s + 1) * (1 - q ^ (s + 1)) = gaussBinom q (J + s) s * (1 - q ^ (J + s + 1)) := by
  rw [gaussBinom_succ_succ]
  have h := gaussBinom_step (q := q) (J + s) s
  rw [Nat.add_sub_cancel] at h
  linear_combination q ^ (s + 1) * h

variable {N : ℕ} (hN : q ^ N = 1) (hr : ∀ j, 0 < j → j < N → IsLeftRegular (1 - q ^ j))

include hN hr in
/-- At a root of unity `[J+s; s]` is `±[n; s]` times a power of `q`, for `J + n + 1 = N`. -/
theorem gaussBinom_reflect {J n : ℕ} (h : J + n + 1 = N) : ∀ s ≤ n,
    q ^ n.choose 2 * (q ^ s * gaussBinom q (J + s) s) = (-1) ^ s * gaussBinom q n s * q ^ (n - s).choose 2 := by
  intro s
  induction s with
  | zero => intro _; simp
  | succ s ih =>
    intro hs
    have ih := ih (by omega)
    obtain ⟨d, rfl⟩ : ∃ d, n = s + 1 + d := ⟨n - (s + 1), by omega⟩
    refine hr (s + 1) (by omega) (by omega) ?_
    have e1 := gaussBinom_diag (q := q) J s
    have e2 := gaussBinom_step (q := q) (s + 1 + d) s
    rw [show s + 1 + d - s = d + 1 by omega] at e2 ih
    rw [choose_two_succ, pow_add] at ih
    rw [show s + 1 + d - (s + 1) = d by omega]
    have hu : q ^ d * q ^ (N - d) = 1 := by rw [← pow_add, Nat.add_sub_cancel' (by omega), hN]
    have hz : q ^ d * q * q ^ (J + s + 1) = 1 := by rw [← pow_succ, ← pow_add, ← hN]; congr 1; omega
    have key : q ^ d * ((1 - q ^ (s + 1)) * (q ^ (s + 1 + d).choose 2 * (q ^ (s + 1) * gaussBinom q (J + (s + 1)) (s + 1)))) =
        q ^ d * ((1 - q ^ (s + 1)) * ((-1) ^ (s + 1) * gaussBinom q (s + 1 + d) (s + 1) * q ^ d.choose 2)) := by
      rw [← add_assoc, pow_succ q s, pow_succ (-1 : R) s]
      linear_combination q ^ d * q ^ (s + 1 + d).choose 2 * (q ^ s * q) * e1 + q ^ d * (1 - q ^ (J + s + 1)) * q * ih
        + q ^ d * (-1) ^ s * q ^ d.choose 2 * e2 - (-1) ^ s * gaussBinom q (s + 1 + d) s * q ^ d.choose 2 * q ^ d * hz
    have := congrArg (q ^ (N - d) * ·) key
    simp only [← mul_assoc, mul_comm (q ^ (N - d)) (q ^ d), hu, one_mul] at this
    simpa only [mul_assoc] using this

include hN hr in
/-- **The terminating `q`-Chu–Vandermonde sum at a root of unity**: `Σ_{s≤n} [J+s; s] qˢ (b)_s = bⁿ`, for `J + n + 1 = N`. -/
theorem chu_root {J n : ℕ} (h : J + n + 1 = N) (b : R) :
    ∑ s ∈ range (n + 1), q ^ s * gaussBinom q (J + s) s * poch q b s = b ^ n := by
  have hv := vandermonde q n b 0
  have p0 : ∀ m, poch q (0 : R) m = 1 := fun m => by simp [poch]
  simp only [mul_zero, zero_mul, p0, mul_one] at hv
  have hu : q ^ n.choose 2 * q ^ ((N - 1) * n.choose 2) = 1 := by
    rw [← pow_add, show n.choose 2 + (N - 1) * n.choose 2 = N * n.choose 2 by
      obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
      rw [Nat.add_sub_cancel]; ring, pow_mul, hN, one_pow]
  have key : q ^ n.choose 2 * ∑ s ∈ range (n + 1), q ^ s * gaussBinom q (J + s) s * poch q b s = q ^ n.choose 2 * b ^ n := by
    rw [← hv, mul_sum]
    refine sum_congr rfl fun s hs => ?_
    rw [← mul_assoc, gaussBinom_reflect hN hr h s (Nat.lt_succ_iff.1 (mem_range.1 hs))]
  have := congrArg (q ^ ((N - 1) * n.choose 2) * ·) key
  simpa only [← mul_assoc, mul_comm (q ^ ((N - 1) * n.choose 2)) (q ^ n.choose 2), hu, one_mul] using this

/-- `(a)_r` in powers of `a`. -/
theorem poch_eq_sum (a : R) (r : ℕ) : poch q a r = ∑ k ∈ range (r + 1), (-1) ^ k * q ^ k.choose 2 * gaussBinom q r k * a ^ k := by
  have h := H_eq q r a 1
  simp only [H, one_pow, mul_one] at h
  exact h.symm

/-- `[j+k+s; k+s] [k+s; k] = [j+k; k] [j+k+s; s]`. -/
theorem gaussBinom_multinomial (j k s : ℕ) :
    gaussBinom q (j + (k + s)) (k + s) * gaussBinom q (k + s) k = gaussBinom q (j + k) k * gaussBinom q (j + k + s) s := by
  have h1 := gaussBinom_trinomial q k s j
  have h2 := gaussBinom_trinomial q k j s
  rw [show j + (k + s) = k + s + j by ring, h1, gaussBinom_symm q s j, show s + j = j + s by ring, show k + s + j = k + j + s by ring,
    ← h2, show j + k = k + j by ring, gaussBinom_symm q k j, gaussBinom_symm q (k + j) s]
  ring

include hN hr in
/-- The inner sum: `Σ_{r≤m} [j+r; r] qʳ (a)_r² = Σ_{k≤m} [j+k; k] (a)_k (-1)ᵏ q^{C(k,2)+k} aᵏ (a qᵏ)^{m-k}`, for `j + m + 1 = N` and every `a`. -/
theorem inner_root {j m : ℕ} (h : j + m + 1 = N) (a : R) :
    ∑ r ∈ range (m + 1), q ^ r * gaussBinom q (j + r) r * poch q a r ^ 2 =
      ∑ k ∈ range (m + 1), gaussBinom q (j + k) k * poch q a k * ((-1) ^ k * q ^ (k.choose 2 + k) * a ^ k) * (a * q ^ k) ^ (m - k) := by
  have e : ∀ r, q ^ r * gaussBinom q (j + r) r * poch q a r ^ 2 = ∑ k ∈ range (r + 1),
      q ^ r * gaussBinom q (j + r) r * poch q a r * ((-1) ^ k * q ^ k.choose 2 * gaussBinom q r k * a ^ k) := fun r => by
    rw [← mul_sum, ← poch_eq_sum]; ring
  simp only [e]
  rw [sum_range_swap]
  refine sum_congr rfl fun k hk => ?_
  have hk' := Nat.lt_succ_iff.1 (mem_range.1 hk)
  rw [← chu_root hN hr (J := j + k) (n := m - k) (by omega) (a * q ^ k), mul_sum]
  refine sum_congr rfl fun s _ => ?_
  rw [poch_add, pow_add, pow_add]
  linear_combination q ^ k * q ^ s * poch q a k * poch q (a * q ^ k) s * ((-1) ^ k * q ^ k.choose 2 * a ^ k)
    * gaussBinom_multinomial (q := q) j k s

/-- `[j+k; k] (q)_j = (q^{k+1})_j`. -/
theorem gaussBinom_mul_poch (k : ℕ) : ∀ j : ℕ, gaussBinom q (k + j) j * poch q q j = poch q (q ^ (k + 1)) j
  | 0 => by simp [poch]
  | j + 1 => by
      rw [poch_succ, poch_succ, ← gaussBinom_mul_poch k j, ← add_assoc]
      have h := gaussBinom_diag (q := q) k j
      rw [← pow_succ' q j]
      have e : q ^ (k + 1) * q ^ j = q ^ (k + j + 1) := by rw [← pow_add]; congr 1; omega
      rw [e]
      linear_combination poch q q j * h

theorem poch_inv_mul {p : R} (hp : q * p = 1) : ∀ k : ℕ, poch p p k * q ^ (k + 1).choose 2 = (-1) ^ k * poch q q k
  | 0 => by simp [poch]
  | k + 1 => by
      have h := poch_inv_mul hp k
      have e : p * p ^ k * q ^ (k + 1) = 1 := by rw [← pow_succ', ← mul_pow, mul_comm p q, hp, one_pow]
      rw [poch_succ, poch_succ, choose_two_succ (k + 1), pow_add, ← pow_succ' q k, pow_succ (-1 : R) k]
      linear_combination (q ^ (k + 1) - 1) * h - poch p p k * q ^ (k + 1).choose 2 * e

include hN hr in
/-- **The coloured Jones sum of the trefoil at a root of unity is Kashaev's sum.** -/
theorem trefoil_sum (h0 : 0 < N) {p : R} (hp : q * p = 1) :
    q * ∑ i ∈ range N, q ^ i * poch q q i ^ 2 = ∑ k ∈ range N, poch p p k := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  have h := inner_root hN hr (j := 0) (m := M) (by omega) q
  simp only [zero_add, gaussBinom_self, mul_one, one_mul] at h
  rw [h, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  obtain ⟨d, rfl⟩ : ∃ d, M = k + d := ⟨M - k, by have := mem_range.1 hk; omega⟩
  have e := poch_inv_mul hp k
  have hq : ∀ n, q ^ n * p ^ n = 1 := fun n => by rw [← mul_pow, hp, one_pow]
  rw [Nat.add_sub_cancel_left, choose_two_succ] at *
  have f : q * q ^ (k.choose 2 + k) * q ^ k * (q * q ^ k) ^ d * q ^ (k.choose 2 + k) = 1 := by
    rw [← pow_succ', ← pow_succ', ← pow_mul, ← pow_add, ← pow_add, ← pow_add,
      show k.choose 2 + k + 1 + k + (k + 1) * d + (k.choose 2 + k) = (k + d + 1) * (k + 1) by
        have := Nat.choose_two_right k
        have h2 : 2 * k.choose 2 + k = k * k := by
          have h3 := Nat.triangle_succ k
          rcases k with _ | k
          · rfl
          · rw [this, Nat.mul_div_cancel' (Nat.even_mul_pred_self _).two_dvd]; simp; ring
        nlinarith, pow_mul, hN, one_pow]
  have hu := hq (k.choose 2 + k)
  linear_combination (norm := ring_nf) (poch q q k * (-1) ^ k * p ^ (k.choose 2 + k)) * f
    - p ^ (k.choose 2 + k) * e + (poch p p k - poch q q k * (-1) ^ k * (q * q ^ (k.choose 2 + k) * q ^ k * (q * q ^ k) ^ d)) * hu

include hN hr in
/-- **The coloured Jones sum of `5₂` at a root of unity is Kashaev's double sum.** The factor `(-1)ᵏ q^{k(k+1)/2} (q^{k+1})_{l-k}` is
`(q)_l / (p; p)_k`. -/
theorem fiveTwo_sum (h0 : 0 < N) {p : R} (hp : q * p = 1) :
    q * ∑ i ∈ range N, q ^ i * poch q q i ^ 2 * ∑ j ∈ range (i + 1), q ^ (j ^ 2 + j) * gaussBinom q i j =
      ∑ l ∈ range N, poch q q l * ∑ k ∈ range (l + 1),
        p ^ (k * (l + 1)) * ((-1) ^ k * q ^ (k + 1).choose 2 * poch q (q ^ (k + 1)) (l - k)) := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  have hq : ∀ n, q ^ n * p ^ n = 1 := fun n => by rw [← mul_pow, hp, one_pow]
  simp only [mul_sum]
  have hR : ∀ l, ∑ k ∈ range (l + 1), poch q q l * (p ^ (k * (l + 1)) * ((-1) ^ k * q ^ (k + 1).choose 2 * poch q (q ^ (k + 1)) (l - k))) =
      ∑ j ∈ range (l + 1), poch q q l * (p ^ ((l - j) * (l + 1)) * ((-1) ^ (l - j) * q ^ (l - j + 1).choose 2 *
        poch q (q ^ (l - j + 1)) (l - (l - j)))) := fun l => by
    rw [← sum_range_reflect]; simp only [Nat.succ_sub_one]
  simp only [hR]
  rw [sum_range_swap, sum_range_swap]
  refine sum_congr rfl fun j hj => ?_
  have hj' := Nat.lt_succ_iff.1 (mem_range.1 hj)
  have hin := inner_root hN hr (j := j) (m := M - j) (by omega) (q ^ (j + 1))
  have hc : poch q q j ^ 2 * q ^ (j ^ 2 + 2 * j) * q * (∑ r ∈ range (M - j + 1), q ^ r * gaussBinom q (j + r) r * poch q (q ^ (j + 1)) r ^ 2) =
      _ := congrArg (poch q q j ^ 2 * q ^ (j ^ 2 + 2 * j) * q * ·) hin
  have hsplit : ∀ r, poch q q (j + r) = poch q q j * poch q (q ^ (j + 1)) r := fun r => by rw [poch_add, ← pow_succ']
  simp only [mul_sum] at hc
  refine Eq.trans (sum_congr rfl fun r _ => ?_) (hc.trans (sum_congr rfl fun k hk => ?_))
  · rw [hsplit, gaussBinom_symm q j r]; ring
  · obtain ⟨d, rfl⟩ : ∃ d, M = j + k + d := ⟨M - j - k, by have := mem_range.1 hk; omega⟩
    rw [show j + k + d - j - k = d by omega, show j + k - j = k by omega, show j + k - k = j by omega, hsplit,
      ← gaussBinom_mul_poch k j, add_comm k j, gaussBinom_symm q j k]
    have f : q ^ (j ^ 2 + 2 * j) * q * q ^ (k.choose 2 + k) * (q ^ (j + 1)) ^ k * (q ^ (j + 1) * q ^ k) ^ d * q ^ (k * (j + k + 1)) =
        q ^ (k + 1).choose 2 := by
      rw [← pow_succ, ← pow_add, ← pow_mul, ← pow_add, ← pow_add, ← pow_mul, ← pow_add, ← pow_add, choose_two_succ,
        show j ^ 2 + 2 * j + 1 + (k.choose 2 + k) + (j + 1) * k + (j + 1 + k) * d + k * (j + k + 1) =
          (j + k + d + 1) * (j + k + 1) + (k.choose 2 + k) by ring, pow_add, pow_mul, hN, one_pow, one_mul]
    have hu := hq (k * (j + k + 1))
    rw [← f]
    generalize q ^ (k * (j + k + 1)) = U at hu ⊢
    generalize p ^ (k * (j + k + 1)) = V at hu ⊢
    generalize (q ^ (j + 1) * q ^ k) ^ d = W
    generalize (q ^ (j + 1)) ^ k = Y
    generalize q ^ (k.choose 2 + k) = Z
    generalize q ^ (j ^ 2 + 2 * j) = T
    linear_combination -(poch q q j ^ 2 * T * q * (gaussBinom q (j + k) k * poch q (q ^ (j + 1)) k * ((-1) ^ k * Z * Y) * W)) * hu

end QCalculus.Rogers
