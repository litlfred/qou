/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.GroupTheory.Perm.Basic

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

end QOU.Mass.BridgeAStokes
