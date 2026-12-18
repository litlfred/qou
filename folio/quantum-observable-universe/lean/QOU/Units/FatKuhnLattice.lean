import Mathlib.Tactic

/-!
# Uniform fatness of the periodic (Kuhn) lattice, and its failure for a geometric product lattice

Named choice N67 (issue #14177): "the lattice cell complex is uniformly fat in the sense of
Cheeger, Müller and Schrader". Preregistration:
`docs/audits/2026-12-13-n67-fat-cell-complex-preregistration.md`.

Cheeger–Müller–Schrader (Commun. Math. Phys. 92 (1984) 405) define the fatness of a simplex `σ` as
`θ(σ) = inf_{τ ≤ σ} vol(τ) / diam(τ)^{dim τ}`. Everything here is stated with squares cleared, so
the Euclidean `k`-volume enters only through the Gram determinant `vol_k² = det G / (k!)²` and the
diameter only through squared distances; no square root, no fraction.

1. **Kuhn faces (ring-first, no matrices).** In `R^d` let `v_i` be the indicator of
   `{l | l < i}` (the vertices `0, e_0, e_0 + e_1, …` of the standard Kuhn simplex; Kuhn 1960,
   Freudenthal 1942). For a face with vertex indices `s 0 < s 1 < … < s k ≤ d`, the consecutive
   edge vectors `v_{s(j+1)} - v_{s j}` are indicators of disjoint blocks: pairwise orthogonal
   (`consecutive_orthogonal`) with squared length `s (j+1) - s j` (`consecutive_self`). The edge
   vectors from the base vertex are their partial sums (`fromBase_eq_sum`), and Gram–Schmidt on them
   returns the consecutive vectors (`gramSchmidt_residual`). So the face's Gram determinant
   `(k!)² vol_k²` is `∏ (s (j+1) - s j)`. The squared distance between `v_i` and `v_j`, `i ≤ j`,
   is `j - i` (`dot_block_self` with `kuhnVertex_sub`), so the face's squared diameter is
   `s k - s 0`.
2. **Uniform bound.** With block lengths `m_j ≥ 1` and `∑ m_j ≤ d`,
   `(∑ m)^k ≤ d^k * ∏ m` (`fatness_bound`, `kuhn_face_fat`). This is
   `θ² ≥ 1 / ((k!)² d^k)`, one constant for every face of every Kuhn simplex.
3. **Invariance.** Scaling all vectors by `a` multiplies every pairing by `a²` (`dot_smul_smul`),
   hence a `k`-face Gram determinant by `a^(2k)` and a squared diameter by `a²`, so the fatness
   quotient is unchanged under the refinements `a = 1/N`; coordinate permutations preserve the
   pairing (`dot_perm`). Every simplex of the Kuhn triangulation of `R^d` is a translate of a
   coordinate permutation of the standard one (Kuhn 1960), so that triangulation and all its
   homothetic refinements are uniformly fat with the constant of item 2.
4. **The negative half** is archimedean and lives in
   `QOU.Transcendental.Units.FatGeometricProductLattice`.

Consequence (stated in the audit, not a theorem here): given the periodic lattice that N64–N66
already use, N67 is derived; the refinement half (mesh → 0) is N64.
-/

namespace QOU.Units.FatKuhnLattice

open Finset

section Ring

variable {R : Type*} [CommRing R] {d : ℕ}

/-- The standard pairing on `R^d`. -/
def dot (u v : Fin d → R) : R := ∑ l, u l * v l

/-- Kuhn vertex `v_i`: indicator of the first `i` coordinates. -/
def kuhnVertex (d i : ℕ) : Fin d → R := fun l => if (l : ℕ) < i then 1 else 0

/-- Indicator of the coordinate block `[a, b)`. -/
def block (d a b : ℕ) : Fin d → R := fun l => if a ≤ (l : ℕ) ∧ (l : ℕ) < b then 1 else 0

theorem kuhnVertex_sub {a b : ℕ} (h : a ≤ b) :
    kuhnVertex (R := R) d b - kuhnVertex d a = block d a b := by
  funext l
  simp only [kuhnVertex, block, Pi.sub_apply]
  by_cases h1 : (l : ℕ) < a
  · have h2 : (l : ℕ) < b := lt_of_lt_of_le h1 h
    simp [h1, h2, not_le.mpr h1]
  · by_cases h2 : (l : ℕ) < b
    · simp [h1, h2, not_lt.mp h1]
    · simp [h1, h2]

/-- Squared distance between two Kuhn vertices, `i ≤ j`, is `j - i` (when `j ≤ d`). -/
theorem dot_block_self {a b : ℕ} (hb : b ≤ d) :
    dot (block (R := R) d a b) (block d a b) = ((b - a : ℕ) : R) := by
  have hterm : ∀ l : Fin d, block (R := R) d a b l * block d a b l
      = if a ≤ (l : ℕ) ∧ (l : ℕ) < b then 1 else 0 := by
    intro l; simp only [block]; split_ifs <;> simp
  rw [dot, Finset.sum_congr rfl (fun l _ => hterm l),
    Fin.sum_univ_eq_sum_range (fun l => if a ≤ l ∧ l < b then (1 : R) else 0) d,
    Finset.sum_boole]
  congr 1
  have : (Finset.range d).filter (fun l => a ≤ l ∧ l < b) = Finset.Ico a b := by
    ext l; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]; omega
  rw [this, Nat.card_Ico]

/-- Disjoint blocks are orthogonal. -/
theorem dot_block_disjoint {a b c e : ℕ} (h : b ≤ c) :
    dot (block (R := R) d a b) (block d c e) = 0 := by
  refine Finset.sum_eq_zero (fun l _ => ?_)
  simp only [block]
  by_cases h1 : a ≤ (l : ℕ) ∧ (l : ℕ) < b
  · have h2 : ¬ (c ≤ (l : ℕ) ∧ (l : ℕ) < e) := by omega
    simp [h1, h2]
  · simp [h1]

theorem dot_comm' (u v : Fin d → R) : dot u v = dot v u := by
  simp only [dot, mul_comm]

/-- Consecutive edge vector `j` of the Kuhn face with vertex indices `s 0 < s 1 < …`. -/
def consecutive (s : ℕ → ℕ) (j : ℕ) : Fin d → R := kuhnVertex d (s (j + 1)) - kuhnVertex d (s j)

theorem consecutive_eq_block (s : ℕ → ℕ) (hs : StrictMono s) (j : ℕ) :
    consecutive (R := R) (d := d) s j = block d (s j) (s (j + 1)) :=
  kuhnVertex_sub (hs (Nat.lt_succ_self j)).le

/-- **Item 1.** Consecutive Kuhn edge vectors are pairwise orthogonal. -/
theorem consecutive_orthogonal (s : ℕ → ℕ) (hs : StrictMono s) {i j : ℕ} (hij : i ≠ j) :
    dot (consecutive (R := R) (d := d) s i) (consecutive s j) = 0 := by
  rw [consecutive_eq_block s hs, consecutive_eq_block s hs]
  rcases lt_or_gt_of_ne hij with h | h
  · exact dot_block_disjoint (hs.monotone (by omega))
  · rw [dot_comm']; exact dot_block_disjoint (hs.monotone (by omega))

/-- **Item 1.** The squared length of consecutive edge `j` is the block length. -/
theorem consecutive_self (s : ℕ → ℕ) (hs : StrictMono s) {k j : ℕ} (hj : j < k) (hk : s k ≤ d) :
    dot (consecutive (R := R) (d := d) s j) (consecutive s j) = ((s (j + 1) - s j : ℕ) : R) := by
  rw [consecutive_eq_block s hs]
  exact dot_block_self (le_trans (hs.monotone (by omega)) hk)

/-- Edge vector `j` from the base vertex of the face. -/
def fromBase (s : ℕ → ℕ) (j : ℕ) : Fin d → R := kuhnVertex d (s (j + 1)) - kuhnVertex d (s 0)

/-- The base edge vectors are the partial sums of the consecutive ones (a unitriangular change of
basis). -/
theorem fromBase_eq_sum (s : ℕ → ℕ) (j : ℕ) :
    fromBase (R := R) (d := d) s j = ∑ i ∈ Finset.range (j + 1), consecutive s i := by
  simp only [fromBase, consecutive]
  rw [Finset.sum_range_sub (fun i => kuhnVertex (R := R) d (s i)) (j + 1)]

theorem dot_sum (u : Fin d → R) (n : ℕ) (v : ℕ → Fin d → R) :
    dot u (∑ i ∈ Finset.range n, v i) = ∑ i ∈ Finset.range n, dot u (v i) := by
  simp only [dot, Finset.sum_apply, Finset.mul_sum]
  exact Finset.sum_comm

/-- **Item 1, base form.** Gram–Schmidt on the base edge vectors returns the consecutive ones:
`fromBase (j+1) - fromBase j = consecutive (j+1)`, and that vector is orthogonal to every earlier
base edge vector. So the Gram determinant of the base edges is `∏ (s (j+1) - s j)`, the product of
the squared Gram–Schmidt residual lengths (`consecutive_self`). -/
theorem gramSchmidt_residual (s : ℕ → ℕ) (hs : StrictMono s) {i j : ℕ} (hij : i ≤ j) :
    fromBase (R := R) (d := d) s (j + 1) - fromBase s j = consecutive s (j + 1) ∧
      dot (consecutive (R := R) (d := d) s (j + 1)) (fromBase s i) = 0 := by
  refine ⟨?_, ?_⟩
  · simp only [fromBase, consecutive]; abel
  · rw [fromBase_eq_sum, dot_sum]
    refine Finset.sum_eq_zero (fun l hl => ?_)
    have : l < j + 1 := by simp at hl; omega
    exact consecutive_orthogonal s hs (by omega)

/-- **Item 3.** Scaling multiplies the pairing by `a²`. -/
theorem dot_smul_smul (a : R) (u v : Fin d → R) : dot (a • u) (a • v) = a ^ 2 * dot u v := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun l _ => ?_)
  ring

/-- **Item 3.** Coordinate permutations preserve the pairing. -/
theorem dot_perm (σ : Equiv.Perm (Fin d)) (u v : Fin d → R) :
    dot (u ∘ σ) (v ∘ σ) = dot u v := by
  simp only [dot, Function.comp]
  exact Equiv.sum_comp σ (fun l => u l * v l)

end Ring

/-- **Item 2.** The uniform integer fatness bound: block lengths `m_j ≥ 1` with `∑ m ≤ d` give
`(∑ m)^k ≤ d^k * ∏ m`, i.e. `θ² = ∏ m / ((k!)² (∑ m)^k) ≥ 1 / ((k!)² d^k)`. -/
theorem fatness_bound {k d : ℕ} (m : Fin k → ℕ) (hm : ∀ j, 1 ≤ m j) (hsum : ∑ j, m j ≤ d) :
    (∑ j, m j) ^ k ≤ d ^ k * ∏ j, m j := by
  have hprod : 1 ≤ ∏ j, m j := by
    have : 0 < ∏ j, m j := Finset.prod_pos (fun j _ => hm j)
    omega
  calc (∑ j, m j) ^ k ≤ d ^ k := Nat.pow_le_pow_left hsum k
    _ ≤ d ^ k * ∏ j, m j := Nat.le_mul_of_pos_right _ hprod

/-- Item 2 applied to a Kuhn face: block lengths of a strictly increasing face are at least one
and sum to `s k - s 0 ≤ d`. -/
theorem kuhn_face_fat {d : ℕ} (s : ℕ → ℕ) (hs : StrictMono s) (k : ℕ) (hk : s k ≤ d) :
    (∑ j : Fin k, (s ((j : ℕ) + 1) - s j)) ^ k ≤ d ^ k * ∏ j : Fin k, (s ((j : ℕ) + 1) - s j) := by
  apply fatness_bound
  · intro j
    have := hs (show (j : ℕ) < (j : ℕ) + 1 by omega)
    omega
  · have htel : ∑ j : Fin k, (s ((j : ℕ) + 1) - s j) = s k - s 0 := by
      rw [Fin.sum_univ_eq_sum_range (fun j => s (j + 1) - s j) k]
      exact Finset.sum_range_tsub (f := s) hs.monotone k
    rw [htel]
    omega


/-- Contrast for the negative half: a square cell (the cell of a lattice periodic in the measuring
coordinate) has the constant fatness quotient `1/4`, cleared: `4 (a a)² = (a² + a²)²`. -/
theorem uniform_square_fat {R : Type*} [CommRing R] (a : R) :
    4 * (a * a) ^ 2 = (a ^ 2 + a ^ 2) ^ 2 := by ring

end QOU.Units.FatKuhnLattice
