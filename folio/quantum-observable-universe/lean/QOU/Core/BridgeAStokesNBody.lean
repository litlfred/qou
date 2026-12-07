/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# Bridge A, `n`-body form: the ring-level part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.BridgeAStokesNBody`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the `n`-body connection form,
its transport and monodromy.

* `pairResid`, `pairResid_symm`: the pair residue `α + β·ρ(s_ab)` in any `R`-algebra, symmetric
  in `a, b`. Restated from a normed `ℂ`-algebra with `α β : ℂ`.
* `quad_of_conj`: conjugation by a unit preserves a quadratic relation `Y² = a Y + b`, in any
  `R`-algebra (restated from a `ℂ`-algebra).
* `FlavourHecke`, `flav`, `flavourHecke_of_matrix`: a three-strand matrix satisfying the Hecke
  quadratic `G² = (q − q⁻¹) G + 1` acts on flavour vectors by a Hecke operator. Restated from a
  field (`q⁻¹`) and `ℂ`-matrices to any commutative ring, with `q⁻¹` as `Ring.inverse q`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.BridgeAStokes

/-- P3: the pair residue `α + β·ρ(s_ab)`. -/
def pairResid {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (ρ : Equiv.Perm (Fin n) →* A) (α β : R) (a b : Fin n) : A :=
  algebraMap R A α + β • ρ (Equiv.swap a b)

theorem pairResid_symm {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (ρ : Equiv.Perm (Fin n) →* A) (α β : R) (a b : Fin n) :
    pairResid ρ α β a b = pairResid ρ α β b a := by
  simp only [pairResid, Equiv.swap_comm]

/-! ## Two strands' worth of algebra: conjugation preserves a quadratic relation -/

section Quad

variable {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B]

theorem quad_of_conj (W : Bˣ) {X Y : B} (a b : R) (hW : (W : B) * X = Y * W)
    (hY : Y * Y = a • Y + b • (1 : B)) : X * X = a • X + b • (1 : B) := by
  have hX : X = ((W⁻¹ : Bˣ) : B) * Y * W := by
    rw [mul_assoc, ← hW, ← mul_assoc, Units.inv_mul, one_mul]
  have key : X * X = ((W⁻¹ : Bˣ) : B) * (Y * Y) * W := by
    rw [hX]
    simp only [mul_assoc]
    rw [← mul_assoc (W : B) ((W⁻¹ : Bˣ) : B), Units.mul_inv, one_mul]
  rw [key, hY, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_smul_comm, smul_mul_assoc,
    mul_one, Units.inv_mul, ← hX]

end Quad

/-! ## The flavour Hecke quadratic -/

section Flavour

/-- The flavour Hecke quadratic in Jimbo normalisation, over a commutative ring
(`q⁻¹ = Ring.inverse q`). -/
def FlavourHecke {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M] (q : K)
    (B : M →ₗ[K] M) : Prop :=
  ∀ f, B (B f) = (q - Ring.inverse q) • B f + f

/-- The flavour operator of a three-strand matrix, acting on `(R²)^{⊗3}` as vectors. -/
noncomputable def flav {R : Type*} [CommRing R]
    (G : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) R) :
    ((Fin 3 → Fin 2) → R) →ₗ[R] ((Fin 3 → Fin 2) → R) :=
  Matrix.toLin' G

theorem flavourHecke_of_matrix {R : Type*} [CommRing R] {q : R}
    {G : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) R}
    (hG : G * G = (q - Ring.inverse q) • G + (1 : R) • (1 : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) R)) :
    FlavourHecke q (flav G) := by
  intro f
  simp only [flav, Matrix.toLin'_apply, Matrix.mulVec_mulVec, hG, Matrix.add_mulVec,
    Matrix.smul_mulVec, Matrix.one_mulVec, one_smul]

end Flavour

end QOU.Mass.BridgeAStokes
