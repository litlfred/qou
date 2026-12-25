import QOU.MathlibExt.CurveZeta.WeightedMultisets
import QOU.MathlibExt.CurveZeta.RationalityArith
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.Splits

/-!
# Point counts from the numerator

`IsLogDeriv Q N` says `-X Q' = N Q` in `K⟦X⟧`. It is additive in `N` for products of `Q`, holds
for `1 - a X ^ d` with `N = ∑_{d ∣ r, r > 0} d a ^ (r / d) X ^ r`, and determines `N` when
`Q ≠ 0`. Applied to `L = (1 - X ^ δ) (1 - q ^ δ X ^ δ) Z` it gives
`N_r = [δ ∣ r] δ (1 + q ^ r) - ∑ α ^ r` over the reciprocal roots `α` of `L`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset Polynomial

namespace RiemannRoch

section logderiv

variable {K : Type*} [CommRing K]

/-- `-X Q' = N Q`. -/
def IsLogDeriv (Q N : PowerSeries K) : Prop :=
  -(PowerSeries.X * PowerSeries.derivative (R := K) Q) = N * Q

theorem IsLogDeriv.mul {Q Q' N N' : PowerSeries K} (h : IsLogDeriv Q N) (h' : IsLogDeriv Q' N') :
    IsLogDeriv (Q * Q') (N + N') := by
  unfold IsLogDeriv at *
  rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul]
  linear_combination Q' * h + Q * h'

theorem isLogDeriv_one : IsLogDeriv (1 : PowerSeries K) 0 := by
  unfold IsLogDeriv
  rw [Derivation.map_one_eq_zero]; simp

theorem IsLogDeriv.unique [IsDomain K] {Q N N' : PowerSeries K} (hQ : Q ≠ 0)
    (h : IsLogDeriv Q N) (h' : IsLogDeriv Q N') : N = N' :=
  mul_right_cancel₀ hQ (h.symm.trans h')

/-- The positive power sums of the `d`-th roots of `a`. -/
noncomputable def powSeries (d : ℕ) (a : K) : PowerSeries K :=
  PowerSeries.mk fun r => if d ∣ r ∧ r ≠ 0 then (d : K) * a ^ (r / d) else 0

theorem isLogDeriv_one_sub {d : ℕ} (hd : 0 < d) (a : K) :
    IsLogDeriv (1 - PowerSeries.C a * PowerSeries.X ^ d) (powSeries d a) := by
  unfold IsLogDeriv
  ext n
  have h1 : PowerSeries.coeff n (powSeries d a * (1 - PowerSeries.C a * PowerSeries.X ^ d)) =
      (if d ∣ n ∧ n ≠ 0 then (d : K) * a ^ (n / d) else 0) -
        a * (if d ≤ n then (if d ∣ n - d ∧ n - d ≠ 0 then (d : K) * a ^ ((n - d) / d) else 0)
          else 0) := by
    rw [mul_sub, mul_one, map_sub, mul_left_comm, PowerSeries.coeff_C_mul,
      PowerSeries.coeff_mul_X_pow']
    simp only [powSeries, PowerSeries.coeff_mk]
  have h2 : PowerSeries.coeff n (-(PowerSeries.X * PowerSeries.derivative (R := K)
      (1 - PowerSeries.C a * PowerSeries.X ^ d))) = if n = d then (d : K) * a else 0 := by
    cases n with
    | zero => simp [hd.ne]
    | succ n =>
      rw [map_neg, mul_comm PowerSeries.X, PowerSeries.coeff_succ_mul_X,
        PowerSeries.coeff_derivative, map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow,
        PowerSeries.coeff_one, if_neg n.succ_ne_zero]
      split_ifs with h
      · rw [← h]; push_cast; ring
      · ring
  rw [h1, h2]
  by_cases hn : d ∣ n
  · obtain ⟨m, rfl⟩ := hn
    rcases m with _ | _ | m
    · simp [hd.ne]
    · simp [hd.ne', Nat.div_self hd]
    · have e1 : d * (m + 1 + 1) - d = d * (m + 1) := by rw [Nat.mul_succ, Nat.add_sub_cancel]
      have e2 : d ≤ d * (m + 1 + 1) := Nat.le_mul_of_pos_right _ (by omega)
      have e3 : d * (m + 1 + 1) ≠ d := fun h => by
        have := Nat.eq_of_mul_eq_mul_left hd (h.trans (mul_one d).symm); omega
      rw [e1, if_neg e3, if_pos ⟨dvd_mul_right _ _, by positivity⟩, if_pos e2,
        if_pos ⟨dvd_mul_right _ _, by positivity⟩, Nat.mul_div_cancel_left _ hd,
        Nat.mul_div_cancel_left _ hd]
      ring
  · rw [if_neg fun h : n = d => hn (h ▸ dvd_rfl), if_neg fun h => hn h.1]
    split_ifs with h h'
    · exact absurd ((Nat.dvd_sub_iff_left h dvd_rfl).1 h'.1) hn
    · simp
    · simp

theorem isLogDeriv_multiset (s : Multiset K) :
    IsLogDeriv (s.map fun a => 1 - PowerSeries.C a * PowerSeries.X).prod
      (PowerSeries.mk fun r => if r = 0 then 0 else (s.map (· ^ r)).sum) := by
  induction s using Multiset.induction_on with
  | empty =>
    convert isLogDeriv_one (K := K) using 1
    ext n; simp
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.prod_cons]
    have h1 := isLogDeriv_one_sub (K := K) one_pos a
    rw [pow_one] at h1
    convert h1.mul ih using 1
    ext n
    simp only [powSeries, PowerSeries.coeff_mk, map_add, Multiset.map_cons, Multiset.sum_cons]
    by_cases hn : n = 0 <;> simp [hn]

theorem IsLogDeriv.map {K' : Type*} [CommRing K'] (f : K →+* K') {Q N : PowerSeries K}
    (h : IsLogDeriv Q N) : IsLogDeriv (Q.map f) (N.map f) := by
  unfold IsLogDeriv at *
  rw [← map_mul, ← h, map_neg, map_mul, PowerSeries.map_X]
  congr 2
  ext n; simp [PowerSeries.coeff_derivative]

end logderiv

section roots

/-- The reciprocal roots of an integer polynomial in a field `K`: the roots of its reverse. -/
noncomputable def recipRoots (K : Type*) [Field K] (Q : ℤ[X]) : Multiset K :=
  (Q.reverse.map (Int.castRingHom K)).roots

variable {K : Type*} [Field K]

theorem reverse_monic {Q : ℤ[X]} (h0 : Q.coeff 0 = 1) : Q.reverse.Monic := by
  rw [Monic, reverse_leadingCoeff, trailingCoeff,
    natTrailingDegree_eq_zero.2 (Or.inr (by rw [h0]; exact one_ne_zero)), h0]

theorem natDegree_reverse' {Q : ℤ[X]} (h0 : Q.coeff 0 = 1) : Q.reverse.natDegree = Q.natDegree := by
  rw [reverse_natDegree, natTrailingDegree_eq_zero.2 (Or.inr (by rw [h0]; exact one_ne_zero)),
    Nat.sub_zero]

theorem card_recipRoots {Q : ℤ[X]} (h0 : Q.coeff 0 = 1)
    (hs : Splits (RingHom.id K) (Q.reverse.map (Int.castRingHom K))) :
    Multiset.card (recipRoots K Q) = Q.natDegree := by
  rw [recipRoots, splits_iff_card_roots.1 hs, (reverse_monic h0).natDegree_map,
    natDegree_reverse' h0]

theorem reverse_prod_X_sub_C (s : Multiset K) :
    (s.map fun a => X - C a).prod.reverse = (s.map fun a => 1 - C a * X).prod := by
  induction s using Multiset.induction_on with
  | empty => simpa using reverse_C (1 : K)
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.prod_cons, Multiset.map_cons, Multiset.prod_cons,
      reverse_mul_of_domain, ih]
    congr 1
    ext n
    rw [coeff_reverse, natDegree_X_sub_C]
    rcases n with _ | _ | n
    · simp [revAt]
    · simp [revAt, coeff_X, coeff_one]
    · rw [revAt, Function.Embedding.coeFn_mk, if_neg (by omega)]
      simp [coeff_X, coeff_one]

theorem reflect_reflect' {R : Type*} [Semiring R] (N : ℕ) (f : R[X]) :
    reflect N (reflect N f) = f := by
  ext n; rw [coeff_reflect, coeff_reflect, revAt_invol]

/-- **`L = ∏ (1 - α X)`** over the reciprocal roots. -/
theorem map_eq_prod_recipRoots {Q : ℤ[X]} (h0 : Q.coeff 0 = 1)
    (hs : Splits (RingHom.id K) (Q.reverse.map (Int.castRingHom K))) :
    Q.map (Int.castRingHom K) = ((recipRoots K Q).map fun a => 1 - C a * X).prod := by
  have hm : (Q.reverse.map (Int.castRingHom K)).Monic := (reverse_monic h0).map _
  rw [recipRoots, ← reverse_prod_X_sub_C, ← eq_prod_roots_of_monic_of_splits_id hm hs, reverse,
    (reverse_monic h0).natDegree_map, natDegree_reverse' h0, reflect_map, reverse, reflect_reflect']

end roots

section symmetry

variable {K : Type*} [Field K]

/-- **The reciprocal roots are permuted by `α ↦ q / α`.** -/
theorem recipRoots_symm {q : ℕ} (hq : (q : K) ≠ 0) {m : ℕ} {Q : ℤ[X]} (h0 : Q.coeff 0 = 1)
    (hdeg : Q.natDegree = 2 * m)
    (hsymm : ∀ n ≤ 2 * m, (q : ℤ) ^ n * Q.coeff (2 * m - n) = (q : ℤ) ^ m * Q.coeff n)
    (hs : Splits (RingHom.id K) (Q.reverse.map (Int.castRingHom K))) :
    (recipRoots K Q).map (fun a => (q : K) / a) = recipRoots K Q := by
  set s := recipRoots K Q with hsdef
  have hR : Q.reverse.map (Int.castRingHom K) = (s.map fun a => X - C a).prod :=
    eq_prod_roots_of_monic_of_splits_id ((reverse_monic h0).map _) hs
  have hL := map_eq_prod_recipRoots h0 hs
  have hrc : ∀ n, Q.reverse.coeff n = if n ≤ 2 * m then Q.coeff (2 * m - n) else 0 := fun n => by
    rw [coeff_reverse, hdeg]
    split_ifs with hn
    · rw [revAt_le hn]
    · rw [revAt_eq_self_of_lt (by omega), coeff_eq_zero_of_natDegree_lt (by omega)]
  have hs0 : ∀ a ∈ s, a ≠ 0 := by
    rintro a ha rfl
    have h1 := isRoot_of_mem_roots ha
    rw [IsRoot, eval_map, eval₂_at_zero, hrc, if_pos (Nat.zero_le _), Nat.sub_zero] at h1
    have h2 := hsymm 0 (Nat.zero_le _)
    rw [pow_zero, one_mul, h0, mul_one, Nat.sub_zero] at h2
    rw [h2] at h1
    simp [hq] at h1
  have key : (Q.reverse.map (Int.castRingHom K)).comp (C (q : K) * X) =
      C ((q : K) ^ m) * Q.map (Int.castRingHom K) := by
    ext n
    rw [comp_C_mul_X_coeff, coeff_C_mul, coeff_map, coeff_map, hrc]
    split_ifs with hn
    · have := congrArg (Int.castRingHom K) (hsymm n hn)
      simp only [map_mul, map_pow, map_natCast] at this
      rw [mul_comm]; exact this
    · rw [coeff_eq_zero_of_natDegree_lt (by omega)]; simp
  rw [hR, hL, multiset_prod_comp, Multiset.map_map] at key
  have r1 : ((s.map ((fun p : K[X] => p.comp (C (q : K) * X)) ∘ fun a => X - C a)).prod).roots =
      s.map fun a => (q : K)⁻¹ * a := by
    have : (s.map ((fun p : K[X] => p.comp (C (q : K) * X)) ∘ fun a => X - C a)) =
        s.map fun a => C (q : K) * X - C a := Multiset.map_congr rfl fun a _ => by simp
    rw [this, roots_multiset_prod, Multiset.bind_map]
    · simp only [roots_C_mul_X_sub_C _ hq]
      exact Multiset.bind_singleton _ _
    · intro h
      obtain ⟨a, _, ha⟩ := Multiset.mem_map.1 h
      have := congrArg (fun p : K[X] => p.coeff 1) ha
      simp [hq] at this
  have r2 : (C ((q : K) ^ m) * (s.map fun a => 1 - C a * X).prod).roots = s.map fun a => a⁻¹ := by
    have e : ∀ a ∈ s, (1 - C a * X : K[X]).roots = {a⁻¹} := fun a ha => by
      rw [show (1 - C a * X : K[X]) = C (-a) * X - C (-1) by simp; ring,
        roots_C_mul_X_sub_C _ (neg_ne_zero.2 (hs0 a ha))]
      congr 1
      rw [inv_neg, neg_mul_neg, mul_one]
    rw [roots_C_mul _ (pow_ne_zero _ hq), roots_multiset_prod, Multiset.bind_map,
      Multiset.bind_congr e, Multiset.bind_singleton]
    intro h
    obtain ⟨a, _, ha⟩ := Multiset.mem_map.1 h
    have := congrArg (fun p : K[X] => p.coeff 0) ha
    simp at this
  have h3 : (s.map fun a => (q : K)⁻¹ * a) = s.map fun a => a⁻¹ := by rw [← r1, key, r2]
  have h4 := congrArg (Multiset.map fun a => (q : K) * a) h3
  rw [Multiset.map_map, Multiset.map_map] at h4
  have h5 : s.map ((fun a => (q : K) * a) ∘ fun a => (q : K)⁻¹ * a) = s := by
    conv_rhs => rw [← Multiset.map_id s]
    exact Multiset.map_congr rfl fun a _ => mul_inv_cancel_left₀ hq a
  exact (Multiset.map_congr rfl fun a _ => div_eq_mul_inv _ _).trans (h4.symm.trans h5)

end symmetry

section counts

variable {P : Type*} {deg : P → ℕ}

/-- The logarithmic derivative of the numerator, from `X Z' = N Z`. -/
theorem isLogDeriv_numer {q δ : ℕ} (hδ : 0 < δ) {Q : ℤ[X]}
    (hQ : (zetaDenom q δ : PowerSeries ℤ) * zetaSeries deg = (Q : PowerSeries ℤ))
    (hN : PowerSeries.X * PowerSeries.derivative (R := ℤ) (zetaSeries deg) =
      PowerSeries.mk (fun r => (pointCount deg r : ℤ)) * zetaSeries deg) :
    IsLogDeriv (Q : PowerSeries ℤ) (powSeries δ 1 + powSeries δ ((q : ℤ) ^ δ) +
      -PowerSeries.mk (fun r => (pointCount deg r : ℤ))) := by
  rw [← hQ]
  refine IsLogDeriv.mul ?_ ?_
  · have h1 := (isLogDeriv_one_sub hδ (1 : ℤ)).mul (isLogDeriv_one_sub hδ ((q : ℤ) ^ δ))
    convert h1 using 1
    simp only [zetaDenom, map_one, one_mul]
    push_cast
    simp
  · unfold IsLogDeriv
    rw [hN]; ring

/-- **The point counts**: for `r > 0`,
`N_r = [δ ∣ r] δ (1 + q ^ r) - ∑ α ^ r` over the reciprocal roots `α` of the numerator. -/
theorem pointCount_eq_sum {K : Type*} [Field K] {q δ : ℕ} (hδ : 0 < δ) {Q : ℤ[X]}
    (h0 : Q.coeff 0 = 1) (hs : Splits (RingHom.id K) (Q.reverse.map (Int.castRingHom K)))
    (hQ : (zetaDenom q δ : PowerSeries ℤ) * zetaSeries deg = (Q : PowerSeries ℤ))
    (hN : PowerSeries.X * PowerSeries.derivative (R := ℤ) (zetaSeries deg) =
      PowerSeries.mk (fun r => (pointCount deg r : ℤ)) * zetaSeries deg)
    {r : ℕ} (hr : 0 < r) :
    (pointCount deg r : K) = (if δ ∣ r then (δ : K) * (1 + (q : K) ^ r) else 0) -
      ((recipRoots K Q).map (· ^ r)).sum := by
  have h1 := (isLogDeriv_numer hδ hQ hN).map (Int.castRingHom K)
  have h2 := isLogDeriv_multiset (recipRoots K Q)
  have e : ((recipRoots K Q).map fun a => 1 - PowerSeries.C a * PowerSeries.X).prod =
      (Q : PowerSeries ℤ).map (Int.castRingHom K) := by
    rw [← Polynomial.polynomial_map_coe, map_eq_prod_recipRoots h0 hs,
      ← Polynomial.coeToPowerSeries.ringHom_apply, map_multiset_prod, Multiset.map_map]
    congr 1
    refine Multiset.map_congr rfl fun a _ => ?_
    simp
  rw [e] at h2
  have hne : (Q : PowerSeries ℤ).map (Int.castRingHom K) ≠ 0 := fun h => by
    have := congrArg (PowerSeries.coeff 0) h
    simp [h0] at this
  have h3 := congrArg (PowerSeries.coeff r) (h1.unique hne h2)
  simp only [PowerSeries.coeff_map, map_add, map_neg, powSeries, PowerSeries.coeff_mk, hr.ne',
    if_false, ne_eq, not_false_eq_true, and_true, one_pow, mul_one] at h3
  rw [← h3]
  split_ifs with hd
  · rw [← pow_mul, Nat.mul_div_cancel' hd]; simp; ring
  · simp

end counts

end RiemannRoch
