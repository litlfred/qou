import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

/-!
# Up and down quark words, and the sign of the quark-mass determinant

Owner card 2026-12-05: "Derive separate u and d words" (asked by the strong-CP epic `qou-3aii`,
which needs `arg det M` for `θ̄ = θ + arg det M`).

## What the corpus fixes

Under the current reading (`knot-particle-dictionary.md`, Table 4; `def:up-quark`,
`def:down-quark`), a quark of generation `k` is one strand of the Borromean word
`𝓑₃ = (σ₀σ₁⁻¹)³`, with positive crossings, descending from the lepton link `T(2,2k)`. Up and
down **share this word**: they differ only by the strand weight `T₃ = ±½`, read through the
Cartan dictionary `K = q^{−2T₃}` (owner tap 2026-12-05, PR #11686: `d` on the `K = q` line).
So there are no separate braid words for `u` and `d`. A flavour-resolved quark is the pair
(generation word, weight line), and its mass is a word part times a weight part.

The old reading `u = σᵢ`, `d = σᵢ⁻¹` (in `QuarkBraidChargeObstruction.lean`) is superseded by
the dictionary text; that file is left as it is here.

## What this file proves

Let `m k` be the word part of generation `k` and `w₊`, `w₋` the two weight parts, in any
commutative ring. With flavour-diagonal mass matrices `M_u = diag(m k · w₊)` and
`M_d = diag(m k · w₋)`:

* `det_up_mul_det_down`: `det M_u · det M_d = (∏ₖ m k)² · (w₊ w₋)ⁿ`.
* `det_product_square_of_dual_weights`: for the Cartan weights `w₊ w₋ = 1` (`q` and `q⁻¹`),
  `det M_u · det M_d` is the perfect square `(∏ₖ m k)²`. This needs no Hermiticity hypothesis.
* `det_product_nonneg`: over an ordered ring with `w₊ w₋ ≥ 0`, it is `≥ 0`. If it is nonzero it
  is `> 0` (`det_product_pos`). So `arg det M ∈ {0}` whenever the masses do not vanish: the
  mass determinant contributes nothing to `θ̄`, without any fitted input.
* `det_missing_top`: without a generation-3 up-type strand (derived in
  `QuarkTopRowFromWeightSymmetry.lean` and restored in Table 4) the up block is
  `2 × 2`, and the product is `(m₀ m₁)² · m₂ · w₊² w₋³`, whose sign is that of `m₂ w₋`. So the
  conclusion above needs a top row of the same shape.

Scope: flavour-diagonal mass matrices. A change of basis with determinant `1` (for instance
`CKM` mixing in `SL₃`) does not change the determinants. The word masses `m k` and the
quark mass inputs `μ_u`, `μ_d` stay open; nothing is fitted. Ring arithmetic only.
-/

namespace QOU.StandardModel.QuarkWords

open Matrix Finset

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The up-type mass matrix: generation word part times the `T₃ = +½` weight part. -/
def massUp (m : Fin n → R) (wp : R) : Matrix (Fin n) (Fin n) R :=
  diagonal fun k => m k * wp

/-- The down-type mass matrix: the same generation words, with the `T₃ = −½` weight part. -/
def massDown (m : Fin n → R) (wm : R) : Matrix (Fin n) (Fin n) R :=
  diagonal fun k => m k * wm

/-- **The product of the two determinants.** -/
theorem det_up_mul_det_down (m : Fin n → R) (wp wm : R) :
    (massUp m wp).det * (massDown m wm).det = (∏ k, m k) ^ 2 * (wp * wm) ^ n := by
  simp only [massUp, massDown, det_diagonal, prod_mul_distrib, prod_const, card_univ,
    Fintype.card_fin]
  ring

/-- **For dual Cartan weights the product is a perfect square.** -/
theorem det_product_square_of_dual_weights (m : Fin n → R) (wp wm : R) (h : wp * wm = 1) :
    (massUp m wp).det * (massDown m wm).det = (∏ k, m k) ^ 2 := by
  rw [det_up_mul_det_down, h, one_pow, mul_one]

/-- The Cartan weights `K = q^{±1}` are dual: `q · q⁻¹ = 1` for a unit `q`. -/
theorem cartan_weights_dual (q : Rˣ) : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
  simp

section Ordered

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- **The determinant product is never negative** when `w₊ w₋ ≥ 0`. -/
theorem det_product_nonneg (m : Fin n → S) (wp wm : S) (h : 0 ≤ wp * wm) :
    0 ≤ (massUp m wp).det * (massDown m wm).det := by
  rw [det_up_mul_det_down]
  exact mul_nonneg (sq_nonneg _) (pow_nonneg h n)

/-- **Nonzero means positive**: the phase `arg det M = π` is excluded. -/
theorem det_product_pos (m : Fin n → S) (wp wm : S) (h : 0 ≤ wp * wm)
    (hne : (massUp m wp).det * (massDown m wm).det ≠ 0) :
    0 < (massUp m wp).det * (massDown m wm).det :=
  lt_of_le_of_ne (det_product_nonneg m wp wm h) (Ne.symm hne)

end Ordered

/-- **Without a top row.** Up block of two generations, down block of three: the product is
`(m₀ m₁)² · m₂ · w₊² w₋³`, so its sign is not forced. -/
theorem det_missing_top (m : Fin 3 → R) (wp wm : R) :
    (massUp (fun k : Fin 2 => m (Fin.castSucc k)) wp).det * (massDown m wm).det =
      (m 0 * m 1) ^ 2 * m 2 * (wp ^ 2 * wm ^ 3) := by
  simp only [massUp, massDown, det_diagonal, Fin.prod_univ_two, Fin.prod_univ_three]
  simp only [Fin.castSucc_zero, Fin.castSucc_one]
  ring

/-- **The missing top row can make the product negative**: over `ℤ` with word parts
`(1, 1, −1)` and unit weights, the product is `−1`. -/
theorem det_missing_top_can_be_negative :
    (massUp (fun k : Fin 2 => (![1, 1, -1] : Fin 3 → ℤ) (Fin.castSucc k)) 1).det *
      (massDown (![1, 1, -1] : Fin 3 → ℤ) 1).det = -1 := by
  rw [det_missing_top]; decide

end QOU.StandardModel.QuarkWords
