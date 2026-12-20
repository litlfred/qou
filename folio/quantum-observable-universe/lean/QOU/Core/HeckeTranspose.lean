import QOU.PreTranscription.T2HeckeEigenvalues

/-!
# The transpose symmetry of the Hecke relation

Jones (1987, Note 4.6) records an automorphism of the Hecke algebra that
corresponds to transposing Young diagrams; it exchanges the trivial and the
sign representation. In the balanced convention of the corpus, with
`(σ − q)(σ + q⁻¹) = 0`, that automorphism is `σ ↦ −σ⁻¹ = h − σ`, `h = q − q⁻¹`.

It is a different map from the mirror `σ ↦ σ⁻¹`. The mirror carries the relation
at `(q, q⁻¹)` to the relation at `(q⁻¹, q)` and changes the algebra
(`H_n(q) → H_n(q⁻¹)`). The transpose keeps the relation at `(q, q⁻¹)`, so it is
an automorphism of the same algebra, and it is the one that exchanges `σ`'s two
eigenvalues `q` and `−q⁻¹`.

Proved here, with no `sorry` and no hypothesis beyond `q q⁻¹ = 1`:
* `transpose_isHecke`: `h − σ` satisfies the same Hecke relation as `σ`;
* `transpose_eq_neg_inv`: `h − σ = −σ⁻¹`, where `σ⁻¹ = σ − h`;
* `transpose_involutive`: applying it twice gives back `σ`;
* `character_transpose`: an algebra map to a commutative ring sending `σ` to `q`
  sends `h − σ` to `−q⁻¹`, and the other way round.
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTranspose

open QOU.PreTranscription.T2HeckeEigenvalues

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The transpose of a Hecke generator: `h − σ`, with `h = q − q⁻¹`. -/
def transpose (q qi : R) (σ : E) : E := algebraMap R E (q - qi) - σ

theorem transpose_involutive (q qi : R) (σ : E) :
    transpose q qi (transpose q qi σ) = σ := by
  unfold transpose; abel

/-- The transpose satisfies the same Hecke relation `(x − q)(x + q⁻¹) = 0`. -/
theorem transpose_isHecke {q qi : R} {σ : E} (h : IsHecke q qi σ) :
    IsHecke q qi (transpose q qi σ) := by
  unfold IsHecke transpose at *
  have e1 : algebraMap R E (q - qi) - σ - algebraMap R E q = -(σ + algebraMap R E qi) := by
    rw [map_sub]; abel
  have e2 : algebraMap R E (q - qi) - σ + algebraMap R E qi = -(σ - algebraMap R E q) := by
    rw [map_sub]; abel
  rw [e1, e2, neg_mul_neg]
  have hc : (σ + algebraMap R E qi) * (σ - algebraMap R E q)
      = (σ - algebraMap R E q) * (σ + algebraMap R E qi) := by
    have c1 : algebraMap R E qi * σ = σ * algebraMap R E qi := Algebra.commutes qi σ
    have c2 : algebraMap R E q * σ = σ * algebraMap R E q := Algebra.commutes q σ
    have c3 : algebraMap R E qi * algebraMap R E q = algebraMap R E q * algebraMap R E qi := by
      rw [← map_mul, ← map_mul, mul_comm]
    simp only [add_mul, mul_add, sub_mul, mul_sub, c1, c2, c3]; abel
  rw [hc, h]

/-- The transpose is `−σ⁻¹`, where `σ⁻¹ = σ − h` is the inverse from `hecke_inv`. -/
theorem transpose_eq_neg_inv (q qi : R) (σ : E) :
    transpose q qi σ = -(σ - algebraMap R E (q - qi)) := by
  unfold transpose; abel

/-- The transpose exchanges the two eigenvalues: a character sending `σ` to `q` sends
`h − σ` to `−q⁻¹`, and a character sending `σ` to `−q⁻¹` sends `h − σ` to `q`. -/
theorem character_transpose {K : Type*} [CommRing K] [Algebra R K]
    (q qi : R) (σ : E) (χ : E →ₐ[R] K) :
    (χ σ = algebraMap R K q → χ (transpose q qi σ) = -algebraMap R K qi) ∧
    (χ σ = -algebraMap R K qi → χ (transpose q qi σ) = algebraMap R K q) := by
  unfold transpose
  refine ⟨fun hσ => ?_, fun hσ => ?_⟩
  · rw [map_sub, AlgHom.commutes, hσ, map_sub]; ring
  · rw [map_sub, AlgHom.commutes, hσ, map_sub]; ring

end QOU.Core.HeckeTranspose
