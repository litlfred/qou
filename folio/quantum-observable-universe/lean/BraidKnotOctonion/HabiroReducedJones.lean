import BraidKnotOctonion.HabiroEveryKnot

/-!
# Habiro's reduced Jones polynomials of a knot

`K` is the closure of a braid, `q = T⁴`, `v = T²`, `{a} = v^a - v^{-a}` and `{a}_k =
{a}{a-1}⋯{a-k+1}`. `jonesV b n` is the source's `J_K(V_n)`: the coloured Jones polynomial for the
representation of dimension `n + 1`, with the value `[n + 1]` on the unknot.

* `reduced_expansion`: there are unique `a_0, a_1, … ∈ ℤ[q^{±1}]` with `{1} J_K(V_n) = ∑_{i ≤ n}
  {n+1+i}_{2i+1} a_i` for all `n`. This is formula (6.5) of the source, and `a_i` is its reduced
  Jones polynomial `J_K(P''_i)`.
* `jonesV_congr`: `J_K(V_n)` is determined modulo `{2n+1}_{2n}` by `J_K(V_0), …, J_K(V_{n-1})`.

*Why it holds.* The numbers `{N+i}⋯{N-i}` and `{N} ∏_{j=1}^i (q^N + q^{-N} - q^j - q^{-j})` agree,
since `{N+j}{N-j} = q^N + q^{-N} - q^j - q^{-j}`. So (6.5) is the cyclotomic expansion of the
normalised polynomials. The system is triangular: the first `n` values determine `a_0, …, a_{n-1}`,
and the last term of the value at `n` is `{2n+1}_{2n} a_n`.

-- Ref: [habiro2008] Section 6.2, formula (6.5)
-/

set_option autoImplicit false

namespace QOU.BraidKnot.HabiroReducedJones

open Finset LaurentPolynomial QOU.MathlibExt.Braid MathlibExt.KashaevJones MathlibExt.TorusJones
open MathlibExt.HabiroKnot QOU.BraidKnot.HabiroEveryKnot QOU.Mass.QuantumSl2.Alg

local notation "𝔸" => ℤ[T;T⁻¹]

/-- `{a} = v^a - v^{-a}`, with `v = T²`. -/
noncomputable def br (a : ℤ) : 𝔸 := T (2 * a) - T (-(2 * a))

/-- `[m] = v^{m-1} + v^{m-3} + ⋯ + v^{1-m}`. -/
noncomputable def qdim (m : ℕ) : 𝔸 := ∑ i ∈ range m, T (2 * (m - 1 - 2 * i))

/-- `{a}_k = {a}{a-1}⋯{a-k+1}`. -/
noncomputable def fall (a : ℤ) (k : ℕ) : 𝔸 := ∏ j ∈ range k, br (a - j)

/-- `J_K(V_n)`, for the closure `K` of the braid `b`. -/
noncomputable def jonesV {n : ℕ} (b : BraidGroup n) (d : ℕ) : 𝔸 :=
  qdim (d + 1) * jonesPoly (d + 1) ⟨n, b⟩

theorem br_one_mul_qdim (m : ℕ) : br 1 * qdim m = br m := by
  have h := sum_range_sub' (fun i : ℕ => (T (2 * (m - 2 * i)) : 𝔸)) m
  rw [qdim, mul_sum, br, br]
  refine (sum_congr rfl fun i _ => ?_).trans (h.trans ?_)
  · rw [sub_mul, ← T_add, ← T_add]
    congr 2 <;> push_cast <;> ring
  · congr 2; ring_nf

theorem br_ne_zero {a : ℤ} (ha : a ≠ 0) : br a ≠ 0 := by
  intro h
  have h1 : (T (2 * a) : 𝔸) = T (-(2 * a)) := sub_eq_zero.1 h
  have h2 := Finsupp.single_left_injective (one_ne_zero (α := ℤ)) (congrArg AddMonoidAlgebra.coeff h1)
  omega

theorem fall_ne_zero {a : ℤ} {k : ℕ} (h : (k : ℤ) ≤ a) : fall a k ≠ 0 :=
  prod_ne_zero_iff.2 fun j hj => br_ne_zero (by have := mem_range.1 hj; omega)

theorem br_mul_br (N j : ℤ) :
    br (N + j) * br (N - j) = T (4 * N) + T (-(4 * N)) - (T (4 * j) + T (-(4 * j))) := by
  simp only [br, sub_mul, mul_sub, ← T_add]
  ring_nf

theorem fall_eq (N : ℤ) (i : ℕ) : fall (N + i) (2 * i + 1) =
    br N * ∏ j ∈ Icc 1 i, (T (4 * N) + T (-(4 * N)) - (T (4 * (j : ℤ)) + T (-(4 * (j : ℤ))))) := by
  induction i with
  | zero => simp [fall]
  | succ i ih =>
    rw [prod_Icc_succ_top (by omega), ← mul_assoc, ← ih, ← br_mul_br, fall, fall,
      show 2 * (i + 1) + 1 = 2 * i + 1 + 1 + 1 by ring, prod_range_succ, prod_range_succ']
    have h : ∀ j : ℕ, N + ((i + 1 : ℕ) : ℤ) - ((j + 1 : ℕ) : ℤ) = N + i - j := fun j => by
      push_cast; ring
    have h1 : N + i - ((2 * i + 1 : ℕ) : ℤ) = N - ((i + 1 : ℕ) : ℤ) := by push_cast; ring
    simp only [h, h1, Nat.cast_zero, sub_zero, mul_assoc]

variable {n m : ℕ} {b : BraidGroup n} {b' : BraidGroup m}

/-- `{1} J_K(V_d)` is `{d+1}` times the normalised polynomial. -/
theorem br_one_mul_jonesV (d : ℕ) :
    br 1 * jonesV b d = br ((d + 1 : ℕ) : ℤ) * jonesPoly (d + 1) ⟨n, b⟩ := by
  rw [jonesV, ← mul_assoc, br_one_mul_qdim]

/-- **The reduced Jones polynomials of a knot lie in `ℤ[q^{±1}]`**: there are unique
`a_i ∈ ℤ[q^{±1}]` with `{1} J_K(V_d) = ∑_{i ≤ d} {d+1+i}_{2i+1} a_i` for all `d`. -/
theorem reduced_expansion (hb : KnotBraid b) : ∃! a : ℕ → 𝔸, ∀ d : ℕ,
    br 1 * jonesV b d =
      ∑ i ∈ range (d + 1), fall (((d + 1 : ℕ) : ℤ) + i) (2 * i + 1) * qT4 (a i) := by
  have key : ∀ (a : ℕ → 𝔸) (d : ℕ),
      (br 1 * jonesV b d =
        ∑ i ∈ range (d + 1), fall (((d + 1 : ℕ) : ℤ) + i) (2 * i + 1) * qT4 (a i)) ↔
      jonesPoly (d + 1) ⟨n, b⟩ = ∑ i ∈ range (d + 1), qT4 (a i) *
        ∏ j ∈ Icc 1 i, (T (4 * (d + 1 : ℕ)) + T (-(4 * (d + 1 : ℕ))) -
          (T (4 * (j : ℤ)) + T (-(4 * (j : ℤ))))) := fun a d => by
    have hne : br ((d + 1 : ℕ) : ℤ) ≠ 0 := br_ne_zero (by omega)
    rw [br_one_mul_jonesV, ← mul_right_inj' (b := jonesPoly (d + 1) ⟨n, b⟩) hne, mul_sum]
    refine Eq.congr_right (sum_congr rfl fun i _ => ?_)
    rw [fall_eq]; ring
  simp only [key]
  exact cyclotomic_expansion hb

theorem fall_diag (d : ℕ) : fall (((d + 1 : ℕ) : ℤ) + d) (2 * d + 1) =
    br 1 * fall (2 * d + 1) (2 * d) := by
  rw [fall, prod_range_succ, mul_comm, fall]
  congr 1
  · congr 1; push_cast; ring
  · exact prod_congr rfl fun j _ => by congr 1; push_cast; ring

/-- **`J_K(V_d)` is determined modulo `{2d+1}_{2d}` by `J_K(V_0), …, J_K(V_{d-1})`.** If two knots
have the same first `d` values, their values at `d` differ by an element of `{2d+1}_{2d} ℤ[q^{±1}]`.

Cited result: arxiv-math-0605314v1#proposition:6.5 -/
theorem jonesV_congr (hb : KnotBraid b) (hb' : KnotBraid b') (d : ℕ)
    (h : ∀ i < d, jonesV b i = jonesV b' i) :
    ∃ c : 𝔸, jonesV b d - jonesV b' d = fall (2 * d + 1) (2 * d) * qT4 c := by
  obtain ⟨a, ha, -⟩ := reduced_expansion hb
  obtain ⟨a', ha', -⟩ := reduced_expansion hb'
  have step : ∀ e : ℕ, (∀ i < e, a i = a' i) →
      jonesV b e - jonesV b' e = fall (2 * e + 1) (2 * e) * qT4 (a e - a' e) := fun e he => by
    refine mul_left_cancel₀ (br_ne_zero one_ne_zero) ?_
    rw [mul_sub, ha, ha', sum_range_succ, sum_range_succ,
      sum_congr rfl fun i hi => by rw [he i (mem_range.1 hi)], fall_diag, map_sub]
    ring
  have eq : ∀ e < d, a e = a' e := fun e => by
    induction e using Nat.strong_induction_on with
    | _ e ih =>
      intro hed
      have h1 := step e fun i hi => ih i hi (hi.trans hed)
      rw [h e hed, sub_self, eq_comm] at h1
      have h2 := (mul_eq_zero.1 h1).resolve_left (fall_ne_zero (by push_cast; omega))
      exact sub_eq_zero.1 (qT4_injective (h2.trans (map_zero _).symm))
  exact ⟨_, step d eq⟩

end QOU.BraidKnot.HabiroReducedJones
