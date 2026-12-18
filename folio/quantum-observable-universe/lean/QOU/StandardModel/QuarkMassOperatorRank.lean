import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.Tactic

/-!
# Which quark mass operators on (generation) ⊗ (fibre) separate charm from strange

Route 3 of the charm/strange gap (2026-12-18).

Setting. `M(k, w)` is the 3×2 flavour array: `k` the generation, `w ∈ {+, −}` the fibre weight
(up, down). The array is factorised (charm tied to strange) iff every 2×2 minor
`M(k,+) M(j,−) − M(j,+) M(k,−)` vanishes.

**Human statements.**

* `minor_single_term`: a mass operator `A ⊗ p(K)` (one tensor term; includes every operator that
  commutes with the whole fibre algebra, and every Cartan-only weight factor) gives
  `M(k, w) = p_w · a_k`; all minors vanish. Collapse.
* `minor_two_terms`: if `M(k,+) = α a_k + β b_k` and `M(k,−) = γ a_k + δ b_k` (two tensor terms,
  e.g. `A ⊗ 1 + B ⊗ H` with `(α,β,γ,δ) = (1,1,1,−1)`, or `A ⊗ K + B ⊗ K⁻¹` with
  `(q, q⁻¹, q⁻¹, q)`), the minor is `(αδ − βγ)(a_k b_j − a_j b_k)`. So the array has rank 2
  exactly when the fibre coefficients are independent **and** the two generation vectors are
  not proportional. For `A ⊗ 1 + B ⊗ H` the minor is `2 (a_j b_k − a_k b_j)`.
* `offDiagonal_sq`, `offDiagonal_isospectral`: a weight-changing mass `E ⊗ S + F ⊗ T` squares to
  the block-diagonal operator with up block `S T` and down block `T S`; these have the same
  characteristic polynomial. So the up and down spectra coincide: `m_u = m_d`, `m_c = m_s`,
  `m_t = m_b`.
* `projector_array_minor`: the K-pinch of the `U_q(sl₂)` projector onto spin `3/2` in
  `V₃ ⊗ V₂` (generation `g ↔` weight `g − 2`), cleared of the denominator `q⁴ + q² + 1`, is the
  array `(q⁴, q⁴+q²+1), (q²(q²+1), q²+1), (q⁴+q²+1, 1)`; its charm–strange minor is
  `q² (q² + 1)(q⁴ + 1)`, nonzero for `q ≠ 0` over an ordered field, and its middle row has ratio
  `q²`, which is `1` at `q = 1`.

Ring arithmetic over a commutative ring; no measured value enters.
-/

namespace QOU.StandardModel.QuarkMassOperatorRank

open Matrix

variable {R : Type*} [CommRing R]

/-- The charm–strange (in general `j,k`) minor of a 3×2 flavour array given by its two columns. -/
def minor (up down : Fin 3 → R) (j k : Fin 3) : R := up k * down j - up j * down k

/-- **One tensor term collapses.** `M(k,w) = p_w · a_k` has every minor zero. -/
theorem minor_single_term (a : Fin 3 → R) (pp pm : R) (j k : Fin 3) :
    minor (fun i => pp * a i) (fun i => pm * a i) j k = 0 := by
  unfold minor; ring

/-- **Two tensor terms.** The minor factorises as (fibre determinant) × (generation minor). -/
theorem minor_two_terms (a b : Fin 3 → R) (α β γ δ : R) (j k : Fin 3) :
    minor (fun i => α * a i + β * b i) (fun i => γ * a i + δ * b i) j k =
      (α * δ - β * γ) * (a k * b j - a j * b k) := by
  unfold minor; ring

/-- `A ⊗ 1 + B ⊗ H`: the minor is `2 (a_j b_k − a_k b_j)`. -/
theorem minor_one_plus_H (a b : Fin 3 → R) (j k : Fin 3) :
    minor (fun i => a i + b i) (fun i => a i - b i) j k = 2 * (a j * b k - a k * b j) := by
  unfold minor; ring

/-- `A ⊗ K + B ⊗ K⁻¹` with `K = diag(q, q⁻¹)`: the fibre determinant is `q² − q⁻²`. -/
theorem minor_K_Kinv (a b : Fin 3 → R) (q qi : R) (j k : Fin 3) :
    minor (fun i => q * a i + qi * b i) (fun i => qi * a i + q * b i) j k =
      (q ^ 2 - qi ^ 2) * (a k * b j - a j * b k) := by
  unfold minor; ring

/-- Rank 2 needs both factors: over a domain, a minor is nonzero iff the fibre determinant and
the generation minor are both nonzero. -/
theorem minor_two_terms_ne_zero_iff [IsDomain R] (a b : Fin 3 → R) (α β γ δ : R) (j k : Fin 3) :
    minor (fun i => α * a i + β * b i) (fun i => γ * a i + δ * b i) j k ≠ 0 ↔
      α * δ - β * γ ≠ 0 ∧ a k * b j - a j * b k ≠ 0 := by
  rw [minor_two_terms]; exact mul_ne_zero_iff

section OffDiagonal

variable {n : Type*} [Fintype n] [DecidableEq n]

omit [DecidableEq n] in
/-- **The square of a weight-changing mass.** In the block form (up, down), `E ⊗ S + F ⊗ T` is
`fromBlocks 0 S T 0`; its square is `fromBlocks (S T) 0 0 (T S)`. -/
theorem offDiagonal_sq (S T : Matrix n n R) :
    fromBlocks 0 S T 0 * fromBlocks 0 S T 0 = fromBlocks (S * T) 0 0 (T * S) := by
  simp [fromBlocks_multiply]

/-- **Up and down are isospectral.** -/
theorem offDiagonal_isospectral (S T : Matrix n n R) :
    (S * T).charpoly = (T * S).charpoly :=
  charpoly_mul_comm S T

end OffDiagonal

/-- **Operators from one commutative generation algebra give no mixing.** If both sectors are
polynomials in one generation operator `J` (e.g. the S₃ commutant `span{1, J}` with `J` the
democratic matrix), they commute, so they are simultaneously diagonalisable where diagonalisable
and the mixing matrix is trivial. -/
theorem commute_of_same_generator {n : Type*} [Fintype n] [DecidableEq n]
    (J : Matrix n n R) (x y : R) :
    Commute (1 + x • J) (1 + y • J) := by
  have hJ : Commute J (1 + y • J) :=
    (Commute.one_right J).add_right ((Commute.refl J).smul_right y)
  exact (Commute.one_left _).add_left (hJ.smul_left x)

/-- **The spin-3/2 projector array (G1-P), cleared of `q⁴ + q² + 1`.** The charm–strange minor is
`q² (q² + 1)(q⁴ + 1)`. -/
theorem projector_array_minor (q : R) :
    minor (![q ^ 4, q ^ 2 * (q ^ 2 + 1), q ^ 4 + q ^ 2 + 1])
          (![q ^ 4 + q ^ 2 + 1, q ^ 2 + 1, 1]) 0 1 =
      q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + 1) := by
  simp only [minor, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

/-- At `q = 1` the middle row of the same array has equal entries: charm = strange undeformed. -/
theorem projector_array_middle_at_one :
    ((1 : R) ^ 2 * ((1 : R) ^ 2 + 1)) = (1 : R) ^ 2 + 1 := by ring

end QOU.StandardModel.QuarkMassOperatorRank
