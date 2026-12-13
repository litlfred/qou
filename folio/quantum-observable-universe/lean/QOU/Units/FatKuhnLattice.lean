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

1. **Kuhn faces (ring-first).** In `R^d` let `v_i` be the indicator of `{l | l < i}` (the vertices
   `0, e_0, e_0 + e_1, …` of the standard Kuhn simplex, Kuhn 1960; Freudenthal 1942). For a face
   with vertex indices `s 0 < s 1 < … < s k ≤ d`, the consecutive edge vectors `v_{s(j+1)} - v_{s j}`
   are indicators of disjoint blocks, so their Gram matrix is `diagonal (s (j+1) - s j)`
   (`gram_consecutive_eq_diagonal`). The edge vectors from the base vertex differ from these by a
   lower unitriangular matrix, so their Gram determinant is the same product
   (`det_gram_base_eq_prod`). The squared distance between `v_i` and `v_j`, `i ≤ j`, is `j - i`.
2. **Uniform bound.** With block lengths `m_j ≥ 1` and `∑ m_j ≤ d`,
   `(∑ m)^k ≤ d^k * ∏ m` (`fatness_bound`). Since `diam² = ∑ m` on the face, this is
   `θ² ≥ 1 / ((k!)² d^k)`, one constant for every face of every Kuhn simplex.
3. **Invariance.** Scaling all vectors by `a` multiplies a `k`-face Gram determinant by `a^(2k)`
   and squared distances by `a²` (`det_gram_smul`, `dot_smul_smul`), so the fatness quotient is
   unchanged under the refinements `a = 1/N`; coordinate permutations preserve the pairing
   (`dot_perm`). Every simplex of the Kuhn triangulation of `R^d` is a translate of a coordinate
   permutation of the standard one (Kuhn 1960), so that triangulation and all its homothetic
   refinements are uniformly fat with the constant of item 2.
4. **The negative half (archimedean).** For the product lattice with geometric axes
   `q^ℤ × q^ℤ` in Euclidean coordinates, `q > 1`, the cell with sides `a = q^n (q-1)`,
   `b = q - 1` (triangulated by a diagonal, no added vertex) has fatness² `(ab)² / (4 (a²+b²)²)`,
   and `(ab)² < c (a² + b²)²` for some `n`, whatever `c > 0` (`geometric_product_not_fat`).
   So fatness is not automatic for every lattice: it holds for a complex periodic in the
   coordinates where it is measured.

Consequence (stated in the audit, not a theorem here): given the periodic lattice that N64–N66
already use, N67 is derived; the refinement half (mesh → 0) is N64.
-/

namespace QOU.Units.FatKuhnLattice

open Finset Matrix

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

/-- Gram matrix of a family of vectors. -/
def gram {k : ℕ} (w : Fin k → Fin d → R) : Matrix (Fin k) (Fin k) R :=
  fun i j => dot (w i) (w j)

/-- Consecutive edge vectors of the Kuhn face with vertex indices `s 0 < … < s k`. -/
def consecutive (s : ℕ → ℕ) (k : ℕ) : Fin k → Fin d → R :=
  fun j => kuhnVertex d (s ((j : ℕ) + 1)) - kuhnVertex d (s j)

/-- **Item 1.** The Gram matrix of consecutive Kuhn edge vectors is diagonal, with the block
lengths on the diagonal. -/
theorem gram_consecutive_eq_diagonal (s : ℕ → ℕ) (hs : StrictMono s) (k : ℕ) (hk : s k ≤ d) :
    gram (consecutive (R := R) (d := d) s k)
      = Matrix.diagonal (fun j : Fin k => ((s ((j : ℕ) + 1) - s j : ℕ) : R)) := by
  have hle : ∀ j : ℕ, s j ≤ s (j + 1) := fun j => (hs (Nat.lt_succ_self j)).le
  have hblk : ∀ j : Fin k, consecutive (R := R) (d := d) s k j
      = block d (s j) (s ((j : ℕ) + 1)) := fun j => kuhnVertex_sub (hle j)
  ext i j
  simp only [gram, hblk, Matrix.diagonal_apply]
  split_ifs with hij
  · subst hij
    exact dot_block_self (le_trans (hs.monotone (by omega)) hk)
  · rcases lt_or_gt_of_ne hij with h | h
    · exact dot_block_disjoint (hs.monotone (by omega))
    · rw [dot_comm']; exact dot_block_disjoint (hs.monotone (by omega))

theorem det_gram_consecutive (s : ℕ → ℕ) (hs : StrictMono s) (k : ℕ) (hk : s k ≤ d) :
    (gram (consecutive (R := R) (d := d) s k)).det
      = ∏ j : Fin k, ((s ((j : ℕ) + 1) - s j : ℕ) : R) := by
  rw [gram_consecutive_eq_diagonal s hs k hk, Matrix.det_diagonal]

/-- The Gram matrix as `W * Wᵀ`. -/
theorem gram_eq_mul_transpose {k : ℕ} (w : Fin k → Fin d → R) :
    gram w = Matrix.of w * (Matrix.of w)ᵀ := by
  ext i j; simp [gram, dot, Matrix.mul_apply]

/-- Lower unitriangular all-ones matrix. -/
def lowerOnes (k : ℕ) : Matrix (Fin k) (Fin k) R := fun i j => if j ≤ i then 1 else 0

theorem det_lowerOnes (k : ℕ) : (lowerOnes (R := R) k).det = 1 := by
  rw [Matrix.det_of_lowerTriangular]
  · simp [lowerOnes]
  · intro i j hij
    simp only [lowerOnes]
    rw [if_neg]
    exact not_le.mpr hij

/-- A unitriangular change of basis does not move a Gram determinant. -/
theorem det_gram_lowerOnes_mul {k : ℕ} (w : Fin k → Fin d → R) :
    (lowerOnes k * Matrix.of w * (lowerOnes k * Matrix.of w)ᵀ).det = (gram w).det := by
  rw [gram_eq_mul_transpose, Matrix.transpose_mul, Matrix.mul_assoc,
    ← Matrix.mul_assoc (Matrix.of w), Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose,
    det_lowerOnes]
  ring

/-- Edge vectors of the face from its base vertex `v_{s 0}`. -/
def fromBase (s : ℕ → ℕ) (k : ℕ) : Fin k → Fin d → R :=
  fun j => kuhnVertex d (s ((j : ℕ) + 1)) - kuhnVertex d (s 0)

/-- The base edge vectors are the lower-unitriangular partial sums of the consecutive ones. -/
theorem fromBase_eq (s : ℕ → ℕ) (k : ℕ) :
    Matrix.of (fromBase (R := R) (d := d) s k)
      = lowerOnes k * Matrix.of (consecutive (R := R) (d := d) s k) := by
  ext i l
  simp only [Matrix.of_apply, Matrix.mul_apply, lowerOnes, fromBase, consecutive, ite_mul,
    one_mul, zero_mul, Fin.le_def]
  have hsum := Fin.sum_univ_eq_sum_range
    (fun j => if j ≤ (i : ℕ) then
      (kuhnVertex (R := R) d (s (j + 1)) - kuhnVertex (R := R) d (s j) : Fin d → R) l else 0) k
  simp only at hsum
  rw [hsum]
  · rw [← Finset.sum_filter]
    have hf : (Finset.range k).filter (fun j => j ≤ (i : ℕ)) = Finset.range ((i : ℕ) + 1) := by
      ext j; simp only [Finset.mem_filter, Finset.mem_range]; omega
    rw [hf]
    simp only [Pi.sub_apply]
    rw [Finset.sum_range_sub (fun j => kuhnVertex (R := R) d (s j) l) ((i : ℕ) + 1)]

/-- **Item 1, base form.** The Gram determinant of the edge vectors from the base vertex of a
Kuhn face is the product of its block lengths. -/
theorem det_gram_base_eq_prod (s : ℕ → ℕ) (hs : StrictMono s) (k : ℕ) (hk : s k ≤ d) :
    (gram (fromBase (R := R) (d := d) s k)).det
      = ∏ j : Fin k, ((s ((j : ℕ) + 1) - s j : ℕ) : R) := by
  rw [gram_eq_mul_transpose, fromBase_eq, det_gram_lowerOnes_mul,
    det_gram_consecutive s hs k hk]

/-- **Item 3.** Scaling multiplies the pairing by `a²`. -/
theorem dot_smul_smul (a : R) (u v : Fin d → R) : dot (a • u) (a • v) = a ^ 2 * dot u v := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun l _ => ?_)
  ring

/-- **Item 3.** Scaling multiplies a `k`-face Gram determinant by `a^(2k)`. -/
theorem det_gram_smul {k : ℕ} (a : R) (w : Fin k → Fin d → R) :
    (gram (fun j => a • w j)).det = a ^ (2 * k) * (gram w).det := by
  have : gram (fun j => a • w j) = (a ^ 2) • gram w := by
    ext i j; simp [gram, dot_smul_smul]
  rw [this, Matrix.det_smul, Fintype.card_fin, ← pow_mul]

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

section Archimedean

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] [Archimedean F]

/-- **Item 4 (negative).** On the product lattice with geometric axes, the cells with sides
`q^n (q - 1)` and `q - 1` have fatness quotient `(ab)² / (a² + b²)²` below every positive constant:
the complex is not uniformly fat. -/
theorem geometric_product_not_fat {q c : F} (hq : 1 < q) (hc : 0 < c) :
    ∃ n : ℕ, (q ^ n * (q - 1) * (q - 1)) ^ 2
      < c * ((q ^ n * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2 := by
  have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt c⁻¹ hq2
  refine ⟨n, ?_⟩
  set x : F := q ^ n with hx
  have hxx : (q ^ 2) ^ n = x ^ 2 := by rw [hx, ← pow_mul, ← pow_mul, mul_comm]
  rw [hxx] at hn
  have hx2pos : 0 < x ^ 2 := by positivity
  have hcx : 1 < c * x ^ 2 := by
    have := mul_lt_mul_of_pos_left hn hc
    rwa [mul_inv_cancel₀ hc.ne'] at this
  have hq1 : 0 < q - 1 := by linarith
  have he : 0 < (q - 1) ^ 4 := by positivity
  have key : x ^ 2 < c * (x ^ 2 + 1) ^ 2 := by nlinarith
  have lhs : (x * (q - 1) * (q - 1)) ^ 2 = x ^ 2 * (q - 1) ^ 4 := by ring
  have rhs : c * ((x * (q - 1)) ^ 2 + (q - 1) ^ 2) ^ 2 = c * (x ^ 2 + 1) ^ 2 * (q - 1) ^ 4 := by
    ring
  rw [lhs, rhs]
  exact mul_lt_mul_of_pos_right key he

omit [LinearOrder F] [IsStrictOrderedRing F] [Archimedean F] in
/-- Contrast: with uniform cells (squares, the lattice periodic in the measuring coordinate)
the quotient is the constant `1/4`, cleared: `4 (aa)² = (a² + a²)²`. -/
theorem uniform_square_fat (a : F) : 4 * (a * a) ^ 2 = (a ^ 2 + a ^ 2) ^ 2 := by ring

end Archimedean

end QOU.Units.FatKuhnLattice
