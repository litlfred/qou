/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.TensorEmbedding
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.Matrix.Rank

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Kohno assembly: the algebraic part, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KohnoAssembly`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the continuity of the Jimbo
generator in the coupling, the rigidity interface and the assembly.

* `rCheck_map`, `embedPair_map`, `strandBraid_map`: the Jimbo generator commutes with any ring
  map of coefficients, so `Ř_{j,j+1}(q, q⁻¹)` is the evaluation at `q` of one Laurent-polynomial
  matrix (`strandBraid_eq_eval`).
* `permRep`, `permRep_apply`: the permutation representation of `S_k` on `V^{⊗k}`, `V = R²`.
* `strandBraid_quad`: the Hecke quadratic of the Jimbo generator, for `q * qi = 1` in a
  commutative ring. Restated from a field with `q ≠ 0`, `qi = q⁻¹`.
* `rank_eq_of_intertwine`: matrices intertwined by an invertible matrix have the same rank, over
  any commutative ring (restated from `ℂ`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoAssembly

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix

/-! ## The Jimbo generator as a function of `q` -/

section JimboFamily

variable {R S : Type*} [CommRing R] [CommRing S]

theorem rCheck_map (f : R →+* S) (q qi : R) : (rCheck q qi).map f = rCheck (f q) (f qi) := by
  ext a b
  simp only [Matrix.map_apply, rCheck_apply]
  split_ifs <;> simp

theorem embedPair_map (f : R →+* S) {n : ℕ} (i j : Fin n)
    (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) :
    (embedPair i j M).map f = embedPair i j (M.map f) := by
  ext a b
  simp only [Matrix.map_apply, embedPair_apply]
  split_ifs <;> simp

/-- **The Jimbo generator commutes with change of coefficients.** -/
theorem strandBraid_map (f : R →+* S) {m : ℕ} (q qi : R) (j : Fin m) :
    (strandBraid q qi j).map f = strandBraid (f q) (f qi) j := by
  simp only [strandBraid, braidAt, embedPair_map, rCheck_map]

/-- **The Jimbo generator is a Laurent-polynomial matrix in `q`.** For every unit `q` of a
commutative ring, `Ř_{j,j+1}(q, q⁻¹)` is the evaluation at `q` of the fixed matrix
`Ř_{j,j+1}(T, T⁻¹)` over `R[T, T⁻¹]`. -/
theorem strandBraid_eq_eval {m : ℕ} (q : Rˣ) (j : Fin m) :
    strandBraid (q : R) (↑q⁻¹ : R) j =
      (strandBraid (LaurentPolynomial.T 1 : LaurentPolynomial R) (LaurentPolynomial.T (-1)) j).map
        (LaurentPolynomial.eval₂ (RingHom.id R) q) := by
  rw [strandBraid_map]
  congr 1
  · simp [LaurentPolynomial.eval₂_T]
  · simp [LaurentPolynomial.eval₂_T]

/-- **The Hecke quadratic of the Jimbo generator**, over any commutative ring, for
`q * qi = 1`. -/
theorem strandBraid_quad {m : ℕ} {q qi : R} (hq : q * qi = 1) (j : Fin m) :
    strandBraid q qi j * strandBraid q qi j =
      (q - qi) • strandBraid q qi j + (q * qi) • (1 : Matrix (Fin (m + 1) → Fin 2) _ R) := by
  have h := (isHeckeGenerator_braidAt (R := R) q qi (i := j.castSucc) (j := j.succ)
    (by simp [Fin.ext_iff]) hq)
  have h' : strandBraid q qi j * strandBraid q qi j =
      algebraMap R _ (q - qi) * strandBraid q qi j + 1 := h
  rw [h', hq, one_smul, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]

end JimboFamily

/-! ## The permutation representation -/

section Perm

variable {R : Type*} [CommRing R] {k : ℕ}

/-- The permutation representation of `S_k` on `V^{⊗k}`, `V = R²`, in the coordinate model
`(Fin k → Fin 2) → R`: `permRep σ a b = 1` iff `b = a ∘ σ`. -/
def permRep : Equiv.Perm (Fin k) →* Matrix (Fin k → Fin 2) (Fin k → Fin 2) R where
  toFun σ := Matrix.of fun a b => if b = a ∘ σ then 1 else 0
  map_one' := by
    ext a b
    simp only [Equiv.Perm.coe_one, Function.comp_id, Matrix.of_apply, Matrix.one_apply]
    simp only [eq_comm]
  map_mul' σ τ := by
    ext a b
    simp only [Matrix.of_apply, Matrix.mul_apply, Equiv.Perm.coe_mul, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_eq_single (a ∘ σ)]
    · simp only [Function.comp_assoc, if_true]
      try (split_ifs with h <;> simp [h])
    · intro c _ hc; simp [hc]
    · simp

theorem permRep_apply (σ : Equiv.Perm (Fin k)) (a b : Fin k → Fin 2) :
    (permRep σ : Matrix _ _ R) a b = if b = a ∘ σ then 1 else 0 := rfl

end Perm

/-! ## Rank under intertwining -/

section Rank

variable {R : Type*} [CommRing R] {m : Type*} [Fintype m] [DecidableEq m]

lemma rank_eq_of_intertwine {A B : Matrix m m R} (U : (Matrix m m R)ˣ)
    (h : (U : Matrix m m R) * A = B * U) : A.rank = B.rank := by
  have hdet : IsUnit (U : Matrix m m R).det := (Matrix.isUnit_iff_isUnit_det _).mp U.isUnit
  rw [← Matrix.rank_mul_eq_right_of_isUnit_det (U : Matrix m m R) A hdet, h,
    Matrix.rank_mul_eq_left_of_isUnit_det (U : Matrix m m R) B hdet]

end Rank

end QOU.Mass.KohnoAssembly
