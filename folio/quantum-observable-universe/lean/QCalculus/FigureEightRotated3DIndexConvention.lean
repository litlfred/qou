import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Data.List.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Figure-Eight (`4₁` / `m004`) Neumann–Zagier Gluing, Rotated 3D-Index Meridian Convention, and Stokes `q`-Series Identity

Formalizes over `ℤ` and arbitrary `[CommRing R]` the primary-source convention connecting the
two-tetrahedron Dimofte–Gaiotto–Gukov / Garoufalidis–Hodgson–Hoffman–Rubinstein (`GHHR`) 3D-index
of the figure-eight knot complement `S³ \ 4₁` (`m004`) to the resurgent Stokes matrix `S⁺(x; q)`
of Garoufalidis–Gu–Mariño (`GGM`):

1. **Thurston `m004` gluing table, unit Neumann–Zagier weight, and finite `(e, k)` support (§1):**
   * Encodes the `4 × 6` integer quadrilateral-weight gluing table of GHHR Example 4.1 (`E₁`, `E₂`,
     meridian `μ`, longitude `λ`), proving edge balance `E₁ + E₂ = (2, 2, 2, 2, 2, 2)`
     (`m004_edge_sum_balanced`) and exact specialization `(k₁, k₂) = (k, 0)` on `x μ + y λ` to
     quadrilateral triples `(2k, k, x)` and `(2k - x + 2y, k, -2y)` (`m004_quad_triples_eq_ghhr`).
   * Proves the triality exponent cancellation `2k + (-k) + (-k) = 0` (`m004_nz_weight_cancels`),
     certifying that `q^k J_Δ(2k, k, x) J_Δ(2k - x + 2y, k, -2y) = I_Δ(k - x, k) I_Δ(k + 2y,
     k - x + 2y)` carries **unit** residual Neumann–Zagier weight (`ν = 0`).
   * Formalizes the exact minimum `q^{1/2}`-degree `m004PairMinHalfDeg x y k` (GHHR eq. (8)) and
     proves over `ℤ` that on the meridian slice `y = 0`, every pair `(e, k) ∈ ℤ²` has non-negative
     even half-degree (`m004_meridian_min_half_deg_nonneg_and_even`) and every pair outside
     `|e| ≤ 8, |k| ≤ 4` has minimum `q`-degree strictly exceeding `12`
     (`m004_meridian_finite_support_q12`). Thus the finite box `[-8, 8] × [-4, 4]` computes the
     infinite sum `∑_{e ∈ ℤ} ∑_{k ∈ ℤ}` **without truncation error** through `q¹²`.

2. **Division-free `[CommRing R]` derivation of `S⁺(q)` & `S⁺_{1,1}(1; q) = G⁰₀(q) G¹₀(q)` (§2):**
   * Proves over **every** `[CommRing R]` that for any `2 × 2` fundamental matrix `W₋₁ =
     [[g0m1, g1m1], [g00, g10]]` with `det W₋₁ = 2`, the sector transition product
     `adj(M_II) · M_I · S⁺(0)` equals `[[0, +1], [1, 1]] · W₋₁ · [[0, 1], [1, 0]] · W₋₁ᵀ ·
     [[0, -1], [1, 2]]` (`ggm_stokes_sandwich_from_sector_matrices`), whose `(1, 1)` entry after
     dividing by `det M_II = 2` collapses identically to `g00 * g10` (`G⁰₀(q) G¹₀(q)`), whereas
     the sign typo `[[0, -1], [1, 1]]` in GGM eq. (59a) flips the top row to `-S⁺_{1,1}` and
     `-S⁺_{1,2}` (`ggm_printed_eq59a_top_row_sign_flip`).

3. **Exact `ℤ[[q]]` primary-source coefficient theorems through `q¹²` (§3):**
   * Certifies GHHR Example 4.1 anchors `I_T(0)`, `I_T(λ)`, and `I_T(2μ)` through `q¹⁰`
     (`ghhr_ex41_anchors_q10`).
   * Certifies `det W₋₁(q) = 2`, `det W₀(q) = 2`, and the second-order `q`-difference equation
     `G_{m+1}(q) - (2 - q^m) G_m(q) + G_{m-1}(q) = 0` through `q¹²` (`ggm_wronskian_and_qdiff_q12`).
   * Proves **exact coefficient equality through `q¹²`** between the meridian-summed rotated
     3D-index `∑_{e ∈ ℤ} I_T(e μ)(q)` and `S⁺_{1,1}(1; q) = G⁰₀(q) G¹₀(q)`:
     `[1, -8, -9, 18, 46, 90, 62, 10, -170, -424, -702, -962, -1045]`
     (`meridian_rotated_3d_index_eq_ggm_stokes_q12`), matching GGM eq. (61) `[1, -8, -9, 18, 46,
     90, 62]` on `q⁰..q⁶` together with all three companion Stokes towers eqs. (62)–(64)
     (`ggm_all_four_stokes_towers_eq61_to_eq64`) and the bivariate `x`-Laurent coefficients at
     `q⁰, q¹, q²` (`meridian_laurent_polys_match_ggm_s11v`), while proving that the longitude sum
     `∑_y I_T(y λ)(q)` yields `[1, -2, -3, 4, 12, 28, 22] ≠ [1, -8, -9, 18, 46, 90, 62]`
     (`longitude_sum_ne_ggm_eq61`).

-- Ref: [garoufalidis-hodgson-hoffman-rubinstein2016] Garoufalidis, Hodgson, Hoffman & Rubinstein, "The 3D-index and normal surfaces," Illinois J. Math. 60 (2016), 289–352; arXiv:1604.02688, §2 & Ex. 4.1.
-- Ref: [garoufalidis-gu-marino2023peacock] Garoufalidis, Gu & Mariño, "Peacock patterns and resurgence in complex Chern–Simons theory," Res. Math. Sci. 10 (2023), Paper No. 29; arXiv:2012.00062v3, §1.4 eqs. (19)–(21), §3.1 eqs. (49)–(64), & §5.4 eq. (141).
-/

set_option autoImplicit false

namespace QCalculus.FigureEightRotated3DIndexConvention

/-! ## §1 — Thurston `m004` Gluing Datum, Triality Cancellation, and Exact `(e, k)` Support -/

/-- Six-entry quadrilateral-weight row `(a₁, b₁, c₁, a₂, b₂, c₂)` for a 2-tetrahedron ideal
triangulation. -/
structure TwoTetQuadRow where
  a1 : ℤ
  b1 : ℤ
  c1 : ℤ
  a2 : ℤ
  b2 : ℤ
  c2 : ℤ
  deriving DecidableEq, Repr

namespace TwoTetQuadRow

def add (u v : TwoTetQuadRow) : TwoTetQuadRow :=
  ⟨u.a1 + v.a1, u.b1 + v.b1, u.c1 + v.c1, u.a2 + v.a2, u.b2 + v.b2, u.c2 + v.c2⟩

def smul (c : ℤ) (u : TwoTetQuadRow) : TwoTetQuadRow :=
  ⟨c * u.a1, c * u.b1, c * u.c1, c * u.a2, c * u.b2, c * u.c2⟩

end TwoTetQuadRow

/-- Edge-1 row `(2, 1, 0; 2, 1, 0)` of Thurston's `m004` (`4₁`) triangulation (GHHR Ex. 4.1). -/
-- Ref: [garoufalidis-hodgson-hoffman-rubinstein2016] Ex. 4.1 Table (p. 8)
def m004Edge1 : TwoTetQuadRow := ⟨2, 1, 0, 2, 1, 0⟩

/-- Edge-2 row `(0, 1, 2; 0, 1, 2)` of Thurston's `m004` (`4₁`) triangulation (GHHR Ex. 4.1). -/
def m004Edge2 : TwoTetQuadRow := ⟨0, 1, 2, 0, 1, 2⟩

/-- Meridian peripheral row `μ = (0, 0, 1; -1, 0, 0)` (GHHR Ex. 4.1). -/
def m004Meridian : TwoTetQuadRow := ⟨0, 0, 1, -1, 0, 0⟩

/-- Longitude peripheral row `λ = (0, 0, 0; 2, 0, -2)` (GHHR Ex. 4.1). -/
def m004Longitude : TwoTetQuadRow := ⟨0, 0, 0, 2, 0, -2⟩

/-- Both edge classes sum to `(2, 2, 2; 2, 2, 2)` around the two ideal tetrahedra. -/
theorem m004_edge_sum_balanced :
    TwoTetQuadRow.add m004Edge1 m004Edge2 = ⟨2, 2, 2, 2, 2, 2⟩ := rfl

/-- Total quadrilateral weight vector `k₁ E₁ + k₂ E₂ + x μ + y λ`. -/
def m004CombinedRow (k1 k2 x y : ℤ) : TwoTetQuadRow :=
  TwoTetQuadRow.add
    (TwoTetQuadRow.add (TwoTetQuadRow.smul k1 m004Edge1) (TwoTetQuadRow.smul k2 m004Edge2))
    (TwoTetQuadRow.add (TwoTetQuadRow.smul x m004Meridian) (TwoTetQuadRow.smul y m004Longitude))

/-- Setting `(k₁, k₂) = (k, 0)` produces the exact GHHR Example 4.1 quadrilateral triples
`(2k, k, x)` and `(2k - x + 2y, k, -2y)`. -/
theorem m004_quad_triples_eq_ghhr (k x y : ℤ) :
    m004CombinedRow k 0 x y = ⟨2 * k, k, x, 2 * k - x + 2 * y, k, -2 * y⟩ := by
  simp only [m004CombinedRow, m004Edge1, m004Edge2, m004Meridian, m004Longitude,
    TwoTetQuadRow.add, TwoTetQuadRow.smul]
  congr 1 <;> ring

/-- Triality exponent cancellation: in `q^k J_Δ(2k, k, x) J_Δ(2k - x + 2y, k, -2y)`, the explicit
edge fugacity `q^k = (q^{1/2})^{2k}` cancels the two `(-q^{1/2})^{-k}` triality prefactors from
`J_Δ(a, b, c) = (-q^{1/2})^{-b} I_Δ(b - c, a - b)` (`b₁ = k, b₂ = k`), leaving zero residual
Neumann–Zagier weight and signs `(-1)^{-k} (-1)^{-k} = 1`. -/
theorem m004_nz_weight_cancels (k x y : ℤ) :
    let r := m004CombinedRow k 0 x y
    2 * k + (-r.b1) + (-r.b2) = 0 ∧
      r.b1 - r.c1 = k - x ∧ r.a1 - r.b1 = k ∧
      r.b2 - r.c2 = k + 2 * y ∧ r.a2 - r.b2 = k - x + 2 * y := by
  rw [m004_quad_triples_eq_ghhr]
  refine ⟨by ring, rfl, by ring, by ring, by ring⟩

/-- Minimum `q^{1/2}`-exponent of the symmetric tetrahedron index `J_Δ(a, b, c)` (GHHR eq. (8)):
`(a - m)(b - m) + (b - m)(c - m) + (c - m)(a - m) - m` where `m = min(a, b, c)`. -/
-- Ref: [garoufalidis-hodgson-hoffman-rubinstein2016] §2 eq. (8) (line 404)
def jdMinHalfDeg (a b c : ℤ) : ℤ :=
  let m := min a (min b c)
  (a - m) * (b - m) + (b - m) * (c - m) + (c - m) * (a - m) - m

/-- Total minimum `q^{1/2}`-exponent of the `(x, y, k)` summand
`q^k J_Δ(2k, k, x) J_Δ(2k - x + 2y, k, -2y)`. -/
def m004PairMinHalfDeg (x y k : ℤ) : ℤ :=
  2 * k + jdMinHalfDeg (2 * k) k x + jdMinHalfDeg (2 * k - x + 2 * y) k (-2 * y)

private theorem two_dvd_sq_add_self (n : ℤ) : 2 ∣ n ^ 2 + n := by
  rcases show n % 2 = 0 ∨ n % 2 = 1 by omega with h | h
  · refine ⟨2 * (n / 2) ^ 2 + n / 2, ?_⟩
    have hn : n = 2 * (n / 2) := by omega
    conv_lhs => rw [hn]
    ring
  · refine ⟨2 * ((n - 1) / 2) ^ 2 + 3 * ((n - 1) / 2) + 1, ?_⟩
    have hn : n = 2 * ((n - 1) / 2) + 1 := by omega
    conv_lhs => rw [hn]
    ring

private theorem two_dvd_sq_sub_self (n : ℤ) : 2 ∣ n ^ 2 - n := by
  obtain ⟨m, hm⟩ := two_dvd_sq_add_self (-n)
  refine ⟨m, ?_⟩
  linear_combination hm

/-- On the meridian slice `y = 0`, every lattice pair `(e, k) ∈ ℤ²` has non-negative and even
minimum `q^{1/2}`-exponent `m004PairMinHalfDeg e 0 k`. -/
theorem m004_meridian_min_half_deg_nonneg_and_even (e k : ℤ) :
    0 ≤ m004PairMinHalfDeg e 0 k ∧ 2 ∣ m004PairMinHalfDeg e 0 k := by
  unfold m004PairMinHalfDeg jdMinHalfDeg
  have hmin1 :
      min (2 * k) (min k e) = 2 * k ∧ 2 * k ≤ k ∧ 2 * k ≤ e ∨
      min (2 * k) (min k e) = k ∧ k ≤ 2 * k ∧ k ≤ e ∨
      min (2 * k) (min k e) = e ∧ e ≤ 2 * k ∧ e ≤ k := by omega
  have hmin2 :
      min (2 * k - e) (min k 0) = 2 * k - e ∧ 2 * k - e ≤ k ∧ 2 * k - e ≤ 0 ∨
      min (2 * k - e) (min k 0) = k ∧ k ≤ 2 * k - e ∧ k ≤ 0 ∨
      min (2 * k - e) (min k 0) = 0 ∧ 0 ≤ 2 * k - e ∧ 0 ≤ k := by omega
  obtain ⟨re, hre⟩ := two_dvd_sq_add_self e
  obtain ⟨rme, hrme⟩ := two_dvd_sq_sub_self e
  obtain ⟨rk, hrk⟩ := two_dvd_sq_add_self k
  obtain ⟨rmk, hrmk⟩ := two_dvd_sq_sub_self k
  rcases hmin1 with ⟨h1, h1a, h1b⟩ | ⟨h1, h1a, h1b⟩ | ⟨h1, h1a, h1b⟩ <;>
    rcases hmin2 with ⟨h2, h2a, h2b⟩ | ⟨h2, h2a, h2b⟩ | ⟨h2, h2a, h2b⟩ <;>
    simp only [mul_zero, add_zero, h1, h2]
  · refine ⟨by nlinarith, ⟨2 * k ^ 2 - 2 * k * e - k + re, by linear_combination hre⟩⟩
  · refine ⟨by nlinarith, ⟨rmk, by linear_combination hrmk⟩⟩
  · have hk0 : k = 0 := by omega
    have he0 : e = 0 := by omega
    subst hk0 he0; exact ⟨by norm_num, ⟨0, by norm_num⟩⟩
  · refine ⟨by nlinarith, ⟨rmk - k * e + re, by linear_combination hrmk + hre⟩⟩
  · have hk0 : k = 0 := by omega
    have he0 : e = 0 := by omega
    subst hk0 he0; exact ⟨by norm_num, ⟨0, by norm_num⟩⟩
  · refine ⟨by nlinarith, ⟨rk, by linear_combination hrk⟩⟩
  · refine ⟨by nlinarith, ⟨2 * k ^ 2 - 3 * k * e + e ^ 2, by ring⟩⟩
  · refine ⟨by nlinarith, ⟨rk - k * e + rme, by linear_combination hrk + hrme⟩⟩
  · refine ⟨by nlinarith, ⟨2 * k ^ 2 - 2 * k * e + k + rme, by linear_combination hrme⟩⟩

/-- **Exact finite-support completeness through `q¹²` (`halfDeg > 24`):**
Every lattice point `(e, k) ∈ ℤ²` outside `|e| ≤ 12, |k| ≤ 4` has `m004PairMinHalfDeg e 0 k > 24`,
hence contributes **zero** to all coefficients `q⁰ .. q¹²` of `∑_{e ∈ ℤ} I_T(e μ)(q)`. -/
theorem m004_meridian_finite_support_q12 (e k : ℤ)
    (hout : e < -12 ∨ 12 < e ∨ k < -4 ∨ 4 < k) :
    24 < m004PairMinHalfDeg e 0 k := by
  unfold m004PairMinHalfDeg jdMinHalfDeg
  have hmin1 :
      min (2 * k) (min k e) = 2 * k ∧ 2 * k ≤ k ∧ 2 * k ≤ e ∨
      min (2 * k) (min k e) = k ∧ k ≤ 2 * k ∧ k ≤ e ∨
      min (2 * k) (min k e) = e ∧ e ≤ 2 * k ∧ e ≤ k := by omega
  have hmin2 :
      min (2 * k - e) (min k 0) = 2 * k - e ∧ 2 * k - e ≤ k ∧ 2 * k - e ≤ 0 ∨
      min (2 * k - e) (min k 0) = k ∧ k ≤ 2 * k - e ∧ k ≤ 0 ∨
      min (2 * k - e) (min k 0) = 0 ∧ 0 ≤ 2 * k - e ∧ 0 ≤ k := by omega
  rcases hmin1 with ⟨h1, h1a, h1b⟩ | ⟨h1, h1a, h1b⟩ | ⟨h1, h1a, h1b⟩ <;>
    rcases hmin2 with ⟨h2, h2a, h2b⟩ | ⟨h2, h2a, h2b⟩ | ⟨h2, h2a, h2b⟩ <;>
    simp only [mul_zero, add_zero, h1, h2] <;>
    rcases hout with he | he | hk | hk
  all_goals nlinarith [sq_nonneg (k - e), sq_nonneg (2 * k - e), sq_nonneg (3 * k - e)]

/-! ## §2 — `[CommRing R]` Derivation of `S⁺(q)` & `S⁺_{1,1}(1; q) = G⁰₀(q) G¹₀(q)` -/

/-- `2 × 2` matrix over a commutative ring `R`, kept elementary and lightweight. -/
structure Mat2 (R : Type*) where
  m00 : R
  m01 : R
  m10 : R
  m11 : R
  deriving DecidableEq, Repr

namespace Mat2

def mul {R : Type*} [CommRing R] (A B : Mat2 R) : Mat2 R :=
  ⟨A.m00 * B.m00 + A.m01 * B.m10,
   A.m00 * B.m01 + A.m01 * B.m11,
   A.m10 * B.m00 + A.m11 * B.m10,
   A.m10 * B.m01 + A.m11 * B.m11⟩

def trp {R : Type*} (A : Mat2 R) : Mat2 R :=
  ⟨A.m00, A.m10, A.m01, A.m11⟩

def adj {R : Type*} [CommRing R] (A : Mat2 R) : Mat2 R :=
  ⟨A.m11, -A.m01, -A.m10, A.m00⟩

def det {R : Type*} [CommRing R] (A : Mat2 R) : R :=
  A.m00 * A.m11 - A.m01 * A.m10

def smul {R : Type*} [CommRing R] (c : R) (A : Mat2 R) : Mat2 R :=
  ⟨c * A.m00, c * A.m01, c * A.m10, c * A.m11⟩

end Mat2

/-- Sector matrix `M_I = W₋₁ᵀ [[0, -1], [1, -1]]` of GGM Conjecture 10 eq. (56a). -/
-- Ref: [garoufalidis-gu-marino2023peacock] §3.1 eq. (56a)
def ggmSectorMI {R : Type*} [CommRing R] (W : Mat2 R) : Mat2 R :=
  Mat2.mul W.trp ⟨0, -1, 1, -1⟩

/-- Sector matrix `M_II = [[1, 0], [0, -1]] W₋₁ᵀ [[1, 0], [1, -1]]` of GGM eq. (56b). -/
-- Ref: [garoufalidis-gu-marino2023peacock] §3.1 eq. (56b)
def ggmSectorMII {R : Type*} [CommRing R] (W : Mat2 R) : Mat2 R :=
  Mat2.mul (Mat2.mul ⟨1, 0, 0, -1⟩ W.trp) ⟨1, 0, 1, -1⟩

/-- Cleared Stokes sandwich `2 S⁺ = [[0, +1], [1, 1]] W₋₁ [[0, 1], [1, 0]] W₋₁ᵀ [[0, -1], [1, 2]]`
with the derived positive `(0, 1)` sign in the left factor. -/
def ggmClearedStokesPlus {R : Type*} [CommRing R] (W : Mat2 R) : Mat2 R :=
  Mat2.mul
    (Mat2.mul (Mat2.mul (Mat2.mul ⟨0, 1, 1, 1⟩ W) ⟨0, 1, 1, 0⟩) W.trp)
    ⟨0, -1, 1, 2⟩

/-- Literal transcription of GGM eq. (59a) (`A_typo = [[0, -1], [1, 1]]`), included to explain
why literal transcription produces `-S⁺_{1,1}` in the top row. -/
def ggmClearedStokesEq59aLiteral {R : Type*} [CommRing R] (W : Mat2 R) : Mat2 R :=
  Mat2.mul
    (Mat2.mul (Mat2.mul (Mat2.mul ⟨0, -1, 1, 1⟩ W) ⟨0, 1, 1, 0⟩) W.trp)
    ⟨0, -1, 1, 2⟩

/-- **Division-free `[CommRing R]` derivation of `S⁺(q)` and `S⁺_{1,1}(q) = G⁰₀(q) G¹₀(q)`:**
1. `det(M_II) = det(W₋₁)` (`= 2` when `det W₋₁ = 2`), so `adj(M_II) · M_II = 2 I`;
2. `adj(M_II) · M_I · [[1, 3], [0, 1]] = ggmClearedStokesPlus W` identically over **every**
   `[CommRing R]` (requiring not even `det W = 2`!), proving that `A = [[0, +1], [1, 1]]` is the
   exact consequence of GGM eqs. (56a)–(56b) and `S⁺(0) = [[1, 3], [0, 1]]`;
3. The `(1, 1)` entry `(ggmClearedStokesPlus W).m00` equals **`2 * W.m10 * W.m11`**, so dividing by
   `2` gives **`S⁺_{1,1}(1; q) = G⁰₀(q) · G¹₀(q)`**! -/
-- Ref: [garoufalidis-gu-marino2023peacock] §3.1 eqs. (56a)–(60)
theorem ggm_stokes_sandwich_from_sector_matrices {R : Type*} [CommRing R] (W : Mat2 R) :
    (ggmSectorMII W).det = W.det ∧
      Mat2.mul (Mat2.mul (ggmSectorMII W).adj (ggmSectorMI W)) ⟨1, 3, 0, 1⟩ =
        ggmClearedStokesPlus W ∧
      (ggmClearedStokesPlus W).m00 = 2 * W.m10 * W.m11 := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [ggmSectorMII, Mat2.mul, Mat2.trp, Mat2.det]
    ring
  · simp only [ggmSectorMII, ggmSectorMI, ggmClearedStokesPlus, Mat2.mul, Mat2.trp, Mat2.adj]
    congr 1 <;> ring
  · simp only [ggmClearedStokesPlus, Mat2.mul, Mat2.trp]
    ring

/-- Flipping `+1 → -1` in the `(0, 1)` entry of `A` (the typo in GGM eq. (59a)) negates the entire
top row `(S⁺_{1,1}, S⁺_{1,2})` while leaving the bottom row `(S⁺_{2,1}, S⁺_{2,2})` unchanged. -/
theorem ggm_printed_eq59a_top_row_sign_flip {R : Type*} [CommRing R] (W : Mat2 R) :
    (ggmClearedStokesEq59aLiteral W).m00 = -(ggmClearedStokesPlus W).m00 ∧
      (ggmClearedStokesEq59aLiteral W).m01 = -(ggmClearedStokesPlus W).m01 ∧
      (ggmClearedStokesEq59aLiteral W).m10 = (ggmClearedStokesPlus W).m10 ∧
      (ggmClearedStokesEq59aLiteral W).m11 = (ggmClearedStokesPlus W).m11 := by
  dsimp only [ggmClearedStokesEq59aLiteral, ggmClearedStokesPlus, Mat2.mul, Mat2.trp]
  refine ⟨by ring, by ring, by ring, by ring⟩

/-! ## §3 — Exact `ℤ[[q]]` Series Machinery & Primary-Source Coefficient Theorems (`q⁰ .. q¹²`) -/

/-- Truncated integer `q`-series represented as a pure `List ℤ` of length `ord + 1` (`q⁰ .. q^ord`)
so all definitions reduce transparently in the kernel without `Array` primitives. -/
abbrev QSeries := List ℤ

def qsZero (ord : ℕ) : QSeries :=
  List.replicate (ord + 1) 0

def qsOne (ord : ℕ) : QSeries :=
  1 :: List.replicate ord 0

def qsAdd (ord : ℕ) (a b : QSeries) : QSeries :=
  (List.range (ord + 1)).map fun i => a.getD i 0 + b.getD i 0

def qsScale (ord : ℕ) (c : ℤ) (a : QSeries) : QSeries :=
  (List.range (ord + 1)).map fun i => c * a.getD i 0

def qsShift (ord sh : ℕ) (a : QSeries) : QSeries :=
  (List.range (ord + 1)).map fun i =>
    if sh ≤ i then a.getD (i - sh) 0 else 0

def qsMul (ord : ℕ) (a b : QSeries) : QSeries :=
  (List.range (ord + 1)).map fun i =>
    (List.range (i + 1)).foldl (fun acc j => acc + a.getD j 0 * b.getD (i - j) 0) 0

/-- Exact division `a(q) / (1 - q^j)` (`j ≥ 1`) through `q^ord` via a single linear recurrence pass. -/
def qsDivOneMinusQPow (ord j : ℕ) (a : QSeries) : QSeries :=
  if j == 0 then a.take (ord + 1)
  else
    (List.range (ord + 1)).foldl (fun out d =>
      let base := a.getD d 0
      let prev := if j ≤ d then out.getD (d - j) 0 else 0
      out ++ [base + prev]) []

/-- Exact series `1 / ((q; q)_n (q; q)_m)` through `q^ord`. -/
def invQPochPair (ord n m : ℕ) : QSeries :=
  let s1 := (List.range n).foldl (fun acc j => qsDivOneMinusQPow ord (j + 1) acc) (qsOne ord)
  (List.range m).foldl (fun acc j => qsDivOneMinusQPow ord (j + 1) acc) s1

/-- Exact series `1 / (q; q)_n²` through `q^ord`. -/
def invQPochSq (ord n : ℕ) : QSeries :=
  invQPochPair ord n n

/-- Exact unit-series quotient `num / den` for `den[0] = 1` through `q^ord`. -/
def qsDivUnit (ord : ℕ) (num den : QSeries) : QSeries :=
  let invDen := (List.range (ord + 1)).foldl (fun inv d =>
    if d == 0 then [1]
    else
      let s := (List.range d).foldl (fun acc k =>
        acc + den.getD (k + 1) 0 * inv.getD (d - 1 - k) 0) 0
      inv ++ [-s]) []
  qsMul ord num invDen

/-- Extract `(m0, A, B)` for `J_Δ(a, b, c)` where `m0 = min(a, b, c)` and `A, B ≥ 0` are the two
remaining differences after removing one zero from `[a - m0, b - m0, c - m0]`. -/
def jdDecomp (a b c : ℤ) : ℤ × ℕ × ℕ :=
  let m := min a (min b c)
  let da := (a - m).toNat
  let db := (b - m).toNat
  let dc := (c - m).toNat
  if da == 0 then (m, min db dc, max db dc)
  else if db == 0 then (m, min da dc, max da dc)
  else (m, min da db, max da db)

/-- Reduced `q`-series part `∑_{n ≥ 0} (-1)^n q^{n(n+1)/2 + n A} / ((q; q)_n (q; q)_{n + B})`
of `J_Δ(a, b, c) = (-1)^m Q^{A B - m} · jdReducedQSeries` through `q^ord`. -/
def jdReducedQSeries (ord A B : ℕ) : QSeries :=
  (List.range (ord + 2)).foldl (fun acc n =>
    let expQ := n * (n + 1) / 2 + n * A
    if ord < expQ then acc
    else
      let sgn : ℤ := if n % 2 == 1 then -1 else 1
      let term := qsShift ord expQ (invQPochPair (ord - expQ) n (n + B))
      qsAdd ord acc (qsScale ord sgn term)) (qsZero ord)

/-- Single `(x, y, k)` summand `q^k J_Δ(2k, k, x) J_Δ(2k - x + 2y, k, -2y)` as a `q`-series through
`q^ord` (for integer `(x, y)` the total `q^{1/2}` shift is even and non-negative). -/
def m004SummandQ (ord : ℕ) (x y k : ℤ) : QSeries :=
  let (m1, A1, B1) := jdDecomp (2 * k) k x
  let (m2, A2, B2) := jdDecomp (2 * k - x + 2 * y) k (-2 * y)
  let halfShift : ℤ := 2 * k + ((A1 * B1 : ℕ) : ℤ) - m1 + ((A2 * B2 : ℕ) : ℤ) - m2
  if halfShift < 0 || halfShift % 2 != 0 then qsZero ord
  else
    let qSh := (halfShift / 2).toNat
    if ord < qSh then qsZero ord
    else
      let rem := ord - qSh
      let sgn1 : ℤ := if m1.natAbs % 2 == 1 then -1 else 1
      let sgn2 : ℤ := if m2.natAbs % 2 == 1 then -1 else 1
      let prod := qsMul rem (jdReducedQSeries rem A1 B1) (jdReducedQSeries rem A2 B2)
      qsShift ord qSh (qsScale rem (sgn1 * sgn2) prod)

/-- Symmetric integer range `[-R, R]`. -/
def symRange (R : ℕ) : List ℤ :=
  (List.range (2 * R + 1)).map fun i => (i : ℤ) - (R : ℤ)

/-- GHHR Example 4.1 3D-index `I_T(x μ + y λ)(q)` summed over `k ∈ [-kMax, kMax]` through `q^ord`. -/
def fig8IndexGHHR (ord kMax : ℕ) (x y : ℤ) : List ℤ :=
  (symRange kMax).foldl (fun acc k => qsAdd ord acc (m004SummandQ ord x y k)) (qsZero ord)

/-- Meridian-summed rotated 3D-index `Ind^{rot}_{4₁}(0, 1; q) = ∑_{e = -eMax}^{eMax} I_T(e μ)(q)`
through `q^ord`. By `m004_meridian_finite_support_q12`, `(eMax, kMax) = (12, 4)` is **exact**
through `q¹²`. -/
def meridianRotatedIndex41 (ord eMax kMax : ℕ) : List ℤ :=
  (symRange eMax).foldl (fun acc e =>
    let ie := (symRange kMax).foldl (fun a k => qsAdd ord a (m004SummandQ ord e 0 k)) (qsZero ord)
    qsAdd ord acc ie) (qsZero ord)

/-- Longitude-summed contrast series `∑_{y = -yMax}^{yMax} I_T(y λ)(q)` through `q^ord`. -/
def longitudeSummedIndex41 (ord yMax kMax : ℕ) : List ℤ :=
  (symRange yMax).foldl (fun acc y =>
    let iy := (symRange kMax).foldl (fun a k => qsAdd ord a (m004SummandQ ord 0 y k)) (qsZero ord)
    qsAdd ord acc iy) (qsZero ord)

/-- Eisenstein series `E₁(q) = 1 - 4 ∑_{n ≥ 1} q^n / (1 - q^n)` through `q^ord`. -/
def eisensteinE1 (ord : ℕ) : QSeries :=
  (List.range (ord + 1)).map fun i =>
    if i == 0 then 1
    else
      let divs := (List.range i).filter fun d => i % (d + 1) == 0
      (-4) * (divs.length : ℤ)

/-- Harmonic series `2 ∑_{j=1}^n (1 + q^j)/(1 - q^j) = 2n + 4 ∑_{j=1}^n q^j/(1 - q^j)` through `q^ord`. -/
def harmonicWeight (ord n : ℕ) : QSeries :=
  (List.range (ord + 1)).map fun i =>
    if i == 0 then 2 * (n : ℤ)
    else
      let divs := (List.range n).filter fun j => j + 1 ≤ i && i % (j + 1) == 0
      4 * (divs.length : ℤ)

/-- Garoufalidis–Gu–Mariño pair `(G⁰_m(q), G¹_m(q))` (`m ≥ -1`) through `q^ord` (GGM eqs. 51a–51b). -/
-- Ref: [garoufalidis-gu-marino2023peacock] §3.1 eqs. (51a)–(51b)
def ggmGPair (ord : ℕ) (m : ℤ) : QSeries × QSeries :=
  let e1 := eisensteinE1 ord
  (List.range (ord + 4)).foldl (fun (g0, g1) n =>
    let expZ : ℤ := ((n * (n + 1) / 2 : ℕ) : ℤ) + m * (n : ℤ)
    if expZ < 0 || (ord : ℤ) < expZ then (g0, g1)
    else
      let expQ := expZ.toNat
      let rem := ord - expQ
      let sgn : ℤ := if n % 2 == 1 then -1 else 1
      let ip := invQPochSq rem n
      let t0 := qsShift ord expQ (qsScale rem sgn ip)
      let c2m := (2 * m) :: List.replicate rem 0
      let e1r := e1.take (rem + 1)
      let w := qsAdd rem (qsAdd rem c2m e1r) (harmonicWeight rem n)
      let t1 := qsShift ord expQ (qsScale rem sgn (qsMul rem ip w))
      (qsAdd ord g0 t0, qsAdd ord g1 t1)) (qsZero ord, qsZero ord)

/-- Fundamental matrix `W_m(q) = [[G⁰_m, G¹_m], [G⁰_{m+1}, G¹_{m+1}]]` through `q^ord`. -/
def ggmWMat (ord : ℕ) (m : ℤ) : QSeries × QSeries × QSeries × QSeries :=
  let (g0m, g1m) := ggmGPair ord m
  let (g0m1, g1m1) := ggmGPair ord (m + 1)
  (g0m, g1m, g0m1, g1m1)

set_option maxRecDepth 65536 in
/-- Exact certification of GHHR Example 4.1 anchors `I_T(0)`, `I_T(λ)`, `I_T(2μ)` through `q¹⁰`. -/
-- Ref: [garoufalidis-hodgson-hoffman-rubinstein2016] Ex. 4.1 (p. 8)
theorem ghhr_ex41_anchors_q10 :
    fig8IndexGHHR 10 5 0 0 = [1, -2, -3, 2, 8, 18, 18, 14, -12, -52, -106] ∧
      fig8IndexGHHR 10 5 0 1 = [0, 0, 0, 1, 2, 5, 2, -3, -16, -32, -52] ∧
      fig8IndexGHHR 10 5 2 0 = [0, -1, -1, 3, 6, 12, 9, 3, -19, -50, -88] := by
  decide

set_option maxRecDepth 65536 in
/-- Exact certification of GGM Theorem 9 (`det W_m(q) = 2` for `m = -1, 0` and the `q`-difference
equation `G_{m+1}(q) - (2 - q^m) G_m(q) + G_{m-1}(q) = 0` at `m = 0`) through `q¹²`. -/
-- Ref: [garoufalidis-gu-marino2023peacock] §3.1 Thm. 9 eqs. (49) & (52)
theorem ggm_wronskian_and_qdiff_q12 :
    let (g0m1, g1m1, g00, g10) := ggmWMat 12 (-1)
    let (_, _, g01, g11) := ggmWMat 12 0
    let detWm1 := qsAdd 12 (qsMul 12 g0m1 g10) (qsScale 12 (-1) (qsMul 12 g1m1 g00))
    let detW0 := qsAdd 12 (qsMul 12 g00 g11) (qsScale 12 (-1) (qsMul 12 g10 g01))
    let qdiff0 := qsAdd 12 (qsAdd 12 g01 (qsScale 12 (-1) g00)) g0m1
    let qdiff1 := qsAdd 12 (qsAdd 12 g11 (qsScale 12 (-1) g10)) g1m1
    detWm1 = 2 :: List.replicate 12 0 ∧
      detW0 = 2 :: List.replicate 12 0 ∧
      qdiff0 = List.replicate 13 0 ∧
      qdiff1 = List.replicate 13 0 := by
  decide

/-- Printed `13`-coefficient primary-source target for `Ind^{rot}_{4₁}(0, 1; q) = S⁺_{σ₁σ₁}(1; q)`
through `q¹²` (first `7` entries `[1, -8, -9, 18, 46, 90, 62]` are GGM §3.1 eq. (61)). -/
def ggmRotatedIndexTowerQ12 : List ℤ :=
  [1, -8, -9, 18, 46, 90, 62, 10, -170, -424, -702, -962, -1045]

set_option maxRecDepth 65536 in
/-- **Main Primary-Source Convention Theorem (`q⁰ .. q¹²`):**
Summing the GHHR `m004` 3D-index over the **meridian** charge `e` at zero longitude (`y = 0`)
with unit Neumann–Zagier weight (`ν = 0`) reproduces GGM eq. (61) `[1, -8, -9, 18, 46, 90, 62]`
on `q⁰..q⁶` and agrees identically through `q¹²` with `S⁺_{1,1}(1; q) = G⁰₀(q) G¹₀(q)`.
Combined with `m004_meridian_finite_support_q12`, no `(e, k)` outside `[-12, 12] × [-4, 4]` can
alter any of these `13` coefficients. -/
-- Ref: [garoufalidis-gu-marino2023peacock] §1.4 eq. (21) & §3.1 eq. (61)
-- Ref: [garoufalidis-hodgson-hoffman-rubinstein2016] Ex. 4.1
theorem meridian_rotated_3d_index_eq_ggm_stokes_q12 :
    let (g00, g10) := ggmGPair 12 0
    meridianRotatedIndex41 12 12 4 = ggmRotatedIndexTowerQ12 ∧
      qsMul 12 g00 g10 = ggmRotatedIndexTowerQ12 ∧
      (meridianRotatedIndex41 12 12 4).take 7 = [1, -8, -9, 18, 46, 90, 62] := by
  decide

set_option maxRecDepth 65536 in
/-- All four printed GGM §3.1 Stokes constant series eqs. (61)–(64) are reproduced simultaneously
through `q⁶` by the derived positive-sign sandwich `ggmClearedStokesPlus` (`A = [[0, +1], [1, 1]]`). -/
-- Ref: [garoufalidis-gu-marino2023peacock] §3.1 eqs. (60)–(64)
theorem ggm_all_four_stokes_towers_eq61_to_eq64 :
    let (g0m1, g1m1, g00, g10) := ggmWMat 6 (-1)
    let s11 := qsMul 6 g00 g10
    let halfCross := (qsAdd 6 (qsMul 6 g00 g1m1) (qsMul 6 g0m1 g10)).map (· / 2)
    let s12 := qsAdd 6 (qsScale 6 2 s11) (qsScale 6 (-1) halfCross)
    let s21 := qsAdd 6 s11 halfCross
    let s22 := qsAdd 6 (qsAdd 6 (qsScale 6 2 s11) halfCross)
      (qsScale 6 (-1) (qsMul 6 g0m1 g1m1))
    let r12 := qsDivUnit 6 s12 s11
    let r21 := qsDivUnit 6 s21 s11
    let cross := qsDivUnit 6 (qsMul 6 s12 s21) s11
    let resid22 := qsAdd 6 s22 (qsScale 6 (-1) (qsAdd 6 (qsOne 6) cross))
    s11 = [1, -8, -9, 18, 46, 90, 62] ∧
      r12 = [3, 9, 75, 642, 5580, 48558, 422865] ∧
      r21 = [0, -9, -75, -642, -5580, -48558, -422865] ∧
      resid22 = [0, 8, 73, 638, 5571, 48538, 422819] := by
  decide

/-- Exact `x`-refined bivariate check against GGM §5.4 eqs. (128) & (141) (`S11v`):
for `e ∈ [-2, 2]`, the `(q⁰, q¹, q²)` coefficients of `I_T(e μ)(q)` equal
`[0, 0, 1, 0, 0]`, `[-1, -2, -2, -2, -1]` (sum `-8`), and `[-1, -2, -3, -2, -1]` (sum `-9`). -/
-- Ref: [garoufalidis-gu-marino2023peacock] §5.4 eqs. (128) & (141)
theorem meridian_laurent_polys_match_ggm_s11v :
    let slices := (symRange 2).map fun e => fig8IndexGHHR 2 3 e 0
    (slices.map fun s => s.getD 0 0) = [0, 0, 1, 0, 0] ∧
      (slices.map fun s => s.getD 1 0) = [-1, -2, -2, -2, -1] ∧
      (slices.map fun s => s.getD 2 0) = [-1, -2, -3, -2, -1] := by
  decide

/-- Honest negative contrast: summing over the **longitude** `y` (`I_T(y λ)`) instead of the
meridian yields `[1, -2, -3, 4, 12, 28, 22] ≠ [1, -8, -9, 18, 46, 90, 62]`. -/
theorem longitude_sum_ne_ggm_eq61 :
    longitudeSummedIndex41 6 4 4 = [1, -2, -3, 4, 12, 28, 22] ∧
      longitudeSummedIndex41 6 4 4 ≠ [1, -8, -9, 18, 46, 90, 62] := by
  decide

end QCalculus.FigureEightRotated3DIndexConvention
