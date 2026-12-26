import QOU.Core.KashaevHermitianCertificate

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The reflection identity for `⟨4₁⟩_N` and the bound `N² + (N-1)²` (bean `qou-pc7n`, stage 2)

Let `q` be a primitive `N`-th root of unity, `N = n + 1`, with `star q * q = 1`,
in a commutative domain of characteristic zero with involution, and write `P k = (q;q)_k`. Stage 1 (`QOU.Core.KashaevHermitianCertificate`) shows
`⟨4₁⟩_N = Σ_{k<N} star(P k)·P k`.

**Reflection.** `P k · star (P (n - k)) = N` for `k ≤ n` (`qPoch_mul_star_reflect`).
The tail `∏_{j=k+1}^{n} (1 - q^j)` of `P n = N` is, after `j ↦ N - j`,
`∏ (1 - q^{-i}) = star (P (n - k))`. Its logarithm at `ζ = e^{2πi/N}` is the
analytic reflection `s_k + s_{N-1-k} = -log N` of
`QOU.Knot.FigureEightVolume.sum_log_two_sin_reflect` (`KashaevProdEndpoint.lean`); the
version here is algebraic and holds at every Galois conjugate.

**Pairing.** Then `star(P k)·P k + star(P (n-k))·P (n-k) = 2N + star(u)·u` with
`u = P k - P (n - k)`, a further Hermitian square (`pair_eq`). Summing over `k` and
keeping only the end certificate `u = 1 - N`, which occurs for `k = 0` and `k = n`, gives

  `⟨4₁⟩_N ≥ N² + (N - 1)²`   (`kashaev_ge_sq_add_sq`),

which improves stage 1's `1 + N²`. Everything is finite algebra in a star-ordered
domain (no division, not even by `2`): no analysis, no order on `ℝ`, and no Jones unitarity. The complex corollary
holds at every primitive root, so the bound holds at every Galois conjugate.

The bound is still polynomial in `N`; the exponential growth of `⟨4₁⟩_N` sits in the
middle terms and its rate is the `N → ∞` statement, which stays on `[Coev E]`.
-/

namespace QOU.Core.KashaevHermitianCertificate

open Finset QOU.Core.TarskiSignKashaev

section Reflection

variable {F : Type*} [CommRing F] [StarRing F]

/-- **Reflection identity.** `(q;q)_k · star((q;q)_{n-k}) = n + 1` for `k ≤ n`. -/
theorem qPoch_mul_star_reflect [IsDomain F] {n k : ℕ} (hk : k ≤ n) {q : F}
    (hμ : IsPrimitiveRoot q (n + 1)) (hstar : star q * q = 1) :
    qPoch q k * star (qPoch q (n - k)) = (n : F) + 1 := by
  have htop : qPoch q n = (n : F) + 1 := prod_one_sub_pow hμ
  rw [← htop]
  have hsplit : n = k + (n - k) := by omega
  conv_rhs => rw [qPoch, hsplit, prod_range_add]
  congr 1
  rw [star_qPoch, ← prod_range_reflect]
  refine prod_congr rfl fun j hj => ?_
  have hj' : j < n - k := mem_range.1 hj
  have hexp : (k + j + 1) + (n - k - 1 - j + 1) = n + 1 := by omega
  have hpow : q ^ (k + j + 1) = star q ^ (n - k - 1 - j + 1) := by
    refine left_inv_eq_right_inv (a := q ^ (n - k - 1 - j + 1)) ?_ ?_
    · rw [← pow_add, hexp, hμ.pow_eq_one]
    · rw [mul_comm, ← mul_pow, hstar, one_pow]
  rw [hpow]

/-- **Pairing as a Hermitian square.** If `P · star Q = c` with `star c = c`, then
`star P·P + star Q·Q = 2c + star(P - Q)·(P - Q)`. -/
theorem pair_eq {P Q c : F} (h : P * star Q = c) (hc : star c = c) :
    star P * P + star Q * Q = 2 * c + star (P - Q) * (P - Q) := by
  have h1 : star Q * P = c := by rw [mul_comm]; exact h
  have h2 : star P * Q = c := by
    have := congrArg star h
    rw [star_mul, star_star, hc, mul_comm] at this
    exact this
  rw [star_sub]
  linear_combination h1 + h2

end Reflection

section Bound

variable {F : Type*} [CommRing F] [IsDomain F] [StarRing F] [CharZero F] [PartialOrder F] [StarOrderedRing F]

/-- **Per-`N` lower bound, stage 2.** At a primitive `(n+1)`-th root of unity with
`star q = q⁻¹` and `n ≥ 1`: `⟨4₁⟩_{n+1} ≥ (n+1)² + n²`. -/
theorem kashaev_ge_sq_add_sq {n : ℕ} (hn : 1 ≤ n) {q : F} (hμ : IsPrimitiveRoot q (n + 1))
    (hstar : star q * q = 1) :
    ((n : F) + 1) ^ 2 + (n : F) ^ 2 ≤ kashaevFigureEight (q + star q) (n + 1) := by
  rw [kashaev_eq_sum_hermitian hstar]
  set N : F := (n : F) + 1 with hN
  set a : ℕ → F := fun k => star (qPoch q k) * qPoch q k with ha
  set h : ℕ → F := fun k => star (qPoch q k - qPoch q (n - k)) * (qPoch q k - qPoch q (n - k))
    with hh
  have hNstar : star N = N := by simp [hN]
  -- the reflected sum is the same sum
  have hrefl : ∑ k ∈ range (n + 1), a (n - k) = ∑ k ∈ range (n + 1), a k := by
    simpa using sum_range_reflect a (n + 1)
  -- pairwise identity
  have hpair : ∀ k ∈ range (n + 1), a k + a (n - k) = 2 * N + h k := by
    intro k hk
    have hk' : k ≤ n := Nat.lt_succ_iff.1 (mem_range.1 hk)
    exact pair_eq (qPoch_mul_star_reflect hk' hμ hstar) hNstar
  have h2S : 2 * ∑ k ∈ range (n + 1), a k
      = 2 * N * N + ∑ k ∈ range (n + 1), h k := by
    have : ∑ k ∈ range (n + 1), (a k + a (n - k))
        = ∑ k ∈ range (n + 1), (2 * N + h k) := sum_congr rfl hpair
    rw [sum_add_distrib, hrefl, sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at this
    rw [two_mul, this]; push_cast [hN]; ring
  -- the two end certificates
  have hP0 : qPoch q 0 = 1 := by simp [qPoch]
  have hPn : qPoch q n = N := prod_one_sub_pow hμ
  have hh0 : h 0 = (n : F) ^ 2 := by
    simp only [hh, Nat.sub_zero, hP0, hPn, hN, star_sub, star_one, star_add, star_natCast]; ring
  -- the certificates `h k` and `h (n - k)` agree, and the middle one vanishes
  have hsymm : ∀ k ≤ n, h (n - k) = h k := by
    intro k hk
    simp only [hh, Nat.sub_sub_self hk, star_sub]; ring
  have hhalf : ∑ k ∈ range (n + 1), h k
      = 2 * ∑ k ∈ range (n + 1), if 2 * k < n then h k else 0 := by
    have hr := sum_range_reflect (fun k => if 2 * k < n then h k else 0) (n + 1)
    rw [two_mul]
    nth_rewrite 2 [← hr]
    rw [← sum_add_distrib]
    refine sum_congr rfl fun k hk => ?_
    have hk' : k ≤ n := Nat.lt_succ_iff.1 (mem_range.1 hk)
    have hnk : n + 1 - 1 - k = n - k := by omega
    simp only [hnk, hsymm k hk']
    rcases lt_trichotomy (2 * k) n with hlt | heq | hgt
    · rw [if_pos hlt, if_neg (by omega), add_zero]
    · have : n - k = k := by omega
      rw [if_neg (by omega), if_neg (by omega)]
      simp only [hh, this, sub_self, mul_zero, add_zero]
    · rw [if_neg (by omega), if_pos (by omega), zero_add]
  have hS : ∑ k ∈ range (n + 1), a k
      = N * N + ∑ k ∈ range (n + 1), if 2 * k < n then h k else 0 := by
    refine mul_left_cancel₀ (two_ne_zero (α := F)) ?_
    rw [h2S, hhalf]; ring
  have hle := single_le_sum (f := fun k => if 2 * k < n then h k else 0)
    (s := range (n + 1)) (fun k _ => by
      (try dsimp only)
      split_ifs
      · exact star_mul_self_nonneg _
      · exact le_rfl) (mem_range.2 (Nat.succ_pos n))
  simp only [Nat.mul_zero, if_pos (show 0 < n from hn), hh0] at hle
  rw [hS, pow_two N]
  exact add_le_add_right hle _

end Bound

section Complex

open scoped ComplexOrder

/-- **Total positivity, stage 2.** At every primitive `N`-th root of unity `ζ ∈ ℂ`
(every Galois conjugate of `e^{2πi/N}`), `⟨4₁⟩_N(ζ + ζ⁻¹) ≥ N² + (N - 1)²`. -/
theorem kashaev_complex_ge_sq_add_sq {n : ℕ} (hn : 1 ≤ n) {ζ : ℂ}
    (hμ : IsPrimitiveRoot ζ (n + 1)) :
    ((n : ℂ) + 1) ^ 2 + (n : ℂ) ^ 2 ≤ kashaevFigureEight (ζ + ζ⁻¹) (n + 1) := by
  have hnorm : ‖ζ‖ = 1 := hμ.norm'_eq_one (Nat.succ_ne_zero n)
  have hstar : star ζ = ζ⁻¹ := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, hnorm]; simp
  have hu : star ζ * ζ = 1 := by
    rw [hstar, inv_mul_cancel₀ (hμ.ne_zero (Nat.succ_ne_zero n))]
  simpa only [hstar] using kashaev_ge_sq_add_sq hn hμ hu

end Complex

end QOU.Core.KashaevHermitianCertificate
