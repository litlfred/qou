import MathlibExt.CrossingChainsMoves
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# The volume chain of a two-strand twist is torsion

For the word `σ₀ᵏ` on two strands and a closed colouring, `k` times the volume chain is a boundary up
to the relations (`smul_vol_twist_mem`). The coefficients are in any commutative ring. So over a field
of characteristic zero the class of the volume chain is zero for every `(2, k)` torus link.

**Why.** The colours met by the crossings form one sequence `y` with `y (j + 2) = ζ⁻¹ (y j)`, where
`ζ = μ (y j) μ (y (j + 1))` does not depend on `j`, and `y` has period `k`. Two of the four simplices
of each crossing cancel with those of the next. What remains is the difference of the cones from
`(p, r)` and `(p, ζ⁻¹ r)` on the closed path through the edges `(y j, y (j + 1))`. This difference is,
up to sign, the join `V 1` of the edge `(r, ζ⁻¹ r)` with that path. The path is moved to itself by `ζ`,
so the joins `V m` for the edges `(r, ζ⁻ᵐ r)` satisfy `V (m + 1) = V m + V 1`. Since `ζᵏ` fixes `r = y 0`,
`V k = 0`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CrossingChains

open Finsupp MathlibExt.OrbitChains Colours

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X] [Colours G X]

variable (R G) in
/-- The class of a chain modulo relations and boundaries. -/
def q4 : C R X 4 →ₗ[R] (C R X 4 ⧸ bd R G X 4) := (bd R G X 4).mkQ

omit [Colours G X] in
theorem q4_eq_zero {c : C R X 4} : q4 R G c = 0 ↔ c ∈ bd R G X 4 := Submodule.Quotient.mk_eq_zero _

variable (G) in
omit [Colours G X] in
/-- Exchanging the last two vertices changes the sign. -/
theorem q4_swap (s : Fin 2 → X) (a b : X) : q4 R G (cell R s b a) = - q4 R G (cell R s a b) := by
  rw [← add_eq_zero_iff_eq_neg, ← map_add, q4_eq_zero]
  have h := perm_mem_rel (R := R) (G := G) (sn (sn s a) b) (Equiv.swap (2 : Fin 4) 3)
  have e : sn (sn s a) b ∘ Equiv.swap (2 : Fin 4) 3 = sn (sn s b) a := by
    funext j; fin_cases j <;> rfl
  rw [e] at h
  refine rel_le_bd _ ?_
  convert h using 1
  simp [cell, Equiv.Perm.sign_swap (show (2 : Fin 4) ≠ 3 by decide)]

section Twist

variable {y : ℕ → X} {k : ℕ}

variable (R) in
/-- The join of the edge `(u, v)` with the closed path of `y`. -/
def edgeJoin (y : ℕ → X) (k : ℕ) (u v : X) : C R X 4 :=
  ∑ j ∈ Finset.range k, cell R ![u, v] (y j) (y (j + 1))

theorem sum_shift {A : Type*} [AddCommGroup A] {f : ℕ → A} (h : f k = f 0) :
    ∑ j ∈ Finset.range k, f (j + 1) = ∑ j ∈ Finset.range k, f j := by
  have h1 := Finset.sum_range_succ f k
  rw [Finset.sum_range_succ', h] at h1
  exact add_right_cancel h1

variable (G) in
omit [Colours G X] in
/-- The three joins of the edges of a triangle add up to zero. -/
theorem edgeJoin_triangle (hk : y k = y 0) (u v w : X) :
    q4 R G (edgeJoin R y k v w) - q4 R G (edgeJoin R y k u w) + q4 R G (edgeJoin R y k u v) = 0 := by
  rw [← map_sub, ← map_add, q4_eq_zero]
  have e0 : ![u, v, w] ∘ (0 : Fin 3).succAbove = ![v, w] := by funext j; fin_cases j <;> rfl
  have e1 : ![u, v, w] ∘ (1 : Fin 3).succAbove = ![u, w] := by funext j; fin_cases j <;> rfl
  have e2 : ![u, v, w] ∘ (2 : Fin 3).succAbove = ![u, v] := by funext j; fin_cases j <;> rfl
  have hd : ∀ a b : X, d R X 4 (cell R ![u, v, w] a b) = cell R ![v, w] a b - cell R ![u, w] a b
      + cell R ![u, v] a b - (single (sn ![u, v, w] b) 1 - single (sn ![u, v, w] a) 1) :=
    fun a b => by
      refine (dS_cell (k := 2) _ a b).trans ?_
      rw [Fin.sum_univ_three, e0, e1, e2, show (-1 : R) ^ (2 + 1) = -1 by ring, neg_one_smul,
        neg_one_smul]
      simp
      abel
  have h1 := sum_shift (k := k) (f := fun j => (single (sn ![u, v, w] (y j)) 1 : C R X 4))
    (by simp only [hk])
  have h := d_mem_bd (G := G) (∑ j ∈ Finset.range k, cell R ![u, v, w] (y j) (y (j + 1)))
  rw [map_sum, Finset.sum_congr rfl fun j _ => hd (y j) (y (j + 1)), Finset.sum_sub_distrib,
    Finset.sum_sub_distrib (f := fun j => (single (sn ![u, v, w] (y (j + 1))) 1 : C R X 4)), h1,
    sub_self, sub_zero, Finset.sum_add_distrib, Finset.sum_sub_distrib] at h
  exact h

/-- The sequence of colours of a twist. -/
def IsTwist (G : Type) [Group G] {X : Type} [MulAction G X] [Colours G X] (y : ℕ → X) : Prop :=
  ∀ j, y (j + 2) = (μ (y (j + 1)) : G)⁻¹ • y j

theorem IsTwist.prod (h : IsTwist G y) (j : ℕ) :
    (μ (y j) * μ (y (j + 1)) : G) = μ (y 0) * μ (y 1) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [← ih, h j, μ_smul]; group

/-- The central element of the twist. -/
theorem IsTwist.zeta (h : IsTwist G y) (j : ℕ) :
    (μ (y 0) * μ (y 1) : G)⁻¹ • y j = y (j + 2) := by
  rw [← h.prod j, mul_inv_rev, mul_smul, h j, inv_smul_eq_iff.2 (μ_fix (G := G) (y j)).symm]

theorem IsTwist.zeta_pow (h : IsTwist G y) (m j : ℕ) :
    (μ (y 0) * μ (y 1) : G)⁻¹ ^ m • y j = y (j + 2 * m) := by
  induction m generalizing j with
  | zero => simp
  | succ m ih => rw [pow_succ, mul_smul, h.zeta, ih]; congr 1; ring

theorem IsTwist.periodic (h : IsTwist G y) (h0 : y k = y 0) (h1 : y (k + 1) = y 1) (j : ℕ) :
    y (j + k) = y j ∧ y (j + 1 + k) = y (j + 1) := by
  induction j with
  | zero => exact ⟨by rw [zero_add, h0], by rw [zero_add, add_comm, h1]⟩
  | succ j ih =>
    refine ⟨ih.2, ?_⟩
    rw [show j + 1 + 1 + k = j + k + 2 by ring, h, h j, ih.1, show j + k + 1 = j + 1 + k by ring, ih.2]

/-- The central element moves the closed path to itself. -/
theorem IsTwist.edgeJoin_smul (h : IsTwist G y) (h0 : y k = y 0) (h1 : y (k + 1) = y 1) (m : ℕ)
    (u v : X) : q4 R G (edgeJoin R y k ((μ (y 0) * μ (y 1) : G)⁻¹ ^ m • u)
      ((μ (y 0) * μ (y 1) : G)⁻¹ ^ m • v)) = q4 R G (edgeJoin R y k u v) := by
  set z := (μ (y 0) * μ (y 1) : G)⁻¹ ^ m
  have e : ∀ n, ∑ j ∈ Finset.range k, cell R ![z • u, z • v] (y (j + n)) (y (j + n + 1)) =
      edgeJoin R y k (z • u) (z • v) := fun n => by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [← ih]
      refine Eq.trans (Finset.sum_congr rfl fun j _ => ?_)
        (sum_shift (f := fun j => cell R ![z • u, z • v] (y (j + n)) (y (j + n + 1))) ?_)
      · rw [show j + (n + 1) = j + 1 + n by ring]
      · have p := h.periodic h0 h1 n
        rw [add_comm k n, p.1, zero_add, show n + k + 1 = n + 1 + k by ring, p.2]
  rw [← sub_eq_zero, ← map_sub, q4_eq_zero, ← e (2 * m), edgeJoin, ← Finset.sum_sub_distrib]
  refine Submodule.sum_mem _ fun j _ => rel_le_bd _ ?_
  have := cell_smul_mem (R := R) z ![u, v] (y j) (y (j + 1))
  rw [h.zeta_pow, h.zeta_pow, show j + 1 + 2 * m = j + 2 * m + 1 by ring] at this
  convert this using 4
  funext i; fin_cases i <;> rfl

/-- The joins of the edges `(r, ζ⁻ᵐ r)` grow linearly in `m`. -/
theorem IsTwist.edgeJoin_pow (h : IsTwist G y) (h0 : y k = y 0) (h1 : y (k + 1) = y 1) (r : X)
    (m : ℕ) : q4 R G (edgeJoin R y k r ((μ (y 0) * μ (y 1) : G)⁻¹ ^ m • r)) =
      m • q4 R G (edgeJoin R y k r ((μ (y 0) * μ (y 1) : G)⁻¹ • r)) := by
  induction m with
  | zero =>
    rw [pow_zero, one_smul, zero_smul, q4_eq_zero]
    refine Submodule.sum_mem _ fun j _ => rel_le_bd _ (single_mem_rel fun hi => ?_)
    exact absurd (hi (a₁ := 0) (a₂ := 1) rfl) (by decide)
  | succ m ih =>
    have t := edgeJoin_triangle (R := R) G h0 r ((μ (y 0) * μ (y 1) : G)⁻¹ ^ m • r)
      ((μ (y 0) * μ (y 1) : G)⁻¹ ^ (m + 1) • r)
    have s := h.edgeJoin_smul (R := R) h0 h1 m r ((μ (y 0) * μ (y 1) : G)⁻¹ • r)
    rw [← mul_smul, ← pow_succ] at s
    rw [s, ih] at t
    rw [sub_add_eq_add_sub, sub_eq_zero] at t
    rw [succ_nsmul', t]

/-- The crossing chains of a twist add up to minus the join of the edge `(r, ζ⁻¹ r)`. -/
theorem IsTwist.sum_K (h : IsTwist G y) (h0 : y k = y 0) (h1 : y (k + 1) = y 1) (p r : X) :
    q4 R G (∑ j ∈ Finset.range k, K R (front (G := G) p r) 1 (y j) (y (j + 1))) =
      - q4 R G (edgeJoin R y k r ((μ (y 0) * μ (y 1) : G)⁻¹ • r)) := by
  have hK : ∀ j, q4 R G (K R (front (G := G) p r) 1 (y j) (y (j + 1))) =
      q4 R G (cell R ![p, r] (y j) (y (j + 1)))
        - q4 R G (cell R ![p, (μ (y j) : G)⁻¹ • r] (y j) (y (j + 1)))
        + q4 R G (cell R ![p, (μ (y (j + 1)) : G)⁻¹ • r] (y (j + 1)) (y (j + 1 + 1)))
        - q4 R G (cell R ![p, (μ (y 0) * μ (y 1) : G)⁻¹ • r] (y (j + 1)) (y (j + 1 + 1))) :=
    fun j => by
      rw [K, map_add, map_sub, map_sub, ← h j, q4_swap G _ (y (j + 1)) (y (j + 2)),
        q4_swap G _ (y (j + 1)) (y (j + 2)), one_mul, one_mul, h.prod j]
      simp only [front, inv_one, one_smul]
      abel
  have s1 := sum_shift (k := k)
    (f := fun j => q4 R G (cell R ![p, (μ (y j) : G)⁻¹ • r] (y j) (y (j + 1))))
    (by simp only [h0, h1, zero_add])
  have s2 := sum_shift (k := k)
    (f := fun j => q4 R G (cell R ![p, (μ (y 0) * μ (y 1) : G)⁻¹ • r] (y j) (y (j + 1))))
    (by simp only [h0, h1, zero_add])
  have t := edgeJoin_triangle (R := R) G h0 p r ((μ (y 0) * μ (y 1) : G)⁻¹ • r)
  rw [map_sum, Finset.sum_congr rfl fun j _ => hK j, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, s1, s2, sub_add_cancel, ← map_sum, ← map_sum, ← sub_eq_zero, ← t]
  simp only [edgeJoin]
  abel

end Twist

/-- **`k` times the volume chain of the closed twist `σ₀ᵏ` is a boundary.** -/
theorem smul_vol_twist_mem {k : ℕ} {c : ℕ → X}
    (hc : ∀ j ≤ 1, actW G (List.replicate k (0, true)) c j = c j) (p : X) :
    k • vol R G p (c 0) c (List.replicate k (0, true)) ∈ bd R G X 4 := by
  let s : ℕ → ℕ → X := fun j => actW G (List.replicate j (0, true)) c
  have hs : ∀ j, s (j + 1) = act G (0, true) (s j) := fun j => by
    simp only [s, List.replicate_succ', actW_append]; rfl
  let y : ℕ → X := fun j => s j 0
  have hy : ∀ j, y (j + 1) = s j 1 := fun j => by simp only [y, hs]; simp [act]
  have ht : IsTwist G y := fun j => by rw [hy (j + 1), hs, hy j]; simp [act, y]
  have h0 : y k = y 0 := hc 0 (by omega)
  have h1 : y (k + 1) = y 1 := by rw [hy, hy]; exact hc 1 le_rfl
  have hZ : ∀ n, Z R (front (G := G) p (c 0)) c (List.replicate n (0, true)) =
      ∑ j ∈ Finset.range n, K R (front (G := G) p (c 0)) 1 (y j) (y (j + 1)) := fun n => by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [List.replicate_succ', Z_append, ih, Finset.sum_range_succ, hy n]
      simp [Z, Kl, P, y, s]
  have hr : (μ (y 0) * μ (y 1) : G)⁻¹ ^ k • c 0 = c 0 := by
    have := ht.zeta_pow k 0
    rw [zero_add, two_mul, (ht.periodic h0 h1 k).1, h0] at this
    exact this
  have e := ht.edgeJoin_pow (R := R) h0 h1 (c 0) k
  have e0 := ht.edgeJoin_pow (R := R) h0 h1 (c 0) 0
  rw [hr] at e
  rw [pow_zero, one_smul, zero_smul, e] at e0
  rw [← q4_eq_zero, map_nsmul, vol, hZ, ht.sum_K h0 h1, smul_neg, e0, neg_zero]

/-- **The same for `σ₀⁻ᵏ`**, whose chain is minus that of `σ₀ᵏ` for the same colouring. -/
theorem smul_vol_twist_inv_mem {k : ℕ} {c : ℕ → X}
    (hc : ∀ j ≤ 1, actW G (List.replicate k (0, false)) c j = c j) (p : X) :
    k • vol R G p (c 0) c (List.replicate k (0, false)) ∈ bd R G X 4 := by
  have hsame : ∀ n, SameChain R (List.replicate n (0, false) ++ List.replicate n (0, true)) [] := by
    intro n
    induction n with
    | zero => exact (sameCon R).refl 1
    | succ n ih =>
      have h1 := same_append (R := R) ((sameCon R).refl (FreeMonoid.ofList [(0, false)]))
        (same_append ih ((sameCon R).refl (FreeMonoid.ofList [(0, true)])))
      have h2 := (sameCon R).trans h1 (same_cancel 0 false)
      rw [List.replicate_succ, List.replicate_succ' (n := n) (a := ((0 : ℕ), true)), List.cons_append,
        ← List.append_assoc]
      exact h2
  have hv : Valid 1 (List.replicate k ((0 : ℕ), false)) := fun l hl => by
    rw [List.eq_of_mem_replicate hl]; exact Nat.one_pos
  have hc' : actW G (List.replicate k (0, false)) c = c := by
    funext j
    by_cases hj : j ≤ 1
    · exact hc j hj
    · exact actW_of_lt hv c (by omega)
  obtain ⟨h1, h2⟩ := hsame k G X c
  rw [actW_append, hc'] at h1
  have h3 := h2 p (c 0)
  rw [vol, Z_append, hc'] at h3
  have h4 := Submodule.sub_mem _ (Submodule.smul_of_tower_mem _ k h3)
    (smul_vol_twist_mem (R := R) (c := c) (k := k) (fun j _ => congrFun h1 j) p)
  convert h4 using 1
  simp only [vol, Z, sub_zero, smul_add]
  abel

end MathlibExt.CrossingChains
