/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Lattices of dimension at most four are well-coordinated

A lattice is a `ℤ`-module `M` with a positive definite symmetric form `B` valued in an ordered
commutative ring. Join two lattice points when they differ by a minimal vector. The ball of radius
`r` in this graph is contained in the `r`-fold dilate of the contact polytope, the convex hull of
the minimal vectors, and the lattice is well-coordinated when every lattice point of the dilate lies
in the ball ([conway-sloane1997]).

`wellCoordinated` proves this when every linearly independent set has at most four elements. A
lattice point of the dilate is a combination of independent minimal vectors `v`, and taking off the
integral parts of the coefficients leaves a point `w = ∑ θ_v v` with `0 ≤ θ_v < 1`. Lowering some of
the `θ_v` by one gives, on average, a vector of norm `∑ θ_v (1 - θ_v) m ≤ m`, where `m` is the
minimal norm. So `w = 0`, or there are four vectors, every `θ_v` is one half and every choice of
signs in `(± v₁ ± v₂ ± v₃ ± v₄) / 2` gives a minimal vector. In the last case `w` is itself
minimal, one step replaces weight two, and the lattice point is reached early.

-- Ref: [conway-sloane1997] J. H. Conway, N. J. A. Sloane, Low-dimensional lattices VII:
--      Coordination sequences, Proc. R. Soc. Lond. A 453 (1997), 2369–2389, Theorem 2.6.
-/

set_option autoImplicit false

namespace MathlibExt.WellCoordinated

open Finset

/-! ### Balls and dilates -/

section Steps

variable {M : Type*} [AddCommGroup M] (S : Set M)

/-- `u` is a sum of at most `r` steps from `S`: it lies within `r` steps of the origin. -/
def InBall (r : ℕ) (u : M) : Prop :=
  ∃ l : List M, l.length ≤ r ∧ (∀ v ∈ l, v ∈ S) ∧ l.sum = u

/-- `u` is a combination of steps with non-negative rational coefficients `c v / N` of sum
at most `r`: it lies in the `r`-fold dilate of the convex hull of `S` and the origin. -/
def InDilate (r : ℕ) (u : M) : Prop :=
  ∃ (s : Finset M) (c : M → ℤ) (N : ℤ), 0 < N ∧ (∀ v ∈ s, v ∈ S ∧ 0 ≤ c v) ∧
    N • u = ∑ v ∈ s, c v • v ∧ ∑ v ∈ s, c v ≤ N * r

variable {S}

theorem InBall.add {r r' : ℕ} {u u' : M} (h : InBall S r u) (h' : InBall S r' u') :
    InBall S (r + r') (u + u') := by
  obtain ⟨l, hl, hm, rfl⟩ := h
  obtain ⟨l', hl', hm', rfl⟩ := h'
  refine ⟨l ++ l', by simp; omega, fun v hv => ?_, by simp⟩
  rcases List.mem_append.1 hv with h | h
  exacts [hm v h, hm' v h]

theorem inBall_nsmul {v : M} (hv : v ∈ S) (n : ℕ) : InBall S n (n • v) :=
  ⟨List.replicate n v, by simp, fun w hw => (List.eq_of_mem_replicate hw) ▸ hv, by simp⟩

theorem InBall.mono {r r' : ℕ} {u : M} (h : InBall S r u) (hr : r ≤ r') : InBall S r' u :=
  let ⟨l, hl, h⟩ := h
  ⟨l, hl.trans hr, h⟩

/-- A combination of steps with natural coefficients lies in the ball of its weight. -/
theorem inBall_sum (s : Finset M) (n : M → ℤ) (hs : ∀ v ∈ s, v ∈ S ∧ 0 ≤ n v) :
    InBall S (∑ v ∈ s, n v).toNat (∑ v ∈ s, n v • v) := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨[], by simp⟩
  | cons a s ha ih =>
    have h1 := hs a (mem_cons_self a s)
    have h2 : ∀ v ∈ s, v ∈ S ∧ 0 ≤ n v := fun v hv => hs v (mem_cons_of_mem hv)
    rw [sum_cons, sum_cons, Int.toNat_add h1.2 (sum_nonneg fun v hv => (h2 v hv).2)]
    refine InBall.add ?_ (ih h2)
    have h := inBall_nsmul h1.1 (n a).toNat
    rwa [← natCast_zsmul, Int.toNat_of_nonneg h1.2] at h

/-- The ball lies in the dilate. -/
theorem InBall.inDilate [DecidableEq M] {r : ℕ} {u : M} (h : InBall S r u) : InDilate S r u := by
  obtain ⟨l, hl, hm, rfl⟩ := h
  refine ⟨l.toFinset, fun v => l.count v, 1, one_pos,
    fun v hv => ⟨hm v (List.mem_toFinset.1 hv), by positivity⟩, ?_, ?_⟩
  · simp [Finset.sum_list_count]
  · have := List.sum_toFinset_count_eq_length l
    simp only [one_mul]
    rw [← Nat.cast_sum, this]
    exact_mod_cast hl

/-! ### Independent steps -/

/-- **Carathéodory's theorem with weights**: the steps may be taken independent. -/
theorem InDilate.exists_independent {r : ℕ} {u : M} (h : InDilate S r u) :
    ∃ (s : Finset M) (c : M → ℤ) (N : ℤ), 0 < N ∧ (∀ v ∈ s, v ∈ S ∧ 0 ≤ c v) ∧
      N • u = ∑ v ∈ s, c v • v ∧ ∑ v ∈ s, c v ≤ N * r ∧
      ∀ g : M → ℤ, ∑ v ∈ s, g v • v = 0 → ∀ v ∈ s, g v = 0 := by
  obtain ⟨s, h⟩ := h
  induction hk : s.card using Nat.strong_induction_on generalizing s with
  | _ k ih =>
  subst hk
  obtain ⟨c, N, hN, hs, hu, hr⟩ := h
  by_cases hi : ∀ g : M → ℤ, ∑ v ∈ s, g v • v = 0 → ∀ v ∈ s, g v = 0
  · exact ⟨s, c, N, hN, hs, hu, hr, hi⟩
  push_neg at hi
  -- a relation of non-negative weight with a positive coefficient
  obtain ⟨g, hg, hg0, a, has, hga⟩ : ∃ g : M → ℤ, ∑ v ∈ s, g v • v = 0 ∧ 0 ≤ ∑ v ∈ s, g v ∧
      ∃ v ∈ s, 0 < g v := by
    obtain ⟨g, hg, b, hb, hgb⟩ := hi
    have key : ∀ g : M → ℤ, g b ≠ 0 → 0 ≤ ∑ v ∈ s, g v → ∃ v ∈ s, 0 < g v := fun g hgb h => by
      by_contra hc
      push_neg at hc
      exact hgb ((sum_eq_zero_iff_of_nonpos hc).1 (le_antisymm (sum_nonpos hc) h) b hb)
    rcases le_total 0 (∑ v ∈ s, g v) with h | h
    · exact ⟨g, hg, h, key g hgb h⟩
    · have h' : 0 ≤ ∑ v ∈ s, (-g) v := by simpa using h
      exact ⟨-g, by simp [hg], h', key (-g) (by simpa using hgb) h'⟩
  -- the coefficient that vanishes first
  obtain ⟨b, hb, hmin⟩ : ∃ b ∈ s.filter fun v => 0 < g v, ∀ v ∈ s.filter fun v => 0 < g v,
      c b * g v ≤ c v * g b := by
    have hP : ∀ t : Finset M, t.Nonempty → (∀ v ∈ t, 0 < g v) →
        ∃ b ∈ t, ∀ v ∈ t, c b * g v ≤ c v * g b := fun t ht => by
      induction ht using Finset.Nonempty.cons_induction with
      | singleton x => exact fun _ => ⟨x, by simp, by simp⟩
      | cons x t hx _ ih =>
        intro hpos
        obtain ⟨b, hb, hm⟩ := ih fun v hv => hpos v (mem_cons_of_mem hv)
        have hgx := hpos x (mem_cons_self x t)
        have hgb := hpos b (mem_cons_of_mem hb)
        rcases le_total (c b * g x) (c x * g b) with h | h
        · exact ⟨b, mem_cons_of_mem hb, fun v hv => (mem_cons.1 hv).elim (· ▸ h) (hm v)⟩
        · refine ⟨x, mem_cons_self x t, fun v hv => (mem_cons.1 hv).elim (fun h => h ▸ le_rfl)
            fun hv => ?_⟩
          have hgv := hpos v (mem_cons_of_mem hv)
          have h1 := mul_le_mul_of_nonneg_right h hgv.le
          have h2 := mul_le_mul_of_nonneg_right (hm v hv) hgx.le
          refine le_of_mul_le_mul_right (a := g b) ?_ hgb
          linarith [mul_right_comm (c b) (g x) (g v), mul_right_comm (c x) (g b) (g v),
            mul_right_comm (c v) (g b) (g x)]
    exact hP _ ⟨a, mem_filter.2 ⟨has, hga⟩⟩ fun v hv => (mem_filter.1 hv).2
  obtain ⟨hbs, hgb⟩ := mem_filter.1 hb
  have hcb := (hs b hbs).2
  let c' : M → ℤ := fun v => g b * c v - c b * g v
  have hc' : ∀ v ∈ s, 0 ≤ c' v := fun v hv => by
    rcases lt_or_ge 0 (g v) with h | h
    · have := hmin v (mem_filter.2 ⟨hv, h⟩)
      simp only [c']; linarith [mul_comm (c v) (g b)]
    · have h1 := mul_nonneg hgb.le (hs v hv).2
      have h2 := mul_nonpos_of_nonneg_of_nonpos hcb h
      simp only [c']; linarith
  refine ih (s.filter fun v => c' v ≠ 0).card (card_lt_card ?_) _
    ⟨c', g b * N, mul_pos hgb hN, fun v hv => ?_, ?_, ?_⟩ rfl
  · exact filter_ssubset.2 ⟨b, hbs, by simp [c', mul_comm]⟩
  · exact ⟨(hs v (mem_filter.1 hv).1).1, hc' v (mem_filter.1 hv).1⟩
  · rw [sum_filter_of_ne (p := fun v => c' v ≠ 0) fun v _ h h0 => h (by rw [h0, zero_smul]),
      mul_smul, hu]
    simp only [c', sub_smul, mul_smul, sum_sub_distrib, ← smul_sum, hg, smul_zero, sub_zero]
  · rw [sum_filter_of_ne (p := fun v => c' v ≠ 0) fun v _ h => h]
    simp only [c', sum_sub_distrib, ← mul_sum]
    have h1 := mul_le_mul_of_nonneg_left hr hgb.le
    have h2 := mul_nonneg hcb hg0
    linarith [mul_assoc (g b) N r]

end Steps

/-! ### Minimal vectors -/

variable {M R : Type*} [AddCommGroup M] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  (B : M →ₗ[ℤ] M →ₗ[ℤ] R)

/-- A nonzero vector of least norm. -/
def IsMinimal (v : M) : Prop := v ≠ 0 ∧ ∀ x, x ≠ 0 → B v v ≤ B x x

variable {B}

/-- **Averaging over the corners**: some corner of the cell is at most as long as the mean. -/
theorem exists_corner [DecidableEq M] (hB : ∀ x y, B x y = B y x) {N : ℤ} (hN : 0 < N)
    (s : Finset M) (a : M → ℤ)
    (ha : ∀ v ∈ s, 0 ≤ a v ∧ a v ≤ N) (z : M) :
    ∃ e : M → ℤ, B (z + ∑ v ∈ s, (a v - N * e v) • v) (z + ∑ v ∈ s, (a v - N * e v) • v) ≤
      B z z + ∑ v ∈ s, ((a v * (N - a v) : ℤ) : R) * B v v := by
  induction s using Finset.cons_induction generalizing z with
  | empty => exact ⟨0, by simp⟩
  | cons x s hx ih =>
    have hNR : (0 : R) < (N : R) := Int.cast_pos.2 hN
    have hax := ha x (mem_cons_self x s)
    have h0 : (0 : R) ≤ (a x : R) := Int.cast_nonneg.2 hax.1
    have h1 : (0 : R) ≤ (N : R) - a x := by
      have : (a x : R) ≤ N := Int.cast_le.2 hax.2
      linarith
    have hstep : ∃ t : ℤ, B (z + (a x - N * t) • x) (z + (a x - N * t) • x) ≤
        B z z + ((a x * (N - a x) : ℤ) : R) * B x x := by
      have hex : ∀ t : ℤ, B (z + (a x - N * t) • x) (z + (a x - N * t) • x) =
          B z z + 2 * ((a x : R) - N * t) * B z x + ((a x : R) - N * t) ^ 2 * B x x := fun t => by
        simp only [map_add, map_zsmul, LinearMap.add_apply, LinearMap.smul_apply, hB x z,
          zsmul_eq_mul]
        push_cast; ring
      by_contra hc
      push_neg at hc
      have e0 := hc 0
      have e1 := hc 1
      rw [hex] at e0 e1
      push_cast at e0 e1
      have p0 := mul_le_mul_of_nonneg_left e0.le h1
      have p1 := mul_le_mul_of_nonneg_left e1.le h0
      rcases h0.lt_or_eq with h | h
      · have p1' := mul_lt_mul_of_pos_left e1 h
        nlinarith [p0, p1']
      · rw [← h] at e0
        simp at e0
    obtain ⟨t, ht⟩ := hstep
    obtain ⟨e, he⟩ := ih (fun v hv => ha v (mem_cons_of_mem hv)) (z + (a x - N * t) • x)
    refine ⟨fun v => if v ∈ s then e v else t, ?_⟩
    have hsum : ∑ v ∈ cons x s hx, (a v - N * if v ∈ s then e v else t) • v =
        (a x - N * t) • x + ∑ v ∈ s, (a v - N * e v) • v := by
      rw [sum_cons, if_neg hx]
      exact congrArg _ (sum_congr rfl fun v hv => by rw [if_pos hv])
    rw [hsum, ← add_assoc, sum_cons, ← add_assoc]
    exact he.trans (by gcongr)

/-- Four vectors of norm `m` whose signed sums all have norm at least `4 m` have a sum of norm
at most `4 m`. -/
theorem sum_four_le (hB : ∀ x y, B x y = B y x) {m : R} (v : Fin 4 → M)
    (hv : ∀ i, B (v i) (v i) = m)
    (h : ∀ e : Fin 4 → ℤ, (∀ i, e i = 1 ∨ e i = -1) →
      4 * m ≤ B (∑ i, e i • v i) (∑ i, e i • v i)) :
    B (∑ i, v i) (∑ i, v i) ≤ 4 * m := by
  have hex : ∀ e : Fin 4 → ℤ, B (∑ i, e i • v i) (∑ i, e i • v i) =
      (e 0 : R) ^ 2 * m + (e 1 : R) ^ 2 * m + (e 2 : R) ^ 2 * m + (e 3 : R) ^ 2 * m +
      2 * (e 0 * e 1 * B (v 0) (v 1) + e 0 * e 2 * B (v 0) (v 2) + e 0 * e 3 * B (v 0) (v 3) +
        e 1 * e 2 * B (v 1) (v 2) + e 1 * e 3 * B (v 1) (v 3) + e 2 * e 3 * B (v 2) (v 3)) :=
    fun e => by
      simp only [Fin.sum_univ_four, map_add, map_zsmul, LinearMap.add_apply, LinearMap.smul_apply,
        zsmul_eq_mul, hv, hB (v 1) (v 0), hB (v 2) (v 0), hB (v 3) (v 0), hB (v 2) (v 1),
        hB (v 3) (v 1), hB (v 3) (v 2)]
      ring
  have h1 := h ![1, 1, 1, -1] (by decide)
  have h2 := h ![1, 1, -1, 1] (by decide)
  have h3 := h ![1, -1, 1, 1] (by decide)
  have h4 := h ![1, -1, -1, -1] (by decide)
  have h5 := h ![1, 1, -1, -1] (by decide)
  have h6 := h ![1, -1, 1, -1] (by decide)
  have h7 := h ![1, -1, -1, 1] (by decide)
  have h0 := hex fun _ => 1
  rw [hex] at h1 h2 h3 h4 h5 h6 h7
  simp only [one_smul, Int.cast_one] at h0
  simp at h1 h2 h3 h4 h5 h6 h7
  rw [h0]
  linarith

/-! ### The theorem -/

/-- **Heights are whole numbers.** When at most four vectors are independent, a combination of
independent minimal vectors with coefficients `c v / N ≥ 0` lies in a ball of radius at most the sum
of the coefficients. -/
theorem exists_inBall_of_independent [DecidableEq M] (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    (hdim : ∀ s : Finset M, (∀ g : M → ℤ, ∑ v ∈ s, g v • v = 0 → ∀ v ∈ s, g v = 0) → s.card ≤ 4)
    {s : Finset M} {c : M → ℤ} {N : ℤ} {u : M} (hN : 0 < N)
    (hs : ∀ v ∈ s, v ∈ {v | IsMinimal B v} ∧ 0 ≤ c v) (hu : N • u = ∑ v ∈ s, c v • v)
    (hi : ∀ g : M → ℤ, ∑ v ∈ s, g v • v = 0 → ∀ v ∈ s, g v = 0) :
    ∃ r : ℕ, N * r ≤ ∑ v ∈ s, c v ∧ InBall {v | IsMinimal B v} r u := by
  have h4 := hdim s hi
  have hcast : ∀ (k : ℤ) (x : M), B (k • x) (k • x) = (k : R) ^ 2 * B x x := fun k x => by
    simp only [map_zsmul, LinearMap.smul_apply, zsmul_eq_mul]; ring
  have htor : ∀ (k : ℤ) (x : M), k ≠ 0 → k • x = 0 → x = 0 := fun k x hk hx => by
    by_contra hne
    have h1 := hcast k x
    rw [hx, map_zero] at h1
    have hk' : (k : R) ≠ 0 := Int.cast_ne_zero.2 hk
    exact (mul_pos (pow_pos (abs_pos.2 hk') 2) (hpos x hne)).ne' (by rw [sq_abs]; exact h1.symm)
  -- take off the integral parts
  let n : M → ℤ := fun v => c v / N
  let a : M → ℤ := fun v => c v % N
  have hca : ∀ v, c v = N * n v + a v := fun v => (Int.mul_ediv_add_emod (c v) N).symm
  have ha0 : ∀ v, 0 ≤ a v := fun v => Int.emod_nonneg _ hN.ne'
  have haN : ∀ v, a v < N := fun v => Int.emod_lt_of_pos _ hN
  have hn0 : ∀ v ∈ s, 0 ≤ n v := fun v hv => Int.ediv_nonneg (hs v hv).2 hN.le
  have hn : ∀ v ∈ s, IsMinimal B v ∧ 0 ≤ n v := fun v hv => ⟨(hs v hv).1, hn0 v hv⟩
  obtain ⟨w, hw⟩ : ∃ w, u = ∑ v ∈ s, n v • v + w := ⟨u - ∑ v ∈ s, n v • v, by abel⟩
  have hNw : N • w = ∑ v ∈ s, a v • v := by
    have h1 : N • u = N • ∑ v ∈ s, n v • v + ∑ v ∈ s, a v • v := by
      rw [hu, smul_sum, ← sum_add_distrib]
      exact sum_congr rfl fun v _ => by rw [← mul_smul, ← add_smul, ← hca]
    rw [hw, smul_add] at h1
    exact add_left_cancel h1
  have hwt : N * ∑ v ∈ s, n v + ∑ v ∈ s, a v = ∑ v ∈ s, c v := by
    rw [mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun v _ => (hca v).symm
  have hsum0 : 0 ≤ ∑ v ∈ s, n v := sum_nonneg hn0
  by_cases hall : ∀ v ∈ s, a v = 0
  · have hw0 : w = 0 := htor N w hN.ne' <| by
      rw [hNw]; exact sum_eq_zero fun v hv => by rw [hall v hv, zero_smul]
    rw [sum_eq_zero hall, add_zero] at hwt
    refine ⟨(∑ v ∈ s, n v).toNat, by rw [Int.toNat_of_nonneg hsum0, hwt], ?_⟩
    rw [hw, hw0, add_zero]
    exact inBall_sum s n hn
  -- every translate of `w` by the chosen vectors is nonzero, so the mean must be attained
  push_neg at hall
  obtain ⟨v₀, hv₀, hav₀⟩ := hall
  have hm : ∀ v ∈ s, B v v = B v₀ v₀ := fun v hv =>
    le_antisymm ((hs v hv).1.2 _ (hs v₀ hv₀).1.1) ((hs v₀ hv₀).1.2 _ (hs v hv).1.1)
  have hm0 : 0 < B v₀ v₀ := hpos _ (hs v₀ hv₀).1.1
  have hmean : N ^ 2 ≤ ∑ v ∈ s, a v * (N - a v) := by
    obtain ⟨e, he⟩ := exists_corner hB hN s a (fun v _ => ⟨ha0 v, (haN v).le⟩) 0
    have hX : (0 : M) + ∑ v ∈ s, (a v - N * e v) • v = N • (w - ∑ v ∈ s, e v • v) := by
      rw [zero_add, smul_sub, hNw, smul_sum, ← sum_sub_distrib]
      exact sum_congr rfl fun v _ => by rw [sub_smul, mul_smul]
    have hne : w - ∑ v ∈ s, e v • v ≠ 0 := fun h0 => by
      rw [h0, smul_zero, zero_add] at hX
      have h1 := hi _ hX v₀ hv₀
      have h2 : N ∣ a v₀ := ⟨e v₀, by linarith⟩
      exact hav₀ (Int.eq_zero_of_dvd_of_nonneg_of_lt (ha0 v₀) (haN v₀) h2)
    have hsm : ∑ v ∈ s, ((a v * (N - a v) : ℤ) : R) * B v v =
        (∑ v ∈ s, ((a v * (N - a v) : ℤ) : R)) * B v₀ v₀ := by
      rw [sum_mul]; exact sum_congr rfl fun v hv => by rw [hm v hv]
    rw [hX, hcast, map_zero, zero_add, hsm] at he
    have h1 := (mul_le_mul_of_nonneg_left ((hs v₀ hv₀).1.2 _ hne) (sq_nonneg (N : R))).trans he
    have h2 := le_of_mul_le_mul_right h1 hm0
    exact_mod_cast h2
  have hsq : ∑ v ∈ s, (2 * a v - N) ^ 2 + (4 - s.card) * N ^ 2 ≤ 0 := by
    have h1 : ∑ v ∈ s, (2 * a v - N) ^ 2 = s.card * N ^ 2 - 4 * ∑ v ∈ s, a v * (N - a v) := by
      rw [mul_sum, ← nsmul_eq_mul, ← sum_const, ← sum_sub_distrib]
      exact sum_congr rfl fun v _ => by ring
    rw [h1]; linarith
  have hN2 : 0 < N ^ 2 := by positivity
  have hsq0 : 0 ≤ ∑ v ∈ s, (2 * a v - N) ^ 2 := sum_nonneg fun v _ => sq_nonneg _
  have h4' : (s.card : ℤ) ≤ 4 := by exact_mod_cast h4
  have hcard : s.card = 4 := by
    have : ¬ (s.card : ℤ) < 4 := fun h => by nlinarith
    omega
  have hhalf : ∀ v ∈ s, 2 * a v = N := fun v hv => by
    have h1 : ∑ v ∈ s, (2 * a v - N) ^ 2 = 0 := by
      refine le_antisymm ?_ hsq0
      simpa [hcard] using hsq
    have := (sum_eq_zero_iff_of_nonneg fun v _ => sq_nonneg _).1 h1 v hv
    have := pow_eq_zero_iff (two_ne_zero) |>.1 this
    linarith
  -- the four vectors
  let φ : s ≃ Fin 4 := s.equivFinOfCardEq hcard
  let x : Fin 4 → M := fun i => φ.symm i
  have hx : ∀ i, x i ∈ s := fun i => (φ.symm i).2
  have hxs : ∀ g : Fin 4 → ℤ, ∑ i, g i • x i =
      ∑ v ∈ s, (if h : v ∈ s then g (φ ⟨v, h⟩) else 0) • v := fun g => by
    rw [← sum_coe_sort s, ← φ.symm.sum_comp]
    exact sum_congr rfl fun i _ => by simp [x]
  have h2w : (2 : ℤ) • w = ∑ i, x i := by
    have h1 : ∑ i, x i = ∑ v ∈ s, v := by
      rw [← sum_coe_sort s, ← φ.symm.sum_comp]
    refine sub_eq_zero.1 (htor N _ hN.ne' ?_)
    rw [smul_sub, smul_comm, hNw, h1, smul_sum, smul_sum, ← sum_sub_distrib]
    exact sum_eq_zero fun v hv => by rw [← mul_smul, hhalf v hv, sub_self]
  have hle : B ((2 : ℤ) • w) ((2 : ℤ) • w) ≤ 4 * B v₀ v₀ := by
    rw [h2w]
    refine sum_four_le hB x (fun i => hm _ (hx i)) fun ε hε => ?_
    have hy : ∑ i, ε i • x i = (2 : ℤ) • (w - ∑ i, ((1 - ε i) / 2) • x i) := by
      rw [smul_sub, h2w, smul_sum, ← sum_sub_distrib]
      refine sum_congr rfl fun i _ => ?_
      rcases hε i with h | h <;> rw [h] <;> norm_num [two_smul]
    have hne : ∑ i, ε i • x i ≠ 0 := fun h0 => by
      rw [hxs] at h0
      have h1 := hi _ h0 _ (hx 0)
      rw [dif_pos (hx 0)] at h1
      rcases hε (φ ⟨x 0, hx 0⟩) with h | h <;> rw [h] at h1 <;> norm_num at h1
    rw [hy] at hne ⊢
    rw [hcast]
    have h1 := (hs v₀ hv₀).1.2 (w - ∑ i, ((1 - ε i) / 2) • x i) fun h0 => hne (by
      rw [h0, smul_zero])
    push_cast
    linarith
  have hwne : w ≠ 0 := fun h0 => by
    rw [h0, smul_zero] at hNw
    exact hav₀ (hi a hNw.symm v₀ hv₀)
  have hwmin : IsMinimal B w := by
    refine ⟨hwne, fun y hy => le_trans ?_ ((hs v₀ hv₀).1.2 y hy)⟩
    rw [hcast] at hle
    push_cast at hle
    linarith
  have hsa : 2 * ∑ v ∈ s, a v = 4 * N := by
    rw [mul_sum, sum_congr rfl hhalf, sum_const, hcard]; simp
  refine ⟨(∑ v ∈ s, n v).toNat + 1, ?_, ?_⟩
  · push_cast
    rw [Int.toNat_of_nonneg hsum0]
    linarith
  · rw [hw]
    have h1 := inBall_nsmul (S := {v | IsMinimal B v}) hwmin 1
    rw [one_smul] at h1
    exact (inBall_sum s n hn).add h1

/-- **Conway–Sloane, Theorem 2.6.** When at most four vectors are independent, the lattice points of
the `r`-fold dilate of the contact polytope are the points within `r` steps of the origin. -/
theorem wellCoordinated [DecidableEq M] (hB : ∀ x y, B x y = B y x) (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    (hdim : ∀ s : Finset M, (∀ g : M → ℤ, ∑ v ∈ s, g v • v = 0 → ∀ v ∈ s, g v = 0) → s.card ≤ 4)
    {r : ℕ} {u : M} : InDilate {v | IsMinimal B v} r u ↔ InBall {v | IsMinimal B v} r u := by
  refine ⟨fun h => ?_, InBall.inDilate⟩
  obtain ⟨s, c, N, hN, hs, hu, hr, hi⟩ := h.exists_independent
  obtain ⟨k, hk, hb⟩ := exists_inBall_of_independent hB hpos hdim hN hs hu hi
  exact hb.mono (by exact_mod_cast le_of_mul_le_mul_left (hk.trans hr) hN)

/-- **The interior of the dilate**: a combination of minimal vectors with coefficients `c v / N ≥ 0`
of sum less than `r` lies within `r - 1` steps of the origin. -/
theorem exists_inBall_of_lt [DecidableEq M] (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x)
    (hdim : ∀ s : Finset M, (∀ g : M → ℤ, ∑ v ∈ s, g v • v = 0 → ∀ v ∈ s, g v = 0) → s.card ≤ 4)
    {s : Finset M} {c : M → ℤ} {N : ℤ} {r : ℕ} {u : M} (hN : 0 < N)
    (hs : ∀ v ∈ s, v ∈ {v | IsMinimal B v} ∧ 0 ≤ c v) (hu : N • u = ∑ v ∈ s, c v • v)
    (hr : ∑ v ∈ s, c v < N * r) : ∃ k < r, InBall {v | IsMinimal B v} k u := by
  have h0 : 0 ≤ ∑ v ∈ s, c v := sum_nonneg fun v hv => (hs v hv).2
  have h1 : InDilate {v | IsMinimal B v} (∑ v ∈ s, c v).toNat (N • u) :=
    ⟨s, c, 1, one_pos, hs, by rw [one_smul, hu], by rw [Int.toNat_of_nonneg h0, one_mul]⟩
  obtain ⟨t, a, K, hK, ht, hu', ha, hi⟩ := h1.exists_independent
  rw [Int.toNat_of_nonneg h0] at ha
  obtain ⟨k, hk, hb⟩ := exists_inBall_of_independent hB hpos hdim (mul_pos hK hN) ht
    (by rw [mul_smul, hu']) hi
  refine ⟨k, ?_, hb⟩
  have h2 : K * N * k < K * N * r := by
    calc K * N * k ≤ K * ∑ v ∈ s, c v := hk.trans ha
      _ < K * (N * r) := mul_lt_mul_of_pos_left hr hK
      _ = K * N * r := (mul_assoc _ _ _).symm
  exact_mod_cast lt_of_mul_lt_mul_left h2 (mul_pos hK hN).le

/-- In a lattice of dimension at most four at most four vectors are independent. -/
theorem card_le_four [DecidableEq M] [Module.Finite ℤ M] (hd : Module.finrank ℤ M ≤ 4) (s : Finset M)
    (hs : ∀ g : M → ℤ, ∑ v ∈ s, g v • v = 0 → ∀ v ∈ s, g v = 0) : s.card ≤ 4 := by
  have h : LinearIndependent ℤ fun v : s => (v : M) :=
    linearIndependent_iff'.2 fun t g hg v hv => by
      have h1 := hs (fun x => if h : x ∈ s then if ⟨x, h⟩ ∈ t then g ⟨x, h⟩ else 0 else 0) (by
        rw [← sum_coe_sort s, ← hg, ← sum_subset (subset_univ t) fun x _ hx => by simp [hx]]
        exact sum_congr rfl fun x hx => by simp [hx]) v v.2
      simpa [hv] using h1
  exact h.finset_card_le_finrank.trans hd

/-- **Conway–Sloane, Theorem 2.6**, by the dimension: every lattice of dimension at most four is
well-coordinated. -/
theorem wellCoordinated_of_finrank_le [DecidableEq M] [Module.Finite ℤ M]
    (hB : ∀ x y, B x y = B y x) (hpos : ∀ x, x ≠ 0 → 0 < B x x) (hd : Module.finrank ℤ M ≤ 4)
    {r : ℕ} {u : M} : InDilate {v | IsMinimal B v} r u ↔ InBall {v | IsMinimal B v} r u :=
  wellCoordinated hB hpos (card_le_four hd)

/-- A well-rounded lattice of dimension at most four is generated by its minimal vectors. -/
theorem closure_isMinimal_eq_top [DecidableEq M] [Module.Finite ℤ M]
    (hB : ∀ x y, B x y = B y x) (hpos : ∀ x, x ≠ 0 → 0 < B x x) (hd : Module.finrank ℤ M ≤ 4)
    (hround : ∀ u, ∃ r, InDilate {v | IsMinimal B v} r u) :
    AddSubgroup.closure {v | IsMinimal B v} = ⊤ :=
  eq_top_iff.2 fun u _ => by
    obtain ⟨r, hr⟩ := hround u
    obtain ⟨l, -, hl, rfl⟩ := (wellCoordinated_of_finrank_le hB hpos hd).1 hr
    exact AddSubgroup.list_sum_mem _ fun v hv => AddSubgroup.subset_closure (hl v hv)

end MathlibExt.WellCoordinated
