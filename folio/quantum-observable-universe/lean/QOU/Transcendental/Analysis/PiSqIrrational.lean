/-
Adapted from Mathlib `Mathlib/Analysis/Real/Pi/Irrational.lean`
(Copyright (c) 2022 Bhavik Mehta, Apache 2.0). The integral `I`, its recursion and the bounds
`I_pos`, `I_le` are copied verbatim (they are private there); the polynomials are re-indexed in
`θ²` so that the same argument gives `π²`.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.RingTheory.Real.Irrational

/-!
# `π²` is irrational (Legendre 1794)

Cartwright's integrals `I n θ = ∫_{-1}^{1} (1 − x²)ⁿ cos(xθ) dx` satisfy
`I n θ · θ^{2n+1} = n! · (S n(θ²)·sin θ + θ·C n(θ²)·cos θ)` with integer polynomials `S n`, `C n`
of degree at most `n`. At `θ = π/2` the cosine term vanishes, and `S n(π²/4)` is a polynomial in
`π²`. If `π² = a/b`, then `(4b)ⁿ·S n(a/(4b))` is an integer, equal to `(π/2)·aⁿ/n!·I n (π/2)`,
which is positive and tends to `0`: a contradiction.

Used by `QOU.Nuclear.SpacingVolumeRulesExcluded` (bean `qou-djv9`) to discharge its hypothesis that
`π²` is not a ratio of integers.
-/

noncomputable section

open intervalIntegral MeasureTheory.MeasureSpace Set Polynomial Real
open scoped Nat

namespace QOU.Transcendental.PiSqIrrational

/-- The sequence of integrals used for Cartwright's proof of irrationality of `π`. -/
def I (n : ℕ) (θ : ℝ) : ℝ := ∫ x in (-1)..1, (1 - x ^ 2) ^ n * cos (x * θ)

variable {n : ℕ} {θ : ℝ}

lemma I_zero : I 0 θ * θ = 2 * sin θ := by
  rw [mul_comm, I]
  simp [mul_integral_comp_mul_right, two_mul]

/--
Auxiliary for the proof that `π` is irrational.
While it is most natural to give the recursive formula for `I (n + 2) θ`, as well as give the second
base case of `I 1 θ`, it is in fact more convenient to give the recursive formula for `I (n + 1) θ`
in terms of `I n θ` and `I (n - 1) θ` (note the natural subtraction!).
Despite the usually inconvenient subtraction, this in fact allows deducing both of the above facts
with significantly fewer analysis computations.
In addition, note the `0 ^ n` on the right-hand side - this is intentional, and again allows
combining the proof of the "usual" recursion formula and the base case `I 1 θ`.
-/
lemma recursion' (n : ℕ) :
    I (n + 1) θ * θ ^ 2 = - (2 * 2 * ((n + 1) * (0 ^ n * cos θ))) +
      2 * (n + 1) * (2 * n + 1) * I n θ - 4 * (n + 1) * n * I (n - 1) θ := by
  rw [I]
  let f (x : ℝ) : ℝ := 1 - x ^ 2
  let u₁ (x : ℝ) : ℝ := f x ^ (n + 1)
  let u₁' (x : ℝ) : ℝ := - (2 * (n + 1) * x * f x ^ n)
  let v₁ (x : ℝ) : ℝ := sin (x * θ)
  let v₁' (x : ℝ) : ℝ := cos (x * θ) * θ
  let u₂ (x : ℝ) : ℝ := x * (f x) ^ n
  let u₂' (x : ℝ) : ℝ := (f x) ^ n - 2 * n * x ^ 2 * (f x) ^ (n - 1)
  let v₂ (x : ℝ) : ℝ := cos (x * θ)
  let v₂' (x : ℝ) : ℝ := -sin (x * θ) * θ
  have hfd : Continuous f := by fun_prop
  have hu₁d : Continuous u₁' := by fun_prop
  have hv₁d : Continuous v₁' := by fun_prop
  have hu₂d : Continuous u₂' := by fun_prop
  have hv₂d : Continuous v₂' := by fun_prop
  have hu₁_eval_one : u₁ 1 = 0 := by simp only [u₁, f]; simp
  have hu₁_eval_neg_one : u₁ (-1) = 0 := by simp only [u₁, f]; simp
  have t : u₂ 1 * v₂ 1 - u₂ (-1) * v₂ (-1) = 2 * (0 ^ n * cos θ) := by simp [u₂, v₂, f, ← two_mul]
  have hf (x) : HasDerivAt f (- 2 * x) x := by
    convert (hasDerivAt_pow 2 x).const_sub 1 using 1
    simp
  have hu₁ (x) : HasDerivAt u₁ (u₁' x) x := by
    convert (hf x).pow _ using 1
    simp only [Nat.add_succ_sub_one, u₁', Nat.cast_add_one]
    ring
  have hv₁ (x) : HasDerivAt v₁ (v₁' x) x := (hasDerivAt_mul_const θ).sin
  have hu₂ (x) : HasDerivAt u₂ (u₂' x) x := by
    convert (hasDerivAt_id' x).fun_mul ((hf x).fun_pow _) using 1
    simp only [u₂']
    ring
  have hv₂ (x) : HasDerivAt v₂ (v₂' x) x := (hasDerivAt_mul_const θ).cos
  convert_to (∫ (x : ℝ) in (-1)..1, u₁ x * v₁' x) * θ = _ using 1
  · simp_rw [u₁, v₁', f, ← intervalIntegral.integral_mul_const, sq θ, mul_assoc]
  rw [integral_mul_deriv_eq_deriv_mul (fun x _ => hu₁ x) (fun x _ => hv₁ x)
    (hu₁d.intervalIntegrable _ _) (hv₁d.intervalIntegrable _ _), hu₁_eval_one, hu₁_eval_neg_one,
    zero_mul, zero_mul, sub_zero, zero_sub, ← integral_neg, ← integral_mul_const]
  convert_to ((-2 : ℝ) * (n + 1)) * ∫ (x : ℝ) in (-1)..1, (u₂ x * v₂' x) = _ using 1
  · rw [← integral_const_mul]
    congr 1 with x
    dsimp [u₁', v₁, u₂, v₂']
    ring
  rw [integral_mul_deriv_eq_deriv_mul (fun x _ => hu₂ x) (fun x _ => hv₂ x)
    (hu₂d.intervalIntegrable _ _) (hv₂d.intervalIntegrable _ _),
    mul_sub, t, neg_mul, neg_mul, neg_mul, sub_neg_eq_add]
  have (x : _) : u₂' x = (2 * n + 1) * f x ^ n - 2 * n * f x ^ (n - 1) := by
    cases n with
    | zero => simp [u₂']
    | succ n => ring!
  simp_rw [this, sub_mul, mul_assoc _ _ (v₂ _)]
  have : Continuous v₂ := by fun_prop
  rw [mul_mul_mul_comm, integral_sub, mul_sub, add_sub_assoc]
  · congr 1
    simp_rw [integral_const_mul]
    ring!
  all_goals exact Continuous.intervalIntegrable (by fun_prop) _ _

/--
Auxiliary for the proof that `π` is irrational.
The recursive formula for `I (n + 2) θ * θ ^ 2` in terms of `I n θ` and `I (n + 1) θ`.
-/
lemma recursion (n : ℕ) :
    I (n + 2) θ * θ ^ 2 =
      2 * (n + 2) * (2 * n + 3) * I (n + 1) θ - 4 * (n + 2) * (n + 1) * I n θ := by
  rw [recursion' (n + 1)]
  push_cast
  ring

/--
Auxiliary for the proof that `π` is irrational.
The second base case for the induction on `n`, giving an explicit formula for `I 1 θ`.
-/
lemma I_one : I 1 θ * θ ^ 3 = 4 * sin θ - 4 * θ * cos θ := by
  rw [_root_.pow_succ, ← mul_assoc, recursion' 0, sub_mul, add_mul, mul_assoc _ (I 0 θ), I_zero]
  ring

/-- The sine polynomial, in the variable `θ²`. -/
def sinPolySq : ℕ → ℤ[X]
  | 0 => C 2
  | 1 => C 4
  | (n+2) => ((2 : ℤ) * (2 * n + 3)) • sinPolySq (n + 1) + monomial 1 (-4) * sinPolySq n

/-- The cosine polynomial divided by `θ`, in the variable `θ²`. -/
def cosPolySq : ℕ → ℤ[X]
  | 0 => 0
  | 1 => C (-4)
  | (n+2) => ((2 : ℤ) * (2 * n + 3)) • cosPolySq (n + 1) + monomial 1 (-4) * cosPolySq n

lemma sinPolySq_natDegree_le : ∀ n : ℕ, (sinPolySq n).natDegree ≤ n
  | 0 => by simp [sinPolySq]
  | 1 => by simp only [natDegree_C, zero_le', sinPolySq]
  | n + 2 => by
      rw [sinPolySq]
      refine natDegree_add_le_of_degree_le ((natDegree_smul_le _ _).trans ?_) ?_
      · exact (sinPolySq_natDegree_le (n + 1)).trans (by omega)
      refine natDegree_mul_le.trans ?_
      have := sinPolySq_natDegree_le n
      have h1 : (monomial 1 (-4 : ℤ)).natDegree ≤ 1 := natDegree_monomial_le _
      omega

lemma sinPolySq_add_cosPolySq_eval (θ : ℝ) :
    ∀ n : ℕ,
      I n θ * θ ^ (2 * n + 1) = n ! * ((sinPolySq n).eval₂ (Int.castRingHom _) (θ ^ 2) * sin θ +
        θ * (cosPolySq n).eval₂ (Int.castRingHom _) (θ ^ 2) * cos θ)
  | 0 => by simp [sinPolySq, cosPolySq, I_zero]
  | 1 => by rw [I_one]; simp [sinPolySq, cosPolySq]; ring
  | n + 2 => by
      calc I (n + 2) θ * θ ^ (2 * (n + 2) + 1) = I (n + 2) θ * θ ^ 2 * θ ^ (2 * n + 3) := by ring
        _ = 2 * (n + 2) * (2 * n + 3) * (I (n + 1) θ * θ ^ (2 * (n + 1) + 1)) -
            4 * (n + 2) * (n + 1) * θ ^ 2 * (I n θ * θ ^ (2 * n + 1)) := by rw [recursion]; ring
        _ = _ := by
          simp [sinPolySq_add_cosPolySq_eval, sinPolySq, cosPolySq, Nat.factorial_succ]; ring

/--
Auxiliary for the proof that `π` is irrational.
For a polynomial `p` with natural degree `≤ k` and integer coefficients, evaluating `p` at a
rational `a / b` gives a rational of the form `z / b ^ k`.
TODO: should this be moved elsewhere? It uses none of the pi-specific definitions.
-/
lemma is_integer {p : ℤ[X]} (a b : ℤ) {k : ℕ} (hp : p.natDegree ≤ k) :
    ∃ z : ℤ, p.eval₂ (Int.castRingHom ℝ) (a / b) * b ^ k = z := by
  rcases eq_or_ne b 0 with rfl | hb
  · rcases k.eq_zero_or_pos with rfl | hk
    · exact ⟨p.coeff 0, by simp⟩
    exact ⟨0, by simp [hk.ne']⟩
  refine ⟨∑ i ∈ p.support, p.coeff i * a ^ i * b ^ (k - i), ?_⟩
  conv => lhs; rw [← sum_monomial_eq p]
  rw [eval₂_sum, sum, Finset.sum_mul, Int.cast_sum]
  simp only [eval₂_monomial, eq_intCast, div_pow, Int.cast_mul, Int.cast_pow]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  have ik := (le_natDegree_of_mem_supp i hi).trans hp
  rw [mul_assoc, div_mul_comm, ← Int.cast_pow, ← Int.cast_pow, ← Int.cast_pow,
    ← pow_sub_mul_pow b ik, ← Int.cast_div_charZero, Int.mul_ediv_cancel _ (pow_ne_zero _ hb),
    ← mul_assoc, mul_right_comm, ← Int.cast_pow]
  exact dvd_mul_left _ _

open Filter

/--
Auxiliary for the proof that `π` is irrational.
The integrand in the definition of `I` is nonnegative and takes a positive value at least one point,
so the integral is positive.
-/
lemma I_pos : 0 < I n (π / 2) := by
  refine integral_pos (by simp) (by fun_prop) ?_ ⟨0, by simp⟩
  refine fun x hx => mul_nonneg (pow_nonneg ?_ _) ?_
  · rw [sub_nonneg, sq_le_one_iff_abs_le_one, abs_le]
    exact ⟨hx.1.le, hx.2⟩
  refine cos_nonneg_of_neg_pi_div_two_le_of_le ?_ ?_ <;>
  nlinarith [hx.1, hx.2, pi_pos]

/--
Auxiliary for the proof that `π` is irrational.
The integrand in the definition of `I` is bounded by 1 and the interval has length 2, so the
integral is bounded above by `2`.
-/
lemma I_le (n : ℕ) : I n (π / 2) ≤ 2 := by
  rw [← norm_of_nonneg I_pos.le]
  refine (norm_integral_le_of_norm_le_const ?_).trans (show (1 : ℝ) * _ ≤ _ by norm_num)
  intro x hx
  simp only [uIoc_of_le, neg_le_self_iff, zero_le_one, mem_Ioc] at hx
  rw [norm_eq_abs, abs_mul, abs_pow]
  refine mul_le_one₀ (pow_le_one₀ (abs_nonneg _) ?_) (abs_nonneg _) (abs_cos_le_one _)
  rw [abs_le]
  constructor <;> nlinarith

/-- `π²` is irrational (Legendre 1794). -/
theorem irrational_pi_sq : Irrational (π ^ 2) := by
  rw [Irrational]
  rintro ⟨q, hq⟩
  set a : ℤ := q.num
  set b : ℕ := q.den
  have hb : 0 < b := q.pos
  have hab : π ^ 2 = a / b := by rw [← hq]; exact_mod_cast (Rat.num_div_den q).symm
  have ha : (0 : ℝ) < a := by
    have : 0 < (a : ℝ) / b := hab ▸ by positivity
    rwa [lt_div_iff₀ (by positivity), zero_mul] at this
  set θ : ℝ := π / 2
  have hθ : 0 < θ := pi_div_two_pos
  have hθ2 : θ ^ 2 = a / (4 * b : ℤ) := by
    simp only [θ, div_pow, hab]; push_cast; field_simp; ring
  have j : ∀ᶠ n : ℕ in Filter.atTop, θ * ((a : ℝ) ^ n / n !) * 2 < 1 := by
    have := ((FloorSemiring.tendsto_pow_div_factorial_atTop (a : ℝ)).const_mul (θ * 2))
    rw [mul_zero] at this
    filter_upwards [this.eventually_lt_const (show (0 : ℝ) < 1 by norm_num)] with n hn
    linarith [show θ * ((a : ℝ) ^ n / n !) * 2 = θ * 2 * ((a : ℝ) ^ n / n !) by ring]
  obtain ⟨n, hn⟩ := j.exists
  obtain ⟨z, hz⟩ : ∃ z : ℤ,
      (sinPolySq n).eval₂ (Int.castRingHom ℝ) (a / (4 * b : ℤ)) * ((4 * b : ℤ) : ℝ) ^ n = z :=
    is_integer a (4 * b) (sinPolySq_natDegree_le n)
  have e := sinPolySq_add_cosPolySq_eval θ n
  rw [cos_pi_div_two, sin_pi_div_two, mul_zero, mul_one, add_zero, hθ2] at e
  have key : θ * ((a : ℝ) ^ n / n !) * I n θ = z := by
    rw [← hz]
    have h4b : ((4 * b : ℤ) : ℝ) ^ n * θ ^ (2 * n) = (a : ℝ) ^ n := by
      rw [pow_mul, hθ2, ← mul_pow]; congr 1; field_simp
    have hfac : (n ! : ℝ) ≠ 0 := by positivity
    field_simp
    calc θ * (a : ℝ) ^ n * I n θ
        = θ * (((4 * b : ℤ) : ℝ) ^ n * θ ^ (2 * n)) * I n θ := by rw [h4b]
      _ = ((4 * b : ℤ) : ℝ) ^ n * (I n θ * θ ^ (2 * n + 1)) := by ring
      _ = _ := by rw [e]; ring
  have hpos : (0 : ℝ) < z := by
    rw [← key]; have := I_pos (n := n); positivity
  have hlt : (z : ℝ) < 1 := by
    rw [← key]
    calc θ * ((a : ℝ) ^ n / n !) * I n θ ≤ θ * ((a : ℝ) ^ n / n !) * 2 :=
          mul_le_mul_of_nonneg_left (I_le n) (by positivity)
      _ < 1 := hn
  norm_cast at hpos hlt
  omega

end QOU.Transcendental.PiSqIrrational
