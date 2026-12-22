import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# A normalised invariant state on `End(V)` is the trace over the dimension

N-table pass against the Haar results (thread "Solve global inverse problem on
aether filtrations"). Row N18 absorbs former N15: the electroweak trace has the
scale `1/dim V₁`, which the register records as a premise. This file proves that
the scale is forced once the functional on `End(V)` is

* invariant under the (undeformed) adjoint action, `φ (A B − B A) = 0`, and
* normalised, `φ 1 = 1`:

then `dim V · φ = trace` (`card_mul_phi_eq_trace`). What stays a choice is which
invariance is meant: under the quantum adjoint action the invariant functional is
the quantum trace, with scale `1/dim_q V` instead; that version is not
formalised here.

The statements are ring-first. `End(V)` for `V` free of rank `n` over a
commutative ring `K` is an `K`-algebra `E` with a full system of `n × n` matrix
units `e i j` (`e i j * e k l = δ_{jk} e i l`, `Σᵢ e i i = 1`); the elementary
matrices of `n × n` matrices over `K` are one such system. An element is given
by its coefficient array `c : n → n → K`, as `Σᵢⱼ c i j • e i j`, and its trace
is `Σᵢ c i i`. The functional `φ : E → K` is additive and `K`-homogeneous.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

variable {K E n : Type*} [CommRing K] [Ring E] [Algebra K E] [Fintype n] [DecidableEq n]

omit [Algebra K E] [Fintype n] in
/-- Off-diagonal matrix units are killed by a tracial additive functional. -/
theorem phi_single_off (e : n → n → E)
    (he : ∀ i j k l, e i j * e k l = if j = k then e i l else 0)
    (φ : E → K) (hadd : ∀ x y, φ (x + y) = φ x + φ y)
    (hc : ∀ A B, φ (A * B) = φ (B * A))
    {i j : n} (h : i ≠ j) : φ (e i j) = 0 := by
  have h0 : φ 0 = 0 := by
    have := hadd 0 0; rw [add_zero] at this; exact left_eq_add.mp this
  have e1 : e i j = e i i * e i j := by rw [he, if_pos rfl]
  have e2 : e i j * e i i = 0 := by rw [he, if_neg h.symm]
  rw [e1, hc, e2, h0]

omit [CommRing K] [Algebra K E] [Fintype n] in
/-- All diagonal matrix units have the same value under a tracial functional. -/
theorem phi_single_diag (e : n → n → E)
    (he : ∀ i j k l, e i j * e k l = if j = k then e i l else 0)
    (φ : E → K) (hc : ∀ A B, φ (A * B) = φ (B * A))
    (i j : n) : φ (e i i) = φ (e j j) := by
  have e1 : e i i = e i j * e j i := by rw [he, if_pos rfl]
  have e2 : e j j = e j i * e i j := by rw [he, if_pos rfl]
  rw [e1, hc, ← e2]

/-- **A tracial functional is a multiple of the trace of the coefficient array.** -/
theorem phi_eq_smul_trace (e : n → n → E)
    (he : ∀ i j k l, e i j * e k l = if j = k then e i l else 0)
    (φ : E → K) (hadd : ∀ x y, φ (x + y) = φ x + φ y)
    (hsmul : ∀ (r : K) x, φ (r • x) = r * φ x)
    (hc : ∀ A B, φ (A * B) = φ (B * A))
    (i₀ : n) (c : n → n → K) :
    φ (∑ i, ∑ j, c i j • e i j) = φ (e i₀ i₀) * ∑ i, c i i := by
  have h0 : φ 0 = 0 := by
    have := hadd 0 0; rw [add_zero] at this; exact left_eq_add.mp this
  have hsum : ∀ (s : Finset n) (f : n → E), φ (∑ x ∈ s, f x) = ∑ x ∈ s, φ (f x) := by
    intro s f
    induction s using Finset.cons_induction with
    | empty => simpa using h0
    | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, hadd, ih]
  have h : ∀ i j, φ (c i j • e i j) = if i = j then c i j * φ (e i₀ i₀) else 0 := by
    intro i j
    rw [hsmul]
    split_ifs with hij
    · subst hij; rw [phi_single_diag e he φ hc i i₀]
    · rw [phi_single_off e he φ hadd hc hij, mul_zero]
  simp only [hsum, h, Finset.sum_ite_eq, Finset.mem_univ, if_true, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

/-- **A normalised tracial functional on `End(V)` is the trace divided by `dim V`.**
For a full system of `n × n` matrix units in `E` and an additive, homogeneous,
tracial `φ` with `φ 1 = 1`: `n · φ(Σ c i j • e i j) = Σᵢ c i i`. -/
theorem card_mul_phi_eq_trace (e : n → n → E)
    (he : ∀ i j k l, e i j * e k l = if j = k then e i l else 0)
    (he1 : ∑ i, e i i = 1)
    (φ : E → K) (hadd : ∀ x y, φ (x + y) = φ x + φ y)
    (hsmul : ∀ (r : K) x, φ (r • x) = r * φ x)
    (hc : ∀ A B, φ (A * B) = φ (B * A))
    (hnorm : φ 1 = 1) (i₀ : n) (c : n → n → K) :
    (Fintype.card n : K) * φ (∑ i, ∑ j, c i j • e i j) = ∑ i, c i i := by
  -- `1 = Σᵢ e i i` is the element with coefficient array the identity.
  have hone : (1 : E) = ∑ i, ∑ j, (if i = j then (1 : K) else 0) • e i j := by
    rw [← he1]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_eq_single i (fun j _ hj => by rw [if_neg (Ne.symm hj), zero_smul])
      (fun h => absurd (Finset.mem_univ i) h), if_pos rfl, one_smul]
  have h1 := phi_eq_smul_trace e he φ hadd hsmul hc i₀ fun i j => if i = j then (1 : K) else 0
  rw [← hone, hnorm] at h1
  simp only [if_true, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at h1
  rw [phi_eq_smul_trace e he φ hadd hsmul hc i₀ c, ← mul_assoc, mul_comm (Fintype.card n : K),
    ← h1, one_mul]

end QOU.VariationalBicomplex
