import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Ampère with conductances, over any commutative ring, and its Hodge intertwiners

`QOU.Electromagnetism.DiscreteAmpere` works over a field with the standard inner product on
1-cochains. An electrical network has conductances, and the truncation levels of a braid-word
network (`QOU.MathlibExt.Electrical`, the Kirchhoff thread) live over rings such as
`ℤ[t]/(tᵏ)`, which are not fields. This file states the Ampère and Biot–Savart identities with
a resistance matrix `M` (and a conductance matrix `C` with `C M = 1`) over any commutative ring,
and shows that a ring homomorphism, such as the passage from level `k + 1` to level `k`,
carries solutions to solutions.

For a fixed braid word the network is a fixed graph and the levels change only the
conductances, so a face structure, when the network has one, is the same at every level: the
same `d₀, d₁`, with `M` and `G` reduced level by level.

## Results

* `weighted_total_current`: on a closed oriented surface Ampère forces `Σ I = 0`, over any
  commutative ring.
* `weighted_biotSavart_ampere`, `weighted_biotSavart_gauss`: with `(d₁ M d₁ᵀ) G = 1 − c J` and
  `Σ I = 0`, the field `B = M d₁ᵀ G I` satisfies Ampère `d₁ B = I` and the weighted Gauss law
  `d₀ᵀ C B = 0`.
* `ampere_map`, `weighted_biotSavart_map`: a ring homomorphism maps Ampère solutions, and the
  Biot–Savart field, to those of the image level.
* `hodge_intertwine_exact`, `hodge_intertwine_coexact`: `Δ₁ d₀ = d₀ Δ₀` and
  `Δ₁ d₁ᵀ = d₁ᵀ Δ₂`. So every eigencochain of `Δ₀` or `Δ₂` not killed by `d₀` or `d₁ᵀ` gives
  one of `Δ₁` with the same eigenvalue: the nonzero spectrum of `Δ₁` is assembled from those of
  `Δ₀` and `Δ₂`.
* `idempotent_of_green`: symmetric `Δ`, `P` with `Δ P = 0` and `Δ G = 1 − P` force `P² = P`.
-/

namespace QOU.Electromagnetism.WeightedAmpere

open Matrix

variable {R : Type*} [CommRing R] {V E F : Type*} [Fintype E] [Fintype F]

theorem weighted_total_current (d1 : Matrix F E R) (hcol : ∀ e, ∑ f, d1 f e = 0)
    (B : E → R) : ∑ f, (d1 *ᵥ B) f = 0 := by
  simp only [mulVec, dotProduct]
  rw [Finset.sum_comm]
  simp [← Finset.sum_mul, hcol]

theorem ones_mulVec_of_sum_zero' (I : F → R) (hI : ∑ f, I f = 0) :
    (Matrix.of fun (_ : F) (_ : F) => (1 : R)) *ᵥ I = 0 := by
  ext f
  simp [mulVec, dotProduct, hI]

/-- **Weighted Biot–Savart solves Ampère.** -/
theorem weighted_biotSavart_ampere [DecidableEq F] (d1 : Matrix F E R) (M : Matrix E E R)
    (G : Matrix F F R) (c : R)
    (hG : d1 * M * d1ᵀ * G = 1 - c • Matrix.of fun (_ : F) (_ : F) => (1 : R))
    (I : F → R) (hI : ∑ f, I f = 0) :
    d1 *ᵥ (M *ᵥ (d1ᵀ *ᵥ (G *ᵥ I))) = I := by
  rw [mulVec_mulVec, mulVec_mulVec, mulVec_mulVec, hG, sub_mulVec, one_mulVec, smul_mulVec,
    ones_mulVec_of_sum_zero' I hI, smul_zero, sub_zero]

/-- **Weighted Gauss law.** With conductance `C`, `C M = 1`, the Biot–Savart field satisfies
`d₀ᵀ C B = 0`. -/
theorem weighted_biotSavart_gauss [DecidableEq E] (d0 : Matrix E V R) (d1 : Matrix F E R) (h : d1 * d0 = 0)
    (C M : Matrix E E R) (hCM : C * M = 1) (u : F → R) :
    d0ᵀ *ᵥ (C *ᵥ (M *ᵥ (d1ᵀ *ᵥ u))) = 0 := by
  have hc : C *ᵥ (M *ᵥ (d1ᵀ *ᵥ u)) = d1ᵀ *ᵥ u := by rw [mulVec_mulVec, hCM, one_mulVec]
  rw [hc, mulVec_mulVec, ← transpose_mul, h, transpose_zero, zero_mulVec]

variable {S : Type*} [CommRing S]

theorem map_mulVec' (φ : R →+* S) {m n : Type*} [Fintype n] (A : Matrix m n R) (v : n → R) :
    φ ∘ (A *ᵥ v) = A.map φ *ᵥ (φ ∘ v) := by
  ext i; exact RingHom.map_mulVec φ A v i

omit [Fintype F] in
/-- **Levels map to levels.** A ring homomorphism carries a solution of Ampère to a solution of
the image Ampère law. -/
theorem ampere_map (φ : R →+* S) (d1 : Matrix F E R) (B : E → R) (I : F → R)
    (h : d1 *ᵥ B = I) : (d1.map φ) *ᵥ (φ ∘ B) = φ ∘ I := by
  rw [← h, map_mulVec']

/-- **The Biot–Savart field commutes with the level map.** -/
theorem weighted_biotSavart_map (φ : R →+* S) (d1 : Matrix F E R) (M : Matrix E E R)
    (G : Matrix F F R) (I : F → R) :
    φ ∘ (M *ᵥ (d1ᵀ *ᵥ (G *ᵥ I))) =
      M.map φ *ᵥ ((d1.map φ)ᵀ *ᵥ (G.map φ *ᵥ (φ ∘ I))) := by
  rw [map_mulVec', map_mulVec', map_mulVec', transpose_map]

/-! ## Hodge intertwiners -/

/-- `Δ₁ d₀ = d₀ Δ₀`. -/
theorem hodge_intertwine_exact [Fintype V] (d0 : Matrix E V R) (d1 : Matrix F E R)
    (h : d1 * d0 = 0) : (d0 * d0ᵀ + d1ᵀ * d1) * d0 = d0 * (d0ᵀ * d0) := by
  rw [Matrix.add_mul, Matrix.mul_assoc, Matrix.mul_assoc d1ᵀ, h, Matrix.mul_zero, add_zero]

/-- `Δ₁ d₁ᵀ = d₁ᵀ Δ₂`. -/
theorem hodge_intertwine_coexact [Fintype V] (d0 : Matrix E V R) (d1 : Matrix F E R)
    (h : d1 * d0 = 0) : (d0 * d0ᵀ + d1ᵀ * d1) * d1ᵀ = d1ᵀ * (d1 * d1ᵀ) := by
  have h' : d0ᵀ * d1ᵀ = 0 := by rw [← transpose_mul, h, transpose_zero]
  rw [Matrix.add_mul, Matrix.mul_assoc d0, h', Matrix.mul_zero, zero_add, Matrix.mul_assoc]

/-- **A harmonic projector from a Green function.** If `Δ` and `P` are symmetric, `Δ P = 0` and
`Δ G = 1 − P`, then `P² = P`. -/
theorem idempotent_of_green {n : Type*} [Fintype n] [DecidableEq n] (D G P : Matrix n n R)
    (hD : Dᵀ = D) (hP : Pᵀ = P) (hDP : D * P = 0) (hG : D * G = 1 - P) : P * P = P := by
  have hPD : P * D = 0 := by
    have : (D * P)ᵀ = 0 := by rw [hDP, transpose_zero]
    rwa [transpose_mul, hP, hD] at this
  have hP1 : P = 1 - D * G := by rw [hG, sub_sub_cancel]
  calc P * P = P * (1 - D * G) := by rw [← hP1]
    _ = P - P * D * G := by rw [Matrix.mul_sub, Matrix.mul_one, Matrix.mul_assoc]
    _ = P := by rw [hPD, Matrix.zero_mul, sub_zero]

end QOU.Electromagnetism.WeightedAmpere
