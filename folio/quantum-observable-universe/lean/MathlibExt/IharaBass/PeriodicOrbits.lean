/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The Euler product over the periodic orbits of a map

Let `T : Ω → Ω` be a map with finitely many points of each period, and let `φ : Ω → R` give weights in a commutative ring. A periodic
orbit `c` has a length `|c|` and a weight `w(c)`, the product of `φ` over its points. Let

`Z k = Σ_{T^k x = x} φ(x) φ(T x) ⋯ φ(T^{k-1} x)`.

* `periodic_sum_eq`: `Z n = Σ_{|c| ∣ n} |c| · w(c)^{n/|c|}`, the sum over the periodic orbits.
* `euler_newton`: the coefficients `q_m` of `∏_c (1 − w(c) u^{|c|})` satisfy Newton's recursion
  `m q_m + Σ_{k < m} q_{m−(k+1)} Z(k+1) = 0`.
* `coeff_eq_of_newton`: over a ring in which the positive integers are not zero divisors, this recursion determines the coefficients.

The product runs over any finite set of orbits that contains all orbits of length at most `N`, and the statements are for the coefficients
up to `N`. So nothing has to converge.
-/

set_option autoImplicit false

namespace PeriodicOrbits

open Function PowerSeries

variable {Ω R : Type*} [CommRing R] (T : Ω → Ω) (φ : Ω → R)

/-- The product of the weights along `n` steps. -/
def wt (n : ℕ) (x : Ω) : R := ∏ i ∈ Finset.range n, φ (T^[i] x)

/-- The weight of a cycle: the product over its points. -/
def orbitWt (c : Cycle Ω) : R := (c.toMultiset.map φ).prod

/-- The periodic orbits of `T`. -/
def orbits : Set (Cycle Ω) := {c | ∃ x ∈ periodicPts T, periodicOrbit T x = c}

theorem orbitWt_periodicOrbit (x : Ω) : orbitWt φ (periodicOrbit T x) = wt T φ (minimalPeriod T x) x := by
  rw [orbitWt, periodicOrbit, Cycle.coe_toMultiset, Multiset.map_coe, Multiset.prod_coe, List.map_map]
  rfl

variable {T}

theorem wt_mul {d : ℕ} {x : Ω} (hx : IsPeriodicPt T d x) (m : ℕ) : wt T φ (d * m) x = wt T φ d x ^ m := by
  induction m with
  | zero => simp [wt]
  | succ m ih =>
    rw [Nat.mul_succ, wt, Finset.prod_range_add, pow_succ, ← ih]
    refine congrArg (_ * ·) (Finset.prod_congr rfl fun i _ => ?_)
    rw [Nat.add_comm, iterate_add_apply, (hx.mul_const m).eq]

/-- The points of period `n` on one orbit. -/
theorem sum_orbit {n : ℕ} {x : Ω} (hx : x ∈ periodicPts T) (hn : minimalPeriod T x ∣ n) :
    ∑ᶠ y ∈ {y | IsPeriodicPt T n y ∧ periodicOrbit T y = periodicOrbit T x}, wt T φ n y =
      (minimalPeriod T x : R) * orbitWt φ (periodicOrbit T x) ^ (n / minimalPeriod T x) := by
  have hd := minimalPeriod_pos_of_mem_periodicPts hx
  have key : ∀ y, periodicOrbit T y = periodicOrbit T x → IsPeriodicPt T n y →
      wt T φ n y = orbitWt φ (periodicOrbit T x) ^ (n / minimalPeriod T x) := fun y h _ => by
    have h1 : minimalPeriod T y = minimalPeriod T x := by rw [← periodicOrbit_length, h, periodicOrbit_length]
    conv_lhs => rw [← Nat.mul_div_cancel' hn, ← h1]
    rw [wt_mul φ (isPeriodicPt_minimalPeriod T y), ← orbitWt_periodicOrbit, h, h1]
  have hset : {y | IsPeriodicPt T n y ∧ periodicOrbit T y = periodicOrbit T x} =
      (fun i => T^[i] x) '' (Finset.range (minimalPeriod T x) : Set ℕ) := by
    ext y
    constructor
    · rintro ⟨h1, h2⟩
      have hy : y ∈ periodicPts T := by
        by_contra hn'
        have := periodicOrbit_eq_nil_of_not_periodic_pt hn'
        rw [h2, periodicOrbit_eq_nil_iff_not_periodic_pt] at this
        exact this hx
      have := self_mem_periodicOrbit hy
      rw [h2, mem_periodicOrbit_iff hx] at this
      obtain ⟨i, rfl⟩ := this
      exact ⟨i % minimalPeriod T x, by simpa using Nat.mod_lt _ hd, iterate_mod_minimalPeriod_eq⟩
    · rintro ⟨i, -, rfl⟩
      exact ⟨((isPeriodicPt_iff_minimalPeriod_dvd.2 hn).apply_iterate i), periodicOrbit_apply_iterate_eq hx i⟩
  rw [finsum_mem_congr rfl (fun y hy => key y hy.2 hy.1), hset,
    finsum_mem_image (fun i hi j hj h => iterate_injOn_Iio_minimalPeriod (by simpa using hi) (by simpa using hj) h),
    finsum_mem_coe_finset, Finset.sum_const, Finset.card_range, nsmul_eq_mul]

/-- **The points of period `n`, sorted by their orbits.** `S` is a finite set of orbits that contains all orbits of length at most `N`. -/
theorem periodic_sum_eq {N : ℕ} {S : Finset (Cycle Ω)} (hS : ∀ c ∈ S, c ∈ orbits T) (hN : ∀ c ∈ orbits T, c.length ≤ N → c ∈ S)
    {n : ℕ} (h1 : n ≠ 0) (h2 : n ≤ N) (hfin : {x | IsPeriodicPt T n x}.Finite) :
    ∑ᶠ x ∈ {x | IsPeriodicPt T n x}, wt T φ n x =
      ∑ c ∈ S, if c.length ∣ n then (c.length : R) * orbitWt φ c ^ (n / c.length) else 0 := by
  have hU : {x | IsPeriodicPt T n x} = ⋃ c ∈ (S : Set (Cycle Ω)), {x | IsPeriodicPt T n x ∧ periodicOrbit T x = c} := by
    ext x
    simp only [Set.mem_setOf_eq, Set.mem_iUnion, Finset.mem_coe, exists_prop]
    refine ⟨fun h => ⟨_, hN _ ⟨x, ⟨n, Nat.pos_of_ne_zero h1, h⟩, rfl⟩ ?_, h, rfl⟩, fun ⟨_, _, h, _⟩ => h⟩
    rw [periodicOrbit_length]
    exact (Nat.le_of_dvd (Nat.pos_of_ne_zero h1) h.minimalPeriod_dvd).trans h2
  rw [hU, finsum_mem_biUnion (fun c _ c' _ hc => Set.disjoint_left.2 fun x hx hx' => hc (hx.2.symm.trans hx'.2)) S.finite_toSet
    (fun c _ => hfin.subset fun x hx => hx.1), finsum_mem_coe_finset]
  refine Finset.sum_congr rfl fun c hc => ?_
  obtain ⟨x, hx, rfl⟩ := hS c hc
  rw [periodicOrbit_length]
  split_ifs with hd
  · exact sum_orbit φ hx hd
  · refine finsum_mem_eq_zero_of_forall_eq_zero fun y hy => (hd ?_).elim
    rw [← periodicOrbit_length, ← hy.2, periodicOrbit_length]
    exact hy.1.minimalPeriod_dvd

/-! ## The product -/

/-- `ℓ Σ_{k ≥ 1} a^k u^{kℓ}`. -/
noncomputable def logTerm (a : R) (l : ℕ) : R⟦X⟧ := PowerSeries.mk fun k => if k ≠ 0 ∧ l ∣ k then (l : R) * a ^ (k / l) else 0

theorem factor_mul_logTerm (a : R) {l : ℕ} (hl : l ≠ 0) :
    (1 - C a * X ^ l) * logTerm a l = (l : R⟦X⟧) * (C a * X ^ l) := by
  ext n
  rw [sub_mul, one_mul, map_sub, mul_assoc, coeff_C_mul, coeff_X_pow_mul', ← map_natCast (C (R := R)), coeff_C_mul, coeff_C_mul,
    coeff_X_pow, logTerm, coeff_mk]
  by_cases hd : l ∣ n
  · obtain ⟨m, rfl⟩ := hd
    rcases m with _ | _ | m
    · simp [hl.symm]
    · simp [hl, Nat.pos_of_ne_zero hl]
    · have e1 : l * (m + 1 + 1) - l = l * (m + 1) := by rw [Nat.mul_succ l (m + 1)]; omega
      have e2 : l * (m + 1 + 1) ≠ l := fun h => by
        have := Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hl) (h.trans (Nat.mul_one l).symm); omega
      rw [if_pos ⟨by positivity, Dvd.intro _ rfl⟩, if_pos (Nat.le_mul_of_pos_right l (by omega)), coeff_mk, e1,
        if_pos ⟨by positivity, Dvd.intro _ rfl⟩, if_neg e2, Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hl),
        Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hl)]
      ring
  · have e : n ≠ l := fun h => hd (h ▸ dvd_rfl)
    rw [if_neg fun h => hd h.2, if_neg e]
    split_ifs with h
    · rw [coeff_mk, if_neg fun h' => hd ((Nat.dvd_sub_iff_left h dvd_rfl).1 h'.2)]; simp
    · simp

/-- The logarithmic derivative of the product, without a division. -/
theorem X_mul_derivative_prod {κ : Type*} (S : Finset κ) (a : κ → R) (l : κ → ℕ) (hl : ∀ c ∈ S, l c ≠ 0) :
    X * d⁄dX (∏ c ∈ S, (1 - C (a c) * X ^ l c)) + (∏ c ∈ S, (1 - C (a c) * X ^ l c)) * ∑ c ∈ S, logTerm (a c) (l c) = 0 := by
  induction S using Finset.cons_induction with
  | empty => simp
  | cons c S hc ih =>
    have ih := ih fun c' h => hl c' (Finset.mem_cons_of_mem h)
    have h0 := hl c (Finset.mem_cons_self c S)
    have h := factor_mul_logTerm (a c) h0
    rw [Finset.prod_cons, Finset.sum_cons, Derivation.leibniz, smul_eq_mul, smul_eq_mul]
    have hd : X * d⁄dX (1 - C (a c) * X ^ l c) = -((l c : R⟦X⟧) * (C (a c) * X ^ l c)) := by
      obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero h0
      rw [hn, map_sub, Derivation.leibniz, Derivation.leibniz_pow, derivative_X, derivative_C, Derivation.map_one_eq_zero]
      simp only [smul_eq_mul, nsmul_eq_mul, Nat.succ_sub_one, Nat.succ_eq_add_one]
      ring
    linear_combination (1 - C (a c) * X ^ l c) * ih + (∏ c ∈ S, (1 - C (a c) * X ^ l c)) * hd + (∏ c ∈ S, (1 - C (a c) * X ^ l c)) * h

/-- The recursion for the coefficients of a power series `Q` with `u Q′ + Q M = 0`. -/
theorem newton_of_derivative {Q M : R⟦X⟧} (h : X * d⁄dX Q + Q * M = 0) (h0 : coeff 0 M = 0) (m : ℕ) :
    (m : R) * coeff m Q + ∑ k ∈ Finset.range m, coeff (m - (k + 1)) Q * coeff (k + 1) M = 0 := by
  have h' := congrArg (coeff m) h
  rw [map_add, map_zero, mul_comm Q M, coeff_mul m M Q, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, Finset.sum_range_succ', h0,
    zero_mul, add_zero] at h'
  rw [← h']
  congr 1
  · rcases m with _ | m
    · simp
    · rw [coeff_succ_X_mul, coeff_derivative]; push_cast; ring
  · exact Finset.sum_congr rfl fun k _ => mul_comm _ _

/-- **The product over the periodic orbits satisfies Newton's recursion.** -/
theorem euler_newton {N : ℕ} {S : Finset (Cycle Ω)} (hS : ∀ c ∈ S, c ∈ orbits T) (hN : ∀ c ∈ orbits T, c.length ≤ N → c ∈ S)
    (hfin : ∀ n, n ≠ 0 → {x | IsPeriodicPt T n x}.Finite) {m : ℕ} (hm : m ≤ N) :
    (m : R) * coeff m (∏ c ∈ S, (1 - C (orbitWt φ c) * X ^ c.length)) +
      ∑ k ∈ Finset.range m, coeff (m - (k + 1)) (∏ c ∈ S, (1 - C (orbitWt φ c) * X ^ c.length)) *
        ∑ᶠ x ∈ {x | IsPeriodicPt T (k + 1) x}, wt T φ (k + 1) x = 0 := by
  have hl : ∀ c ∈ S, c.length ≠ 0 := fun c hc => by
    obtain ⟨x, hx, rfl⟩ := hS c hc
    rw [periodicOrbit_length]
    exact (minimalPeriod_pos_of_mem_periodicPts hx).ne'
  rw [← newton_of_derivative (X_mul_derivative_prod S (orbitWt φ) Cycle.length hl) (by simp [logTerm]) m]
  refine congrArg _ (Finset.sum_congr rfl fun k hk => congrArg _ ?_)
  rw [periodic_sum_eq φ hS hN k.succ_ne_zero ((Finset.mem_range.1 hk).trans_le hm) (hfin _ k.succ_ne_zero), map_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  simp [logTerm]

/-- **Newton's recursion determines the coefficients**, when the positive integers are not zero divisors. -/
theorem coeff_eq_of_newton (hR : ∀ (n : ℕ) (r : R), n ≠ 0 → (n : R) * r = 0 → r = 0) {N : ℕ} {q q' z : ℕ → R} (h0 : q 0 = q' 0)
    (h : ∀ m ≤ N, (m : R) * q m + ∑ k ∈ Finset.range m, q (m - (k + 1)) * z k = 0)
    (h' : ∀ m ≤ N, (m : R) * q' m + ∑ k ∈ Finset.range m, q' (m - (k + 1)) * z k = 0) {m : ℕ} (hm : m ≤ N) : q m = q' m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    rcases eq_or_ne m 0 with rfl | hm0
    · exact h0
    refine sub_eq_zero.1 (hR m _ hm0 ?_)
    have e : ∑ k ∈ Finset.range m, q (m - (k + 1)) * z k = ∑ k ∈ Finset.range m, q' (m - (k + 1)) * z k :=
      Finset.sum_congr rfl fun k hk => by
        have := Finset.mem_range.1 hk
        rw [ih (m - (k + 1)) (by omega) (by omega)]
    linear_combination h m hm - h' m hm - e

end PeriodicOrbits
