import MathlibExt.Electrical.KronTrans
import MathlibExt.Electrical.StellarRefinement

/-!
# Eliminating many vertices at once: a whole stellar refinement is undone exactly

* `kron_independent`: if no two vertices off `S` are joined, Kron reduction onto `S` adds to each
  conductance the sum of the star–mesh terms of the eliminated vertices:
  `c'(a, b) = c(a, b) + ∑_{u ∉ S} c(a, u) c(u, b) / d_u`.
  The eliminations do not interact, so no order of elimination has to be chosen.
* `kennelly_share`: for a vertex `u` carrying the Kennelly star of a Δ `(x, y, z)` on the triangle
  `abc`, its star–mesh term is `x` on `ab` (and `y`, `z` on `bc`, `ca` by relabelling), and `0` on
  any pair that is not a side of that triangle.
* `stellar_refine_exact`: **a 1→3 refinement of every triangle of a level at once is undone by one
  Kron reduction onto the old vertices**: each old conductance gets back exactly the shares that were
  moved into the triangles containing that edge.

With `kron_trans` this makes the levels of the stellar mesh tower an inverse system of networks.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K) (hL : N.Liouville) {S : Finset V} (hS : S.Nonempty) (hN : N.Connected)

/-- **Simultaneous elimination of an independent set.** -/
theorem kron_independent (hind : ∀ u v, u ∉ S → v ∉ S → N.c u v = 0)
    (hd : ∀ u, u ∉ S → 0 < ∑ y, N.c u y) (a b : S) (hab : a ≠ b) :
    (N.kron hL hS hN).c a b
      = N.c a b + ∑ u ∈ univ.filter (fun u => u ∉ S), N.c a u * N.c u b / ∑ y, N.c u y := by
  have hab' : (a : V) ≠ b := Subtype.coe_injective.ne hab
  set ψ : V → K := fun y => if y ∈ S then delta (b : V) y else N.c y b / ∑ w, N.c y w with hψ
  have hext : N.ebasis hL hS b = ψ := by
    refine N.hext_unique hL hS (fun x hx => by simp [hψ, hx]) (fun x hx => ?_)
    have hdx := (hd x hx).ne'
    have key : ∀ y, N.c x y * (ψ x - ψ y)
        = N.c x y * (N.c x b / ∑ w, N.c x w) - (if y = b then N.c x b else 0) := by
      intro y
      by_cases hy : y ∈ S
      · by_cases hyb : y = b
        · subst hyb; simp [hψ, hx, hy, delta]; ring
        · simp [hψ, hx, hy, delta, hyb]
      · have h0 := hind x y hx hy
        have hyb : y ≠ b := fun h => hy (h ▸ b.2)
        simp [h0, hyb]
    simp only [lap]
    rw [sum_congr rfl fun y _ => key y, sum_sub_distrib, ← sum_mul, sum_ite_eq']
    simp only [mem_univ, if_true]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    rw [mul_left_comm, mul_inv_cancel₀ hdx, mul_one, sub_self]
  change N.kronC hL hS a b = _
  rw [kronC, if_neg hab, hext]
  have hψa : ψ a = 0 := by simp [hψ, a.2, delta, hab']
  simp only [lap, hψa, zero_sub, mul_neg, sum_neg_distrib, neg_neg]
  have : ∀ y, N.c a y * ψ y = if y ∈ S then (if y = b then N.c a b else 0)
      else N.c a y * N.c y b / ∑ w, N.c y w := by
    intro y
    by_cases hy : y ∈ S
    · by_cases hyb : y = b
      · subst hyb; simp [hψ, hy, delta]
      · simp [hψ, hy, hyb, delta]
    · simp [hψ, hy, mul_div_assoc]
  rw [sum_congr rfl fun y _ => this y, sum_ite]
  congr 1
  rw [sum_ite_eq']
  simp [b.2]

/-- **Simultaneous elimination of an independent set, loops allowed.** If no two distinct vertices
off `S` are joined, Kron reduction onto `S` adds to each conductance the star–mesh terms of the
eliminated vertices, with the degree `d_u = ∑_{y ≠ u} c(u, y)` that ignores a loop at `u`. -/
theorem kron_independent_loops (hind : ∀ u v, u ∉ S → v ∉ S → u ≠ v → N.c u v = 0)
    (hd : ∀ u, u ∉ S → 0 < ∑ y ∈ univ.erase u, N.c u y) (a b : S) (hab : a ≠ b) :
    (N.kron hL hS hN).c a b
      = N.c a b + ∑ u ∈ univ.filter (fun u => u ∉ S),
          N.c a u * N.c u b / ∑ y ∈ univ.erase u, N.c u y := by
  have hab' : (a : V) ≠ b := Subtype.coe_injective.ne hab
  set ψ : V → K := fun y => if y ∈ S then delta (b : V) y else
    N.c y b / ∑ w ∈ univ.erase y, N.c y w with hψ
  have hext : N.ebasis hL hS b = ψ := by
    refine N.hext_unique hL hS (fun x hx => by simp [hψ, hx]) (fun x hx => ?_)
    have hdx := (hd x hx).ne'
    have hxb : x ≠ (b : V) := fun h => hx (h ▸ b.2)
    have key : ∀ y, N.c x y * (ψ x - ψ y)
        = (if y = x then 0 else N.c x y * (N.c x b / ∑ w ∈ univ.erase x, N.c x w)) -
          (if y = b then N.c x b else 0) := by
      intro y
      by_cases hyx : y = x
      · subst hyx; simp [hxb]
      by_cases hy : y ∈ S
      · by_cases hyb : y = b
        · subst hyb; simp [hψ, hx, hy, delta, hyx]; ring
        · simp [hψ, hx, hy, delta, hyb, hyx]
      · have h0 := hind x y hx hy (Ne.symm hyx)
        have hyb : y ≠ b := fun h => hy (h ▸ b.2)
        simp [h0, hyb, hyx]
    simp only [lap]
    rw [sum_congr rfl fun y _ => key y, sum_sub_distrib, sum_ite_eq']
    simp only [mem_univ, if_true]
    have hsplit : ∑ y, (if y = x then (0 : K) else
        N.c x y * (N.c x b / ∑ w ∈ univ.erase x, N.c x w)) =
        (∑ y ∈ univ.erase x, N.c x y) * (N.c x b / ∑ w ∈ univ.erase x, N.c x w) := by
      rw [sum_mul, ← sum_erase_add _ _ (mem_univ x), if_pos rfl, add_zero]
      exact sum_congr rfl fun y hy => if_neg (ne_of_mem_erase hy)
    rw [hsplit, mul_div_assoc', mul_div_cancel_left₀ _ hdx, sub_self]
  change N.kronC hL hS a b = _
  rw [kronC, if_neg hab, hext]
  have hψa : ψ a = 0 := by simp [hψ, a.2, delta, hab']
  simp only [lap, hψa, zero_sub, mul_neg, sum_neg_distrib, neg_neg]
  have : ∀ y, N.c a y * ψ y = if y ∈ S then (if y = b then N.c a b else 0)
      else N.c a y * N.c y b / ∑ w ∈ univ.erase y, N.c y w := by
    intro y
    by_cases hy : y ∈ S
    · by_cases hyb : y = b
      · subst hyb; simp [hψ, hy, delta]
      · simp [hψ, hy, hyb, delta]
    · simp [hψ, hy, mul_div_assoc]
  rw [sum_congr rfl fun y _ => this y, sum_ite]
  congr 1
  rw [sum_ite_eq']
  simp [b.2]

/-- The star–mesh term of a Kennelly star: `x` on the side `ab` of its triangle. -/
theorem kennelly_share (u : V) {a b c : V} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    {x y z : K} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hua : N.c u a = (x * y + y * z + z * x) / y)
    (hub : N.c u b = (x * y + y * z + z * x) / z)
    (huc : N.c u c = (x * y + y * z + z * x) / x)
    (hother : ∀ w, w ≠ a → w ≠ b → w ≠ c → N.c u w = 0) :
    N.c a u * N.c u b / ∑ w, N.c u w = x := by
  set s := x * y + y * z + z * x
  have hs : 0 < s := by positivity
  have hd : ∑ w, N.c u w = s / y + s / z + s / x := by
    rw [← sum_subset (subset_univ {a, b, c}) (fun w _ hw => by
      simp only [mem_insert, mem_singleton, not_or] at hw
      exact hother w hw.1 hw.2.1 hw.2.2)]
    rw [sum_insert (by simp [hab, hac]), sum_insert (by simp [hbc]), sum_singleton, hua, hub, huc]
    ring
  rw [hd, N.symm a u, hua, hub, kennelly hx.ne' hy.ne' hz.ne' rfl hs.ne']

/-- A vertex joined only to `a, b, c` contributes nothing to a pair that is not a side of `abc`. -/
theorem share_zero (u : V) {a b c p r : V}
    (hother : ∀ w, w ≠ a → w ≠ b → w ≠ c → N.c u w = 0)
    (hpr : (p ≠ a ∧ p ≠ b ∧ p ≠ c) ∨ (r ≠ a ∧ r ≠ b ∧ r ≠ c)) :
    N.c p u * N.c u r / ∑ w, N.c u w = 0 := by
  rcases hpr with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · rw [N.symm p u, hother p h1 h2 h3]; simp
  · rw [hother r h1 h2 h3]; simp

/-- **A whole stellar refinement is undone exactly.** The new vertices (those off `S`) are pairwise
non-adjacent, and each carries the star of a positive Δ; write `share u a b` for the Δ-conductance
that `u`'s star represents on the pair `ab` (`0` if `ab` is not a side of `u`'s triangle). Then one
Kron reduction onto the old vertices gives `c'(a,b) = c(a,b) + ∑_u share u a b`. -/
theorem stellar_refine_exact (hind : ∀ u v, u ∉ S → v ∉ S → N.c u v = 0)
    (hd : ∀ u, u ∉ S → 0 < ∑ y, N.c u y) (share : V → V → V → K)
    (hshare : ∀ u, u ∉ S → ∀ a b : V, a ∈ S → b ∈ S → a ≠ b →
      N.c a u * N.c u b / ∑ w, N.c u w = share u a b)
    (a b : S) (hab : a ≠ b) :
    (N.kron hL hS hN).c a b = N.c a b + ∑ u ∈ univ.filter (fun u => u ∉ S), share u a b := by
  rw [N.kron_independent hL hS hN hind hd a b hab]
  congr 1
  refine sum_congr rfl fun u hu => ?_
  exact hshare u (mem_filter.1 hu).2 a b a.2 b.2 (Subtype.coe_injective.ne hab)

end Network

end MathlibExt.Electrical
