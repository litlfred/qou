import Mathlib.Tactic.Ring
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Hecke.SpectralProjector — the rank (generator-level) Hecke spectral projectors

The Iwahori–Hecke generator `σ` satisfies `(σ − q)(σ + q⁻¹) = 0`; clearing `q`
gives the polynomial form `q·σ² = (q² − 1)·σ + q`, so `σ` carries exactly the two
eigenvalues `{q, −q⁻¹}`. Written over the common denominator `q² + 1`, the two
**spectral projectors** are

* `e₊ = (q·σ + 1)/(q² + 1)` — the **symmetric** (eigenvalue `q`) block,
* `e₋ = (q² − q·σ)/(q² + 1)` — the **antisymmetric** (eigenvalue `−q⁻¹`) block.

They are **idempotent**, **orthogonal**, and **complete** (`e₊ + e₋ = 1`). These
are the `q`-Young (anti)symmetrizers at the GENERATOR level — the `n = 2` case of
`e_λ = P(q)⁻¹ Σ_w q^{ℓ(w)} T_w` (see `rem:h3-hecke-idempotents`), and the
algebraic origin of the **sign-alternating Bethe–Weizsäcker pairing term** (the
two Hecke eigenvalues, `bw-mass-decomposition-dictionary.md`).

**Why this is only the rank case (the owner's "have full matrices").** A block-swap
braid `β = σ_{i₁}⋯σ_{i₉}` is a *word*, not a generator, so it does **not** satisfy
the Hecke quadratic: on a reducible module its R-matrix carries far more than two
eigenvalues (22 distinct at `H₆`, `block_swap_spectrum.py`). The exact `q`-correct
projector for `β` is the full **Lagrange** spectral projector `Π_{μ≠λ}(β−μ)/(λ−μ)`
(verified idempotent numerically), of which the `e₊/e₋` proved here are the
rank-1 building blocks — so reducing the symmetrizer to a scalar combination of
`{id, β}` (degree ≤ 1) is provably insufficient.

All four facts close by one `linear_combination` against the Hecke quadratic and
`(q² + 1)·(q² + 1)⁻¹ = 1`. Self-contained over any commutative ring in which
`q² + 1` is a unit, with `x / (q² + 1)` read as `x * Ring.inverse (q² + 1)`; over a
field this is the old hypothesis `q² + 1 ≠ 0` and the old quotient (§7c).
-/

namespace QOU.Hecke.SpectralProjector

variable {R : Type*} [CommRing R]

/-- The Hecke quadratic in cleared polynomial form: `q·σ² = (q² − 1)·σ + q`
(equivalent to `(σ − q)(σ + q⁻¹) = 0` for `q ≠ 0`). -/
def HeckeQuadratic (q σ : R) : Prop := q * σ ^ 2 = (q ^ 2 - 1) * σ + q

/-- **Symmetric projector is idempotent.** `e₊ = (qσ+1)/(q²+1)`, `e₊² = e₊`. -/
theorem eplus_idem (q σ : R) (hq : IsUnit (q ^ 2 + 1)) (h : HeckeQuadratic q σ) :
    ((q * σ + 1) * Ring.inverse (q ^ 2 + 1)) ^ 2
      = (q * σ + 1) * Ring.inverse (q ^ 2 + 1) := by
  have hw := Ring.mul_inverse_cancel _ hq
  rw [HeckeQuadratic] at h
  linear_combination (q * Ring.inverse (q ^ 2 + 1) ^ 2) * h
    + ((q * σ + 1) * Ring.inverse (q ^ 2 + 1)) * hw

/-- **Antisymmetric projector is idempotent.** `e₋ = (q²−qσ)/(q²+1)`, `e₋² = e₋`. -/
theorem eminus_idem (q σ : R) (hq : IsUnit (q ^ 2 + 1)) (h : HeckeQuadratic q σ) :
    ((q ^ 2 - q * σ) * Ring.inverse (q ^ 2 + 1)) ^ 2
      = (q ^ 2 - q * σ) * Ring.inverse (q ^ 2 + 1) := by
  have hw := Ring.mul_inverse_cancel _ hq
  rw [HeckeQuadratic] at h
  linear_combination (q * Ring.inverse (q ^ 2 + 1) ^ 2) * h
    + ((q ^ 2 - q * σ) * Ring.inverse (q ^ 2 + 1)) * hw

/-- **Orthogonality.** `e₊ · e₋ = 0` — the symmetric and antisymmetric blocks meet
only at `0`. No unit hypothesis is needed: the product is the Hecke quadratic
times `−q·(q² + 1)⁻²`. -/
theorem eplus_eminus_orthogonal (q σ : R) (h : HeckeQuadratic q σ) :
    ((q * σ + 1) * Ring.inverse (q ^ 2 + 1))
      * ((q ^ 2 - q * σ) * Ring.inverse (q ^ 2 + 1)) = 0 := by
  rw [HeckeQuadratic] at h
  linear_combination (-q * Ring.inverse (q ^ 2 + 1) ^ 2) * h

/-- **Completeness.** `e₊ + e₋ = 1` — the two spectral blocks resolve the identity. -/
theorem eplus_add_eminus (q σ : R) (hq : IsUnit (q ^ 2 + 1)) :
    (q * σ + 1) * Ring.inverse (q ^ 2 + 1)
      + (q ^ 2 - q * σ) * Ring.inverse (q ^ 2 + 1) = 1 := by
  have hw := Ring.mul_inverse_cancel _ hq
  linear_combination hw

end QOU.Hecke.SpectralProjector
