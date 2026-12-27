import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fin.VecNotation

/-!
# Size of the Gell-Mann–Okubo deviation: nonet reduction

Pseudoscalar nonet in the basis `n = (uū+dd̄)/√2`, `s = ss̄`, with mass² operator
`diag(a, a+2δ) + A·w wᵀ`, `w = (√2, x)`. Pion entry `a`, kaon entry `a+δ`.
For an eigenvalue `λ`, `G(λ) = 4 m_K² − 3λ − m_π² = 3a + 4δ − 3λ`.

No measured value enters.
-/

namespace QOU.StandardModel.GmoNonet

variable {R : Type*} [CommRing R]

/-- Trace and determinant of the 2×2 η–η′ block (the off-diagonal entry squared is `2A²x²`). -/
def tr (a δ A x : R) : R := (a + 2 * A) + (a + 2 * δ + A * x ^ 2)
def dt (a δ A x : R) : R := (a + 2 * A) * (a + 2 * δ + A * x ^ 2) - 2 * A ^ 2 * x ^ 2

/-- The GMO combination at eigenvalue `λ`. -/
def gmo (a δ l : R) : R := 3 * a + 4 * δ - 3 * l

/-- Characteristic polynomial of the block, rewritten in the GMO variable. -/
theorem charpoly_in_gmo (a δ A x l : R) :
    9 * (l ^ 2 - tr a δ A x * l + dt a δ A x) =
      gmo a δ l ^ 2 - (2 * δ - 3 * A * (2 + x ^ 2)) * gmo a δ l
        - 4 * δ * (2 * δ - 3 * A * (1 - x ^ 2)) := by
  unfold tr dt gmo; ring

/-- If `λ` is an eigenvalue of the block, its GMO value solves the quadratic
`t² − (2δ − 3A(2+x²)) t − 4δ(2δ − 3A(1−x²)) = 0`. -/
theorem gmo_quadratic (a δ A x l : R) (h : l ^ 2 - tr a δ A x * l + dt a δ A x = 0) :
    gmo a δ l ^ 2 - (2 * δ - 3 * A * (2 + x ^ 2)) * gmo a δ l
        - 4 * δ * (2 * δ - 3 * A * (1 - x ^ 2)) = 0 := by
  rw [← charpoly_in_gmo, h, mul_zero]

/-- Vieta: for the two eigenvalues `l₁ + l₂ = tr`, `l₁ l₂ = dt`, the GMO values have
sum `2δ − 3A(2+x²)` and product `−4δ(2δ − 3A(1−x²))`. -/
theorem gmo_nonet_sum (a δ A x l₁ l₂ : R) (hs : l₁ + l₂ = tr a δ A x) :
    gmo a δ l₁ + gmo a δ l₂ = 2 * δ - 3 * A * (2 + x ^ 2) := by
  unfold gmo; unfold tr at hs; linear_combination (-3 : R) * hs

theorem gmo_nonet_prod (a δ A x l₁ l₂ : R) (hs : l₁ + l₂ = tr a δ A x)
    (hp : l₁ * l₂ = dt a δ A x) :
    gmo a δ l₁ * gmo a δ l₂ = -4 * δ * (2 * δ - 3 * A * (1 - x ^ 2)) := by
  unfold gmo; unfold tr at hs; unfold dt at hp
  linear_combination (-3 * (3 * a + 4 * δ) : R) * hs + 9 * hp

/-- Schwinger's nonet relation is the case `x = 1`. -/
theorem schwinger (a δ A l₁ l₂ : R) (hs : l₁ + l₂ = tr a δ A 1)
    (hp : l₁ * l₂ = dt a δ A 1) :
    gmo a δ l₁ * gmo a δ l₂ = -8 * δ ^ 2 := by
  rw [gmo_nonet_prod a δ A 1 l₁ l₂ hs hp]; ring

/-! ## Rank-one singlet term: only the products `uᵢ vᵢ` matter

Three-flavour determinants are written out (rule of Sarrus) so the module stays
over a generic commutative ring with no coordinate-matrix layer. -/

/-- The 3×3 determinant of an array of ring elements, written out. -/
def det3 (m : Fin 3 → Fin 3 → R) : R :=
  m 0 0 * m 1 1 * m 2 2 + m 0 1 * m 1 2 * m 2 0 + m 0 2 * m 1 0 * m 2 1
    - m 0 2 * m 1 1 * m 2 0 - m 0 1 * m 1 0 * m 2 2 - m 0 0 * m 1 2 * m 2 1

/-- The array `t − diag d − u vᵀ`. -/
def charArr (t : R) (d u v : Fin 3 → R) : Fin 3 → Fin 3 → R :=
  fun i j => (if i = j then t - d i else 0) - u i * v j

/-- Characteristic determinant of `diag d + u vᵀ` on three flavours depends on `u, v`
only through `uᵢ vᵢ` (matrix determinant lemma, written out). -/
theorem det_diag_add_rankOne (t : R) (d u v : Fin 3 → R) :
    det3 (charArr t d u v) =
      (t - d 0) * (t - d 1) * (t - d 2)
        - u 0 * v 0 * ((t - d 1) * (t - d 2))
        - u 1 * v 1 * ((t - d 0) * (t - d 2))
        - u 2 * v 2 * ((t - d 0) * (t - d 1)) := by
  simp [det3, charArr]; ring

/-- Hence the unbalanced pivotal cup–cap (left `(1,1,1)`, right `(q², 1, q⁻²)`) and the
balanced one (`X Xᵀ`, `X = (q, 1, q⁻¹)`) have the same characteristic determinant. -/
theorem pivotal_balanced_same_det (t A q qi : R) (d : Fin 3 → R) :
    det3 (charArr t d (fun i => A * ![1, 1, 1] i) ![q ^ 2, 1, qi ^ 2]) =
    det3 (charArr t d (fun i => A * ![q, 1, qi] i) ![q, 1, qi]) := by
  rw [det_diag_add_rankOne, det_diag_add_rankOne]; simp; ring

/-- With `X = (q, 1, q⁻¹)` and flavour-diagonal part `diag(a, a, a+2δ)`, the eigenvalue `a`
(π⁰) splits off and the η–η′ block remains. -/
theorem pivotal_charpoly_factor (t a δ A q qi : R) :
    det3 (charArr t ![a, a, a + 2 * δ] (fun i => A * ![q, 1, qi] i) ![q, 1, qi]) =
      (t - a) * ((t - a - A * (q ^ 2 + 1)) * (t - a - 2 * δ - A * qi ^ 2)
        - A ^ 2 * (q ^ 2 + 1) * qi ^ 2) := by
  rw [det_diag_add_rankOne]; simp; ring

/-- The effective coupling ratio: if `2A' = A(q²+1)` and `A'x² = A q⁻²`, the pivotal
η–η′ block equals the §1 block `diag(a, a+2δ) + A'·(√2, x)(√2, x)ᵀ`. So the derived
ratio is `x² = 2 q⁻² / (q² + 1)`. -/
theorem pivotal_block_matches (t a δ A A' q qi x : R)
    (h1 : 2 * A' = A * (q ^ 2 + 1)) (h2 : A' * x ^ 2 = A * qi ^ 2) :
    (t - a - 2 * A') * (t - a - 2 * δ - A' * x ^ 2) - 2 * A' ^ 2 * x ^ 2 =
      (t - a - A * (q ^ 2 + 1)) * (t - a - 2 * δ - A * qi ^ 2)
        - A ^ 2 * (q ^ 2 + 1) * qi ^ 2 := by
  linear_combination (-(t - a - 2 * δ)) * h1 + (-(t - a)) * h2

end QOU.StandardModel.GmoNonet
