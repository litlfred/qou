import QOU.Core.QLiouville
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# QOU.Core.LiouvilleFunctionField — non-archimedean Liouville over `R[u]`, and its Frobenius boundary

Owner, 2026-12-04 (Carl, tnz1 thread: "Louisville over comm Ring R?"; the
card's remaining option "non-archimedean Liouville (𝔽_q(t))"). This is the
`u`-adic counterpart of `QOU.Core.LiouvilleGeneral`. The absolute value is
replaced by divisibility by `uᵐ`, and the archimedean rate is replaced by the
exponent `m`. No limit and no ℝ appear.

Let `R` be a domain, for example `𝔽_p`, `ℤ` or `ℚ`. Take the lacunary series
`x = Σ_k u^{e_k} ∈ R⟦u⟧` (`QOU.Core.QLiouville.exponentSeries`) and its stages
`xₙ = Σ_{k<n} u^{e_k} ∈ R[u]`.

* **Liouville over `R[u]`** (`lacunary_transcendental`). Suppose the gaps beat
  every linear rate: for all `d` and `D`, eventually `D + d·eₙ < eₙ₊₁`. Then `x` is
  transcendental over `R[u]`: a polynomial `A ∈ R[u][Y]` with `A(x) = 0` is zero.
  The proof is Liouville's argument written with divisibility.
  * `u^{e_{n}}` divides `A(xₙ₊₁) − A(x) = A(xₙ₊₁)` (`sub_dvd_eval_sub`).
  * `A(xₙ₊₁)` is a polynomial of degree at most `D + d·eₙ`.
  * A polynomial of degree below `m` that `uᵐ` divides is `0`.
  * So eventually every stage is a root of `A`. The stages are pairwise distinct,
    so `A` has infinitely many roots and `A = 0`.
  Factorial gaps `e_k = (k+1)!` qualify (`factorial_gaps`). This holds in every
  characteristic.
* **The boundary is sharp in characteristic `p`** (`frobenius_stage`). For
  `e_k = pᵏ`, the gap ratio is the constant `p`, and `x = Σ u^{pᵏ}` is
  *algebraic* of degree `p`: Mahler's example, `x^p − x + u = 0`. At the stages
  the identity is exact, `xₙ^p − xₙ + u = u^{pⁿ}`: the defect sits exactly at
  the Liouville bound `d·e_{n−1} = p·p^{n−1}`. So in characteristic `p` a linear
  gap ratio is not enough, and the hypothesis "eventually `D + d·eₙ < eₙ₊₁` for
  all `d`" cannot be weakened to one fixed `d`.
  This is also why Roth's theorem fails over `𝔽_p(t)` while Liouville holds.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LiouvilleFunctionField

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- The stages `xₙ = Σ_{k<n} u^{e_k}` in `R[u]`. -/
noncomputable def stage (e : ℕ → ℕ) (n : ℕ) : R[X] := ∑ k ∈ range n, X ^ e k

/-- The power series `x = Σ_k u^{e_k}`. -/
noncomputable abbrev lac (R : Type*) [CommRing R] (e : ℕ → ℕ) : PowerSeries R :=
  QOU.Core.QLiouville.exponentSeries e (fun _ => True)

/-- The coercion `R[u] → R⟦u⟧`. -/
noncomputable abbrev φ (R : Type*) [CommRing R] : R[X] →+* PowerSeries R :=
  Polynomial.coeToPowerSeries.ringHom

/-- A polynomial of degree below `m` that `uᵐ` divides in `R⟦u⟧` is zero. -/
theorem eq_zero_of_X_pow_dvd {P : R[X]} {m : ℕ} (hdeg : P.natDegree < m)
    (hdvd : (PowerSeries.X : PowerSeries R) ^ m ∣ (P : PowerSeries R)) : P = 0 := by
  ext i
  rw [coeff_zero]
  rcases lt_or_ge i m with h | h
  · have := PowerSeries.X_pow_dvd_iff.mp hdvd i h
    rwa [Polynomial.coeff_coe] at this
  · exact coeff_eq_zero_of_natDegree_lt (by omega)

/-- The tail `x − xₙ` is divisible by `u^{eₙ}`. -/
theorem X_pow_dvd_sub {e : ℕ → ℕ} (he : StrictMono e) (n : ℕ) :
    (PowerSeries.X : PowerSeries R) ^ e n ∣ lac R e - φ R (stage e n) := by
  classical
  refine PowerSeries.X_pow_dvd_iff.mpr fun m hm => ?_
  rw [map_sub, QOU.Core.QLiouville.coeff_exponentSeries, Polynomial.coeToPowerSeries.ringHom_apply,
    Polynomial.coeff_coe, stage, finset_sum_coeff]
  simp only [coeff_X_pow]
  by_cases hex : ∃ k, True ∧ e k = m
  · obtain ⟨k, -, rfl⟩ := hex
    have hk : k < n := he.lt_iff_lt.mp hm
    rw [if_pos ⟨k, trivial, rfl⟩, Finset.sum_eq_single k]
    · simp
    · intro b _ hb; rw [if_neg]; exact fun h => hb (he.injective h.symm)
    · intro hk'; exact absurd (mem_range.mpr hk) hk'
  · rw [if_neg hex, Finset.sum_eq_zero, sub_zero]
    intro b _; rw [if_neg]; exact fun h => hex ⟨b, trivial, h.symm⟩

theorem natDegree_stage_le {e : ℕ → ℕ} (he : StrictMono e) (n : ℕ) :
    (stage (R := R) e (n + 1)).natDegree ≤ e n := by
  refine natDegree_sum_le_of_forall_le _ _ fun k hk => ?_
  exact (natDegree_X_pow_le _).trans (he.monotone (by simpa [Nat.lt_succ_iff] using hk))

/-- `natDegree (A(y)) ≤ D(A) + deg_Y A · natDegree y`, with `D(A) = Σ_i natDegree (coeff A i)`. -/
noncomputable def coeffDeg (A : R[X][X]) : ℕ := ∑ i ∈ range (A.natDegree + 1), (A.coeff i).natDegree

theorem natDegree_eval_le (A : R[X][X]) (y : R[X]) :
    (A.eval y).natDegree ≤ coeffDeg A + A.natDegree * y.natDegree := by
  rw [eval_eq_sum_range]
  refine natDegree_sum_le_of_forall_le _ _ fun i hi => ?_
  have hi' : i ≤ A.natDegree := Nat.lt_succ_iff.mp (mem_range.mp hi)
  have h1 : (A.coeff i).natDegree ≤ coeffDeg A :=
    Finset.single_le_sum (f := fun i => (A.coeff i).natDegree) (fun _ _ => Nat.zero_le _) hi
  refine (natDegree_mul_le).trans ?_
  have h2 : (y ^ i).natDegree ≤ A.natDegree * y.natDegree :=
    (natDegree_pow_le).trans (Nat.mul_le_mul_right _ hi')
  omega

/-- The stages are pairwise distinct. -/
theorem stage_injective [Nontrivial R] {e : ℕ → ℕ} (he : StrictMono e) :
    Function.Injective fun n => stage (R := R) e (n + 1) := by
  intro a b hab
  have key : ∀ m n, (stage (R := R) e (n + 1)).coeff (e m) = if m ≤ n then 1 else 0 := by
    intro m n
    rw [stage, finset_sum_coeff]
    simp only [coeff_X_pow]
    split_ifs with h
    · rw [Finset.sum_eq_single m]
      · simp
      · intro b _ hb; rw [if_neg]; exact fun h' => hb (he.injective h'.symm)
      · intro hm; exact absurd (mem_range.mpr (by omega)) hm
    · refine Finset.sum_eq_zero fun k hk => ?_
      rw [if_neg]
      intro h'
      have := he.injective h'
      subst this
      have := mem_range.mp hk
      omega
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := congrArg (fun P => Polynomial.coeff P (e b)) hab
    simp only [key, if_pos le_rfl, if_neg (by omega : ¬ b ≤ a)] at this
    exact zero_ne_one this
  · have := congrArg (fun P => Polynomial.coeff P (e a)) hab
    simp only [key, if_pos le_rfl, if_neg (by omega : ¬ a ≤ b)] at this
    exact one_ne_zero this

/-- **Non-archimedean Liouville over `R[u]`.** If the gaps of `e` beat every
linear rate, the lacunary series `Σ u^{e_k}` is transcendental over `R[u]`: every
`A ∈ R[u][Y]` vanishing at it is zero. -/
theorem lacunary_transcendental [IsDomain R] {e : ℕ → ℕ} (he : StrictMono e)
    (hgap : ∀ d D : ℕ, ∃ N, ∀ n, N ≤ n → D + d * e n < e (n + 1))
    (A : R[X][X]) (hA : (A.map (φ R)).eval (lac R e) = 0) : A = 0 := by
  obtain ⟨N, hN⟩ := hgap A.natDegree (coeffDeg A)
  have hzero : ∀ n, N ≤ n → A.eval (stage e (n + 1)) = 0 := by
    intro n hn
    refine eq_zero_of_X_pow_dvd (m := e (n + 1)) ?_ ?_
    · calc (A.eval (stage e (n + 1))).natDegree
          ≤ coeffDeg A + A.natDegree * (stage (R := R) e (n + 1)).natDegree :=
            natDegree_eval_le A _
        _ ≤ coeffDeg A + A.natDegree * e n :=
            Nat.add_le_add_left (Nat.mul_le_mul_left _ (natDegree_stage_le he n)) _
        _ < e (n + 1) := hN n hn
    · have h1 : ((A.eval (stage e (n + 1)) : R[X]) : PowerSeries R)
          = (A.map (φ R)).eval (φ R (stage e (n + 1))) := by
        rw [eval_map, eval₂_hom]; rfl
      have h2 := sub_dvd_eval_sub (φ R (stage e (n + 1))) (lac R e) (A.map (φ R))
      rw [hA, sub_zero, ← h1] at h2
      refine dvd_trans ?_ h2
      rw [← dvd_neg, neg_sub]
      exact X_pow_dvd_sub he (n + 1)
  refine eq_zero_of_infinite_isRoot A ?_
  have hinj := stage_injective (R := R) he
  have : (fun n => stage (R := R) e (n + 1)) '' Set.Ici N ⊆ {x | IsRoot A x} := by
    rintro _ ⟨n, hn, rfl⟩
    exact hzero n hn
  exact Set.Infinite.mono this ((Set.infinite_of_not_bddAbove (not_bddAbove_Ici N)).image hinj.injOn)

/-- Factorial gaps `e_k = (k+1)!` beat every linear rate. -/
theorem factorial_gaps (d D : ℕ) : ∃ N, ∀ n, N ≤ n → D + d * (n + 1).factorial < (n + 2).factorial := by
  refine ⟨D + d, fun n hn => ?_⟩
  have hf : 1 ≤ (n + 1).factorial := Nat.one_le_iff_ne_zero.mpr (Nat.factorial_ne_zero _)
  rw [Nat.factorial_succ (n + 1)]
  nlinarith

/-- **The function-field Liouville number.** `Σ_k u^{(k+1)!}` is transcendental
over `R[u]` for every domain `R`, in every characteristic. -/
theorem factorial_series_transcendental [IsDomain R] (A : R[X][X])
    (hA : (A.map (φ R)).eval (lac R fun k => (k + 1).factorial) = 0) : A = 0 :=
  lacunary_transcendental (strictMono_nat_of_lt_succ fun n => (Nat.factorial_lt (Nat.succ_pos n)).mpr
    (Nat.lt_succ_self _)) factorial_gaps A hA

/-- **The Frobenius boundary (Mahler's example).** In characteristic `p` the
stages of `Σ u^{pᵏ}` satisfy `xₙ^p − xₙ + u = u^{pⁿ}` exactly; so `x^p − x + u = 0`
and `x` is algebraic of degree `p`, although its gaps grow by the ratio `p`. -/
theorem frobenius_stage (p : ℕ) [Fact p.Prime] [CharP R p] (n : ℕ) :
    stage (R := R) (fun k => p ^ k) (n + 1) ^ p - stage (fun k => p ^ k) (n + 1) + X
      = X ^ p ^ (n + 1) := by
  rw [stage, sum_pow_char]
  simp_rw [← pow_mul, ← pow_succ]
  rw [Finset.sum_range_succ (fun k => (X : R[X]) ^ p ^ (k + 1)),
    Finset.sum_range_succ' (fun k => (X : R[X]) ^ p ^ k), pow_zero, pow_one]
  ring

end QOU.Core.LiouvilleFunctionField
