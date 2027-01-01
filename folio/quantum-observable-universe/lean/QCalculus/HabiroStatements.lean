import QCalculus.HabiroBarInvolution
import QCalculus.HabiroOhtsukiExpansion

/-!
# The bar involution and the expansion at `q = 1`, in one statement each

`habiro_bar_involution` states every item of the page `habiro-bar-involution` and
`habiro_ohtsuki_expansion` every item of `habiro-ohtsuki-expansion`, over a commutative ring.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QCalculus.HabiroSeries

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- **The bar involution.** It substitutes at every level the inverse of `q`, exchanges `q` and `q⁻¹`
and is its own inverse. `(b;b)_n = (-1)^n b^{n(n+1)/2} (a;a)_n` if `a b = 1`, so the bar of a
cyclotomic series is a cyclotomic series. It fixes the series of the figure eight and sends that of
the trefoil to its mirror. -/
theorem habiro_bar_involution :
    ((∀ (N : ℕ) (p : R[X]), barLevel N (Ideal.Quotient.mk (level R N) p) =
        aeval ((qInv : Habiro R) : ∀ N, R[X] ⧸ level R N) p N) ∧
      (∀ (x : Habiro R) (N : ℕ), ((bar x : Habiro R) : ∀ N, R[X] ⧸ level R N) N =
        barLevel N ((x : ∀ N, R[X] ⧸ level R N) N)) ∧
      (q : Habiro R) * qInv = 1 ∧
      bar (q : Habiro R) = qInv ∧ bar (qInv : Habiro R) = q ∧ (∀ x : Habiro R, bar (bar x) = x) ∧
      Function.Bijective (bar : Habiro R →+* Habiro R)) ∧
    ((∀ {A : Type*} [CommRing A] {a b : A}, a * b = 1 → ∀ n : ℕ,
        poch b n = (-1) ^ n * b ^ (n * (n + 1) / 2) * poch a n) ∧
      (∀ a : ℕ → Habiro R, bar (series a) =
        series fun n => bar (a n) * ((-1) ^ n * qInv ^ (n * (n + 1) / 2))) ∧
      ∀ (a : ℕ → Habiro R) (n : ℕ),
        bar (a n) * ((-1) ^ n * qInv ^ (n * (n + 1) / 2)) * poch q n = bar (a n) * poch qInv n) ∧
    (bar (figureEight : Habiro R) = figureEight ∧
      bar (trefoil : Habiro R) = series fun n => (-1) ^ n * qInv ^ (n * (n + 1) / 2)) := by
  refine ⟨⟨fun N p => ?_, bar_apply, q_mul_qInv, bar_q, bar_qInv, bar_bar,
    Function.bijective_iff_has_inverse.2 ⟨bar, bar_bar, bar_bar⟩⟩,
    ⟨fun h n => poch_of_mul_eq_one h n, bar_series, fun a n => ?_⟩, bar_figureEight, bar_trefoil⟩
  · rw [barLevel_mk]
    exact aeval_algHom_apply (Pi.evalAlgHom R (fun N => R[X] ⧸ level R N) N)
      ((qInv : Habiro R) : ∀ N, R[X] ⧸ level R N) p
  · exact (mul_assoc (G := Habiro R) _ _ _).trans
      (congrArg (bar (a n) * ·) (poch_of_mul_eq_one q_mul_qInv n).symm)

/-- **The expansion at `q = 1`.** `h^N` divides `(q;q)_N` at `q = 1 + h`, so the substitution is a
ring homomorphism, it acts on a cyclotomic series term by term, and the values at level two are
`1 - h` for `q⁻¹` and the trefoil series and `1` for the series of the figure eight. If `R` is not
the zero ring, then `h` is not zero at level two. -/
theorem habiro_ohtsuki_expansion :
    ((∀ N : ℕ, shiftOne (qPoch R N) = ∏ k ∈ range N, (1 - (1 + X) ^ (k + 1))) ∧
      (∀ N : ℕ, (X : R[X]) ^ N ∣ shiftOne (qPoch R N)) ∧
      (∀ (p : R[X]) (N : ℕ), ((ohtsuki (ofPoly p) : Ohtsuki R) : ∀ N, R[X] ⧸ hLevel R N) N =
        Ideal.Quotient.mk (hLevel R N) (p.comp (X + 1))) ∧
      ∀ N : ℕ, ((ohtsuki q : Ohtsuki R) : ∀ N, R[X] ⧸ hLevel R N) N =
        Ideal.Quotient.mk (hLevel R N) (1 + X)) ∧
    (∀ (a : ℕ → Habiro R) (N : ℕ),
      ((ohtsuki (series a) : Ohtsuki R) : ∀ N, R[X] ⧸ hLevel R N) N =
        ∑ n ∈ range N, ((ohtsuki (a n) : Ohtsuki R) : ∀ N, R[X] ⧸ hLevel R N) N *
          Ideal.Quotient.mk (hLevel R N) (shiftOne (qPoch R n))) ∧
    (((ohtsuki qInv : Ohtsuki R) : ∀ N, R[X] ⧸ hLevel R N) 2 = Ideal.Quotient.mk (hLevel R 2) (1 - X) ∧
      ((ohtsuki trefoil : Ohtsuki R) : ∀ N, R[X] ⧸ hLevel R N) 2 = Ideal.Quotient.mk (hLevel R 2) (1 - X) ∧
      ((ohtsuki figureEight : Ohtsuki R) : ∀ N, R[X] ⧸ hLevel R N) 2 = 1 ∧
      (Nontrivial R → Ideal.Quotient.mk (hLevel R 2) (X : R[X]) ≠ 0)) := by
  refine ⟨⟨fun N => ?_, x_pow_dvd_qPoch_comp, ohtsuki_ofPoly, fun N => ?_⟩, ohtsuki_series_apply,
    ohtsuki_qInv_two, ohtsuki_trefoil_two, ohtsuki_figureEight_two, fun _ h => ?_⟩
  · simp [qPoch, shiftOne_apply, add_comm]
  · rw [ohtsuki_q, add_comm]
  · have h1 := Ideal.mem_span_singleton.1 (Ideal.Quotient.eq_zero_iff_mem.1 h)
    have h2 := (X_pow_dvd_iff.1 h1) 1 (by norm_num)
    simp at h2

end QCalculus.HabiroSeries
