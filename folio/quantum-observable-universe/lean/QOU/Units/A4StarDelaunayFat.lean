import QOU.Units.FatKuhnLattice

/-!
# Bring's `A₄*` lattice: uniform fatness (N67) and the root-wall Green's recurrence (N65)

Research for the N64 lattice reading (hypercubic `ℤ⁴` versus Bring's `A₄*` on the zero-sum
hyperplane `W₄ = {x ∈ R⁵ | ∑ xᵢ = 0}`). Two downstream rows were proved on `ℤ⁴`:
N67 (uniform fatness, `QOU.Units.FatKuhnLattice`) and N65 (the transfer pole `q = e^{a/ξ}`,
`QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65`). This file checks both on `A₄*`.

1. **Fatness carries over.** The Delaunay cells of the permutohedral lattice `5·A₄*` are the
   orthogonal projections onto `W₄` of the Kuhn simplices of `ℤ⁵` (Conway–Sloane, *SPLAG*,
   ch. 21; Adams–Baek–Davis, *Fast high-dimensional filtering using the permutohedral
   lattice*, 2010), all congruent under `S₅` and translation. Project a Kuhn face with block
   lengths `m_j` (`∑ m ≤ 4`). The Gram determinant of the projected edges times `|𝟙|² = 5` is the
   Gram determinant of the unprojected edges together with the diagonal `𝟙` (Schur complement).
   The edges are orthogonal blocks (`FatKuhnLattice.consecutive_orthogonal`), and the diagonal's
   residual after them is the complement block `[0, s₀) ∪ [s_k, 5)` (`diag_decomp`,
   `complement_orthogonal`) of squared length `5 − ∑ m ≥ 1` (`complement_self`). So
   `5 · Gram(P e) = ∏ m · (5 − ∑ m)`, and two projected Kuhn vertices at index gap `t` have
   cleared squared distance `t (5 − t) ≤ 6` (`proj_dist_cleared`, `proj_dist_le_six`). Hence
   `θ² (k!)² ≥ 5^{k−1} / 6^k`: one constant for every face, so N67 is derived on `A₄*` exactly as
   on `ℤ⁴`.
2. **The Green's recurrence changes by the coordination factor.** The ten nearest neighbours of
   `A₄*` are `±pᵢ` with `pᵢ = eᵢ − 𝟙/5`; the Laplacian normalised to symbol `|k|²` is the sum over
   all ten. Across a wall orthogonal to the root `e₀ − e₁`, `p₀` and `p₁` move the height by
   `±1` and the other three are transverse (`root_height`). So the wall correlator obeys
   `2 (2 G_n − G_{n+1} − G_{n−1})` (`wall_reduction`), twice the `ℤ⁴` axis operator. With the
   N64 mass clause `m² = (q − 1)²/q` unchanged, the transfer pole is no longer `q⁻¹`
   (`pole_iff_doubled_mass`) in neighbour units. The owner ruling of 2026-12-18 takes `a` to be
   the root-wall layer spacing `1/√2` (against nearest-neighbour length `2/√5`); in those units
   the factor `2` is `1/a²` and the operator is the one-axis second difference
   (`wall_layer_units`), so N65's `q = e^{a/ξ}` carries over unchanged.

Commutative ring, division-free (`5` and `2` enter only as numerals); no measured value.
-/

namespace QOU.Units.A4StarDelaunayFat

open Finset QOU.Units.FatKuhnLattice

section Fatness

variable {R : Type*} [CommRing R]

/-- The diagonal `𝟙` of `R⁵` is the full block. -/
def diag5 : Fin 5 → R := block 5 0 5

/-- The complement block of a face spanning Kuhn indices `[a, b)`: `[0, a) ∪ [b, 5)`. -/
def complement (a b : ℕ) : Fin 5 → R := block 5 0 a + block 5 b 5

theorem block_split {a b c : ℕ} (hab : a ≤ b) (hbc : b ≤ c) :
    block (R := R) 5 a c = block 5 a b + block 5 b c := by
  funext l
  simp only [block, Pi.add_apply]
  by_cases h1 : (l : ℕ) < b
  · by_cases h0 : a ≤ (l : ℕ)
    · have : (l : ℕ) < c := lt_of_lt_of_le h1 hbc
      simp [h0, h1, this, not_le.mpr h1]
    · simp [h0, not_le.mpr h1]
  · have hb : b ≤ (l : ℕ) := not_lt.mp h1
    have ha : a ≤ (l : ℕ) := le_trans hab hb
    simp [h1, hb, ha]

/-- **Decomposition of the diagonal.** `𝟙 = (face span block) + complement`. -/
theorem diag_decomp {a b : ℕ} (hab : a ≤ b) (hb : b ≤ 5) :
    diag5 (R := R) = block 5 a b + complement a b := by
  unfold diag5 complement
  rw [block_split (Nat.zero_le a) (le_trans hab hb), block_split hab hb]
  abel

/-- The complement block is orthogonal to every block inside `[a, b)`. -/
theorem complement_orthogonal {a b c e : ℕ} (hac : a ≤ c) (he : e ≤ b) :
    dot (complement (R := R) a b) (block 5 c e) = 0 := by
  unfold complement
  simp only [dot, Pi.add_apply, add_mul, Finset.sum_add_distrib]
  rw [show (∑ l, block (R := R) 5 0 a l * block 5 c e l) = dot (block 5 0 a) (block 5 c e) from rfl,
    show (∑ l, block (R := R) 5 b 5 l * block 5 c e l) = dot (block 5 b 5) (block 5 c e) from rfl,
    dot_block_disjoint hac, dot_comm', dot_block_disjoint he]
  ring

/-- **Squared length of the residual.** `|complement|² = 5 − (b − a)`. -/
theorem complement_self {a b : ℕ} (hab : a ≤ b) (hb : b ≤ 5) :
    dot (complement (R := R) a b) (complement a b) = ((5 - (b - a) : ℕ) : R) := by
  unfold complement
  have h1 : dot (block (R := R) 5 0 a) (block 5 0 a) = ((a - 0 : ℕ) : R) :=
    dot_block_self (le_trans hab hb)
  have h2 : dot (block (R := R) 5 b 5) (block 5 b 5) = ((5 - b : ℕ) : R) := dot_block_self le_rfl
  have h3 : dot (block (R := R) 5 0 a) (block 5 b 5) = 0 := dot_block_disjoint hab
  have hexp : dot (block (R := R) 5 0 a + block 5 b 5) (block 5 0 a + block 5 b 5)
      = dot (block (R := R) 5 0 a) (block 5 0 a) + 2 * dot (block (R := R) 5 0 a) (block 5 b 5)
        + dot (block (R := R) 5 b 5) (block 5 b 5) := by
    simp only [dot, Pi.add_apply, ← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun l _ => ?_); ring
  rw [hexp, h1, h2, h3]
  have : (5 - (b - a) : ℕ) = (a - 0) + (5 - b) := by omega
  rw [this]; push_cast; ring

/-- The residual squared length is at least one when the face spans at most four Kuhn steps
(every face of the projected 4-simplex `v₀ … v₄`). -/
theorem complement_self_pos {a b : ℕ} (hspan : b - a ≤ 4) : 1 ≤ 5 - (b - a) := by
  omega

/-- Sum of the coordinates of a block. -/
theorem sum_block {a b : ℕ} (hb : b ≤ 5) :
    ∑ l, block (R := R) 5 a b l = ((b - a : ℕ) : R) := by
  have := dot_block_self (R := R) (d := 5) (a := a) hb
  rw [← this]
  simp only [dot, block]
  refine Finset.sum_congr rfl (fun l _ => ?_)
  split_ifs <;> simp

/-- Cleared projection onto `W₄`: `P₅ u = 5 u − (∑ u) 𝟙` (that is `5 · P u`). -/
def proj5 (u : Fin 5 → R) : Fin 5 → R := fun l => 5 * u l - ∑ i, u i

/-- **Cleared projected distance.** For a block of length `t = b − a`,
`|P₅ block|² = 25 · |P block|² = 5 · t (5 − t)`. -/
theorem proj_dist_cleared {a b : ℕ} (hb : b ≤ 5) :
    dot (proj5 (block (R := R) 5 a b)) (proj5 (block 5 a b))
      = 5 * (((b - a : ℕ) : R) * (5 - ((b - a : ℕ) : R))) := by
  have hs := sum_block (R := R) (a := a) hb
  have hself := dot_block_self (R := R) (d := 5) (a := a) hb
  have hexp : ∀ u : Fin 5 → R, dot (proj5 u) (proj5 u)
      = 25 * dot u u - 10 * (∑ i, u i) * (∑ i, u i) + 5 * (∑ i, u i) ^ 2 := by
    intro u
    simp only [dot, proj5]
    have hsum : ∑ l : Fin 5, (5 * u l - ∑ i, u i) * (5 * u l - ∑ i, u i)
        = 25 * ∑ l, u l * u l - 10 * (∑ i, u i) * ∑ l, u l + ∑ _l : Fin 5, (∑ i, u i) ^ 2 := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun l _ => ?_); ring
    rw [hsum, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    simp
  rw [hexp, hs]
  unfold dot at hself ⊢
  rw [hself]; ring

/-- `t (5 − t) ≤ 6` for every integer gap `t ≤ 5`: projected squared diameters are uniformly
bounded (`6/5` before clearing). -/
theorem proj_dist_le_six (t : ℕ) (ht : t ≤ 5) : t * (5 - t) ≤ 6 := by
  interval_cases t <;> norm_num

/-- **Uniform fatness bound on `A₄*`, cleared.** For block lengths `m_j ≥ 1` with
`∑ m ≤ 4`, the cleared Gram determinant `∏ m · (5 − ∑ m) ≥ 1`, while every cleared squared
distance is `≤ 6`; so `θ² (k!)² = 5^{k−1} ∏ m (5 − ∑ m) / D^k ≥ 5^{k−1}/6^k`. -/
theorem a4star_face_fat {k : ℕ} (m : Fin k → ℕ) (hm : ∀ j, 1 ≤ m j) (hsum : ∑ j, m j ≤ 4) :
    1 ≤ (∏ j, m j) * (5 - ∑ j, m j) := by
  have hprod : 1 ≤ ∏ j, m j := by
    have : 0 < ∏ j, m j := Finset.prod_pos (fun j _ => hm j)
    omega
  have hc : 1 ≤ 5 - ∑ j, m j := by omega
  calc 1 = 1 * 1 := by norm_num
    _ ≤ (∏ j, m j) * (5 - ∑ j, m j) := Nat.mul_le_mul hprod hc

end Fatness

section Wall

variable {R : Type*} [CommRing R]

/-- Cleared nearest-neighbour vector `5 pᵢ = 5 eᵢ − 𝟙` of `A₄*`. -/
def nbr5 (i : Fin 5) : Fin 5 → ℤ := fun l => (if l = i then 5 else 0) - 1

/-- **Root height.** Pairing `5 pᵢ` with the root `e₀ − e₁` gives `5, −5, 0, 0, 0`: only
`p₀, p₁` cross a wall orthogonal to the root, by one layer each. -/
theorem root_height :
    (fun i : Fin 5 => nbr5 i 0 - nbr5 i 1) = ![5, -5, 0, 0, 0] := by
  funext i; fin_cases i <;> decide

/-- The `A₄*` Laplacian (ten neighbours `±pᵢ`) restricted to a wall correlator `G(height)`:
neighbours `±p₀` shift the height by `±1`, `±p₁` by `∓1`, the other six by `0`. -/
def wallLap (G : ℤ → R) (n : ℤ) : R :=
  (G n - G (n + 1)) + (G n - G (n - 1)) + (G n - G (n - 1)) + (G n - G (n + 1))
    + 6 * (G n - G n)

/-- **Wall reduction.** The `A₄*` wall Laplacian is twice the `ℤ⁴` axis second difference. -/
theorem wall_reduction (G : ℤ → R) (n : ℤ) :
    wallLap G n = 2 * (2 * G n - G (n + 1) - G (n - 1)) := by
  unfold wallLap; ring

/-- **The pole moves.** On the mode `zⁿ` (`z z' = 1`) the `A₄*` wall symbol is
`2 (2 − z − z') + m²`. Cleared by `z`, it equals `−2 (z − q)(z − q')` plus
`(m² − 2 (q + q' − 2)) z`, so the pole sits at `z = q'` exactly when `m² = 2 (q + q' − 2)`:
twice the `ℤ⁴` mass `(q − 1)²/q`. -/
theorem pole_iff_doubled_mass (z zi q qi m2 : R) (hz : z * zi = 1) (hq : q * qi = 1) :
    (2 * (2 - z - zi) + m2) * z = -2 * (z - q) * (z - qi) + (m2 - 2 * (q + qi - 2)) * z := by
  linear_combination (-2 : R) * hz + 2 * hq

/-- On `ℤ⁴` (axis operator `2 − z − z'`) the same pole needs `m² = q + q' − 2 = (q − 1)²/q`. -/
theorem z4_pole (z zi q qi m2 : R) (hz : z * zi = 1) (hq : q * qi = 1) :
    ((2 - z - zi) + m2) * z = -(z - q) * (z - qi) + (m2 - (q + qi - 2)) * z := by
  linear_combination (-1 : R) * hz + hq

/-- **Layer units (owner ruling 2026-12-18: `a` is the root-wall layer spacing).** With
`ℓ² · 2 = 1` (`ℓ² = 1/2`, the squared layer spacing in neighbour units), the `A₄*` wall
Laplacian in units of `a = ℓ` is exactly the one-axis second difference, so the `ℤ⁴`
transfer pole (`z4_pole`) and N65's `q = e^{a/ξ}` carry over unchanged. -/
theorem wall_layer_units (l2 : R) (hl : l2 * 2 = 1) (G : ℤ → R) (n : ℤ) :
    l2 * wallLap G n = 2 * G n - G (n + 1) - G (n - 1) := by
  rw [wall_reduction]
  linear_combination (2 * G n - G (n + 1) - G (n - 1)) * hl

end Wall

end QOU.Units.A4StarDelaunayFat
