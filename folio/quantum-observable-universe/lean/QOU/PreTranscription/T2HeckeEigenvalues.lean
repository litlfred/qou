import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Algebra.GroupWithZero.Basic

/-!
# Stage `T2`: the Hecke relation fixes the eigenvalues of a crossing

**Convention (corpus, AGENTS.md §7a).**  `σ` satisfies the Hecke relation
`(σ − q)(σ + q⁻¹) = 0`, i.e. `σ² = h σ + 1` with `h = q − q⁻¹`; the eigenvalues are `q` and
`−q⁻¹`.  The braid-group generator and its image in the Hecke algebra share the symbol `σ`.
Relation to the ribbon `R`-matrix: a braiding with parameter `q^{1/2}` has eigenvalues
`q^{1/2}` and `−q^{−1/2}` up to an overall scalar normalisation, i.e. the corpus `q` is the square of
the `R`-matrix parameter, and the corpus `σ` is the braiding rescaled by `q^{1/2}`.  This is a
convention note, cited and not proved here; say which parameter a statement uses at each use.

Pre-transcription: `R` a commutative ring, `E` a ring and `R`-algebra, no modules, no matrices,
no fields; the domain `K` in the last theorem is a target of an algebra map, not a base ring of
the theory.

Proved: the skein relation `σ − σ⁻¹ = h` with `σ⁻¹ = σ − h` an actual two-sided inverse
(`hecke_inv`, `skein`); and every `R`-algebra map `χ` from `E` to a commutative domain sends `σ`
to `q` or `−q⁻¹` (`character_eigenvalue`).  No `sorry`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2HeckeEigenvalues

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The Hecke relation `(σ − q)(σ + q⁻¹) = 0`, with `qi` the inverse of `q`. -/
def IsHecke (q qi : R) (σ : E) : Prop :=
  (σ - algebraMap R E q) * (σ + algebraMap R E qi) = 0

theorem sq_eq {q qi : R} (hq : q * qi = 1) {σ : E} (h : IsHecke q qi σ) :
    σ * σ = algebraMap R E (q - qi) * σ + 1 := by
  unfold IsHecke at h
  have h1 : algebraMap R E q * algebraMap R E qi = 1 := by rw [← map_mul, hq, map_one]
  have h3 : algebraMap R E qi * σ = σ * algebraMap R E qi := Algebra.commutes qi σ
  have h4 : algebraMap R E (q - qi) = algebraMap R E q - algebraMap R E qi := map_sub _ _ _
  have hx : (σ - algebraMap R E q) * (σ + algebraMap R E qi)
      = σ * σ + σ * algebraMap R E qi - algebraMap R E q * σ - algebraMap R E q * algebraMap R E qi := by
    rw [sub_mul, mul_add, mul_add]; abel
  rw [hx, h1] at h
  rw [h4, sub_mul, h3]
  have : σ * σ = algebraMap R E q * σ - σ * algebraMap R E qi + 1 := by
    rw [← sub_eq_zero]; rw [← h]; abel
  rw [this]

/-- `σ − h` is a two-sided inverse of `σ`. -/
theorem hecke_inv {q qi : R} (hq : q * qi = 1) {σ : E} (h : IsHecke q qi σ) :
    σ * (σ - algebraMap R E (q - qi)) = 1 ∧ (σ - algebraMap R E (q - qi)) * σ = 1 := by
  have h2 := sq_eq hq h
  have hc : algebraMap R E (q - qi) * σ = σ * algebraMap R E (q - qi) := Algebra.commutes _ σ
  constructor
  · rw [mul_sub, h2, ← hc]; abel
  · rw [sub_mul, h2]; abel

/-- The skein relation: `σ − σ⁻¹ = q − q⁻¹`, with `σ⁻¹ = σ − h`. -/
theorem skein {q qi : R} (σ σ' : E)
    (hσ' : σ' = σ - algebraMap R E (q - qi)) : σ - σ' = algebraMap R E (q - qi) := by
  rw [hσ']; abel

/-- A character of a Hecke-algebra element into a commutative domain sends `σ` to `q` or `−q⁻¹`. -/
theorem character_eigenvalue {K : Type*} [CommRing K] [IsDomain K] [Algebra R K]
    {q qi : R} {σ : E} (h : IsHecke q qi σ) (χ : E →ₐ[R] K) :
    χ σ = algebraMap R K q ∨ χ σ = - algebraMap R K qi := by
  have := congrArg χ h
  unfold IsHecke at this
  simp only [map_mul, map_sub, map_add, AlgHom.commutes, map_zero] at this
  rcases mul_eq_zero.mp this with h1 | h1
  · left; exact sub_eq_zero.mp h1
  · right; exact eq_neg_of_add_eq_zero_left h1

end QOU.PreTranscription.T2HeckeEigenvalues
