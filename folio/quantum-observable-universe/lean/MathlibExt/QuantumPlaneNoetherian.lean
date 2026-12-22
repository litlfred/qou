/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumPlanePBW
import MathlibExt.SkewMonomialNoetherian

/-!
# The quantum plane is Noetherian

For `R` a commutative Noetherian ring and `q` a unit of `R`, the quantum plane
`QPlane q = R⟨u, v⟩ / (u v − q v u)` is left Noetherian (`isNoetherianRing`) and right
Noetherian (`isNoetherianRing_op`).

**Proof.** Index the PBW basis `vᵇ uᵃ` (`QuantumPlane.basis`) by exponent vectors
`m : Fin 2 →₀ ℕ`, `(a, b) = (m 0, m 1)`. On the left, `u · vᵇ uᵃ = qᵇ vᵇ uᵃ⁺¹` and
`v · vᵇ uᵃ = vᵇ⁺¹ uᵃ`; on the right, `vᵇ uᵃ · u = vᵇ uᵃ⁺¹` and `vᵇ uᵃ · v = qᵃ vᵇ⁺¹ uᵃ`. Each
generator moves a basis vector one step up in one exponent, times a power of `q`, a unit. The
skew Hilbert basis theorem for such bases (`SkewMonomial.isNoetherianRing_of_basis`,
leading-coefficient argument over Hilbert's basis theorem for `R[x, y]`) applies on each side.

This is the classical statement that the quantum plane, an iterated Ore extension
`R[v][u; σ]` with `σ(v) = q v`, is Noetherian (Goodearl–Warfield, *An Introduction to
Noncommutative Noetherian Rings*, 2nd ed. (2004), Thm. 2.6; Manin, *Quantum groups
and noncommutative geometry* (1988)). Mathlib-generic: no `QOU` import. Ring-first; no measured
value enters.
-/

set_option autoImplicit false

namespace QuantumPlane

open Finsupp

variable {R : Type*} [CommRing R]

/-- Exponent vectors `Fin 2 →₀ ℕ` as pairs `(a, b) = (m 0, m 1)`. -/
noncomputable def expEquiv : (Fin 2 →₀ ℕ) ≃ ℕ × ℕ :=
  Finsupp.equivFunOnFinite.trans (piFinTwoEquiv fun _ => ℕ)

@[simp] theorem expEquiv_apply (m : Fin 2 →₀ ℕ) : expEquiv m = (m 0, m 1) := rfl

theorem expEquiv_add_single0 (m : Fin 2 →₀ ℕ) :
    expEquiv (m + single 0 1) = (m 0 + 1, m 1) := by
  simp [expEquiv_apply]

theorem expEquiv_add_single1 (m : Fin 2 →₀ ℕ) :
    expEquiv (m + single 1 1) = (m 0, m 1 + 1) := by
  simp [expEquiv_apply]

variable (q : R)

/-- The PBW basis indexed by exponent vectors: `basis2 q m = v^(m 1) u^(m 0)`. -/
noncomputable def basis2 : Module.Basis (Fin 2 →₀ ℕ) R (QPlane q) :=
  (basis q).reindex expEquiv.symm

theorem basis2_apply (m : Fin 2 →₀ ℕ) : basis2 q m = mono q (m 0, m 1) := by
  simp [basis2, basis_apply]

/-- `uᵃ v = qᵃ v uᵃ`. -/
theorem gen0_pow_mul_gen1 (a : ℕ) : gen q 0 ^ a * gen q 1 = q ^ a • (gen q 1 * gen q 0 ^ a) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, gen_rel, smul_mul_assoc,
      smul_smul, mul_assoc, ← pow_succ', pow_succ q]

theorem mono_mul_gen0 (a b : ℕ) : mono q (a, b) * gen q 0 = mono q (a + 1, b) := by
  simp only [mono]
  rw [mul_assoc, ← pow_succ]

theorem mono_mul_gen1 (a b : ℕ) : mono q (a, b) * gen q 1 = q ^ a • mono q (a, b + 1) := by
  simp only [mono]
  rw [mul_assoc, gen0_pow_mul_gen1, mul_smul_comm, ← mul_assoc, ← pow_succ]

/-- The linear map `R² → QPlane q`, `x ↦ x₀ u + x₁ v`, sending the standard basis to the
generators. -/
noncomputable def genLin : (Fin 2 → R) →ₗ[R] QPlane q where
  toFun x := x 0 • gen q 0 + x 1 • gen q 1
  map_add' x y := by simp only [Pi.add_apply, add_smul]; abel
  map_smul' r x := by simp only [Pi.smul_apply, smul_eq_mul, mul_smul, RingHom.id_apply, smul_add]

theorem genLin_e0 : genLin q (Pi.single 0 1) = gen q 0 := by simp [genLin]

theorem genLin_e1 : genLin q (Pi.single 1 1) = gen q 1 := by simp [genLin]

/-- The unit scalars of left multiplication: `u ↦ q^(m 1)`, `v ↦ 1`. -/
def leftScalar (q : Rˣ) (i : Fin 2) (m : Fin 2 →₀ ℕ) : Rˣ := if i = 0 then q ^ m 1 else 1

/-- The unit scalars of right multiplication: `u ↦ 1`, `v ↦ q^(m 0)`. -/
def rightScalar (q : Rˣ) (i : Fin 2) (m : Fin 2 →₀ ℕ) : Rˣ := if i = 0 then 1 else q ^ m 0

variable [IsNoetherianRing R]

/-- **The quantum plane is left Noetherian** over a commutative Noetherian ring, for `q` a
unit. -/
theorem isNoetherianRing (q : Rˣ) : IsNoetherianRing (QPlane (q : R)) := by
  refine SkewMonomial.isNoetherianRing_of_basis (MonomialOrder.lex) (basis2 (q : R))
    (gen (q : R)) (leftScalar q) fun i m => ?_
  fin_cases i
  · simp only [Fin.zero_eta, leftScalar, if_true, Units.val_pow_eq_pow_val, basis2_apply,
      gen0_mul_mono]
    simp
  · simp only [Fin.mk_one, leftScalar, one_ne_zero, if_false, Units.val_one, one_smul,
      basis2_apply, gen1_mul_mono]
    simp

/-- **The quantum plane is right Noetherian** over a commutative Noetherian ring, for `q` a
unit. -/
theorem isNoetherianRing_op (q : Rˣ) : IsNoetherianRing (QPlane (q : R))ᵐᵒᵖ := by
  refine SkewMonomial.isNoetherianRing_op_of_basis (MonomialOrder.lex) (basis2 (q : R))
    (gen (q : R)) (rightScalar q) fun i m => ?_
  fin_cases i
  · simp only [Fin.zero_eta, rightScalar, if_true, Units.val_one, one_smul, basis2_apply,
      mono_mul_gen0]
    simp
  · simp only [Fin.mk_one, rightScalar, one_ne_zero, if_false, Units.val_pow_eq_pow_val,
      basis2_apply, mono_mul_gen1]
    simp

end QuantumPlane
