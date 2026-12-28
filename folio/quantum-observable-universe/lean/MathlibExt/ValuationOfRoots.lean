/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Degree.TrailingDegree
import Mathlib.RingTheory.Valuation.Basic

/-!
# The value of a root of a polynomial

Let `v` be an additive valuation on a commutative ring `K`, with values in a linearly ordered
group with a top element, and suppose that only `0` has the value `⊤`. If `x ≠ 0` is a root of a
non-zero polynomial `p`, then two different terms of `p` have the same value at `x`
(`AddValuation.exists_slope_of_isRoot`). This is the first step of the Newton polygon. It is a
statement about a valuation alone: no completeness, no algebraic closure and no Puiseux series are
used.

The consequence is `AddValuation.exists_nsmul_eq_zsmul_of_isRoot`. If every non-zero coefficient
of `p` has a value in `ℤ • γ`, then `n • v x = m • γ` for some integers with
`1 ≤ n ≤ natDegree p`. So the value of a root is a rational multiple of `γ`, with denominator at
most the degree.

`AddValuation.map_aeval_eq` and `AddValuation.exists_zsmul_of_mul_aeval_eq` supply the
hypothesis: if the non-zero scalars have value `0` and `v e > 0`, then a non-zero rational
expression in `e` has a value in `ℤ • v e`.
-/

namespace AddValuation

open Polynomial

section Sum

variable {R Γ ι : Type*} [Ring R] [LinearOrderedAddCommMonoidWithTop Γ]

/-- A finite sum with a unique term of least value has the value of that term. -/
theorem map_sum_eq_of_unique_min (v : AddValuation R Γ) [DecidableEq ι] {s : Finset ι}
    {f : ι → R} {j : ι} (hj : j ∈ s) (htop : v (f j) ≠ ⊤)
    (h : ∀ i ∈ s, i ≠ j → v (f j) < v (f i)) : v (∑ i ∈ s, f i) = v (f j) := by
  rw [← Finset.sum_erase_add s f hj]
  refine v.map_add_eq_of_lt_right (v.map_lt_sum htop fun i hi => ?_)
  exact h i (Finset.mem_of_mem_erase hi) (Finset.ne_of_mem_erase hi)

end Sum

/-- A value different from `⊤` comes from an additive unit. -/
theorem _root_.LinearOrderedAddCommGroupWithTop.exists_addUnits {Γ : Type*}
    [LinearOrderedAddCommGroupWithTop Γ] {g : Γ} (hg : g ≠ ⊤) : ∃ u : AddUnits Γ, (u : Γ) = g :=
  ⟨⟨g, -g, LinearOrderedAddCommGroupWithTop.add_neg_cancel_of_ne_top hg, by
    rw [add_comm]; exact LinearOrderedAddCommGroupWithTop.add_neg_cancel_of_ne_top hg⟩, rfl⟩

/-- Sums of values different from `⊤` are different from `⊤`. -/
theorem _root_.LinearOrderedAddCommGroupWithTop.add_nsmul_ne_top {Γ : Type*}
    [LinearOrderedAddCommGroupWithTop Γ] {a b : Γ} (ha : a ≠ ⊤) (hb : b ≠ ⊤) (n : ℕ) :
    a + n • b ≠ ⊤ := by
  obtain ⟨u, rfl⟩ := LinearOrderedAddCommGroupWithTop.exists_addUnits ha
  obtain ⟨w, rfl⟩ := LinearOrderedAddCommGroupWithTop.exists_addUnits hb
  intro h
  have h1 : ((u + n • w : AddUnits Γ) : Γ) + ((-(u + n • w) : AddUnits Γ) : Γ) = 0 :=
    AddUnits.add_neg _
  rw [AddUnits.val_add, AddUnits.val_nsmul_eq_nsmul_val, h, top_add] at h1
  exact LinearOrderedAddCommGroupWithTop.top_ne_zero h1

variable {K Γ : Type*} [CommRing K] [LinearOrderedAddCommGroupWithTop Γ] (v : AddValuation K Γ)

-- Ref: [gonshor1986] (leading exponents)
/-- **Two terms of least value.** At a root `x` of finite value of a non-zero polynomial, two
terms of different degree have the same value. -/
theorem exists_slope_of_isRoot (hv : ∀ a : K, v a = ⊤ → a = 0) {p : K[X]} (hp : p ≠ 0) {x : K}
    (hx : v x ≠ ⊤) (hroot : p.IsRoot x) :
    ∃ i j : ℕ, i < j ∧ j ≤ p.natDegree ∧ p.coeff i ≠ 0 ∧ p.coeff j ≠ 0 ∧
      v (p.coeff i) + i • v x = v (p.coeff j) + j • v x := by
  have hval : ∀ i, v (p.coeff i * x ^ i) = v (p.coeff i) + i • v x := fun i => by
    rw [v.map_mul, v.map_pow]
  obtain ⟨i, hi, hmin⟩ := p.support.exists_min_image (fun i => v (p.coeff i * x ^ i))
    (support_nonempty.mpr hp)
  have hi0 : p.coeff i ≠ 0 := mem_support_iff.mp hi
  have key : ∃ j ∈ p.support, j ≠ i ∧ v (p.coeff j * x ^ j) = v (p.coeff i * x ^ i) := by
    by_contra hcon
    push_neg at hcon
    have htop : v (p.coeff i * x ^ i) ≠ ⊤ := by
      rw [hval]
      exact LinearOrderedAddCommGroupWithTop.add_nsmul_ne_top (fun h => hi0 (hv _ h)) hx i
    have hs := v.map_sum_eq_of_unique_min
      (f := fun i => p.coeff i * x ^ i) hi htop fun j hj hne =>
      lt_of_le_of_ne (hmin j hj) (Ne.symm (hcon j hj hne))
    have h0 : ∑ j ∈ p.support, p.coeff j * x ^ j = 0 := by
      have h := hroot
      rwa [IsRoot, eval_eq_sum, Polynomial.sum_def] at h
    rw [h0, v.map_zero] at hs
    exact htop hs.symm
  obtain ⟨j, hj, hne, hEq⟩ := key
  rw [hval, hval] at hEq
  have hj0 : p.coeff j ≠ 0 := mem_support_iff.mp hj
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨j, i, h, le_natDegree_of_ne_zero hi0, hj0, hi0, hEq⟩
  · exact ⟨i, j, h, le_natDegree_of_ne_zero hj0, hi0, hj0, hEq.symm⟩

-- Ref: [gonshor1986] (leading exponents)
/-- **The value of a root is a rational multiple of `γ`.** If the non-zero coefficients of `p`
have values in `ℤ • γ`, then `n • v x = m • γ` with `1 ≤ n ≤ natDegree p`. -/
theorem exists_nsmul_eq_zsmul_of_isRoot (hv : ∀ a : K, v a = ⊤ → a = 0) {p : K[X]}
    (hp : p ≠ 0) {x : K} (hx : v x ≠ ⊤) (hroot : p.IsRoot x) {γ : Γ} (hγ : γ ≠ ⊤)
    (hcoeff : ∀ i, p.coeff i ≠ 0 → ∃ m : ℤ, v (p.coeff i) = m • γ) :
    ∃ (n : ℕ) (m : ℤ), 0 < n ∧ n ≤ p.natDegree ∧ n • v x = m • γ := by
  obtain ⟨i, j, hij, hj, hi0, hj0, h⟩ := v.exists_slope_of_isRoot hv hp hx hroot
  obtain ⟨a, ha⟩ := hcoeff i hi0
  obtain ⟨b, hb⟩ := hcoeff j hj0
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_lt hij
  refine ⟨n + 1, a - b, Nat.succ_pos n, by omega, ?_⟩
  obtain ⟨u, hu⟩ := LinearOrderedAddCommGroupWithTop.exists_addUnits hx
  obtain ⟨g, hg⟩ := LinearOrderedAddCommGroupWithTop.exists_addUnits hγ
  rw [ha, hb, ← hu, ← hg] at h
  rw [← hu, ← hg]
  have h' : a • g + i • u = b • g + (i + n + 1) • u := by
    apply AddUnits.ext
    push_cast
    exact h
  have h'' : (n + 1) • u = (a - b) • g := by
    rw [sub_zsmul, ← sub_eq_add_neg, eq_sub_iff_add_eq']
    rw [add_assoc, add_nsmul, ← add_assoc, add_right_comm] at h'
    exact (add_right_cancel h').symm
  have := congrArg (AddUnits.val) h''
  push_cast at this
  exact this

section RationalExpressions

variable {S : Type*} [CommRing S] [Algebra S K]

/-- If the non-zero scalars have value `0` and `0 < v e`, then the value of `r(e)` is the least
degree in `r` times `v e`. -/
theorem map_aeval_eq (hS : ∀ s : S, s ≠ 0 → v (algebraMap S K s) = 0) {e : K} (he : v e ≠ ⊤)
    (hpos : 0 < v e) {r : S[X]} (hr : r ≠ 0) :
    v (aeval e r) = r.natTrailingDegree • v e := by
  have hval : ∀ i ∈ r.support, v (algebraMap S K (r.coeff i) * e ^ i) = i • v e := fun i hi => by
    rw [v.map_mul, v.map_pow, hS _ (mem_support_iff.mp hi), zero_add]
  have hj := natTrailingDegree_mem_support_of_nonzero hr
  have hjt : r.natTrailingDegree • v e ≠ ⊤ := by
    have := LinearOrderedAddCommGroupWithTop.add_nsmul_ne_top
      (LinearOrderedAddCommGroupWithTop.top_ne_zero (α := Γ)).symm he r.natTrailingDegree
    rwa [zero_add] at this
  rw [aeval_eq_sum_range, ← hval _ hj]
  simp only [Algebra.smul_def]
  rw [← Finset.sum_subset (supp_subset_range (Nat.lt_succ_self _)) fun i _ hi => by
    rw [notMem_support_iff.mp hi, _root_.map_zero, zero_mul]]
  refine v.map_sum_eq_of_unique_min (f := fun i => algebraMap S K (r.coeff i) * e ^ i) hj
    (by rw [hval _ hj]; exact hjt) fun i hi hne => ?_
  rw [hval _ hj, hval _ hi]
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt
    (lt_of_le_of_ne (natTrailingDegree_le_of_mem_supp i hi) hne.symm)
  rw [add_assoc, add_nsmul]
  calc r.natTrailingDegree • v e = r.natTrailingDegree • v e + 0 := (add_zero _).symm
    _ < _ := LinearOrderedAddCommGroupWithTop.strictMono_add_right_of_ne_top _ hjt
        (nsmul_pos hpos (Nat.succ_ne_zero k))

/-- If `c * s(e) = r(e)` with `s(e) ≠ 0`, so that `c` is the quotient `r(e) / s(e)`, and `c` is not
zero, then `c` has a value in `ℤ • v e`. -/
theorem exists_zsmul_of_mul_aeval_eq (hv : ∀ a : K, v a = ⊤ → a = 0)
    (hS : ∀ s : S, s ≠ 0 → v (algebraMap S K s) = 0) {e : K} (he : v e ≠ ⊤) (hpos : 0 < v e)
    {c : K} (hc : c ≠ 0) {r s : S[X]} (hs0 : aeval e s ≠ 0) (h : c * aeval e s = aeval e r) :
    ∃ m : ℤ, v c = m • v e := by
  have hs : s ≠ 0 := by rintro rfl; simp at hs0
  have h1 := congrArg v h
  rw [v.map_mul, v.map_aeval_eq hS he hpos hs] at h1
  have hct : v c ≠ ⊤ := fun h => hc (hv _ h)
  have hr : r ≠ 0 := by
    rintro rfl
    rw [_root_.map_zero, v.map_zero] at h1
    exact LinearOrderedAddCommGroupWithTop.add_nsmul_ne_top hct he _ h1
  refine ⟨(r.natTrailingDegree : ℤ) - s.natTrailingDegree, ?_⟩
  obtain ⟨u, hu⟩ := LinearOrderedAddCommGroupWithTop.exists_addUnits he
  obtain ⟨w, hw⟩ := LinearOrderedAddCommGroupWithTop.exists_addUnits hct
  rw [v.map_aeval_eq hS he hpos hr, ← hu, ← hw] at h1
  have h2 : w + s.natTrailingDegree • u = r.natTrailingDegree • u := by
    apply AddUnits.ext
    push_cast
    exact h1
  have h3 : w = ((r.natTrailingDegree : ℤ) - s.natTrailingDegree) • u := by
    rw [sub_zsmul, natCast_zsmul, natCast_zsmul]
    exact eq_sub_of_add_eq h2
  have h4 := congrArg AddUnits.val h3
  rw [← hw, ← hu, h4]
  push_cast
  rfl

-- Ref: [gonshor1986] (leading exponents)
/-- **Roots of polynomials over the rational expressions in `e`.** If every coefficient `c` of `p`
is a quotient `r(e) / s(e)`, then the value of a root is a rational multiple of `v e`, with
denominator at most the degree of `p`. -/
theorem exists_nsmul_eq_zsmul_of_isRoot_of_rational (hv : ∀ a : K, v a = ⊤ → a = 0)
    (hS : ∀ s : S, s ≠ 0 → v (algebraMap S K s) = 0) {e : K} (he : v e ≠ ⊤) (hpos : 0 < v e)
    {p : K[X]} (hp : p ≠ 0)
    (hrat : ∀ i, ∃ r s : S[X], aeval e s ≠ 0 ∧ p.coeff i * aeval e s = aeval e r)
    {x : K} (hx : v x ≠ ⊤) (hroot : p.IsRoot x) :
    ∃ (n : ℕ) (m : ℤ), 0 < n ∧ n ≤ p.natDegree ∧ n • v x = m • v e := by
  refine v.exists_nsmul_eq_zsmul_of_isRoot hv hp hx hroot he fun i hi => ?_
  obtain ⟨r, s, hs, h⟩ := hrat i
  exact v.exists_zsmul_of_mul_aeval_eq hv hS he hpos hi hs h

end RationalExpressions

end AddValuation
