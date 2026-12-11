import HeckeTemperleyLieb.MarkovTraceOnHecke
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Tactic.FinCases

/-!
# Partial backing for `prop:frobenius-gram-matrix`

**Partial.** With `H₃(q)` the normal-form algebra of
`HeckeTemperleyLieb.MarkovTraceOnHecke` (product `mulNF h`, basis
`1, σ₀, σ₁, L, L', e⁻`) and `trM z h` its Markov trace, this file proves:

1. the Gram matrix `G i j = trM(bᵢ · bⱼ)` is, entry for entry, the matrix of
   the statement (with `e = hz² + z`, `g₁₅, g₃₄, g₃₅, g₅₅` as displayed; the
   matrix is invariant under exchanging `L₊ ↔ L₋`, so the order of those two
   basis elements does not matter), for arbitrary `h, z`; hence it is symmetric;
2. at `z = q²/[2] = q³/(q² + 1)`, `h = q − q⁻¹`, the vector
   `(−q³, q², q², −q, −q, 1)` is in the kernel of `G`, so `det G = 0`.

NOT proved: the closed form of `det G(q, z)`, the `5 × 5` minor, the
characteristic polynomials and the spectra/signatures (the decimal spectrum at
`q₀` is archimedean).
-/

namespace QOU.MassTheory.Backing.FrobeniusGramMatrix

open Matrix QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The normal-form basis vectors `bᵢ`. -/
def nfBasis : Fin 6 → Fin 6 → R :=
  ![![1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0],
    ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1]]

/-- The Gram matrix of the Markov trace on the normal-form basis, computed in the
algebra. -/
def gram (z h : R) : Matrix (Fin 6) (Fin 6) R :=
  Matrix.of fun i j => trM z h (mulNF h (nfBasis i) (nfBasis j))

/-- The matrix displayed in the statement. -/
def stated (z h : R) : Matrix (Fin 6) (Fin 6) R :=
  let e := h * z ^ 2 + z
  let g15 := h * e + z ^ 2
  let g34 := h * e + h * z + 1
  let g35 := h ^ 2 * e + 2 * h * z ^ 2 + z
  let g55 := (h ^ 3 + h) * e + 2 * h ^ 2 * z ^ 2 + 2 * h * z + 1
  !![1, z, z, z ^ 2, z ^ 2, e;
     z, h * z + 1, z ^ 2, e, e, g15;
     z, z ^ 2, h * z + 1, e, e, g15;
     z ^ 2, e, e, g15, g34, g35;
     z ^ 2, e, e, g34, g15, g35;
     e, g15, g15, g35, g35, g55]

set_option maxHeartbeats 2000000 in
theorem gram_eq_stated (z h : R) : gram z h = stated z h := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [gram, stated, nfBasis, trM, TRM, mulNF, mulσ₀, mulσ₁, Fin.sum_univ_six] <;> ring

/-- **Partial `prop:frobenius-gram-matrix`.** The Gram matrix of `trM` on `H₃(q)`
is the stated symmetric matrix, and at the Markov parameter `z = q²/[2]` it has
the kernel vector `(−q³, q², q², −q, −q, 1)`, so its determinant vanishes. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/frobenius-gram-matrix.md
theorem frobenius_gram_partial (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    (∀ z h : R, gram z h = stated z h ∧ Matrix.IsSymm (gram z h)) ∧
    gram (q ^ 2 * u) (q - qi) *ᵥ ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] = 0 ∧
    (gram (q ^ 2 * u) (q - qi)).det = 0 := by
  have hker : gram (q ^ 2 * u) (q - qi) *ᵥ ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] = 0 := by
    rw [gram_eq_stated]
    ext i
    fin_cases i <;>
      simp [stated, Matrix.mulVec, dotProduct, Fin.sum_univ_six] <;> grind
  refine ⟨fun z h => ⟨gram_eq_stated z h, ?_⟩, hker, ?_⟩
  · rw [gram_eq_stated]
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · have h1 := congrArg (fun w => (adjugate (gram (q ^ 2 * u) (q - qi))) *ᵥ w) hker
    simp only [mulVec_mulVec, adjugate_mul, mulVec_zero] at h1
    have h5 := congrFun h1 5
    simpa [Matrix.smul_mulVec, Matrix.one_mulVec] using h5

end QOU.MassTheory.Backing.FrobeniusGramMatrix
