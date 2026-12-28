import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination

/-!
# Regularised sums over colours in the cyclotomic expansion

Let `v` be a unit of a commutative ring `R` such that `2` and all `1 - v^m`, `m ≠ 0`, are units; `q = v²`. A Laurent polynomial `f`
in `T` gives the function `N ↦ f(v^N)` of the colour (`ev`). The regularised sum `∑_{N ≥ 1} f(v^N)` is the linear functional `reg` with

* `∑ v^{mN} = v^m/(1 - v^m)` for `m ≠ 0`, the only value that is invariant under the shift of `N` (`reg_shift`);
* `∑ 1 = -1/2`, the value `ζ(0)`.

*The mechanism.* The values for `m` and `-m` have the sum `-1`, so an even `f` has the regularised sum `-f(1)/2` (`two_mul_reg`), and
`f(1)` is the value of the function at the colour `N = 0`. A sum over colours carries the weight `[N]`, which vanishes at `N = 0`.

*Tensor powers.* Colouring a strand by `V_N ⊗ V_M` replaces a function `φ` of the colour by the sum of its values at the channels
`N + M - 1 - 2i` (`chan`). For an odd `φ` the sum over `i < M` equals the sum over the channels `i < min(M, N)` that occur
(`ev_chan`), since the others cancel in pairs. The operation keeps `φ` odd. So for every tensor power the term
`[N] · (channel sum of [j] P_k(j))` is even and vanishes at `N = 0`, and its regularised sum is `0` (`reg_term_eq_zero`).

*Every function of the colour has an expansion.* `exists_unique_expansion`: over `R` every function `J` of `N ≥ 1` is
`∑_{i<N} a_i P_i(N)` with unique `a_i`, by Newton interpolation. For a component of a link, `J` is the invariant as a function of
the colour of this component.
-/

namespace MathlibExt.HabiroKnot.ColourSum

open Finset LaurentPolynomial

variable {R : Type*} [CommRing R] (v : Rˣ)

/-- `T` as a unit. -/
noncomputable def tE : R[T;T⁻¹]ˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

theorem tE_zpow (m : ℤ) : (((tE : R[T;T⁻¹]ˣ) ^ m : R[T;T⁻¹]ˣ) : R[T;T⁻¹]) = T m := by
  have h : ∀ n : ℕ, ((tE : R[T;T⁻¹]ˣ) ^ n).1 = T n ∧ (((tE : R[T;T⁻¹]ˣ) ^ n)⁻¹).1 = T (-n) := fun n => by
    constructor
    · rw [Units.val_pow_eq_pow_val, tE, T_pow]; simp
    · rw [← inv_pow, Units.val_pow_eq_pow_val, show ((tE : R[T;T⁻¹]ˣ)⁻¹).1 = T (-1) from rfl, T_pow]; simp
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · rw [zpow_natCast]; exact (h n).1
  · rw [zpow_neg, zpow_natCast]; exact (h n).2

/-- The value at the colour `N`: `T ↦ v^N`. -/
noncomputable def ev (N : ℤ) : R[T;T⁻¹] →+* R := eval₂ (RingHom.id R) (v ^ N)

theorem ev_T (N m : ℤ) : ev v N (T m) = (v ^ (N * m) : Rˣ) := by rw [ev, eval₂_T, ← zpow_mul]

theorem ev_C (N : ℤ) (a : R) : ev v N (C a) = a := by rw [ev, eval₂_C]; rfl

/-- The substitution `N ↦ N + z`: `T ↦ v^z T`. -/
noncomputable def shift (z : ℤ) : R[T;T⁻¹] →+* R[T;T⁻¹] := eval₂ C (Units.map (C : R →+* R[T;T⁻¹]).toMonoidHom (v ^ z) * tE)

theorem shift_C (z : ℤ) (a : R) : shift v z (C a) = C a := by rw [shift, eval₂_C]

theorem shift_T (z m : ℤ) : shift v z (T m) = C ((v ^ (z * m) : Rˣ) : R) * T m := by
  rw [shift, eval₂_T, mul_zpow, Units.val_mul, tE_zpow, ← map_zpow, ← zpow_mul]; rfl

theorem ev_shift (N z : ℤ) (f : R[T;T⁻¹]) : ev v N (shift v z f) = ev v (N + z) f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
  | C_mul_T m a =>
    rw [map_mul, map_mul, map_mul, shift_C, shift_T, map_mul, ev_C, ev_C, ev_C, ev_T, ev_T, ← Units.val_mul, ← zpow_add]
    congr 3; ring

theorem invert_shift (z : ℤ) (f : R[T;T⁻¹]) : invert (shift v z f) = shift v (-z) (invert f) := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, map_add, map_add, hp, hq]
  | C_mul_T m a =>
    rw [map_mul, map_mul, map_mul, map_mul, shift_C, shift_T, map_mul, invert_C, invert_C, invert_T, shift_C, shift_T, neg_mul_neg]

theorem ev_neg (N : ℤ) (f : R[T;T⁻¹]) : ev v (-N) f = ev v N (invert f) := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
  | C_mul_T m a =>
    rw [map_mul, map_mul, map_mul, ev_C, ev_T, invert_C, invert_T, ev_C, ev_T, neg_mul, mul_neg]

/-! ### The regularised sum -/

/-- The regularised value of `∑_{N ≥ 1} v^{mN}`. -/
noncomputable def wt (m : ℤ) : R := if m = 0 then -Ring.inverse 2 else ((v ^ m : Rˣ) : R) * Ring.inverse (1 - ((v ^ m : Rˣ) : R))

/-- The regularised sum over the colours `N ≥ 1`. -/
noncomputable def reg : R[T;T⁻¹] →ₗ[R] R := 
  Finsupp.linearCombination R (wt v) ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv R).toLinearMap

theorem reg_C_mul_T (a : R) (m : ℤ) : reg v (C a * T m) = a * wt v m := by
  rw [← single_eq_C_mul_T]
  exact Finsupp.linearCombination_single ..

/-- The hypothesis: `2` and all `1 - v^m`, `m ≠ 0`, are units. -/
structure Generic : Prop where
  two : IsUnit (2 : R)
  one_sub : ∀ m : ℤ, m ≠ 0 → IsUnit (1 - ((v ^ m : Rˣ) : R))

variable {v}

/-- The hypothesis holds for `v = 2` in `ℚ`. -/
theorem generic_two : Generic (Units.mk0 (2 : ℚ) two_ne_zero) where
  two := isUnit_iff_ne_zero.2 two_ne_zero
  one_sub m hm := isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun h => hm (by
    rw [Units.val_zpow_eq_zpow_val, Units.val_mk0] at h
    exact (zpow_eq_one_iff_right₀ (by norm_num) (by norm_num)).1 h.symm))

theorem Generic.wt_mul (h : Generic v) {m : ℤ} (hm : m ≠ 0) : wt v m * (1 - ((v ^ m : Rˣ) : R)) = ((v ^ m : Rˣ) : R) := by
  rw [wt, if_neg hm, mul_assoc, Ring.inverse_mul_cancel _ (h.one_sub m hm), mul_one]

/-- **The values for `m` and `-m` have the sum `-1`.** -/
theorem Generic.wt_add_neg (h : Generic v) (m : ℤ) : wt v m + wt v (-m) = -1 := by
  by_cases hm : m = 0
  · subst hm
    have h1 := Ring.mul_inverse_cancel (2 : R) h.two
    rw [neg_zero, wt, if_pos rfl]; linear_combination -h1
  · have h1 := h.wt_mul hm
    have h2 := h.wt_mul (neg_ne_zero.2 hm)
    have h3 : ((v ^ m : Rˣ) : R) * (v ^ (-m) : Rˣ) = 1 := by rw [← Units.val_mul, ← zpow_add, add_neg_cancel]; simp
    refine (h.one_sub m hm).mul_right_cancel ?_
    linear_combination h1 - ((v ^ m : Rˣ) : R) * h2 - (wt v (-m) + 1) * h3

theorem Generic.reg_add_invert (h : Generic v) (f : R[T;T⁻¹]) : reg v f + reg v (invert f) = -ev v 0 f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => simp only [map_add]; linear_combination hp + hq
  | C_mul_T m a =>
    rw [map_mul invert, invert_C, invert_T, reg_C_mul_T, reg_C_mul_T, map_mul, ev_C, ev_T, zero_mul, zpow_zero, Units.val_one]
    linear_combination a * h.wt_add_neg m

/-- **The regularised sum of an even function is `-f(0)/2`**, with `f(0)` the value at the colour `0`. -/
theorem Generic.two_mul_reg (h : Generic v) {f : R[T;T⁻¹]} (hf : invert f = f) : 2 * reg v f = -ev v 0 f := by
  have := h.reg_add_invert f
  rw [hf] at this; rw [two_mul, this]

theorem Generic.reg_eq_zero (h : Generic v) {f : R[T;T⁻¹]} (hf : invert f = f) (h0 : ev v 0 f = 0) : reg v f = 0 :=
  h.two.mul_left_cancel (by rw [h.two_mul_reg hf, h0, neg_zero, mul_zero])

/-- **Invariance under the shift**: `∑_{N ≥ 1} f(N + 1) = ∑_{N ≥ 1} f(N) - f(1)` for `f` without constant term. -/
theorem Generic.reg_shift (h : Generic v) (f : R[T;T⁻¹]) (h0 : f.coeff 0 = 0) : reg v (shift v 1 f) = reg v f - ev v 1 f := by
  have key : ∀ f : R[T;T⁻¹], reg v (shift v 1 f) = reg v f - ev v 1 f + f.coeff 0 := fun f => by
    induction f using LaurentPolynomial.induction_on' with
    | add p q hp hq => rw [map_add, map_add, map_add, map_add, hp, hq, AddMonoidAlgebra.coeff_add, Finsupp.add_apply]; ring
    | C_mul_T m a =>
      rw [map_mul (shift v 1), shift_C, shift_T, ← mul_assoc, ← map_mul, reg_C_mul_T, reg_C_mul_T, map_mul, ev_C, ev_T, one_mul,
        ← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
      split_ifs with hm
      · subst hm; simp
      · linear_combination -a * h.wt_mul hm
  rw [key, h0, add_zero]

/-! ### Channels -/

variable (v)

/-- The sum over the channels `N + M - 1 - 2i`, `i < M`, as a function of `N`. -/
noncomputable def chan (M : ℕ) (f : R[T;T⁻¹]) : R[T;T⁻¹] := ∑ i ∈ range M, shift v (M - 1 - 2 * i) f

/-- **The channel sum of an odd function is odd.** -/
theorem invert_chan (M : ℕ) {f : R[T;T⁻¹]} (hf : invert f = -f) : invert (chan v M f) = -chan v M f := by
  rw [chan, map_sum, ← sum_neg_distrib, ← sum_range_reflect]
  refine sum_congr rfl fun i hi => ?_
  have := mem_range.1 hi
  rw [invert_shift, hf, map_neg]; congr 3; omega

variable {v}

/-- **The channels of `V_N ⊗ V_M`** are `N + M - 1 - 2i` with `i < min(M, N)`; for an odd function the terms `N ≤ i < M` of `chan`
cancel in pairs. -/
theorem Generic.ev_chan (h : Generic v) (N M : ℕ) {f : R[T;T⁻¹]} (hf : invert f = -f) :
    ev v N (chan v M f) = ∑ i ∈ range (min M N), ev v (N + M - 1 - 2 * i) f := by
  have h1 : ev v N (chan v M f) = ∑ i ∈ range M, ev v (N + M - 1 - 2 * i) f := by
    rw [chan, map_sum]
    exact sum_congr rfl fun i _ => by rw [ev_shift]; congr 2; ring
  rw [h1]
  rcases le_total M N with h2 | h2
  · rw [min_eq_left h2]
  rw [min_eq_right h2]
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h2
  rw [sum_range_add, add_eq_left]
  refine h.two.mul_left_cancel ?_
  rw [mul_zero, two_mul]
  nth_rewrite 1 [← sum_range_reflect]
  rw [← sum_add_distrib]
  refine sum_eq_zero fun i hi => ?_
  have := mem_range.1 hi
  rw [show (N : ℤ) + (N + d : ℕ) - 1 - 2 * ((N + (d - 1 - i) : ℕ) : ℤ) = -(N + (N + d : ℕ) - 1 - 2 * ((N + i : ℕ) : ℤ)) by omega,
    ev_neg, hf, map_neg, neg_add_cancel]

/-! ### The terms of the expansion -/

variable (v)

/-- The quantum dimension `[N] = (v^N - v^{-N})/(v - v⁻¹)`, as a Laurent polynomial in `v^N`. -/
noncomputable def qd : R[T;T⁻¹] := C (Ring.inverse ((v : R) - (v⁻¹ : Rˣ))) * (T 1 - T (-1))

/-- `P_k(N) = ∏_{j=1}^k (q^N + q^{-N} - q^j - q^{-j})`, `q = v²`. -/
noncomputable def P (k : ℕ) : R[T;T⁻¹] := ∏ j ∈ Icc 1 k, (T 2 + T (-2) - C (((v ^ (2 * (j : ℤ)) : Rˣ) : R) + (v ^ (-(2 * (j : ℤ))) : Rˣ)))

theorem invert_qd : invert (qd v) = -qd v := by
  rw [qd, map_mul, map_sub, invert_C, invert_T, invert_T, neg_neg]; ring

theorem invert_P (k : ℕ) : invert (P v k) = P v k := by
  rw [P, map_prod]
  refine prod_congr rfl fun j _ => ?_
  rw [map_sub, map_add, invert_C, invert_T, invert_T, neg_neg, add_comm (T (-2))]

/-- The `k`-th term for a strand coloured by `V_N ⊗ V_{M_1} ⊗ ⋯ ⊗ V_{M_m}`, as a function of `N`: the quantum dimension `[N]`, which is
the multiplicity of `V_N` in the Peter–Weyl algebra, times the sum of `[j] P_k(j)` over the channels `j`. -/
noncomputable def term (k : ℕ) (Ms : List ℕ) : R[T;T⁻¹] := qd v * Ms.foldr (chan v) (qd v * P v k)

theorem invert_foldr_chan {f : R[T;T⁻¹]} (hf : invert f = -f) : ∀ Ms : List ℕ,
    invert (Ms.foldr (chan v) f) = -Ms.foldr (chan v) f
  | [] => hf
  | M :: Ms => invert_chan v M (invert_foldr_chan hf Ms)

variable {v}

/-- **Every term of the cyclotomic expansion has the regularised sum `0`**, for every tensor power. -/
theorem Generic.reg_term_eq_zero (h : Generic v) (k : ℕ) (Ms : List ℕ) : reg v (term v k Ms) = 0 := by
  refine h.reg_eq_zero ?_ ?_
  · rw [term, map_mul, invert_qd, invert_foldr_chan v _ Ms, neg_mul_neg]
    rw [map_mul, invert_qd, invert_P, neg_mul]
  · rw [term, map_mul, qd, map_mul, map_sub, ev_T, ev_T]; simp

/-! ### Newton interpolation -/

theorem ev_P (N : ℤ) (k : ℕ) : ev v N (P v k) = ∏ j ∈ Icc 1 k, ((((v ^ (2 * N) : Rˣ) : R) + (v ^ (-(2 * N)) : Rˣ)) -
    (((v ^ (2 * (j : ℤ)) : Rˣ) : R) + (v ^ (-(2 * (j : ℤ))) : Rˣ))) := by
  rw [P, map_prod]
  refine prod_congr rfl fun j _ => ?_
  rw [map_sub, map_add, ev_C, ev_T, ev_T]; rw [mul_comm N 2, mul_comm N (-2), neg_mul]

theorem factor_eq (a b : ℤ) : (((v ^ a : Rˣ) : R) + (v ^ (-a) : Rˣ)) - (((v ^ b : Rˣ) : R) + (v ^ (-b) : Rˣ)) =
    (v ^ (-a) : Rˣ) * ((1 - (v ^ (a - b) : Rˣ)) * (1 - (v ^ (a + b) : Rˣ))) := by
  have e : ∀ x y : ℤ, ((v ^ x : Rˣ) : R) * (v ^ y : Rˣ) = (v ^ (x + y) : Rˣ) := fun x y => by rw [zpow_add, Units.val_mul]
  have h1 := e (-a) (a - b)
  have h2 := e (-a) (a + b)
  have h3 := e (a - b) (a + b)
  have h4 := e (-a) (a - b + (a + b))
  rw [show -a + (a - b) = -b by ring] at h1
  rw [show -a + (a + b) = b by ring] at h2
  rw [show -a + (a - b + (a + b)) = a by ring] at h4
  linear_combination h1 + h2 - ((v ^ (-a) : Rˣ) : R) * h3 - h4

theorem Generic.isUnit_ev_P (h : Generic v) {N k : ℕ} (hk : k < N) : IsUnit (ev v N (P v k)) := by
  rw [ev_P]
  refine prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one fun j hj => ?_
  have := mem_Icc.1 hj
  rw [factor_eq]
  exact (Units.isUnit _).mul ((h.one_sub _ (by omega)).mul (h.one_sub _ (by omega)))

/-- **Every function of the colour has a unique expansion** `J(N) = ∑_{i<N} a_i P_i(N)`, `N ≥ 1`. -/
theorem Generic.exists_unique_expansion (h : Generic v) (J : ℕ → R) :
    ∃! a : ℕ → R, ∀ d : ℕ, J (d + 1) = ∑ i ∈ range (d + 1), a i * ev v (d + 1 : ℕ) (P v i) := by
  have hu := fun d : ℕ => h.isUnit_ev_P (Nat.lt_succ_self d)
  let a : ℕ → R := fun d => Nat.strongRec (motive := fun _ => R) (fun d a => (J (d + 1) - ∑ i : Fin d, a i i.2 *
    ev v (d + 1 : ℕ) (P v i)) * Ring.inverse (ev v (d + 1 : ℕ) (P v d))) d
  have ha : ∀ d, a d = (J (d + 1) - ∑ i ∈ range d, a i * ev v (d + 1 : ℕ) (P v i)) * Ring.inverse (ev v (d + 1 : ℕ) (P v d)) :=
    fun d => by
      rw [← Fin.sum_univ_eq_sum_range fun i => a i * ev v (d + 1 : ℕ) (P v i)]
      exact Nat.strongRec_eq ..
  refine ⟨a, fun d => ?_, fun b hb => funext fun d => ?_⟩
  · rw [sum_range_succ, ha d, mul_assoc, Ring.inverse_mul_cancel _ (hu d), mul_one, add_sub_cancel]
  · induction d using Nat.strong_induction_on with
    | _ d ih =>
      refine (hu d).mul_right_cancel ?_
      rw [ha d, mul_assoc, Ring.inverse_mul_cancel _ (hu d), mul_one, hb d, sum_range_succ,
        sum_congr rfl fun i hi => by rw [ih i (mem_range.1 hi)], add_sub_cancel_left]

end MathlibExt.HabiroKnot.ColourSum
