/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusLeadingTerm
import HeckeTemperleyLieb.SeminormalInequivalence

set_option autoImplicit false

/-!
# The eigenvalues of the meridian maps are different for different pairs of partitions

`ev N m lam mu` is the part of the eigenvalue `contentValue` that depends on the partitions, for `v = s ^ (2 m)`,
multiplied by a power of `s`. For large `m` its coefficients count the cells of each content in `mu` and in
`lam`, so it determines the pair.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, Theorem 3.4
-/

namespace QOU.OrientedSkein.AnnulusRow

open Finset _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl

variable {k : Type*} [CommRing k]

variable (k) in
/-- the power series whose coefficients count the cells of each content -/
noncomputable def ev (N m : ℕ) (lam mu : YoungDiagram) : PowerSeries k :=
  ∑ c ∈ lam.cells, PowerSeries.X ^ (2 * N + 2 * ((c.2 : ℤ) - c.1)).toNat -
    ∑ c ∈ mu.cells, PowerSeries.X ^ (4 * m + 2 * N - 2 * ((c.2 : ℤ) - c.1)).toNat

/-- the contents of the cells are at most `N` -/
def Bounded (N : ℕ) (lam : YoungDiagram) : Prop := ∀ c ∈ lam.cells, |(c.2 : ℤ) - c.1| ≤ N

theorem coeff_sum (lam : YoungDiagram) (f : ℕ × ℕ → ℕ) (n : ℕ) :
    PowerSeries.coeff n (∑ c ∈ lam.cells, (PowerSeries.X : PowerSeries k) ^ f c) =
      ((lam.cells.filter fun c => f c = n).card : k) := by
  rw [map_sum, card_filter, Nat.cast_sum]
  refine sum_congr rfl fun c _ => ?_
  rw [PowerSeries.coeff_X_pow]
  by_cases h : f c = n
  · simp [h]
  · simp [h, Ne.symm h]

theorem ev_injective [CharZero k] {N m : ℕ} (hm : N < m) {lam mu lam' mu' : YoungDiagram}
    (h1 : Bounded N lam) (h2 : Bounded N mu) (h3 : Bounded N lam') (h4 : Bounded N mu')
    (h : ev k N m lam mu = ev k N m lam' mu') : lam = lam' ∧ mu = mu' := by
  have out : ∀ {x : YoungDiagram}, Bounded N x → ∀ d : ℤ, (N : ℤ) < |d| → (diagOf x d).card = 0 :=
    fun hx d hd => card_eq_zero.2 (filter_eq_empty_iff.2 fun c hc e => by
      have := hx c hc; rw [show (c.2 : ℤ) - c.1 = d from e] at this; omega)
  have low : ∀ {x y : YoungDiagram}, Bounded N x → Bounded N y → ∀ d : ℤ, |d| ≤ N →
      PowerSeries.coeff (2 * N + 2 * d).toNat (ev k N m x y) = ((diagOf x d).card : k) := by
    intro x y hx hy d hd
    have := abs_le.1 hd
    rw [ev, map_sub, coeff_sum, coeff_sum, filter_false_of_mem (s := y.cells), card_empty, Nat.cast_zero, sub_zero]
    · congr 2
      refine filter_congr fun c hc => ?_
      have := abs_le.1 (hx c hc)
      simp only [cellContent]; omega
    · intro c hc
      have := abs_le.1 (hy c hc); omega
  have high : ∀ {x y : YoungDiagram}, Bounded N x → Bounded N y → ∀ d : ℤ, |d| ≤ N →
      PowerSeries.coeff (4 * m + 2 * N - 2 * d).toNat (ev k N m x y) = -((diagOf y d).card : k) := by
    intro x y hx hy d hd
    have := abs_le.1 hd
    rw [ev, map_sub, coeff_sum, coeff_sum, filter_false_of_mem (s := x.cells), card_empty, Nat.cast_zero, zero_sub]
    · congr 3
      refine filter_congr fun c hc => ?_
      have := abs_le.1 (hy c hc)
      simp only [cellContent]; omega
    · intro c hc
      have := abs_le.1 (hx c hc); omega
  refine ⟨youngDiagram_eq_of_contentCount_eq fun d => ?_, youngDiagram_eq_of_contentCount_eq fun d => ?_⟩
  · rcases le_or_gt |d| (N : ℤ) with hd | hd
    · have := low h1 h2 d hd
      rw [h, low h3 h4 d hd] at this
      exact_mod_cast this.symm
    · rw [out h1 d hd, out h3 d hd]
  · rcases le_or_gt |d| (N : ℤ) with hd | hd
    · have := high h1 h2 d hd
      rw [h, high h3 h4 d hd] at this
      exact_mod_cast (neg_injective this).symm
    · rw [out h2 d hd, out h4 d hd]

end QOU.OrientedSkein.AnnulusRow
