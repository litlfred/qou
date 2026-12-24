/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.SpinHalfPentagon

/-!
# The pentagon (Biedenharn–Elliott) identity and orthogonality of the quantum `6j` symbols

Five points in general position carry ten edges and ten triangles.  The pentagon identity compares
the three tetrahedra around the edge `13`, summed over its colour, with the two tetrahedra that
share the triangle `024`.

## Main results

* `pentagon`: the identity for all colours, at every quantum characteristic `r`.
* `orthogonality`: the sum of products of two tetrahedra around an edge.

Here `[r] = 0` and `[1], …, [r - 1]` are units.  If `r = 0`, all quantum integers are units and the
sum is over every colour that can occur.  If `r > 0`, all colours are at most `r - 2`, and so is
the summation colour.  One proof covers both cases.

## The proof

The identity holds when the edge `34` has colour `0` or `1` (`pentagon_edge_zero`,
`pentagon_edge_one`).  The colour of that edge is then raised by one with a sixth point.  Put the
new point `4` next to `5`, with the edge `45` of colour `1`.  Among the six sets of five points,
the four that contain the edge `45` satisfy the identity by the colour-one case, and `{0,1,2,3,4}`
satisfies it by induction.  Together they give the identity for `{0,1,2,3,5}`: this is the
coherence of the associator on five factors.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 7.
* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset

variable {R : Type*} [CommRing R] {δ : R} {r : ℕ}

section
variable (hu : ∀ n : ℕ, r = 0 ∨ n + 1 < r → IsUnit (qInt δ (n + 1))) (hr : qInt δ r = 0)
include hu

/-- There is a colour for the edge `04` for which the tetrahedron `0345` is invertible. -/
theorem exists_unit_tetZ {c03 c05 : ℤ} {n : ℕ} (h : Good r c03 c05 (n + 1)) (h03 : Col r c03)
    (h05 : Col r c05) : ∃ c04 : ℤ, Col r c04 ∧
      IsUnit (tri δ c03 c05 (n + 1) * tetZ δ c03 c04 c05 n (n + 1) 1) := by
  obtain ⟨a, ha⟩ := h.1.1
  have unit : ∀ m : ℤ, 1 ≤ m → (r = 0 ∨ m < r) → IsUnit (zInt δ m) := by
    intro m hm hm'
    obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = (k + 1 : ℕ) := ⟨(m - 1).toNat, by omega⟩
    exact hu k (by omega)
  by_cases h1 : c03 = c05 + n + 1
  · refine ⟨c05 + 1, by omega, ?_⟩
    have e := tri_mul_tetZ_down_up hu (x := c03) (i := c05 + 1) (j := n) (a := a) (by omega)
      (by omega) (by rwa [add_sub_cancel_right])
    rw [add_sub_cancel_right] at e
    rw [tetZ_swap, e]
    exact unit _ (by omega) (by omega)
  · refine ⟨c05 - 1, by omega, ?_⟩
    have e := tri_mul_tetZ_up_up hu (x := c03) (i := c05 - 1) (j := n) (a := a - 1) (by omega)
      (by omega) (by rwa [sub_add_cancel])
    rw [sub_add_cancel] at e
    rw [tetZ_swap, e]
    exact unit _ (by omega) (by omega)

include hr

/-- **The pentagon (Biedenharn–Elliott) identity** for quantum `6j` symbols, for all colours. -/
theorem pentagon (n : ℕ) : ∀ {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ}, Col r n → Col r c01 →
    Col r c02 → Col r c03 → Col r c04 → Col r c12 → Col r c14 → Col r c23 → Col r c24 →
    ∀ {N : ℕ}, Cut r N (c01 + c03) →
    ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 n x
      = pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 n := by
  induction n with
  | zero =>
    intro c01 c02 c03 c04 c12 c14 c23 c24 _ h01 h02 h03 h04 h12 h14 h23 h24 N hN
    exact pentagon_edge_zero hu hr h01 h02 h03 h04 h12 h14 h23 h24 hN
  | succ n ih =>
    intro c01 c02 c03 c05 c12 c15 c23 c25 hn1 h01 h02 h03 h05 h12 h15 h23 h25 N hN
    push_cast at hn1 ⊢
    have hn : Col r n := by omega
    have h1 : Col r 1 := by omega
    by_cases ha : Good r c03 c05 (n + 1)
    swap
    · rw [pentPair, tetZ_eq_zero hu hr h02.lt h03.lt h05.lt h23.lt h25.lt hn1.lt
        fun k => ha k.2.2.1,
        mul_zero, mul_zero]
      refine sum_eq_zero fun x hx => ?_
      rw [mem_range] at hx
      exact pentTerm_eq_zero hu hr h01 h02 h03 h05 h12 h15 h23 h25 hn1 (by omega)
        fun k => ha k.2.2.2.2.1
    obtain ⟨c04, h04, hunit⟩ := exists_unit_tetZ hu ha h03 h05
    refine hunit.mul_left_cancel ?_
    have cut : ∀ c : ℤ, ∃ N : ℕ, Cut r N c := fun c =>
      if h0 : r = 0 then ⟨c.toNat + 1, by omega⟩ else ⟨r - 1, by omega⟩
    obtain ⟨N', hN'⟩ := cut (c01 + c04)
    obtain ⟨M, hM⟩ := cut (c12 + N' + (c02 + c04))
    -- the colours in the three ranges
    have cx : ∀ x : ℕ, x ∈ range N → Col r x := fun x hx => by rw [mem_range] at hx; omega
    have cy : ∀ y : ℕ, y ∈ range N' → Col r y := fun y hy => by rw [mem_range] at hy; omega
    have cz : ∀ z : ℕ, z ∈ range M → Col r z := fun z hz => by rw [mem_range] at hz; omega
    -- the ten identities on five of the six points
    have p1 : ∀ x ∈ range N, ∑ y ∈ range N', pentTerm δ c01 c03 c04 c05 x c15 n (n + 1) 1 y
        = pentPair δ c01 c03 c04 c05 x c15 n (n + 1) 1 := fun x hx =>
      pentagon_edge_one hu hr h01 h03 h04 h05 (cx x hx) h15 hn hn1 h1 hN'
    have p2 : ∀ x ∈ range N, ∀ y ∈ range N',
        ∑ z ∈ range M, pentTerm δ c12 x y c15 c23 c25 n (n + 1) 1 z
          = pentPair δ c12 x y c15 c23 c25 n (n + 1) 1 := fun x hx y hy =>
      pentagon_edge_one hu hr h12 (cx x hx) (cy y hy) h15 h23 h25 hn hn1 h1
        (by rw [mem_range] at hy; omega)
    have p3 : ∀ y ∈ range N', ∀ z ∈ range M,
        ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 y c23 z n x
          = pentPair δ c01 c02 c03 c04 c12 y c23 z n := fun y hy z hz =>
      ih hn h01 h02 h03 h04 h12 (cy y hy) h23 (cz z hz) hN
    have p4 : ∀ z ∈ range M, ∑ y ∈ range N', pentTerm δ c01 c02 c04 c05 c12 c15 z c25 1 y
        = pentPair δ c01 c02 c04 c05 c12 c15 z c25 1 := fun z hz =>
      pentagon_edge_one hu hr h01 h02 h04 h05 h12 h15 (cz z hz) h25 h1 hN'
    have p5 : ∑ z ∈ range M, pentTerm δ c02 c03 c04 c05 c23 c25 n (n + 1) 1 z
        = pentPair δ c02 c03 c04 c05 c23 c25 n (n + 1) 1 :=
      pentagon_edge_one hu hr h02 h03 h04 h05 h23 h25 hn hn1 h1 (by omega)
    -- the triple sum over the three edges `13`, `14`, `24`
    let F : ℕ → ℕ → ℕ → R := fun x y z => loopZ δ x * loopZ δ y * loopZ δ z *
      (tri δ c01 c03 x * tri δ c12 x c23 * tri δ c01 c04 y * tri δ x y n * tri δ y c15 1 *
        tri δ c12 y z * tri δ c23 z n * tri δ z c25 1) *
      (tetZ δ c01 c02 c03 c12 x c23 * tetZ δ c01 c03 c04 x y n * tetZ δ c01 c04 c05 y c15 1 *
        tetZ δ c12 x y c23 z n * tetZ δ c12 y c15 z c25 1 * tetZ δ c23 z c25 n (n + 1) 1)
    have left : tri δ c03 c05 (n + 1) * tetZ δ c03 c04 c05 n (n + 1) 1 *
        ∑ x ∈ range N, pentTerm δ c01 c02 c03 c05 c12 c15 c23 c25 (n + 1) x
        = ∑ x ∈ range N, ∑ y ∈ range N', ∑ z ∈ range M, F x y z := by
      rw [mul_sum]
      refine sum_congr rfl fun x hx => ?_
      have h1 : ∀ y ∈ range N', ∑ z ∈ range M, F x y z =
          (loopZ δ x * tri δ c01 c03 x * tri δ c12 x c23 * tri δ x c15 (n + 1)
            * tetZ δ c01 c02 c03 c12 x c23 * tetZ δ c12 x c15 c23 c25 (n + 1))
            * pentTerm δ c01 c03 c04 c05 x c15 n (n + 1) 1 y := by
        intro y hy
        have h2 : ∀ z ∈ range M, F x y z = (loopZ δ x * loopZ δ y * (tri δ c01 c03 x
            * tri δ c12 x c23 * tri δ c01 c04 y * tri δ x y n * tri δ y c15 1)
            * (tetZ δ c01 c02 c03 c12 x c23 * tetZ δ c01 c03 c04 x y n
              * tetZ δ c01 c04 c05 y c15 1))
            * pentTerm δ c12 x y c15 c23 c25 n (n + 1) 1 z := by
          intro z _
          simp only [F, pentTerm]; ring
        rw [sum_congr rfl h2, ← mul_sum, p2 x hx y hy]
        simp only [pentTerm, pentPair]; ring
      rw [sum_congr rfl h1, ← mul_sum, p1 x hx]
      simp only [pentTerm, pentPair]; ring
    have right : ∑ x ∈ range N, ∑ y ∈ range N', ∑ z ∈ range M, F x y z
        = tri δ c03 c05 (n + 1) * tetZ δ c03 c04 c05 n (n + 1) 1
          * pentPair δ c01 c02 c03 c05 c12 c15 c23 c25 (n + 1) := by
      rw [sum_comm]
      have h1 : ∀ y ∈ range N', ∑ x ∈ range N, ∑ z ∈ range M, F x y z =
          ∑ z ∈ range M, (loopZ δ z * tri δ c23 z n * tri δ z c25 1 * tri δ c02 c04 z
            * tetZ δ c02 c03 c04 c23 z n * tetZ δ c23 z c25 n (n + 1) 1)
            * pentTerm δ c01 c02 c04 c05 c12 c15 z c25 1 y := by
        intro y hy
        rw [sum_comm]
        refine sum_congr rfl fun z hz => ?_
        have h2 : ∀ x ∈ range N, F x y z = (loopZ δ y * loopZ δ z * (tri δ c01 c04 y
            * tri δ y c15 1 * tri δ c12 y z * tri δ c23 z n * tri δ z c25 1)
            * (tetZ δ c01 c04 c05 y c15 1 * tetZ δ c12 y c15 z c25 1
              * tetZ δ c23 z c25 n (n + 1) 1))
            * pentTerm δ c01 c02 c03 c04 c12 y c23 z n x := by
          intro x _
          simp only [F, pentTerm]; ring
        rw [sum_congr rfl h2, ← mul_sum, p3 y hy z hz]
        simp only [pentTerm, pentPair]; ring
      rw [sum_congr rfl h1, sum_comm]
      have h3 : ∀ z ∈ range M, ∑ y ∈ range N', (loopZ δ z * tri δ c23 z n * tri δ z c25 1
            * tri δ c02 c04 z * tetZ δ c02 c03 c04 c23 z n * tetZ δ c23 z c25 n (n + 1) 1)
            * pentTerm δ c01 c02 c04 c05 c12 c15 z c25 1 y
          = (tri δ c02 c05 c25 * tetZ δ c01 c02 c05 c12 c15 c25)
            * pentTerm δ c02 c03 c04 c05 c23 c25 n (n + 1) 1 z := by
        intro z hz
        rw [← mul_sum, p4 z hz]
        simp only [pentTerm, pentPair]; ring
      rw [sum_congr rfl h3, ← mul_sum, p5]
      simp only [pentPair]; ring
    rw [left, right]

/-! ## Orthogonality -/

/-- **Orthogonality of the quantum `6j` symbols**, for all colours: the pentagon identity in which
two of the five points coincide. -/
theorem orthogonality {a b d j j' : ℤ} {c : ℕ} (h0 : Col r a) (hb : Col r b) (hd : Col r d)
    (hj : Col r j) (hj' : Col r j') (hc : Col r c) (h1 : Good r a j b) (h2 : Good r j d c)
    {N : ℕ} (hN : Cut r N (a + d)) :
    loopZ δ j * tri δ a j b * tri δ j d c *
      ∑ x ∈ range N, loopZ δ x * (tri δ a d x * tri δ b x c) *
        (tetZ δ a j d b x c * tetZ δ a j' d b x c) = if j = j' then 1 else 0 := by
  have hz : Col r 0 := by omega
  have h := pentagon hu hr c (c01 := a) (c02 := j) (c03 := d) (c04 := j') (c12 := b) (c14 := b)
    (c23 := c) (c24 := 0) hc h0 hj hd hj' hb hb hc hz hN
  have e : ∀ x ∈ range N, pentTerm δ a j d j' b b c 0 c x = loopZ δ x * (tri δ a d x *
      tri δ b x c) * (tetZ δ a j d b x c * tetZ δ a j' d b x c) := by
    intro x hx
    have hx' : r = 0 ∨ (x : ℤ) < r := by rw [mem_range] at hx; omega
    unfold pentTerm
    rw [tetZ_swap _ a d j' x b c]
    by_cases hx : Good r x b c
    · have e1 := tri_mul_tetZ_edge_zero hu hx
      rw [tetZ_swap' _ b x b c 0 c]
      linear_combination (loopZ δ x * (tri δ a d x * tri δ b x c) *
        (tetZ δ a j d b x c * tetZ δ a j' d b x c)) * e1
    · rw [tetZ_eq_zero hu hr h0.lt hj.lt hd.lt hb.lt hx' hc.lt
        fun k => hx ⟨⟨by omega, by omega, by omega, by omega⟩, by omega⟩]; ring
  rw [sum_congr rfl e] at h
  rw [h, pentPair]
  split_ifs with hjj
  · subst hjj
    have e1 := tri_mul_tetZ_edge_zero hu h1
    have e2 := tri_mul_tetZ_edge_zero hu (show Good r d j c by omega)
    have e3 := loopZ_mul_tri_zero hu hj.1 (by omega)
    rw [tetZ_swap' _ j d j c 0 c, tri_swap j d c]
    linear_combination (tri δ a j b * tetZ δ a j j b b 0 * (tri δ d j c * tetZ δ d j j c c 0)) * e3
      + (tri δ d j c * tetZ δ d j j c c 0) * e1 + e2
  · rw [tetZ_eq_zero hu hr h0.lt hj.lt hj'.lt hb.lt hb.lt hz.lt fun k => hjj (by omega)]; ring

end

end MathlibExt.QuantumSixJ
