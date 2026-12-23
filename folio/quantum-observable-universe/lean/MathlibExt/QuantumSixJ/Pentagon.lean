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

* `pentagon`: the identity for all colours, where the quantum integers are invertible.
* `orthogonality`: the sum of products of two tetrahedra around an edge.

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

variable {R : Type*} [CommRing R] {δ : R}

section
variable (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1)))
include hu

/-- A tetrahedron with an edge of colour zero is the inverse of a face. -/
theorem tri_mul_tet_edge_zero {x i j : ℤ} (h : Adm x i j) :
    tri δ x i j * tet δ x i i j j 0 = 1 := by
  unfold Adm at h
  obtain ⟨a, ha⟩ := h.1
  obtain ⟨n, hn⟩ : ∃ n : ℕ, a = n := ⟨a.toNat, by omega⟩
  subst hn
  rw [tri_eq (s := n) (by omega),
    tet_eq (α := n) (A := n) (B := i) (by omega) (by omega) (by omega),
    rSum_eq_single (s := n) (by omega) (by omega), rTerm, Int.toNat_natCast,
    show (n : ℤ) - n = 0 by ring, show (n : ℤ) - (n + n + i - x - i - i) = n - j by omega,
    show (n : ℤ) + n - x - n = n - x by omega, show (n : ℤ) + i - i - n = 0 by ring, rFact_zero]
  have e1 := zFact_mul_rFact hu (n := n - x) (by omega)
  have e2 := zFact_mul_rFact hu (n := n - i) (by omega)
  have e3 := zFact_mul_rFact hu (n := n - j) (by omega)
  have e4 := qFact_mul_rFact hu (n + 1)
  have e6 := neg_one_pow_mul_self (R := R) n
  push_cast at e4
  linear_combination
    (zFact δ (n - x) * rFact δ (n - x) * (zFact δ (n - i) * rFact δ (n - i))
      * (zFact δ (n - j) * rFact δ (n - j)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e6
    + (zFact δ (n - i) * rFact δ (n - i)
      * (zFact δ (n - j) * rFact δ (n - j)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e1
    + (zFact δ (n - j) * rFact δ (n - j) * (qFact δ (n + 1) * rFact δ (n + 1))) * e2
    + (qFact δ (n + 1) * rFact δ (n + 1)) * e3 + e4

/-- The face with an edge of colour zero is the inverse of a loop. -/
theorem loopZ_mul_tri_zero {j : ℤ} (hj : 0 ≤ j) : loopZ δ j * tri δ j j 0 = 1 := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hj
  rw [tri_eq (s := n) (by ring), loopZ, Int.toNat_natCast, sub_zero, sub_self]
  have e1 := zFact_mul_rFact hu (n := (n : ℤ) + 1) (by omega)
  have e6 := neg_one_pow_mul_self (R := R) n
  have e7 : zFact δ ((n : ℤ) + 1) = zFact δ n * zInt δ (n + 1) := by
    simp only [zFact, show ((n : ℤ) + 1).toNat = n + 1 by omega, Int.toNat_natCast, qFact_succ]
    rfl
  have z0 : zFact δ 0 = 1 := by simp [zFact]
  rw [e7] at e1
  rw [z0]
  linear_combination e1 + (zFact δ n * zInt δ (n + 1) * rFact δ (n + 1)) * e6

/-- **The pentagon identity when the last edge has colour zero.** -/
theorem pentagon_edge_zero {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ} (h14 : 0 ≤ c14)
    {N : ℕ} (hN : c01 + c03 < N) :
    ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 0 x
      = pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 0 := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h14
  rw [sum_eq_single (f := fun x : ℕ => pentTerm δ c01 c02 c03 c04 c12 n c23 c24 0 x) n
    (fun x _ hx => pentTerm_eq_zero (by unfold Adm; omega))
    (fun hx => pentTerm_eq_zero (by rw [mem_range, not_lt] at hx; unfold Adm; omega))]
  by_cases h3 : c03 = c04 ∧ c23 = c24
  swap
  · unfold pentTerm pentPair
    rw [tet_eq_zero (e01 := c02) (e02 := c03) (e03 := c04) (by unfold Adm; omega)]
    by_cases h1 : c03 = c04
    · rw [tet_eq_zero (e01 := c12) (e02 := n) (e03 := n) (by unfold Adm; omega)]; ring
    · rw [tet_eq_zero (e01 := c01) (e02 := c03) (e03 := c04) (by unfold Adm; omega)]; ring
  obtain ⟨rfl, rfl⟩ := h3
  unfold pentTerm pentPair
  by_cases h : Adm c01 c02 c12 ∧ Adm c01 c03 n ∧ Adm c02 c03 c23 ∧ Adm c12 n c23
  · have e1 := tri_mul_tet_edge_zero hu h.2.1
    have e2 := tri_mul_tet_edge_zero hu h.2.2.1
    have e3 := tri_mul_tet_edge_zero hu h.2.2.2
    have e4 := loopZ_mul_tri_zero hu (Int.natCast_nonneg n)
    linear_combination (tri δ c01 c03 n * tet δ c01 c03 c03 n n 0
        * (tri δ c12 n c23 * tet δ c12 n n c23 c23 0) * tet δ c01 c02 c03 c12 n c23) * e4
      + (tri δ c12 n c23 * tet δ c12 n n c23 c23 0 * tet δ c01 c02 c03 c12 n c23) * e1
      + tet δ c01 c02 c03 c12 n c23 * e3 - tet δ c01 c02 c03 c12 n c23 * e2
  · rw [tet_eq_zero (e01 := c01) (e02 := c02) (e03 := c03) h]; ring

/-- There is a colour for the edge `04` for which the tetrahedron `0345` is invertible. -/
theorem exists_unit_tet {c03 c05 : ℤ} {n : ℕ} (h : Adm c03 c05 (n + 1)) (h03 : 0 ≤ c03)
    (h05 : 0 ≤ c05) : ∃ c04 : ℤ, 0 ≤ c04 ∧
      IsUnit (tri δ c03 c05 (n + 1) * tet δ c03 c04 c05 n (n + 1) 1) := by
  unfold Adm at h
  obtain ⟨a, ha⟩ := h.1
  have unit : ∀ m : ℤ, 1 ≤ m → IsUnit (zInt δ m) := by
    intro m hm
    obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = (k + 1 : ℕ) := ⟨(m - 1).toNat, by omega⟩
    exact hu k
  by_cases h1 : c05 = c03 + n + 1
  · refine ⟨c05 - 1, by omega, ?_⟩
    have e := tri_mul_tet_up_up hu (x := c03) (i := c05 - 1) (j := n) (a := a - 1) (by omega)
      (by omega) (by unfold Adm; omega)
    rw [sub_add_cancel] at e
    rw [tet_swap, e]
    exact unit _ (by omega)
  · refine ⟨c05 + 1, by omega, ?_⟩
    have e := tri_mul_tet_down_up hu (x := c03) (i := c05 + 1) (j := n) (a := a) (by omega)
      (by omega) (by unfold Adm; omega)
    rw [add_sub_cancel_right] at e
    rw [tet_swap, e]
    exact unit _ (by omega)

/-- **The pentagon (Biedenharn–Elliott) identity** for quantum `6j` symbols, for all colours. -/
theorem pentagon (n : ℕ) : ∀ {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ}, 0 ≤ c01 → 0 ≤ c02 → 0 ≤ c03 →
    0 ≤ c04 → 0 ≤ c12 → 0 ≤ c14 → 0 ≤ c23 → 0 ≤ c24 → ∀ {N : ℕ}, c01 + c03 < N →
    ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 n x
      = pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 n := by
  induction n with
  | zero =>
    intro c01 c02 c03 c04 c12 c14 c23 c24 _ _ _ _ _ h14 _ _ N hN
    exact pentagon_edge_zero hu h14 hN
  | succ n ih =>
    intro c01 c02 c03 c05 c12 c15 c23 c25 h01 h02 h03 h05 h12 h15 h23 h25 N hN
    push_cast
    by_cases ha : Adm c03 c05 (n + 1)
    swap
    · rw [pentPair, tet_eq_zero (e01 := c02) (e02 := c03) (e03 := c05) (by tauto)]
      rw [mul_zero, mul_zero]
      refine sum_eq_zero fun x _ => ?_
      rw [pentTerm, tet_eq_zero (e01 := c01) (e02 := c03) (e03 := c05) (by tauto)]
      ring
    obtain ⟨c04, h04, hunit⟩ := exists_unit_tet hu ha h03 h05
    refine hunit.mul_left_cancel ?_
    obtain ⟨N', hN'⟩ : ∃ N' : ℕ, c01 + c04 < N' := ⟨(c01 + c04).toNat + 1, by omega⟩
    obtain ⟨M, hM1, hM2⟩ : ∃ M : ℕ, c12 + N' < M ∧ c02 + c04 < M :=
      ⟨(c12 + N').toNat + (c02 + c04).toNat + 1, by omega, by omega⟩
    -- the ten identities on five of the six points
    have p1 : ∀ x : ℕ, ∑ y ∈ range N', pentTerm δ c01 c03 c04 c05 x c15 n (n + 1) 1 y
        = pentPair δ c01 c03 c04 c05 x c15 n (n + 1) 1 := fun x =>
      pentagon_edge_one hu h01 h03 h04 h05 (by omega) h15 (by omega) hN'
    have p2 : ∀ x y : ℕ, y ∈ range N' → ∑ z ∈ range M, pentTerm δ c12 x y c15 c23 c25 n (n + 1) 1 z
        = pentPair δ c12 x y c15 c23 c25 n (n + 1) 1 := fun x y hy =>
      pentagon_edge_one hu h12 (by omega) (by omega) h15 h23 h25 (by omega)
        (by rw [mem_range] at hy; omega)
    have p3 : ∀ y z : ℕ, ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 y c23 z n x
        = pentPair δ c01 c02 c03 c04 c12 y c23 z n := fun y z =>
      ih h01 h02 h03 h04 h12 (by omega) h23 (by omega) hN
    have p4 : ∀ z : ℕ, ∑ y ∈ range N', pentTerm δ c01 c02 c04 c05 c12 c15 z c25 1 y
        = pentPair δ c01 c02 c04 c05 c12 c15 z c25 1 := fun z =>
      pentagon_edge_one hu h01 h02 h04 h05 h12 h15 (by omega) hN'
    have p5 : ∑ z ∈ range M, pentTerm δ c02 c03 c04 c05 c23 c25 n (n + 1) 1 z
        = pentPair δ c02 c03 c04 c05 c23 c25 n (n + 1) 1 :=
      pentagon_edge_one hu h02 h03 h04 h05 h23 h25 (by omega) hM2
    -- the triple sum over the three edges `13`, `14`, `24`
    let F : ℕ → ℕ → ℕ → R := fun x y z => loopZ δ x * loopZ δ y * loopZ δ z *
      (tri δ c01 c03 x * tri δ c12 x c23 * tri δ c01 c04 y * tri δ x y n * tri δ y c15 1 *
        tri δ c12 y z * tri δ c23 z n * tri δ z c25 1) *
      (tet δ c01 c02 c03 c12 x c23 * tet δ c01 c03 c04 x y n * tet δ c01 c04 c05 y c15 1 *
        tet δ c12 x y c23 z n * tet δ c12 y c15 z c25 1 * tet δ c23 z c25 n (n + 1) 1)
    have left : tri δ c03 c05 (n + 1) * tet δ c03 c04 c05 n (n + 1) 1 *
        ∑ x ∈ range N, pentTerm δ c01 c02 c03 c05 c12 c15 c23 c25 (n + 1) x
        = ∑ x ∈ range N, ∑ y ∈ range N', ∑ z ∈ range M, F x y z := by
      rw [mul_sum]
      refine sum_congr rfl fun x _ => ?_
      have h1 : ∀ y ∈ range N', ∑ z ∈ range M, F x y z =
          (loopZ δ x * tri δ c01 c03 x * tri δ c12 x c23 * tri δ x c15 (n + 1)
            * tet δ c01 c02 c03 c12 x c23 * tet δ c12 x c15 c23 c25 (n + 1))
            * pentTerm δ c01 c03 c04 c05 x c15 n (n + 1) 1 y := by
        intro y hy
        have h2 : ∀ z ∈ range M, F x y z = (loopZ δ x * loopZ δ y * (tri δ c01 c03 x
            * tri δ c12 x c23 * tri δ c01 c04 y * tri δ x y n * tri δ y c15 1)
            * (tet δ c01 c02 c03 c12 x c23 * tet δ c01 c03 c04 x y n * tet δ c01 c04 c05 y c15 1))
            * pentTerm δ c12 x y c15 c23 c25 n (n + 1) 1 z := by
          intro z _
          simp only [F, pentTerm]; ring
        rw [sum_congr rfl h2, ← mul_sum, p2 x y hy]
        simp only [pentTerm, pentPair]; ring
      rw [sum_congr rfl h1, ← mul_sum, p1 x]
      simp only [pentTerm, pentPair]; ring
    have right : ∑ x ∈ range N, ∑ y ∈ range N', ∑ z ∈ range M, F x y z
        = tri δ c03 c05 (n + 1) * tet δ c03 c04 c05 n (n + 1) 1
          * pentPair δ c01 c02 c03 c05 c12 c15 c23 c25 (n + 1) := by
      rw [sum_comm]
      have h1 : ∀ y ∈ range N', ∑ x ∈ range N, ∑ z ∈ range M, F x y z =
          ∑ z ∈ range M, (loopZ δ z * tri δ c23 z n * tri δ z c25 1 * tri δ c02 c04 z
            * tet δ c02 c03 c04 c23 z n * tet δ c23 z c25 n (n + 1) 1)
            * pentTerm δ c01 c02 c04 c05 c12 c15 z c25 1 y := by
        intro y _
        rw [sum_comm]
        refine sum_congr rfl fun z _ => ?_
        have h2 : ∀ x ∈ range N, F x y z = (loopZ δ y * loopZ δ z * (tri δ c01 c04 y
            * tri δ y c15 1 * tri δ c12 y z * tri δ c23 z n * tri δ z c25 1)
            * (tet δ c01 c04 c05 y c15 1 * tet δ c12 y c15 z c25 1 * tet δ c23 z c25 n (n + 1) 1))
            * pentTerm δ c01 c02 c03 c04 c12 y c23 z n x := by
          intro x _
          simp only [F, pentTerm]; ring
        rw [sum_congr rfl h2, ← mul_sum, p3 y z]
        simp only [pentTerm, pentPair]; ring
      rw [sum_congr rfl h1, sum_comm]
      have h3 : ∀ z ∈ range M, ∑ y ∈ range N', (loopZ δ z * tri δ c23 z n * tri δ z c25 1
            * tri δ c02 c04 z * tet δ c02 c03 c04 c23 z n * tet δ c23 z c25 n (n + 1) 1)
            * pentTerm δ c01 c02 c04 c05 c12 c15 z c25 1 y
          = (tri δ c02 c05 c25 * tet δ c01 c02 c05 c12 c15 c25)
            * pentTerm δ c02 c03 c04 c05 c23 c25 n (n + 1) 1 z := by
        intro z _
        rw [← mul_sum, p4 z]
        simp only [pentTerm, pentPair]; ring
      rw [sum_congr rfl h3, ← mul_sum, p5]
      simp only [pentPair]; ring
    rw [left, right]

/-! ## Orthogonality -/

omit hu in
/-- Exchange of the second and third vertex. -/
theorem tet_swap' (e01 e02 e03 e12 e13 e23 : ℤ) :
    tet δ e01 e02 e03 e12 e13 e23 = tet δ e02 e01 e03 e12 e23 e13 := by
  by_cases hp : 2 ∣ e01 + e02 + e12 ∧ 2 ∣ e01 + e03 + e13 ∧ 2 ∣ e02 + e03 + e23
  · obtain ⟨⟨α, h1⟩, ⟨A, h2⟩, ⟨B, h3⟩⟩ := hp
    rw [tet_eq h1 h2 h3, tet_eq (show e02 + e01 + e12 = 2 * α by omega) h3 h2, rSum_perm₂]
    congr 1 <;> omega
  · rw [tet, if_neg hp, tet, if_neg (by omega)]

omit hu in
theorem tri_swap (a b c : ℤ) : tri δ a b c = tri δ b a c := by
  simp only [tri, show a + b + c = b + a + c by ring, show a + b - c = b + a - c by ring]
  ring

omit hu in
theorem tri_swap' (a b c : ℤ) : tri δ a b c = tri δ a c b := by
  simp only [tri, show a + b + c = a + c + b by ring, show b + c - a = c + b - a by ring]
  ring

/-- **Orthogonality of the quantum `6j` symbols**, for all colours: the pentagon identity in which
two of the five points coincide. -/
theorem orthogonality {a b d j j' : ℤ} {c : ℕ} (h0 : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (hj : 0 ≤ j) (hj' : 0 ≤ j') (h1 : Adm a j b) (h2 : Adm j d c) {N : ℕ} (hN : a + d < N) :
    loopZ δ j * tri δ a j b * tri δ j d c *
      ∑ x ∈ range N, loopZ δ x * (tri δ a d x * tri δ b x c) *
        (tet δ a j d b x c * tet δ a j' d b x c) = if j = j' then 1 else 0 := by
  have h := pentagon hu c (c01 := a) (c02 := j) (c03 := d) (c04 := j') (c12 := b) (c14 := b)
    (c23 := c) (c24 := 0) h0 hj hd hj' hb hb (by omega) le_rfl hN
  have e : ∀ x ∈ range N, pentTerm δ a j d j' b b c 0 c x = loopZ δ x * (tri δ a d x *
      tri δ b x c) * (tet δ a j d b x c * tet δ a j' d b x c) := by
    intro x _
    unfold pentTerm
    rw [tet_swap a d j' x b c]
    by_cases hx : Adm x b c
    · have e1 := tri_mul_tet_edge_zero hu hx
      rw [tet_swap' b x b c 0 c]
      linear_combination (loopZ δ x * (tri δ a d x * tri δ b x c) *
        (tet δ a j d b x c * tet δ a j' d b x c)) * e1
    · rw [tet_eq_zero (e01 := a) (e02 := j) (e03 := d) (by unfold Adm at hx ⊢; omega)]; ring
  rw [sum_congr rfl e] at h
  rw [h, pentPair]
  split_ifs with hjj
  · subst hjj
    have e1 := tri_mul_tet_edge_zero hu h1
    have e2 := tri_mul_tet_edge_zero hu (show Adm d j c by unfold Adm at h2 ⊢; omega)
    have e3 := loopZ_mul_tri_zero hu hj
    rw [tet_swap' j d j c 0 c, tri_swap j d c]
    linear_combination (tri δ a j b * tet δ a j j b b 0 * (tri δ d j c * tet δ d j j c c 0)) * e3
      + (tri δ d j c * tet δ d j j c c 0) * e1 + e2
  · rw [tet_eq_zero (e01 := a) (e02 := j) (e03 := j') (by unfold Adm; omega)]; ring

end

end MathlibExt.QuantumSixJ
