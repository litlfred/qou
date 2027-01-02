import QOU.BraidsAndKnots.CasimirKZDuality
import Mathlib.Tactic.Module

/-!
# The Casimir operators of `𝔤𝔩_n` and of `𝔰𝔩_k` on a weight space

On polynomials in a `k × n` matrix, `𝔤𝔩_n` acts on the columns and `𝔤𝔩_k` on the rows. The generator
`1^{(k)}` of the centre of `𝔤𝔩_k` acts on the column `i` as the degree `x_ii`. So the split Casimir
of `𝔰𝔩_k` on the columns `i, j` is `Ω_ij = Ω̃_ij - x_ii x_jj / k` (`slCasimir`), with `Ω̃_ij` the
one of `𝔤𝔩_k`. On polynomials of degree `μ_i` in the column `i`, for every `i`, Proposition 3.3 of
the source becomes

  `κ_ij = 2 Ω_ij + μ_i + μ_j + 2 μ_i μ_j / k`   (`casimirK_apply_weight`).

The scalars are a commutative ring in which `k` has an inverse.

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, §3.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.CasimirFlatness

open Finset

section Smul

variable {κ ι : Type*} [Fintype κ] [DecidableEq κ] [DecidableEq ι] {R : Type*} [CommRing R]

omit [Fintype κ] [DecidableEq κ] [DecidableEq ι] in
theorem coordOp_smul (p : κ) (i : ι) (c : R) (f : MvPolynomial (κ × ι) R) :
    coordOp κ ι R p i (c • f) = c • coordOp κ ι R p i f := mul_smul_comm c _ f

omit [Fintype κ] [DecidableEq κ] [DecidableEq ι] in
theorem derivOp_smul (p : κ) (i : ι) (c : R) (f : MvPolynomial (κ × ι) R) :
    derivOp κ ι R p i (c • f) = c • derivOp κ ι R p i f :=
  (MvPolynomial.pderiv (R := R) (p, i)).map_smul c f

omit [DecidableEq κ] [DecidableEq ι] in
theorem columnOp_apply (i j : ι) (f : MvPolynomial (κ × ι) R) :
    columnOp (coordOp κ ι R) (derivOp κ ι R) i j f =
      ∑ p, coordOp κ ι R p i (derivOp κ ι R p j f) :=
  AddMonoidHom.finset_sum_apply (M := MvPolynomial (κ × ι) R) (N := MvPolynomial (κ × ι) R)
    (fun p => coordOp κ ι R p i * derivOp κ ι R p j) univ f

omit [DecidableEq κ] [DecidableEq ι] in
theorem columnOp_smul (i j : ι) (c : R) (f : MvPolynomial (κ × ι) R) :
    columnOp (coordOp κ ι R) (derivOp κ ι R) i j (c • f) =
      c • columnOp (coordOp κ ι R) (derivOp κ ι R) i j f := by
  simp only [columnOp_apply, derivOp_smul, coordOp_smul, smul_sum]

omit [DecidableEq κ] [DecidableEq ι] in
theorem casimirK_smul (i j : ι) (c : R) (f : MvPolynomial (κ × ι) R) :
    casimirK (columnOp (coordOp κ ι R) (derivOp κ ι R)) i j (c • f) =
      c • casimirK (columnOp (coordOp κ ι R) (derivOp κ ι R)) i j f := by
  have h : ∀ g, casimirK (columnOp (coordOp κ ι R) (derivOp κ ι R)) i j g =
      columnOp (coordOp κ ι R) (derivOp κ ι R) i j
        (columnOp (coordOp κ ι R) (derivOp κ ι R) j i g) +
      columnOp (coordOp κ ι R) (derivOp κ ι R) j i
        (columnOp (coordOp κ ι R) (derivOp κ ι R) i j g) := fun _ => rfl
  simp only [h, columnOp_smul, smul_add]

/-- The action of `𝔤𝔩_k` on the rows: `E_ab = ∑_i x_{ai} ∂_{bi}`. -/
noncomputable def rowOp (κ ι R : Type*) [DecidableEq κ] [Fintype ι] [DecidableEq ι] [CommRing R]
    (a b : κ) : AddMonoid.End (MvPolynomial (κ × ι) R) :=
  ∑ i, coordOp κ ι R a i * derivOp κ ι R b i

/-- The polynomials of degree `μ_i` in the column `i`, for every `i`: the space
`S^{μ_1} ⊗ ⋯ ⊗ S^{μ_n}`. -/
def IsColumnWeight (μ : ι → ℕ) (f : MvPolynomial (κ × ι) R) : Prop :=
  ∀ i, columnOp (coordOp κ ι R) (derivOp κ ι R) i i f = (μ i : R) • f

/-- The vectors of highest weight `lam` for the action of `𝔤𝔩_k` on the rows. -/
def IsRowHighest [LT κ] [Fintype ι] (lam : κ → ℕ) (f : MvPolynomial (κ × ι) R) : Prop :=
  (∀ a b, a < b → rowOp κ ι R a b f = 0) ∧ ∀ a, rowOp κ ι R a a f = (lam a : R) • f

/-- The split Casimir of `𝔰𝔩_k` on the columns `i` and `j`, with `ki` the inverse of `k`:
that of `𝔤𝔩_k` minus the part of the centre. -/
noncomputable def slCasimir (κ ι : Type*) [Fintype κ] [DecidableEq κ] [DecidableEq ι] {R : Type*}
    [CommRing R] (ki : R) (i j : ι) (f : MvPolynomial (κ × ι) R) : MvPolynomial (κ × ι) R :=
  splitCasimir (coordOp κ ι R) (derivOp κ ι R) i j f -
    ki • columnOp (coordOp κ ι R) (derivOp κ ι R) i i
      (columnOp (coordOp κ ι R) (derivOp κ ι R) j j f)

/-- **Proposition 3.3 on a weight space**: `κ_ij = 2 Ω_ij + μ_i + μ_j + 2 μ_i μ_j / k`. -/
theorem casimirK_apply_weight (ki : R) {μ : ι → ℕ} {f : MvPolynomial (κ × ι) R}
    (hf : IsColumnWeight μ f) {i j : ι} (hij : i ≠ j) :
    casimirK (columnOp (coordOp κ ι R) (derivOp κ ι R)) i j f =
      (2 : R) • slCasimir κ ι ki i j f +
        ((μ i : R) + μ j + 2 * μ i * μ j * ki) • f := by
  have h : casimirK (columnOp (coordOp κ ι R) (derivOp κ ι R)) i j f =
      (splitCasimir (coordOp κ ι R) (derivOp κ ι R) i j f +
        splitCasimir (coordOp κ ι R) (derivOp κ ι R) i j f) +
      columnOp (coordOp κ ι R) (derivOp κ ι R) i i f +
      columnOp (coordOp κ ι R) (derivOp κ ι R) j j f := by
    rw [(polynomialWeyl κ ι R).casimirK_eq hij, two_mul]; rfl
  rw [h, slCasimir, hf i, hf j, columnOp_smul, hf i]
  module

end Smul

end QOU.BraidsAndKnots.CasimirFlatness
