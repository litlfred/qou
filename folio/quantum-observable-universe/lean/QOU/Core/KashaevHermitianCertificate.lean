import QOU.Core.TarskiSignKashaev
import Mathlib.Algebra.Order.Star.Basic
import Mathlib.Algebra.Star.BigOperators
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.Basic

/-!
# Per-`N` Hermitian-square certificates for `⟨4₁⟩_N` (bean `qou-pc7n`)

The figure-eight Kashaev sum `kashaevFigureEight (q + star q) N`
(`QOU.Core.TarskiSignKashaev`) is, term by term, a **Hermitian square**:

  `⟨4₁⟩_N = ∑_{k<N} star((q;q)_k) · (q;q)_k`,   `(q;q)_k = ∏_{j=1}^{k} (1 - q^j)`,

in any commutative ring with an involution `star` for which `q` is unitary,
`star q * q = 1` (`kashaev_eq_sum_hermitian`). Each term is a finite algebraic certificate,
so in any star-ordered commutative ring every term is `≥ 0` and `⟨4₁⟩_N` dominates each
of them (`kashaev_ge_term`). In a domain, at a primitive `N`-th root of unity the last
term is `|N|² = N²` by the cyclotomic identity `∏_{j=1}^{N-1} (1 - q^j) = N`,
so `⟨4₁⟩_N ≥ 1 + N²` (`kashaev_ge_one_add_sq`). No analysis is done per `N`.

## The embedding caveat

The bean warns that Jones unitarity holds only at `ζ = e^{±2πi/N}`, so a
certificate built from unitarity is not Galois-invariant. **This certificate
does not use unitarity.** It is a sum of norms from `ℚ(ζ_N)` to
`ℚ(ζ_N)⁺`, and every embedding of the CM field `ℚ(ζ_N)` in `ℂ` commutes
with complex conjugation. So the bound holds at **every** primitive `N`-th
root of unity in `ℂ`, i.e. at every Galois conjugate: `⟨4₁⟩_N` is totally
positive, with all conjugates `≥ 1 + N²` (`kashaev_complex_ge`). For `4₁` the
caveat does not bite; it will for a knot whose state sum is not a sum of
norms.

## What this does not claim

The `N → ∞` growth (the volume conjecture proper) is not claimed here; it is
a coev statement on `[Coev E]` (`QOU/Core/LawvereCut.lean`). The bound
`1 + N²` is polynomial; the exponential growth comes from the middle terms
`k ≈ 5N/6`, whose certificates are the same Hermitian squares but whose
size is not bounded here.

No empirical value enters this file.
-/

namespace QOU.Core.KashaevHermitianCertificate

open Finset QOU.Core.TarskiSignKashaev

section Cyclotomic

open Polynomial

/-- Constructive cyclotomic factorisation over any integral domain (`0` `DecidableEq R`):
`X ^ N - 1 = ∏ i ∈ range N, (X - C (μ ^ i))` for a primitive `N`-th root of unity `μ` (`0 < N`). -/
private lemma X_pow_sub_C_one_eq_prod_range {R : Type*} [CommRing R] [IsDomain R] {N : ℕ}
    (hN : 0 < N) {μ : R} (hμ : IsPrimitiveRoot μ N) :
    (X ^ N - C 1 : R[X]) = ∏ i ∈ range N, (X - C (μ ^ i)) := by
  set P : R[X] := X ^ N - C 1
  set Q : R[X] := ∏ i ∈ range N, (X - C (μ ^ i))
  have hdvd : ∀ k ≤ N, (∏ i ∈ range k, (X - C (μ ^ i))) ∣ (P - Q) := by
    intro k
    induction k with
    | zero =>
      intro _
      rw [prod_range_zero]
      exact one_dvd _
    | succ k ih =>
      intro hk1
      have hk : k < N := Nat.lt_of_succ_le hk1
      obtain ⟨H, hH⟩ := ih (Nat.le_of_succ_le hk1)
      have hP0 : eval (μ ^ k) P = 0 := by
        simp only [P, eval_sub, eval_pow, eval_X, eval_C]
        rw [← pow_mul, mul_comm k N, pow_mul, hμ.pow_eq_one, one_pow, sub_self]
      have hQ0 : eval (μ ^ k) Q = 0 := by
        rw [eval_prod]
        exact prod_eq_zero (mem_range.mpr hk) (by simp)
      have hGH0 : eval (μ ^ k) (∏ i ∈ range k, (X - C (μ ^ i))) * eval (μ ^ k) H = 0 := by
        have h0 : eval (μ ^ k) (P - Q) = 0 := by rw [eval_sub, hP0, hQ0, sub_self]
        rwa [hH, eval_mul] at h0
      have hGne : eval (μ ^ k) (∏ i ∈ range k, (X - C (μ ^ i))) ≠ 0 := by
        rw [eval_prod]
        refine prod_ne_zero_iff.mpr fun i hi => ?_
        simp only [eval_sub, eval_X, eval_C]
        refine sub_ne_zero.mpr fun heq => ?_
        have hik : i < k := mem_range.mp hi
        exact (Nat.ne_of_lt hik) (hμ.pow_inj (lt_trans hik hk) hk heq.symm)
      have hHroot : IsRoot H (μ ^ k) := (mul_eq_zero.mp hGH0).resolve_left hGne
      obtain ⟨H', rfl⟩ := dvd_iff_isRoot.mpr hHroot
      refine ⟨H', ?_⟩
      rw [hH, prod_range_succ, mul_assoc]
  have hPm : P.Monic := by
    simpa only [P, C_1] using monic_X_pow_sub_C (1 : R) hN.ne'
  have hPdeg : P.natDegree = N := by
    simpa only [P, C_1] using natDegree_X_pow_sub_C (n := N) (r := (1 : R))
  have hQm : Q.Monic := monic_prod_of_monic _ _ fun i _ => monic_X_sub_C _
  have hQdeg : Q.natDegree = N := by
    rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, sum_const, card_range, smul_eq_mul, mul_one]
  suffices hsub : P - Q = 0 from sub_eq_zero.mp hsub
  by_contra hne
  have hge : N ≤ (P - Q).natDegree := by
    rw [← hQdeg]
    exact natDegree_le_of_dvd (hdvd N le_rfl) hne
  have hcoeff : ∀ m, N ≤ m → (P - Q).coeff m = 0 := by
    intro m hm
    rw [coeff_sub]
    rcases eq_or_lt_of_le hm with rfl | hlt
    · have hcP : P.coeff N = 1 := by rw [← hPdeg, ← leadingCoeff]; exact hPm
      have hcQ : Q.coeff N = 1 := by rw [← hQdeg, ← leadingCoeff]; exact hQm
      rw [hcP, hcQ, sub_self]
    · rw [coeff_eq_zero_of_natDegree_lt (hPdeg ▸ hlt),
        coeff_eq_zero_of_natDegree_lt (hQdeg ▸ hlt), sub_self]
  exact leadingCoeff_ne_zero.mpr hne (hcoeff _ hge)

/-- `∏_{k=1}^{n} (1 - μ^k) = n + 1` for a primitive `(n+1)`-th root of unity `μ`.
This is Mathlib's `IsPrimitiveRoot.prod_one_sub_pow_eq_order`, reproved constructively
without `KummerExtension` or `DecidableEq R`. -/
theorem prod_one_sub_pow {R : Type*} [CommRing R] [IsDomain R] {n : ℕ} {μ : R}
    (hμ : IsPrimitiveRoot μ (n + 1)) : ∏ k ∈ range n, (1 - μ ^ (k + 1)) = n + 1 := by
  have this : (X ^ (n + 1) - C 1 : R[X]) = ∏ i ∈ range (n + 1), (X - C (μ ^ i)) :=
    X_pow_sub_C_one_eq_prod_range n.succ_pos hμ
  rw [C_1, ← mul_geom_sum, prod_range_succ', pow_zero, mul_comm, eq_comm] at this
  replace this := mul_right_cancel₀ (Polynomial.X_sub_C_ne_zero 1) this
  apply_fun Polynomial.eval 1 at this
  simpa only [mul_one, map_pow, eval_prod, eval_sub, eval_X, eval_pow, eval_C, eval_geom_sum,
    one_pow, sum_const, card_range, nsmul_eq_mul, Nat.cast_add, Nat.cast_one] using this

end Cyclotomic

section Star

variable {F : Type*} [CommRing F] [StarRing F]

/-- The `q`-Pochhammer symbol `(q;q)_k = ∏_{j=1}^{k} (1 - q^j)`. -/
def qPoch (q : F) (k : ℕ) : F := ∏ j ∈ range k, (1 - q ^ (j + 1))

theorem star_qPoch (q : F) (k : ℕ) :
    star (qPoch q k) = ∏ j ∈ range k, (1 - star q ^ (j + 1)) := by
  simp [qPoch, star_prod, star_sub, star_pow]

/-- **The Hermitian-square form of the figure-eight Kashaev sum.** -/
theorem kashaev_eq_sum_hermitian {q : F} (hstar : star q * q = 1) (N : ℕ) :
    kashaevFigureEight (q + star q) N = ∑ k ∈ range N, star (qPoch q k) * qPoch q k := by
  unfold kashaevFigureEight
  refine sum_congr rfl fun k _ => ?_
  rw [star_qPoch, qPoch, ← prod_mul_distrib]
  refine prod_congr rfl fun j _ => ?_
  rw [mul_comm, kashaev_factor_of_mul_eq_one (by rw [mul_comm, hstar])]

variable [PartialOrder F] [StarOrderedRing F]

/-- In a star-ordered commutative ring each Kashaev term is a nonnegative certificate and
`⟨4₁⟩_N` dominates it. -/
theorem kashaev_ge_term {q : F} (hstar : star q * q = 1) {N k : ℕ} (hk : k < N) :
    star (qPoch q k) * qPoch q k ≤ kashaevFigureEight (q + star q) N := by
  rw [kashaev_eq_sum_hermitian hstar]
  exact single_le_sum (f := fun i => star (qPoch q i) * qPoch q i)
    (fun i _ => star_mul_self_nonneg _) (mem_range.2 hk)

theorem kashaev_nonneg {q : F} (hstar : star q * q = 1) (N : ℕ) :
    0 ≤ kashaevFigureEight (q + star q) N := by
  rw [kashaev_eq_sum_hermitian hstar]
  exact sum_nonneg fun i _ => star_mul_self_nonneg _

/-- **Per-`N` lower bound.** At a primitive `(n+1)`-th root of unity with
`star q * q = 1` and `n ≥ 1`: `⟨4₁⟩_{n+1} ≥ 1 + (n+1)²`. The two certificates
used are the `k = 0` term `1` and the `k = n` term `star(n+1)·(n+1)`. -/
theorem kashaev_ge_one_add_sq [IsDomain F] {n : ℕ} (hn : 1 ≤ n) {q : F} (hμ : IsPrimitiveRoot q (n + 1))
    (hstar : star q * q = 1) :
    1 + ((n : F) + 1) ^ 2 ≤ kashaevFigureEight (q + star q) (n + 1) := by
  rw [kashaev_eq_sum_hermitian hstar]
  have hsub : ({0, n} : Finset ℕ) ⊆ range (n + 1) := by
    intro x hx; simp only [mem_insert, mem_singleton] at hx; rcases hx with rfl | rfl <;> simp
  have hle := sum_le_sum_of_subset_of_nonneg (f := fun i => star (qPoch q i) * qPoch q i) hsub
    (fun i _ _ => star_mul_self_nonneg _)
  have h0n : (0 : ℕ) ∉ ({n} : Finset ℕ) := by simp; omega
  rw [sum_insert h0n, sum_singleton] at hle
  have htop : qPoch q n = (n : F) + 1 := prod_one_sub_pow hμ
  have h0 : qPoch q 0 = 1 := by simp [qPoch]
  simp only [htop, h0, star_one, star_add, star_natCast, one_mul] at hle
  simpa [pow_two] using hle

end Star

section Complex

open scoped ComplexOrder

/-- **Total positivity.** At every primitive `N`-th root of unity `ζ ∈ ℂ`
(every Galois conjugate of `e^{2πi/N}`), `⟨4₁⟩_N(ζ + ζ⁻¹) ≥ 1 + N²`. -/
theorem kashaev_complex_ge {n : ℕ} (hn : 1 ≤ n) {ζ : ℂ} (hμ : IsPrimitiveRoot ζ (n + 1)) :
    1 + ((n : ℂ) + 1) ^ 2 ≤ kashaevFigureEight (ζ + ζ⁻¹) (n + 1) := by
  have hnorm : ‖ζ‖ = 1 := hμ.norm'_eq_one (Nat.succ_ne_zero n)
  have hstar : star ζ = ζ⁻¹ := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, hnorm]; simp
  have hu : star ζ * ζ = 1 := by
    rw [hstar, inv_mul_cancel₀ (hμ.ne_zero (Nat.succ_ne_zero n))]
  simpa only [hstar] using kashaev_ge_one_add_sq hn hμ hu

end Complex

end QOU.Core.KashaevHermitianCertificate
