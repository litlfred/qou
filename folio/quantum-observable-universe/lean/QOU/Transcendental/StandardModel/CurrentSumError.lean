import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The exact error of a sum over currents, cut after `n` orders in the coupling

A finite lattice gives the averaged vacuum weight as `Z t = ∑ j, c j * exp (-(t * Q j))`, where the
weights `c j` may have either sign. `order_n_error_exact` is the exact error after `n` orders.
`response_error_exact` is the exact error of the response, the average of `f` at coupling `t`, after `n`
orders: one integral of the truncated average `kap` with `n` copies of the damping. In this form
independent parts of the lattice drop out at every order (`kap_independent`).

Archimedean step: T2 exp_error_exact
-/

set_option autoImplicit false

namespace QOU.StandardModel.CurrentSumError

open Finset intervalIntegral

theorem step_identity (n : ℕ) (x : ℝ) :
    x * (∫ u in (0 : ℝ)..1, (1 - u) ^ (n + 1) * Real.exp (-(u * x)))
      = 1 - (n + 1) * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * x)) := by
  have hd : ∀ u : ℝ, HasDerivAt (fun u : ℝ => -((1 - u) ^ (n + 1) * Real.exp (-(u * x))))
      ((n + 1) * ((1 - u) ^ n * Real.exp (-(u * x))) + x * ((1 - u) ^ (n + 1) * Real.exp (-(u * x))))
      u := by
    intro u
    have h1 : HasDerivAt (fun u : ℝ => (1 - u) ^ (n + 1)) (((n + 1 : ℕ) : ℝ) * (1 - u) ^ n * -1) u := by
      exact ((hasDerivAt_id u).const_sub 1).fun_pow (n + 1)
    have h2 : HasDerivAt (fun u : ℝ => Real.exp (-(u * x))) (Real.exp (-(u * x)) * -(1 * x)) u :=
      (((hasDerivAt_id u).mul_const x).neg).exp
    refine (h1.mul h2).neg.congr_deriv ?_
    push_cast; ring
  have c1 : Continuous fun u : ℝ => (1 - u) ^ n * Real.exp (-(u * x)) := by fun_prop
  have c2 : Continuous fun u : ℝ => (1 - u) ^ (n + 1) * Real.exp (-(u * x)) := by fun_prop
  have h := integral_eq_sub_of_hasDerivAt (a := 0) (b := 1) (fun u _ => hd u)
    (((c1.const_mul _).add (c2.const_mul _)).intervalIntegrable _ _)
  rw [integral_add ((c1.const_mul _).intervalIntegrable _ _) ((c2.const_mul _).intervalIntegrable _ _),
    integral_const_mul, integral_const_mul] at h
  simp at h
  linarith

/-- **The exact error of the exponential series after `n + 1` terms.** -/
theorem exp_error_exact (n : ℕ) (x : ℝ) :
    Real.exp (-x) - ∑ k ∈ range (n + 1), (-x) ^ k / (k.factorial : ℝ)
      = (-x) ^ (n + 1) / (n.factorial : ℝ)
        * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * x)) := by
  induction n with
  | zero =>
    have hd : ∀ u : ℝ, HasDerivAt (fun u : ℝ => Real.exp (-(u * x))) (-x * Real.exp (-(u * x))) u := by
      intro u
      refine ((((hasDerivAt_id u).mul_const x).neg).exp).congr_deriv ?_
      simp; ring
    have c : Continuous fun u : ℝ => -x * Real.exp (-(u * x)) := by fun_prop
    have h := integral_eq_sub_of_hasDerivAt (a := 0) (b := 1) (fun u _ => hd u)
      (c.intervalIntegrable _ _)
    rw [integral_const_mul] at h
    simp at h
    simp
    linarith
  | succ n ih =>
    have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
    have hf : (n.factorial : ℝ) ≠ 0 := by positivity
    have hs := step_identity n x
    rw [sum_range_succ, ← sub_sub, ih]
    simp only [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    rw [pow_succ (-x) (n + 1)]
    generalize (∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * x))) = A at hs ⊢
    generalize (∫ u in (0 : ℝ)..1, (1 - u) ^ (n + 1) * Real.exp (-(u * x))) = B at hs ⊢
    generalize (-x) ^ (n + 1) = y
    field_simp
    linear_combination y * hs

variable {ι : Type*}

/-- **The exact error after `n + 1` orders** of a sum over currents with weights of either sign. -/
theorem order_n_error_exact (c Q : ι → ℝ) (S : Finset ι) (n : ℕ) (t : ℝ) :
    (∑ j ∈ S, c j * Real.exp (-(t * Q j)))
        - ∑ k ∈ range (n + 1), (-t) ^ k / (k.factorial : ℝ) * ∑ j ∈ S, c j * Q j ^ k
      = (-t) ^ (n + 1) / (n.factorial : ℝ)
        * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * ∑ j ∈ S, c j * Q j ^ (n + 1) * Real.exp (-(u * t * Q j)) := by
  have hI : (∫ u in (0 : ℝ)..1, (1 - u) ^ n * ∑ j ∈ S, c j * Q j ^ (n + 1) * Real.exp (-(u * t * Q j)))
      = ∑ j ∈ S, c j * Q j ^ (n + 1)
          * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * Real.exp (-(u * (t * Q j))) := by
    simp_rw [← integral_const_mul]
    rw [← integral_finsetSum fun j _ => Continuous.intervalIntegrable (by fun_prop) _ _]
    refine integral_congr fun u _ => ?_
    simp only [mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [mul_assoc u t]; ring
  rw [hI, mul_sum]
  simp_rw [mul_sum]
  rw [sum_comm, ← sum_sub_distrib]
  refine sum_congr rfl fun j _ => ?_
  have h := exp_error_exact n (t * Q j)
  have e : (∑ k ∈ range (n + 1), (-t) ^ k / (k.factorial : ℝ) * (c j * Q j ^ k))
      = c j * ∑ k ∈ range (n + 1), (-(t * Q j)) ^ k / (k.factorial : ℝ) := by
    rw [mul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [← neg_mul, mul_pow]; ring
  rw [e, ← mul_sub, h, ← neg_mul, mul_pow]; ring

/-- The sum over currents of `f`, damped by the photon. -/
noncomputable def cur (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ) : ℝ :=
  ∑ j ∈ S, c j * f j * Real.exp (-(t * Q j))

theorem cur_deriv (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ) :
    HasDerivAt (cur c Q S f) (-cur c Q S (fun j => f j * Q j) t) t := by
  have h : ∀ j ∈ S, HasDerivAt (fun t : ℝ => c j * f j * Real.exp (-(t * Q j)))
      (-(c j * (f j * Q j) * Real.exp (-(t * Q j)))) t := fun j _ => by
    refine ((((hasDerivAt_id t).mul_const (Q j)).neg).exp.const_mul (c j * f j)).congr_deriv ?_
    simp; ring
  have h2 := HasDerivAt.fun_sum h
  rw [sum_neg_distrib] at h2
  exact h2

/-- **The slope of the response.** The average `⟨f⟩` moves with the coupling by minus the truncated average
`⟨f Q⟩ - ⟨f⟩⟨Q⟩`. -/
theorem response_deriv (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ)
    (hZ : cur c Q S (fun _ => 1) t ≠ 0) :
    HasDerivAt (fun t => cur c Q S f t / cur c Q S (fun _ => 1) t)
      (-(cur c Q S (fun j => f j * Q j) t / cur c Q S (fun _ => 1) t
        - cur c Q S f t / cur c Q S (fun _ => 1) t
          * (cur c Q S Q t / cur c Q S (fun _ => 1) t))) t := by
  have h1 := cur_deriv c Q S f t
  have h2 := cur_deriv c Q S (fun _ => 1) t
  simp only [one_mul] at h2
  refine (h1.div h2 hZ).congr_deriv ?_
  have e : cur c Q S (fun j => Q j) t = cur c Q S Q t := rfl
  rw [e]
  field_simp
  ring

/-! ### Every order: the truncated averages -/

/-- The truncated average with `n` copies of the damping, from the plain averages `M n = ⟨f Q ^ n⟩` and
`z n = ⟨Q ^ n⟩`: what is left of `M n` once every split into two separate averages is taken off. -/
def trunc {R : Type*} [CommRing R] (M z : ℕ → R) (n : ℕ) : R :=
  M n - ∑ m : Fin n, (n.choose m : R) * trunc M z m * z (n - m)
termination_by n
decreasing_by exact m.2

theorem trunc_eq {R : Type*} [CommRing R] (M z : ℕ → R) (n : ℕ) :
    trunc M z n = M n - ∑ m ∈ range n, (n.choose m : R) * trunc M z m * z (n - m) := by
  rw [trunc, ← Fin.sum_univ_eq_sum_range (fun m => (n.choose m : R) * trunc M z m * z (n - m)) n]

/-- Pascal's rule for the splits. -/
theorem split_step {R : Type*} [CommRing R] (a : ℕ → R) (n : ℕ) :
    a n + ∑ m ∈ range n, (n.choose m : R) * a (m + 1) + ∑ m ∈ range n, (n.choose m : R) * a m
      = ∑ m ∈ range (n + 1), ((n + 1).choose m : R) * a m := by
  have h1 : a n + ∑ m ∈ range n, (n.choose m : R) * a m
      = ∑ m ∈ range (n + 1), (n.choose m : R) * a m := by
    rw [sum_range_succ]; simp; ring
  have h2 : ∑ m ∈ range (n + 1), ((n + 1).choose m : R) * a m
      = ∑ m ∈ range n, (n.choose m : R) * a (m + 1) + ∑ m ∈ range (n + 1), (n.choose m : R) * a m := by
    rw [sum_range_succ', sum_range_succ' (fun m => (n.choose m : R) * a m), ← add_assoc,
      ← sum_add_distrib]
    simp only [Nat.choose_succ_succ, Nat.cast_add, add_mul, Nat.choose_zero_right]
  rw [h2, ← h1]; ring

/-- The average of `f Q ^ n` at coupling `t`. -/
noncomputable def avg (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  cur c Q S (fun j => f j * Q j ^ n) t / cur c Q S (fun _ => 1) t

/-- The truncated average of `f` with `n` copies of the damping, at coupling `t`. -/
noncomputable def kap (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  trunc (fun k => avg c Q S f k t) (fun k => avg c Q S (fun _ => 1) k t) n

theorem avg_deriv (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (n : ℕ) (t : ℝ)
    (hZ : cur c Q S (fun _ => 1) t ≠ 0) :
    HasDerivAt (avg c Q S f n)
      (-(avg c Q S f (n + 1) t - avg c Q S f n t * avg c Q S (fun _ => 1) 1 t)) t := by
  have h := response_deriv c Q S (fun j => f j * Q j ^ n) t hZ
  have e1 : (fun j => f j * Q j ^ n * Q j) = fun j => f j * Q j ^ (n + 1) := by
    funext j; rw [pow_succ]; ring
  have e2 : (fun j => (1 : ℝ) * Q j ^ 1) = Q := by funext j; simp
  rw [e1] at h
  simp only [avg, e2]
  exact h

theorem kap_zero (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ) :
    kap c Q S f 0 t = cur c Q S f t / cur c Q S (fun _ => 1) t := by
  rw [kap, trunc_eq]
  simp only [range_zero, sum_empty, sub_zero, avg, pow_zero, mul_one]

/-- **Each step in the coupling adds one more copy of the damping to the truncated average.** -/
theorem kap_deriv (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ)
    (hZ : cur c Q S (fun _ => 1) t ≠ 0) (n : ℕ) :
    HasDerivAt (kap c Q S f n) (-kap c Q S f (n + 1) t) t := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have hfun : kap c Q S f n = fun s => avg c Q S f n s
        - ∑ m ∈ range n, (n.choose m : ℝ) * kap c Q S f m s * avg c Q S (fun _ => 1) (n - m) s := by
      funext s; exact trunc_eq _ _ n
    have hd := (avg_deriv c Q S f n t hZ).sub (HasDerivAt.fun_sum fun m (hm : m ∈ range n) =>
      ((ih m (mem_range.1 hm)).const_mul (n.choose m : ℝ)).mul
        (avg_deriv c Q S (fun _ => 1) (n - m) t hZ))
    have hn : kap c Q S f n t = avg c Q S f n t
        - ∑ m ∈ range n, (n.choose m : ℝ) * kap c Q S f m t * avg c Q S (fun _ => 1) (n - m) t :=
      congrFun hfun t
    have hs : kap c Q S f (n + 1) t = avg c Q S f (n + 1) t - ∑ m ∈ range (n + 1),
        ((n + 1).choose m : ℝ) * kap c Q S f m t * avg c Q S (fun _ => 1) (n + 1 - m) t :=
      trunc_eq _ _ (n + 1)
    rw [hfun]
    refine hd.congr_deriv ?_
    have hp := split_step (fun m => kap c Q S f m t * avg c Q S (fun _ => 1) (n + 1 - m) t) n
    simp only [Nat.add_sub_cancel_left, Nat.add_sub_add_right] at hp
    simp only [mul_assoc] at hs hn
    rw [hs, ← hp]
    have e : ∑ m ∈ range n, ((n.choose m : ℝ) * -kap c Q S f (m + 1) t * avg c Q S (fun _ => 1) (n - m) t
        + (n.choose m : ℝ) * kap c Q S f m t * -(avg c Q S (fun _ => 1) (n - m + 1) t
          - avg c Q S (fun _ => 1) (n - m) t * avg c Q S (fun _ => 1) 1 t))
        = -(∑ m ∈ range n, (n.choose m : ℝ) * (kap c Q S f (m + 1) t * avg c Q S (fun _ => 1) (n - m) t))
          - ∑ m ∈ range n, (n.choose m : ℝ) * (kap c Q S f m t * avg c Q S (fun _ => 1) (n + 1 - m) t)
          + (∑ m ∈ range n, (n.choose m : ℝ) * (kap c Q S f m t * avg c Q S (fun _ => 1) (n - m) t))
            * avg c Q S (fun _ => 1) 1 t := by
      rw [sum_mul, ← sum_neg_distrib, ← sum_sub_distrib, ← sum_add_distrib]
      refine sum_congr rfl fun m hm => ?_
      rw [Nat.sub_add_comm (mem_range.1 hm).le]; ring
    rw [e]
    linear_combination (-avg c Q S (fun _ => 1) 1 t) * hn

/-- Integration by parts along a chain of functions, each minus the derivative of the one before. -/
theorem chain_error (F : ℕ → ℝ → ℝ) (t : ℝ)
    (hF : ∀ k, ∀ u ∈ Set.Icc (0 : ℝ) 1, HasDerivAt (F k) (-F (k + 1) (u * t)) (u * t)) (n : ℕ) :
    F 0 t - ∑ m ∈ range (n + 1), (-t) ^ m / (m.factorial : ℝ) * F m 0
      = (-t) ^ (n + 1) / (n.factorial : ℝ) * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * F (n + 1) (u * t) := by
  have hG : ∀ k, ∀ u ∈ Set.uIcc (0 : ℝ) 1,
      HasDerivAt (fun u => F k (u * t)) (-F (k + 1) (u * t) * t) u := fun k u hu => by
    rw [Set.uIcc_of_le zero_le_one] at hu
    exact ((hF k u hu).comp u ((hasDerivAt_id u).mul_const t)).congr_deriv (by simp)
  have hc : ∀ k, ContinuousOn (fun u => F k (u * t)) (Set.uIcc 0 1) := fun k u hu =>
    (hG k u hu).continuousAt.continuousWithinAt
  have hi : ∀ k n : ℕ, IntervalIntegrable (fun u => (1 - u) ^ n * F k (u * t))
      MeasureTheory.volume 0 1 := fun k n =>
    ((Continuous.continuousOn (by fun_prop)).mul (hc k)).intervalIntegrable
  induction n with
  | zero =>
    have h := integral_eq_sub_of_hasDerivAt (hG 0) (((hc 1).neg.mul continuousOn_const).intervalIntegrable)
    rw [integral_mul_const, integral_neg] at h
    simp only [one_mul, zero_mul, zero_add] at h
    simp only [zero_add, range_one, sum_singleton, pow_zero, Nat.factorial_zero, Nat.cast_one, div_one,
      one_mul, pow_one]
    linarith
  | succ n ih =>
    have hd : ∀ u ∈ Set.uIcc (0 : ℝ) 1, HasDerivAt (fun u => -((1 - u) ^ (n + 1) * F (n + 1) (u * t)))
        ((n + 1) * ((1 - u) ^ n * F (n + 1) (u * t))
          + t * ((1 - u) ^ (n + 1) * F (n + 2) (u * t))) u := fun u hu => by
      have h1 : HasDerivAt (fun u : ℝ => (1 - u) ^ (n + 1)) (((n + 1 : ℕ) : ℝ) * (1 - u) ^ n * -1) u :=
        ((hasDerivAt_id u).const_sub 1).fun_pow (n + 1)
      refine (h1.mul (hG (n + 1) u hu)).neg.congr_deriv ?_
      push_cast; ring
    have h := integral_eq_sub_of_hasDerivAt hd (((hi _ _).const_mul _).add ((hi _ _).const_mul _))
    rw [integral_add ((hi _ _).const_mul _) ((hi _ _).const_mul _), integral_const_mul,
      integral_const_mul] at h
    simp at h
    have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
    have hf : (n.factorial : ℝ) ≠ 0 := by positivity
    rw [sum_range_succ, ← sub_sub, ih]
    simp only [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    rw [pow_succ (-t) (n + 1)]
    generalize (∫ u in (0 : ℝ)..1, (1 - u) ^ n * F (n + 1) (u * t)) = A at h ⊢
    generalize (∫ u in (0 : ℝ)..1, (1 - u) ^ (n + 1) * F (n + 2) (u * t)) = B at h ⊢
    generalize (-t) ^ (n + 1) = y
    field_simp
    linear_combination y * h

/-- **The exact error of the response after `n + 1` orders, as one truncated average.** -/
theorem response_error_exact (c Q : ι → ℝ) (S : Finset ι) (f : ι → ℝ) (t : ℝ)
    (hZ : ∀ u ∈ Set.Icc (0 : ℝ) 1, cur c Q S (fun _ => 1) (u * t) ≠ 0) (n : ℕ) :
    cur c Q S f t / cur c Q S (fun _ => 1) t
        - ∑ m ∈ range (n + 1), (-t) ^ m / (m.factorial : ℝ) * kap c Q S f m 0
      = (-t) ^ (n + 1) / (n.factorial : ℝ)
        * ∫ u in (0 : ℝ)..1, (1 - u) ^ n * kap c Q S f (n + 1) (u * t) := by
  rw [← kap_zero]
  exact chain_error (kap c Q S f) t (fun k u hu => kap_deriv c Q S f _ (hZ u hu) k) n

/-- **Independent parts drop out, at every order.** Two parts with product weights and added damping; the
observable sees the first part only. -/
theorem kap_independent {κ : Type*} (c Q f : ι → ℝ) (S : Finset ι) (c' Q' : κ → ℝ) (S' : Finset κ)
    (U : Set ℝ) (hU : IsOpen U) (h1 : ∀ t ∈ U, cur c Q S (fun _ => 1) t ≠ 0)
    (h2 : ∀ t ∈ U, cur c' Q' S' (fun _ => 1) t ≠ 0) (n : ℕ) :
    ∀ t ∈ U, kap (fun p : ι × κ => c p.1 * c' p.2) (fun p => Q p.1 + Q' p.2) (S ×ˢ S')
      (fun p => f p.1) n t = kap c Q S f n t := by
  have hp : ∀ (g : ι → ℝ) (t : ℝ), cur (fun p : ι × κ => c p.1 * c' p.2) (fun p => Q p.1 + Q' p.2)
      (S ×ˢ S') (fun p => g p.1) t = cur c Q S g t * cur c' Q' S' (fun _ => 1) t := fun g t => by
    simp only [cur, sum_mul_sum, sum_product]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [mul_add, neg_add, Real.exp_add]; ring
  induction n with
  | zero =>
    intro t ht
    rw [kap_zero, kap_zero, hp f t, hp (fun _ => 1) t, mul_div_mul_right _ _ (h2 t ht)]
  | succ n ih =>
    intro t ht
    have d1 := kap_deriv (fun p : ι × κ => c p.1 * c' p.2) (fun p => Q p.1 + Q' p.2) (S ×ˢ S')
      (fun p => f p.1) t (by rw [hp (fun _ => 1) t]; exact mul_ne_zero (h1 t ht) (h2 t ht)) n
    have d2 := kap_deriv c Q S f t (h1 t ht) n
    have e := Filter.eventuallyEq_of_mem (hU.mem_nhds ht) ih
    exact neg_injective (d1.unique (d2.congr_of_eventuallyEq e))

end QOU.StandardModel.CurrentSumError
