import MathlibExt.CrossingChainsTwist

/-!
# A double sum of tetrahedra over closed paths is a boundary

Let `P`, `s`, `t` be sequences of points with `P N = P 0` and `s N = s 0`. The second
difference
`(P m, s (j+1), t j, t m) - (P m, s j, t j, t m) - (P (m+1), s (j+1), t j, t m) + (P (m+1), s j, t j, t m)`,
summed over all `j, m < N`, is a boundary (`sum_quad`). No group is needed, and the coefficients are in
any commutative ring.

**Why.** Four boundaries of 4-simplices write the second difference as a difference in `m` of a function
of `(j, m)` plus a difference in `j` of another one (`quad_eq`). Both sums telescope around the cycle.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CrossingChains

open Finsupp MathlibExt.OrbitChains

variable (R : Type) [CommRing R] (G : Type) [Group G] {X : Type} [MulAction G X]

/-- The class of a tetrahedron. -/
def tet (a b c e : X) : C R X 4 ⧸ bd R G X 4 := q4 R G (single ![a, b, c, e] 1)

theorem q4_cell (u v a b : X) : q4 R G (cell R ![u, v] a b) = tet R G u v a b := by
  rw [tet, cell]
  congr 2
  funext j; fin_cases j <;> rfl

/-- The five faces of a 4-simplex. -/
theorem tet_five (a b c e f : X) : tet R G b c e f - tet R G a c e f + tet R G a b e f
    - tet R G a b c f + tet R G a b c e = 0 := by
  have h := d_mem_bd (G := G) (single ![a, b, c, e, f] 1 : C R X 5)
  rw [← q4_eq_zero, d_single, dS, Fin.sum_univ_five] at h
  have e0 : ![a, b, c, e, f] ∘ (0 : Fin 5).succAbove = ![b, c, e, f] := by
    funext j; fin_cases j <;> rfl
  have e1 : ![a, b, c, e, f] ∘ (1 : Fin 5).succAbove = ![a, c, e, f] := by
    funext j; fin_cases j <;> rfl
  have e2 : ![a, b, c, e, f] ∘ (2 : Fin 5).succAbove = ![a, b, e, f] := by
    funext j; fin_cases j <;> rfl
  have e3 : ![a, b, c, e, f] ∘ (3 : Fin 5).succAbove = ![a, b, c, f] := by
    funext j; fin_cases j <;> rfl
  have e4 : ![a, b, c, e, f] ∘ (4 : Fin 5).succAbove = ![a, b, c, e] := by
    funext j; fin_cases j <;> rfl
  rw [e0, e1, e2, e3, e4] at h
  simp only [map_add, map_smul] at h
  change (-1 : R) ^ 0 • tet R G b c e f + (-1 : R) ^ 1 • tet R G a c e f
    + (-1 : R) ^ 2 • tet R G a b e f + (-1 : R) ^ 3 • tet R G a b c f
    + (-1 : R) ^ 4 • tet R G a b c e = 0 at h
  rw [show (-1 : R) ^ 3 = -1 by ring, show (-1 : R) ^ 2 = 1 by ring, show (-1 : R) ^ 4 = 1 by ring,
    pow_zero, pow_one, one_smul, one_smul, one_smul, neg_one_smul, neg_one_smul] at h
  rw [← h]; abel

variable (P s t : ℕ → X)

/-- The second difference. -/
def quad (j m : ℕ) : C R X 4 ⧸ bd R G X 4 :=
  tet R G (P m) (s (j + 1)) (t j) (t m) - tet R G (P m) (s j) (t j) (t m)
    - tet R G (P (m + 1)) (s (j + 1)) (t j) (t m) + tet R G (P (m + 1)) (s j) (t j) (t m)

/-- The part that is a difference in `m`. -/
def phi (j m : ℕ) : C R X 4 ⧸ bd R G X 4 :=
  tet R G (P m) (s j) (s (j + 1)) (t j) + tet R G (P 0) (P m) (s j) (s (j + 1))

/-- The part that is a difference in `j`. -/
def psi (j m : ℕ) : C R X 4 ⧸ bd R G X 4 :=
  tet R G (P m) (P (m + 1)) (s j) (t m) + tet R G (P 0) (P m) (P (m + 1)) (s j)

theorem quad_eq (j m : ℕ) : quad R G P s t j m =
    (phi R G P s t j m - phi R G P s t j (m + 1)) + (psi R G P s t j m - psi R G P s t (j + 1) m) := by
  have h1 := tet_five R G (P m) (s j) (s (j + 1)) (t j) (t m)
  have h2 := tet_five R G (P (m + 1)) (s j) (s (j + 1)) (t j) (t m)
  have h3 := tet_five R G (P m) (P (m + 1)) (s j) (s (j + 1)) (t m)
  have h4 := tet_five R G (P 0) (P m) (P (m + 1)) (s j) (s (j + 1))
  have h : ∀ {x y z w v u : C R X 4 ⧸ bd R G X 4}, x = 0 → y = 0 → z = 0 → w = 0 →
      v - u = - x + y + z - w → v = u := fun hx hy hz hw h => by
    rw [hx, hy, hz, hw] at h; simpa [sub_eq_zero] using h
  refine h h1 h2 h3 h4 ?_
  simp only [quad, phi, psi]
  abel

/-- **The double sum over closed paths is a boundary.** -/
theorem sum_quad {N : ℕ} (hP : P N = P 0) (hs : s N = s 0) :
    ∑ j ∈ Finset.range N, ∑ m ∈ Finset.range N, quad R G P s t j m = 0 := by
  have h1 : ∀ j, ∑ m ∈ Finset.range N, (phi R G P s t j m - phi R G P s t j (m + 1)) = 0 :=
    fun j => by
      rw [Finset.sum_range_sub', phi, phi, hP, sub_self]
  have h2 : ∀ m, ∑ j ∈ Finset.range N, (psi R G P s t j m - psi R G P s t (j + 1) m) = 0 :=
    fun m => by
      rw [Finset.sum_range_sub' (fun j => psi R G P s t j m), psi, psi, hs, sub_self]
  simp only [quad_eq, Finset.sum_add_distrib, h1, zero_add]
  rw [Finset.sum_comm]
  exact Finset.sum_eq_zero fun m _ => h2 m

end MathlibExt.CrossingChains
