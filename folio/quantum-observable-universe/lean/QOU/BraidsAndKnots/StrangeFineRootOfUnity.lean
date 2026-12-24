import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Two finite "strange" identities at a root of unity

Ring-first (§7c): `R` is a commutative ring, `ζ, t ∈ R` with `ζ t = 1` and `ζ^N = 1`
(`N ≥ 1`), so `t` plays `ζ⁻¹`. No division. Write
`a_n = ∏_{j=1}^{n} (1 − ζ^j)` and `b_n = ∏_{j=1}^{n} (1 − t^j)`. When `ζ = e^{2πi/N}`,
`b_n` is the complex conjugate of `a_n`.

* `bopr_root_of_unity` (Bryson–Ono–Pitman–Rhoades, PNAS 109 (2012), Thm 1.1):
  `Σ_{n<N} ζ^{n+1} a_n² = Σ_{n<N} b_n`, i.e. `U(−1; ζ) = F(ζ⁻¹)`, where `F` is Kontsevich's
  strange function.
* `fine_root_of_unity` (new here): `Σ_{n<N} a_n² = Σ_{n<N} Ψ_n b_n`, where
  `Ψ_n = Σ_{c=0}^{n} (−1)^c ζ^{c(c+1)/2}` is a partial sum of the false theta function.
  This is a root-of-unity form of Fine's identity
  `Σ q^{n²+n}/(q)_n² = (q)_∞⁻¹ Σ (−1)^n q^{n(n+1)/2}`.

Both identities use BOPR's polynomial method. Take a weighted Newton sum
`D(x) = Σ_n w_n ∏_{j≤n}(x − t^j)` that solves `D(t x) = (x − 1)² D(x) + r(x)` at every
`N`-th root of unity. Then `D(1) = Σ_{n<N} r(ζ^{n+1}) a_n²` (`value_at_one`).
* Weights `w ≡ 1` give `r(x) = x`, which is BOPR.
* Partial false-theta weights give `r ≡ 1`, which is the Fine form. That step uses the
  division-free Newton interpolation of `1/x` (`newton_inv`).

Purely algebraic: no limits and no archimedean step. These identities feed the 5₂ boundary
lemma (`QOU/Transcendental/MassTheory/FiveTwoInner*`). There
`F(ζ) = N⁻²·conj(Σ ζ^{n+1} a_n²)` and `F(1) = N⁻²·conj(Σ a_n²)`.
-/

namespace QOU.Knot.StrangeFine

open Finset

variable {R : Type*} [CommRing R]

/-- Newton nodal product `p_m(x) = ∏_{j<m} (x − t^{j+1})`. -/
def nodal (t x : R) (m : ℕ) : R := ∏ j ∈ range m, (x - t ^ (j + 1))

/-- Division-free Newton interpolation of `1/x` on unit nodes `y_j` (inverses `z_j`):
`x · Σ_{m<e} (−1)^m p_m(x) ∏_{j≤m} z_j = 1 − (−1)^e p_e(x) ∏_{j<e} z_j`. -/
theorem newton_inv (y z : ℕ → R) (hyz : ∀ j, y j * z j = 1) (x : R) (e : ℕ) :
    x * ∑ m ∈ range e, (-1 : R) ^ m * (∏ j ∈ range m, (x - y j)) * ∏ j ∈ range (m + 1), z j
      = 1 - (-1 : R) ^ e * (∏ j ∈ range e, (x - y j)) * ∏ j ∈ range e, z j := by
  induction e with
  | zero => simp
  | succ e ih =>
    rw [sum_range_succ, mul_add, ih, prod_range_succ (fun j => x - y j),
      prod_range_succ z e, pow_succ]
    linear_combination (-1 : R) ^ e * (∏ j ∈ range e, (x - y j)) *
      (∏ j ∈ range e, z j) * (hyz e)

/-- `p_{n+1}(t x) = t^{n+1} (x − 1) p_n(x)`. -/
theorem nodal_shift (t x : R) (n : ℕ) :
    nodal t (t * x) (n + 1) = t ^ (n + 1) * (x - 1) * nodal t x n := by
  unfold nodal
  have h1 : ∀ j ∈ range (n + 1), t * x - t ^ (j + 1) = t * (x - t ^ j) := by
    intro j _; ring
  rw [prod_congr rfl h1, prod_mul_distrib, prod_const, card_range, prod_range_succ']
  simp only [pow_zero]
  ring

theorem nodal_succ (t x : R) (n : ℕ) :
    nodal t x (n + 1) = nodal t x n * (x - t ^ (n + 1)) := by
  unfold nodal; rw [prod_range_succ]

/-- The weighted Newton sum `D_N(x) = Σ_{n<N} w_n p_n(x)`. -/
def Dfun (t : R) (w : ℕ → R) (N : ℕ) (x : R) : R := ∑ n ∈ range N, w n * nodal t x n

/-- The shift identity for `D`, valid for every `x` (with `N = n + 1`). -/
theorem Dfun_shift (t : R) (w : ℕ → R) (x : R) (n : ℕ) :
    Dfun t w (n + 1) (t * x) - (x - 1) ^ 2 * Dfun t w (n + 1) x
      = w 0 + (x - 1) * (x * ∑ m ∈ range n, (w (m + 1) - w m) * nodal t x m + w 0
          - x * w n * nodal t x n) := by
  induction n with
  | zero => simp [Dfun, nodal]; ring
  | succ n ih =>
    have hD : ∀ y, Dfun t w (n + 1 + 1) y
        = Dfun t w (n + 1) y + w (n + 1) * nodal t y (n + 1) := by
      intro y; unfold Dfun; rw [sum_range_succ]
    rw [hD, hD, sum_range_succ, nodal_shift, nodal_succ t x n]
    linear_combination ih

/-- Telescoping a first-order backward recurrence. -/
theorem telescope_value (E c r : ℕ → R) (N : ℕ) (h : ∀ m < N, E m = c m * E (m + 1) + r m) :
    ∀ k ≤ N, E 0 = (∏ j ∈ range k, c j) * E k + ∑ n ∈ range k, (∏ j ∈ range n, c j) * r n := by
  intro k
  induction k with
  | zero => intro _; simp
  | succ k ih =>
    intro hk
    rw [ih (Nat.le_of_succ_le hk), h k (Nat.lt_of_succ_le hk), prod_range_succ, sum_range_succ]
    ring

/-- `a_n = ∏_{j<n} (1 − ζ^{j+1})`. -/
def apoch (ζ : R) (n : ℕ) : R := ∏ j ∈ range n, (1 - ζ ^ (j + 1))

/-- `∏_{j<c} ζ^{j+1} = ζ^{c(c+1)/2}`. -/
theorem prod_pow_succ_eq (ζ : R) (c : ℕ) :
    ∏ j ∈ range c, ζ ^ (j + 1) = ζ ^ (c * (c + 1) / 2) := by
  rw [prod_pow_eq_pow_sum]
  congr 1
  induction c with
  | zero => simp
  | succ c ih =>
    rw [sum_range_succ, ih]
    have h2 : (c + 1) * (c + 1 + 1) = c * (c + 1) + 2 * (c + 1) := by ring
    rw [h2, Nat.add_mul_div_left _ _ (by norm_num)]

/-- The partial false-theta weight `Ψ_n = Σ_{c≤n} (−1)^c ζ^{c(c+1)/2}`. -/
def fineWeight (ζ : R) (n : ℕ) : R :=
  ∑ c ∈ range (n + 1), (-1 : R) ^ c * ζ ^ (c * (c + 1) / 2)

section rootOfUnity

variable (ζ t : R) (N : ℕ) (hN : 0 < N) (hζt : ζ * t = 1) (hζ : ζ ^ N = 1)
include hN hζt hζ

omit hN in
/-- `t^{N−e} = ζ^e` for `e ≤ N`. -/
theorem t_pow_sub (e : ℕ) (he : e ≤ N) : t ^ (N - e) = ζ ^ e := by
  calc t ^ (N - e) = t ^ (N - e) * ζ ^ N := by rw [hζ, mul_one]
    _ = (ζ * t) ^ (N - e) * ζ ^ e := by
        rw [mul_pow, ← Nat.sub_add_cancel he, pow_add]
        rw [Nat.sub_add_cancel he]; ring
    _ = ζ ^ e := by rw [hζt, one_pow, one_mul]

omit hN in
/-- `p_m(ζ^e) = 0` once `m ≥ N − e`, for `1 ≤ e < N`. -/
theorem nodal_zero_of_le (e m : ℕ) (he : e < N) (hm : N - e ≤ m) :
    nodal t (ζ ^ e) m = 0 := by
  unfold nodal
  apply prod_eq_zero (i := N - e - 1) (mem_range.2 (by omega))
  rw [show N - e - 1 + 1 = N - e by omega, t_pow_sub ζ t N hζt hζ e he.le, sub_self]

/-- The value `D(1)` from the functional equation `D(t x) = (x−1)² D(x) + r(x)` at
`x = ζ^{m+1}`, `m < N`. -/
theorem value_at_one (D r : R → R)
    (hD : ∀ m < N, D (t * ζ ^ (m + 1)) = (ζ ^ (m + 1) - 1) ^ 2 * D (ζ ^ (m + 1)) + r (ζ ^ (m + 1))) :
    D 1 = ∑ n ∈ range N, r (ζ ^ (n + 1)) * apoch ζ n ^ 2 := by
  have hrec : ∀ m < N, D (ζ ^ m) = (ζ ^ (m + 1) - 1) ^ 2 * D (ζ ^ (m + 1)) + r (ζ ^ (m + 1)) := by
    intro m hm
    have h := hD m hm
    have : t * ζ ^ (m + 1) = ζ ^ m := by
      rw [pow_succ]; linear_combination ζ ^ m * hζt
    rwa [this] at h
  have key := telescope_value (fun m => D (ζ ^ m)) (fun m => (ζ ^ (m + 1) - 1) ^ 2)
    (fun m => r (ζ ^ (m + 1))) N hrec N le_rfl
  simp only [pow_zero] at key
  have hA : ∀ n, (∏ j ∈ range n, (ζ ^ (j + 1) - 1) ^ 2) = apoch ζ n ^ 2 := by
    intro n; unfold apoch; rw [← prod_pow]
    exact prod_congr rfl (fun j _ => by ring)
  have hAN : apoch ζ N = 0 := by
    unfold apoch
    apply prod_eq_zero (i := N - 1) (mem_range.2 (by omega))
    rw [Nat.sub_add_cancel hN, hζ, sub_self]
  rw [key, hA, hAN, zero_pow two_ne_zero, zero_mul, zero_add]
  exact sum_congr rfl (fun n _ => by rw [hA, mul_comm])

/-- **BOPR at a root of unity.** `Σ_{n<N} ζ^{n+1} a_n² = Σ_{n<N} ∏_{j≤n}(1 − t^j)`. -/
theorem bopr_root_of_unity :
    ∑ n ∈ range N, ζ ^ (n + 1) * apoch ζ n ^ 2 = ∑ n ∈ range N, apoch t n := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  have key := value_at_one ζ t (n + 1) hN hζt hζ (Dfun t (fun _ => 1) (n + 1)) (fun x => x) ?_
  · rw [← key]; unfold Dfun apoch nodal; simp
  · intro m hm
    have hs := Dfun_shift t (fun _ => (1 : R)) (ζ ^ (m + 1)) n
    simp only [sub_self, zero_mul, sum_const_zero, mul_zero, zero_add, mul_one] at hs
    by_cases hmN : m + 1 = n + 1
    · rw [hmN, hζ] at hs ⊢
      linear_combination hs
    · have htop := nodal_zero_of_le ζ t (n + 1) hζt hζ (m + 1) n (by omega) (by omega)
      rw [htop] at hs
      linear_combination hs

/-- **Finite Fine identity at a root of unity.**
`Σ_{n<N} a_n² = Σ_{n<N} Ψ_n ∏_{j≤n}(1 − t^j)`, `Ψ_n = Σ_{c≤n} (−1)^c ζ^{c(c+1)/2}`. -/
theorem fine_root_of_unity :
    ∑ n ∈ range N, apoch ζ n ^ 2 = ∑ n ∈ range N, fineWeight ζ n * apoch t n := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  have key := value_at_one ζ t (n + 1) hN hζt hζ (Dfun t (fineWeight ζ) (n + 1)) (fun _ => 1) ?_
  · simp only [one_mul] at key
    rw [← key]; unfold Dfun nodal apoch; simp
  · intro m hm
    have hs := Dfun_shift t (fineWeight ζ) (ζ ^ (m + 1)) n
    have hw0 : fineWeight ζ 0 = 1 := by simp [fineWeight]
    have hδ : ∀ k, fineWeight ζ (k + 1) - fineWeight ζ k
        = -((-1 : R) ^ k * ∏ j ∈ range (k + 1), ζ ^ (j + 1)) := by
      intro k; unfold fineWeight; rw [sum_range_succ _ (k + 1), pow_succ, prod_pow_succ_eq]; ring
    rw [hw0] at hs
    by_cases hmN : m + 1 = n + 1
    · rw [hmN, hζ] at hs ⊢
      linear_combination hs
    · set e := m + 1 with he
      have heN : e < n + 1 := by omega
      have htop := nodal_zero_of_le ζ t (n + 1) hζt hζ e n heN (by omega)
      -- x · Σ δ_k p_k(x) = −1 at x = ζ^e: Newton interpolation of 1/x at the node t^{N−e}.
      have hsum : ζ ^ e * ∑ k ∈ range n, (fineWeight ζ (k + 1) - fineWeight ζ k) * nodal t (ζ ^ e) k
          = -1 := by
        rw [← sum_subset (range_mono (show n + 1 - e ≤ n by omega))
          (fun k hk hk' => by
            rw [nodal_zero_of_le ζ t (n + 1) hζt hζ e k heN
              (by simp at hk'; omega), mul_zero])]
        have hyz : ∀ j, t ^ (j + 1) * ζ ^ (j + 1) = 1 := by
          intro j; rw [← mul_pow, mul_comm, hζt, one_pow]
        have hNw := newton_inv (fun j => t ^ (j + 1)) (fun j => ζ ^ (j + 1)) hyz (ζ ^ e) (n + 1 - e)
        have hz : (∏ j ∈ range (n + 1 - e), (ζ ^ e - t ^ (j + 1))) = 0 := by
          apply prod_eq_zero (i := n + 1 - e - 1) (mem_range.2 (by omega))
          rw [show n + 1 - e - 1 + 1 = n + 1 - e by omega,
            t_pow_sub ζ t (n + 1) hζt hζ e heN.le, sub_self]
        rw [hz, mul_zero, zero_mul, sub_zero] at hNw
        rw [← neg_eq_iff_eq_neg, ← hNw, ← mul_neg, ← sum_neg_distrib]
        congr 1
        refine sum_congr rfl (fun k _ => ?_)
        rw [hδ]; unfold nodal; ring
      rw [htop] at hs
      linear_combination hs + (ζ ^ e - 1) * hsum

omit hN in
/-- `t^N = 1`. -/
theorem t_pow_N : t ^ N = 1 := by
  calc t ^ N = t ^ N * ζ ^ N := by rw [hζ, mul_one]
    _ = (ζ * t) ^ N := by ring
    _ = 1 := by rw [hζt, one_pow]

omit hN in
/-- **Reflection.** `a_j · b_{N−1−j} = a_{N−1}` for `j < N`, where `a = (ζ;ζ)`, `b = (t;t)`. -/
theorem apoch_reflect (j : ℕ) (hj : j < N) :
    apoch ζ j * apoch t (N - 1 - j) = apoch ζ (N - 1) := by
  unfold apoch
  conv_rhs => rw [show N - 1 = j + (N - 1 - j) by omega, prod_range_add]
  congr 1
  rw [← prod_range_reflect]
  refine prod_congr rfl (fun i hi => ?_)
  have hi' := mem_range.1 hi
  congr 1
  -- t^{N−(j+i+1)} = ζ^{j+i+1}
  rw [show N - 1 - j - 1 - i + 1 = N - (j + i + 1) by omega,
    t_pow_sub ζ t N hζt hζ (j + i + 1) (by omega)]

omit hN in
/-- `Σ_{j<N} ζ^j b_{N−1−j}² = Σ_{m<N} t^{m+1} b_m²`. -/
theorem sum_zeta_pow_reflect_sq :
    ∑ j ∈ range N, ζ ^ j * apoch t (N - 1 - j) ^ 2
      = ∑ m ∈ range N, t ^ (m + 1) * apoch t m ^ 2 := by
  rw [← sum_range_reflect]
  refine sum_congr rfl (fun m hm => ?_)
  have hm' := mem_range.1 hm
  rw [show N - 1 - (N - 1 - m) = m by omega]
  congr 1
  calc ζ ^ (N - 1 - m) = ζ ^ (N - 1 - m) * (ζ * t) ^ (m + 1) := by rw [hζt, one_pow, mul_one]
    _ = ζ ^ (N - 1 - m + (m + 1)) * t ^ (m + 1) := by rw [mul_pow, pow_add]; ring
    _ = t ^ (m + 1) := by rw [show N - 1 - m + (m + 1) = N by omega, hζ, one_mul]

/-- **The `F(ζ)` side.** `Σ_{j<N} ζ^j b_{N−1−j}² = Σ_{n<N} a_n`: BOPR read through the
reflection. Over `ℂ` this is `N²·F(ζ) = Σ (ζ;ζ)_n`, Kontsevich's strange function. -/
theorem sum_zeta_pow_reflect_sq_eq_strange :
    ∑ j ∈ range N, ζ ^ j * apoch t (N - 1 - j) ^ 2 = ∑ n ∈ range N, apoch ζ n := by
  rw [sum_zeta_pow_reflect_sq ζ t N hζt hζ]
  exact bopr_root_of_unity t ζ N hN (by rw [mul_comm]; exact hζt) (t_pow_N ζ t N hζt hζ)

omit hN hζt hζ in
/-- **The `F(1)` side.** `Σ_{j<N} b_{N−1−j}² = Σ_{m<N} b_m²`. -/
theorem sum_reflect_sq :
    ∑ j ∈ range N, apoch t (N - 1 - j) ^ 2 = ∑ m ∈ range N, apoch t m ^ 2 := by
  rw [← sum_range_reflect]
  refine sum_congr rfl (fun m hm => ?_)
  rw [show N - 1 - (N - 1 - m) = m by have := mem_range.1 hm; omega]

end rootOfUnity

section inverses

variable (ζ t : R) (N : ℕ) (hN : 0 < N) (hζt : ζ * t = 1) (hζ : ζ ^ N = 1)
  (hA : apoch ζ (N - 1) = N) (c : ℕ → R) (hc : ∀ j < N, c j * apoch ζ j = 1)
include hζt hζ hA hc

omit hN in
/-- `N·c_j = b_{N−1−j}` when `c_j` inverts `a_j` and `a_{N−1} = N`. Division-free form of
`1/a_j = b_{N−1−j}/N`. -/
theorem natCast_mul_inv_apoch (j : ℕ) (hj : j < N) :
    (N : R) * c j = apoch t (N - 1 - j) := by
  have h := apoch_reflect ζ t N hζt hζ j hj
  rw [hA] at h
  linear_combination (-c j) * h + apoch t (N - 1 - j) * hc j hj

include hN in
/-- **`F(ζ)` is Kontsevich's strange function over `N²`**, division-free:
`N² · Σ_{j<N} ζ^j c_j² = Σ_{n<N} a_n`, where `c_j a_j = 1`. -/
theorem inner_at_zeta :
    (N : R) ^ 2 * ∑ j ∈ range N, ζ ^ j * c j ^ 2 = ∑ n ∈ range N, apoch ζ n := by
  rw [← sum_zeta_pow_reflect_sq_eq_strange ζ t N hN hζt hζ, mul_sum]
  refine sum_congr rfl (fun j hj => ?_)
  rw [← natCast_mul_inv_apoch ζ t N hζt hζ hA c hc j (mem_range.1 hj)]
  ring

omit hN in
/-- **`F(1)` is the square sum on the `t` side over `N²`**, division-free:
`N² · Σ_{j<N} c_j² = Σ_{m<N} b_m²`. -/
theorem inner_at_one :
    (N : R) ^ 2 * ∑ j ∈ range N, c j ^ 2 = ∑ m ∈ range N, apoch t m ^ 2 := by
  rw [← sum_reflect_sq t N, mul_sum]
  refine sum_congr rfl (fun j hj => ?_)
  rw [← natCast_mul_inv_apoch ζ t N hζt hζ hA c hc j (mem_range.1 hj)]
  ring

end inverses

end QOU.Knot.StrangeFine
