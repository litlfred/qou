import QOU.Observations.PolynomialEval
import Mathlib.Algebra.Polynomial.Derivative

/-!
# The standard part of difference quotients and of rational functions

`K` is an ordered field that contains `ℝ` and an infinite element, for example Conway's surreal numbers.

* `difference_quotient_every_item`: for a real polynomial `p`, a real `r` and an infinitesimal `h ≠ 0`, the quotient `(p(r + h) - p(r))/h`
  is finite and its standard part is `p'(r)`. The Jackson derivative of `p` at `r ≠ 0`, with `q = 1 + ε`, is the case `h = ε r`. If the
  real polynomial `s` has `s(r) ≠ 0` then `p(r + h)/s(r + h)` is finite and its standard part is `p(r)/s(r)`.

*Proof.* The quotient `D(p)` is additive in `p`, and `D(X p) = (r + h) D(p) + p(r)`. The standard part is a ring
homomorphism on the finite
elements, and `p'` satisfies the same rule. An element with nonzero standard part `t` is larger than `|t|/2` in absolute value, so its
inverse is finite. ∎

-- Ref: [robinson1966] Ch. 3; [alling1987] Ch. 4.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

open SurrealField Polynomial

universe u

variable {K : Type u} [SurrealBase K]

theorem polySurrealEval_finite (p : ℝ[X]) (r : ℝ) {h : K} (hh : IsInfinitesimal h) :
    IsFinite (polySurrealEval p (ofReal (K := K) r + h)) := by
  have k := (polySurrealEval_witness_at (K := K) p r hh).isFinite.add (ofReal_isFinite (K := K) (p.eval r))
  rwa [sub_add_cancel] at k

theorem difference_quotient (p : ℝ[X]) (r : ℝ) {h : K} (hh : IsInfinitesimal h) (h0 : h ≠ 0) :
    IsFinite ((polySurrealEval p (ofReal (K := K) r + h) - polySurrealEval p (ofReal (K := K) r)) / h) ∧
      standardPart ((polySurrealEval p (ofReal (K := K) r + h) - polySurrealEval p (ofReal (K := K) r)) / h) = p.derivative.eval r := by
  induction p using Polynomial.induction_on with
  | C a =>
    simp only [polySurrealEval, eval₂_C, sub_self, zero_div, derivative_C, eval_zero]
    exact ⟨zero_isFinite, standardPart_zero⟩
  | add p s hp hs =>
    have e : ∀ x : K, polySurrealEval (p + s) x = polySurrealEval p x + polySurrealEval s x := fun x => eval₂_add _ _
    rw [e, e, add_sub_add_comm, add_div, derivative_add, eval_add, standardPart_add hp.1 hs.1, hp.2, hs.2]
    exact ⟨hp.1.add hs.1, rfl⟩
  | monomial n a ih =>
    rw [pow_succ, ← mul_assoc]
    generalize (C a * X ^ n : ℝ[X]) = p at ih ⊢
    have e : ∀ x : K, polySurrealEval (p * X) x = polySurrealEval p x * x := fun x => by
      rw [polySurrealEval, eval₂_mul_X]; rfl
    have k : (polySurrealEval (p * X) (ofReal (K := K) r + h) - polySurrealEval (p * X) (ofReal (K := K) r)) / h =
        (polySurrealEval p (ofReal (K := K) r + h) - polySurrealEval p (ofReal (K := K) r)) / h * (ofReal (K := K) r + h) + polySurrealEval p (ofReal (K := K) r) := by
      rw [e, e, div_mul_eq_mul_div, div_add' _ _ _ h0]; congr 1; ring
    have f1 : IsFinite (ofReal (K := K) r + h : K) := (ofReal_isFinite r).add hh.isFinite
    have f2 : IsFinite (polySurrealEval p (ofReal (K := K) r) : K) := by rw [polySurrealEval_ofReal]; exact ofReal_isFinite _
    rw [k]
    refine ⟨(ih.1.mul f1).add f2, ?_⟩
    rw [standardPart_add (ih.1.mul f1) f2, standardPart_mul ih.1 f1, ih.2, standardPart_add (ofReal_isFinite r) hh.isFinite,
      standardPart_of_infinitesimal hh, polySurrealEval_ofReal, standardPart_ofReal, standardPart_ofReal, derivative_mul,
      derivative_X, mul_one, eval_add, eval_mul, eval_X, add_zero]

/-- The inverse of a finite element with nonzero standard part is finite. -/
theorem inv_finite {x : K} (hx : IsFinite x) (h0 : standardPart x ≠ 0) : IsFinite x⁻¹ := by
  have ht : 0 < |standardPart x| := abs_pos.2 h0
  have h1 := standardPart_spec hx (|standardPart x| / 2) (by linarith)
  have h2 : (ofReal (K := K) (|standardPart x| / 2) : K) < |x| := by
    have e : (ofReal (K := K) (|standardPart x|) : K) = ofReal (K := K) (|standardPart x| / 2) + ofReal (K := K) (|standardPart x| / 2) := by
      rw [← map_add, add_halves]
    have := abs_sub_abs_le_abs_sub (ofReal (K := K) (standardPart x) : K) x
    rw [abs_sub_comm, ofReal_abs, e] at this
    linarith
  have h3 : (0 : K) < ofReal (K := K) (|standardPart x| / 2) := by
    rw [← map_zero (ofReal (K := K))]; exact ofReal_strictMono (by linarith)
  obtain ⟨n, hn⟩ := ofReal_isFinite (K := K) (|standardPart x| / 2)⁻¹
  refine ⟨n, ?_⟩
  rw [abs_inv]
  refine ((inv_le_inv₀ (h3.trans h2) h3).2 h2.le).trans (le_trans ?_ hn)
  rw [← map_inv₀]; exact le_abs_self _

/-- **The standard part of difference quotients and of rational functions**, every item. -/
theorem difference_quotient_every_item (p : ℝ[X]) (r : ℝ) :
    -- the difference quotient
    (∀ h : K, IsInfinitesimal h → h ≠ 0 →
      IsFinite ((polySurrealEval p (ofReal (K := K) r + h) - polySurrealEval p (ofReal (K := K) r)) / h) ∧
      standardPart ((polySurrealEval p (ofReal (K := K) r + h) - polySurrealEval p (ofReal (K := K) r)) / h) = p.derivative.eval r) ∧
    -- the Jackson derivative at `q = 1 + ε`
    (r ≠ 0 → ∀ ε : K, IsInfinitesimal ε → ε ≠ 0 → ∀ q : K, q = 1 + ε →
      IsFinite ((polySurrealEval p (q * ofReal (K := K) r) - polySurrealEval p (ofReal (K := K) r)) / ((q - 1) * ofReal (K := K) r)) ∧
      standardPart ((polySurrealEval p (q * ofReal (K := K) r) - polySurrealEval p (ofReal (K := K) r)) / ((q - 1) * ofReal (K := K) r)) = p.derivative.eval r) ∧
    -- rational functions that are regular at `r`
    ∀ s : ℝ[X], s.eval r ≠ 0 → ∀ h : K, IsInfinitesimal h → polySurrealEval s (ofReal (K := K) r + h) ≠ 0 ∧
      IsFinite (polySurrealEval p (ofReal (K := K) r + h) / polySurrealEval s (ofReal (K := K) r + h)) ∧
      standardPart (polySurrealEval p (ofReal (K := K) r + h) / polySurrealEval s (ofReal (K := K) r + h)) = p.eval r / s.eval r := by
  refine ⟨fun h => difference_quotient p r, fun hr ε hε ε0 q hq => ?_, fun s hs h hh => ?_⟩
  · have r0 : (ofReal (K := K) r : K) ≠ 0 := (_root_.map_ne_zero _).2 hr
    have k := difference_quotient p r (h := ε * ofReal (K := K) r) (hε.mul_finite (ofReal_isFinite r)) (mul_ne_zero ε0 r0)
    rw [hq, add_sub_cancel_left, add_mul, one_mul]
    exact k
  · have fp := polySurrealEval_finite p r hh
    have fs := polySurrealEval_finite s r hh
    have es := standardPart_polySurrealEval s r hh
    have n0 : polySurrealEval s (ofReal (K := K) r + h) ≠ 0 := fun h => hs (by rw [← es, h, standardPart_zero])
    have fi := inv_finite fs (es ▸ hs)
    have k := standardPart_mul fi fs
    rw [inv_mul_cancel₀ n0, standardPart_one, es] at k
    rw [div_eq_mul_inv, div_eq_mul_inv]
    refine ⟨n0, fp.mul fi, ?_⟩
    rw [standardPart_mul fp fi, standardPart_polySurrealEval p r hh, eq_inv_of_mul_eq_one_left k.symm]

end QOU.AppendixSurreals
