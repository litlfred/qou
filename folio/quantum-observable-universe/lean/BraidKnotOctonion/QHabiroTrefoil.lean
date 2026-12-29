import BraidKnotOctonion.QHabiroTorusKnot

/-!
# The Kontsevich-Zagier element and the trefoil knot

The element `Σ_n (q;q)_n` of the Habiro ring has, up to the factor `q`, the values of the coloured
Jones polynomials of the trefoil knot `T(2,3)` at all roots of unity (`zagierElement_values`), over
any commutative ring.

-- Ref: [zagier2001strange] D. Zagier, *Vassiliev invariants and a strange identity related to the
Dedekind
-- eta-function*, Topology 40 (2001), 945-960.
-/

set_option autoImplicit false

open Finset LaurentPolynomial MathlibExt.TorusJones

namespace QOU.BraidKnot.QHabiro

/-- The Kontsevich-Zagier element `Σ_n (q;q)_n` of the Habiro ring. -/
noncomputable def zagierElement : Habiro :=
  ⟨fun N => Ideal.Quotient.mk _ (∑ n ∈ range N, qPoch n), fun N M h => by
    rw [bond, Ideal.Quotient.factor_mk, Ideal.Quotient.mk_eq_mk_iff_sub_mem,
      Ideal.mem_span_singleton, ← sum_range_add_sum_Ico _ h, add_sub_cancel_left]
    exact dvd_sum fun i hi => qPoch_dvd_of_le (mem_Ico.1 hi).1⟩

/-- The product `Π_{k=1}^n (1 - a q^k)` with `a = q^{-N}`. -/
noncomputable def poc (N : ℤ) (n : ℕ) : ℤ[T;T⁻¹] := ∏ k ∈ range n, (1 - T (k + 1 - N))

theorem poc_succ (N : ℤ) (n : ℕ) : poc N (n + 1) = poc N n * (1 - T (n + 1 - N)) :=
  prod_range_succ _ _

theorem poc_shift (N : ℤ) (n : ℕ) :
    poc N (n + 1) = (1 - T (-(N - 1))) * poc (N - 1) n := by
  rw [poc, prod_range_succ', mul_comm, poc]
  congr 1
  · congr 2; push_cast; ring
  · refine prod_congr rfl fun k _ => ?_
    congr 2; push_cast; ring

theorem poc_self (N : ℕ) : poc (N + 1 : ℕ) (N + 1) = 0 := by
  rw [poc_succ]; push_cast; simp

/-- The sum `Σ_n a^n (a;q)_{n+1}` with `a = q^{-N}`. -/
noncomputable def zagS (N L : ℕ) : ℤ[T;T⁻¹] :=
  ∑ n ∈ range L, T (-(n * N : ℤ)) * ((1 - T (-(N : ℤ))) * poc N n)

/-- Zagier's functional equation `S(a) = 1 - q a² - q² a³ S(aq)`, for the finite sums. -/
theorem zagS_succ (N : ℕ) : zagS (N + 1) (N + 1) =
    1 - T (-1 - 2 * N) - T (-1 - 3 * N) * zagS N N := by
  have h1 : ∀ L : ℕ, zagS (N + 1) L + T (-1 - 3 * N) *
      ∑ n ∈ range L, T (-(n * N : ℤ)) * poc (N + 1 : ℕ) (n + 1) =
        1 - T (-1 - 2 * N) - T (-(L * (N + 1) : ℤ)) * poc (N + 1 : ℕ) L *
          (1 - T (L - 1 - 2 * N)) := fun L => by
    induction L with
    | zero => simp [zagS, poc]
    | succ L ih =>
      rw [zagS, sum_range_succ, ← zagS, sum_range_succ, poc_succ]
      have e1 : (T (-((L : ℤ) * (N + 1 : ℕ))) : ℤ[T;T⁻¹]) = T (-(L * (N + 1) : ℤ)) := by
        push_cast; rfl
      have e2 : (T (-1 - 3 * N) : ℤ[T;T⁻¹]) * T (-(L * N : ℤ)) =
          T (-(L * (N + 1) : ℤ)) * T (L - 1 - 3 * N) := by
        rw [← T_add, ← T_add]; congr 1; ring
      have e3 : (T (-(((L + 1 : ℕ) : ℤ) * (N + 1))) : ℤ[T;T⁻¹]) =
          T (-(L * (N + 1) : ℤ)) * T (-(N + 1 : ℤ)) := by
        rw [← T_add]; congr 1; push_cast; ring
      have e4 : (T (L + 1 - (N + 1 : ℕ)) : ℤ[T;T⁻¹]) = T (L - N) := by congr 1; push_cast; ring
      have e5 : (T (((L + 1 : ℕ) : ℤ) - 1 - 2 * N) : ℤ[T;T⁻¹]) = T (L - 2 * N) := by
        congr 1; push_cast; ring
      have e6 : (T (-((N + 1 : ℕ) : ℤ)) : ℤ[T;T⁻¹]) = T (-(N + 1 : ℤ)) := by push_cast; rfl
      have e7 : (T (-(N + 1 : ℤ)) : ℤ[T;T⁻¹]) * T (L - N) = T (L - 1 - 2 * N) := by
        rw [← T_add]; congr 1; ring
      have e8 : (T (-(N + 1 : ℤ)) : ℤ[T;T⁻¹]) * T (L - 2 * N) = T (L - 1 - 3 * N) := by
        rw [← T_add]; congr 1; ring
      rw [e1, e3, e4, e5, e6]
      linear_combination ih + (poc (N + 1 : ℕ) L * (1 - T (L - N))) * e2 -
        (T (-(L * (N + 1) : ℤ)) * poc (N + 1 : ℕ) L) * e7 -
        (T (-(L * (N + 1) : ℤ)) * poc (N + 1 : ℕ) L * (1 - T (L - N))) * e8
  have h2 := h1 (N + 1)
  rw [poc_self, mul_zero, zero_mul, sub_zero, sum_range_succ, poc_self, mul_zero, add_zero] at h2
  rw [← h2, zagS, zagS]
  have h3 : ∑ n ∈ range N, (T (-(n * N : ℤ)) : ℤ[T;T⁻¹]) * poc (N + 1 : ℕ) (n + 1) =
      ∑ n ∈ range N, T (-(n * N : ℤ)) * ((1 - T (-(N : ℤ))) * poc N n) :=
    sum_congr rfl fun n _ => by
      rw [poc_shift, show ((N + 1 : ℕ) : ℤ) - 1 = N by push_cast; ring]
  rw [h3]; ring

theorem good_trefoil : Good 2 3 := ⟨by norm_num, by norm_num, by norm_num⟩

/-- Morton's sum for the trefoil knot satisfies the same recursion. -/
theorem morton_trefoil (N : ℕ) :
    ∑ j ∈ range N, ((T (exp₁ 2 3 N j) : ℤ[T;T⁻¹]) - T (exp₂ 2 3 N j)) = T 1 * zagS N N := by
  have hg : genus 2 3 = 1 := rfl
  induction N with
  | zero => simp [zagS]
  | succ N ih =>
    rw [zagS_succ, sum_sub_distrib, sum_range_succ' (fun j => (T (exp₂ 2 3 _ _) : ℤ[T;T⁻¹])),
      ← sum_range_reflect, sum_range_succ (fun j => (T (exp₁ 2 3 _ _) : ℤ[T;T⁻¹]))]
    rw [mul_sub, mul_sub, ← mul_assoc, ← T_add, mul_one, ← T_add]
    have h1 : (T (1 + (-1 - 3 * N)) : ℤ[T;T⁻¹]) * zagS N N = T (-1 - 3 * N) *
        ∑ j ∈ range N, ((T (exp₁ 2 3 N j) : ℤ[T;T⁻¹]) - T (exp₂ 2 3 N j)) := by
      rw [ih, ← mul_assoc, ← T_add, add_comm]
    rw [h1, mul_sum]
    have h2 : ∀ j ∈ range N, (T (-1 - 3 * N) : ℤ[T;T⁻¹]) *
        (T (exp₁ 2 3 N j) - T (exp₂ 2 3 N j)) =
        T (exp₂ 2 3 (N + 1 : ℕ) (N - 1 - j + 1 : ℕ)) - T (exp₁ 2 3 (N + 1 : ℕ) (N + 1 - 1 - j : ℕ))
            :=
      fun j hj => by
        have hj' := mem_range.1 hj
        rw [mul_sub, ← T_add, ← T_add]
        rw [show ((N - 1 - j + 1 : ℕ) : ℤ) = N - j by omega,
          show ((N + 1 - 1 - j : ℕ) : ℤ) = N - j by omega]
        simp only [exp₁, exp₂, hg]
        congr 2 <;> push_cast <;> ring
    rw [sum_congr rfl h2, sum_sub_distrib,
      sum_range_reflect (fun j => (T (exp₂ 2 3 (N + 1 : ℕ) (j + 1 : ℕ)) : ℤ[T;T⁻¹])) N]
    have e1 : (T (exp₁ 2 3 (N + 1 : ℕ) (N + 1 - 1 - N : ℕ)) : ℤ[T;T⁻¹]) = T 1 := by
      rw [show N + 1 - 1 - N = 0 by omega]; simp only [exp₁, hg]; congr 1; push_cast; ring
    have e2 : (T (exp₂ 2 3 (N + 1 : ℕ) (0 : ℕ)) : ℤ[T;T⁻¹]) = T (1 + (-1 - 2 * N)) := by
      simp only [exp₂, hg]; congr 1; push_cast; ring
    rw [e1, e2]; ring

/-- **The trefoil knot**: `q Σ_n (q;q)_n` has the values of the coloured Jones polynomials. -/
theorem zagierElement_values {R : Type*} [CommRing R] {N : ℕ} (hN : 0 < N) (z : Rˣ)
    (hz : (z : R) ^ N = 1) :
    ((z ^ (1 : ℤ) : Rˣ) : R) * atRoot zagierElement hN hz = lev z (torusJones 2 3 N) := by
  have h1 := good_trefoil.sub_one_mul_torusJones hN
  rw [morton_trefoil] at h1
  have h2 : (T (N : ℤ) - 1 : ℤ[T;T⁻¹]) ≠ 0 := by
    intro h
    have h0 : (T (N : ℤ) : ℤ[T;T⁻¹]) = T 0 := by rw [sub_eq_zero.1 h, T_zero]
    have := (AddMonoidAlgebra.single_left_inj (one_ne_zero (α := ℤ))).1 h0
    omega
  have h3 : torusJones 2 3 N = T (1 - N) * ∑ n ∈ range N, T (-(n * N : ℤ)) * poc N n := by
    refine mul_left_cancel₀ h2 (h1.trans ?_)
    have : (T (N : ℤ) : ℤ[T;T⁻¹]) * T (-(N : ℤ)) = 1 := by rw [← T_add, add_neg_cancel, T_zero]
    rw [zagS, sub_eq_add_neg (1 : ℤ), T_add, mul_sum, mul_sum, mul_sum]
    refine sum_congr rfl fun n _ => ?_
    linear_combination (-T 1 * T (-(n * N : ℤ)) * poc N n) * this
  have hz' : z ^ N = 1 := Units.ext (by simpa using hz)
  have hzN : ∀ k : ℤ, z ^ (k * N) = 1 := fun k => by
    rw [mul_comm, zpow_mul, zpow_natCast, hz', one_zpow]
  have hzs : ∀ k : ℤ, z ^ (k - N) = z ^ k := fun k => by
    have := hzN 1
    rw [one_mul] at this
    rw [zpow_sub, this, inv_one, mul_one]
  rw [h3, map_mul, lev_T, hzs, map_sum, atRoot_eq zagierElement hN hz (P := ∑ n ∈ range N, qPoch n)
      rfl,
    Polynomial.eval₂_finset_sum]
  congr 1
  refine sum_congr rfl fun n _ => ?_
  rw [map_mul, lev_T, ← neg_mul, hzN, Units.val_one, one_mul, poc, map_prod, qPoch,
    Polynomial.eval₂_finset_prod]
  refine prod_congr rfl fun k _ => ?_
  rw [map_sub, map_one, lev_T, hzs]
  simp
  norm_cast

/-- The Kontsevich-Zagier element is the Kashaev invariant of the trefoil knot, with `e = 1`, over
every commutative ring. -/
theorem isKashaevInvariant_trefoil (K : Type*) [CommRing K] :
    IsKashaevInvariant K 2 3 zagierElement 1 :=
  fun _ hN z hz => zagierElement_values hN z hz.pow_eq_one

end QOU.BraidKnot.QHabiro
