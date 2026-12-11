/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import QOU.QuantumGroup.PodlesStrongGrading
import CompactQuantumMetrics.OqSU2Coproduct

/-!
# A spinor module for the categorical Dirac operator, and which spectral-triple axioms it keeps

Owner, 2026-12-07: *"Work on adding the spinor module"*. Audit:
`docs/audits/2026-12-07-spinor-module-categorical-dirac.md`. Builds on
`docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md` B1–B4 and on
`PodlesStrongGrading.lean`.

The corpus operator `𝒟 = q⁻¹∇ + ℏ_q ι_ξ∇` (`def:categorical-dirac-operator`, `ℏ_q = 1 − q⁻¹`)
acts on `A` and has no spinor module (B1). This file supplies one, ring-first, and checks the
algebraic axioms.

## Results (sorry-free, over any commutative ring, any unit `q`)

**§1 The spinor module of the Podleś sphere.** With `F n ⊆ O_q(SU(2))` the weight-`n` span of
`PodlesStrongGrading`, the spinor module of `S²_q = F 0` is `S = F 1 ⊕ F (−1)`
(Dąbrowski–Sitarz).
* `podles_mul_spinor_le`: `F 0 · F (±1) ≤ F (±1)`: both halves are `S²_q`-modules.
* `spinor_invertible_plus`, `spinor_invertible_minus`: `F 1 · F (−1) = F 0 = F (−1) · F 1`.
  The two half-spinor bundles are mutually inverse invertible bimodules over `S²_q`, so each is
  finitely generated projective of rank one (Picard group; cited, not re-proved).
* `torus_F`: right translation by the diagonal character `χ_u` acts on `F n` by `uⁿ`.
  So on `S` the Reeb torus acts by `diag(u, u⁻¹)`, and its generator `∂` (weight `n ↦ n`, B2)
  acts by `diag(1, −1)`: **the Reeb derivation restricted to Podleś spinors is the chirality
  grading `Γ`** (`torus_spinor_plus`, `torus_spinor_minus`).
* `spinor_total_weight_zero`: with the spin weight `∓1` added, `F (−1) ⊕ F 1` is fixed by the
  total torus action: the Podleś spinors are torus invariants of the free spinor module
  `O_q(SU(2)) ⊗ R²` (inclusion only; equality needs the PBW weight decomposition).

**§2 The corpus operator on an even spinor module.** In any `R`-algebra `E` (for instance
`Module.End R S`) with an involution `Γ` (`Γ² = 1`) and an odd `D` (`DΓ = −ΓD`), put
`𝒟 = q⁻¹ D + (ℏ m) Γ`, where the Reeb lift acts on the spinors as `m Γ`
(`m = 1` for the orbital lift of §1, `m = 0` for the Kosmann lift that commutes with `D`).
* `corpus_sq`: `𝒟² = q⁻² D² + (ℏ m)²`. A massive Dirac operator with mass `ℏ_q m`.
* `corpus_anticomm`: `𝒟Γ + Γ𝒟 = 2ℏm`. So 𝒟 is odd (the even-triple axiom) iff `2ℏm = 0`.
* `corpus_comm_even`: for any `a` commuting with `Γ` (the algebra `S²_q` acts diagonally),
  `[𝒟, a] = q⁻¹[D, a]`. The commutator and first-order conditions are those of `D`.
* `corpus_harmonic`: if `Dv = 0` and `𝒟v = 0` then `(ℏ m) v = 0`.

**§3 The corpus operator on the odd (`SU_q(2)`) spinor module (DLSSV).** With `H` the lift of
the Reeb derivation that commutes with `D`, `X` a right raising operator (`[H, X] = 2X`,
`[D, X] = 0`) and `Y` a left operator commuting with `D` and `H`:
* `corpus_comm_reeb`: `[𝒟, H] = 0`; `corpus_comm_left`: `[𝒟, Y] = 0`;
* `corpus_comm_right_raise`: `[𝒟, X] = 2ℏ X`. The right `U_q(su(2))` symmetry is broken to
  its torus unless `2ℏX = 0`: the Zeeman splitting of B3 is an axiom failure, not a choice.

**§4 Bring.** `bring_quadric_restrict`, `bring_quadric_gram_det`: on `Σxᵢ = 0` the canonical
quadric `Σxᵢ²` has Gram matrix `1 + J` (4 × 4) with determinant `5`; `bring_quadric_gram_adj`:
`(1 + J)(5 − J) = 5`, a fraction-free inverse. So the quadric is smooth whenever `5` is a unit,
which turns "Bring's canonical quadric is smooth (classical)" into a ring identity
(`DegreeThreeFromQuadric` cites it). A smooth quadric surface has its two rulings defined over the
square root of its discriminant (classical, cited), here `√5`. With the cited Arbarello–Cornalba–Griffiths–Harris criterion (an even
theta characteristic of a non-hyperelliptic genus-4 curve has a section iff the quadric is a
cone) this gives B4: the `S₅`-invariant Dirac operator on Bring has zero kernel.

Scope: the operators `D` of §2–§3 are abstract (the Dąbrowski–Sitarz and DLSSV operators are
cited, not constructed); analytic axioms (self-adjointness, compact resolvent, boundedness,
summability) are archimedean and not stated. No measured value enters.
-/

namespace QOU.QuantumGroup.PodlesSpinorModule

/-! ## §2–§3 The corpus operator on a spinor module (abstract) -/

section Abstract

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The corpus operator on spinors: `q⁻¹ D + c L`, with `c = ℏ_q` and `L` the Reeb lift. -/
def corpusDirac (qinv c : R) (D L : E) : E := qinv • D + c • L

/-- Torus reading: with `ℏ = 1 − q⁻¹`, `𝒟 = D + ℏ (L − D)`. -/
theorem corpusDirac_torus (qinv : R) (D L : E) :
    corpusDirac qinv (1 - qinv) D L = D + (1 - qinv) • (L - D) := by
  simp only [corpusDirac, smul_sub, sub_smul, one_smul]; abel

variable {Γ D : E}

/-- **Mass identity.** If `Γ² = 1` and `D` is odd, `(q⁻¹ D + b Γ)² = q⁻² D² + b²`. -/
theorem corpus_sq (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (qinv b : R) :
    corpusDirac qinv b D Γ * corpusDirac qinv b D Γ =
      (qinv * qinv) • (D * D) + (b * b) • (1 : E) := by
  simp only [corpusDirac, add_mul, mul_add, smul_mul_smul_comm, hΓ, hD, smul_neg]
  rw [mul_comm b qinv]; abel

/-- **Oddness defect.** `𝒟 Γ + Γ 𝒟 = 2b`. -/
theorem corpus_anticomm (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (qinv b : R) :
    corpusDirac qinv b D Γ * Γ + Γ * corpusDirac qinv b D Γ = (2 * b) • (1 : E) := by
  simp only [corpusDirac, add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, hΓ,
    hD, smul_neg]
  rw [two_mul, add_smul]; abel

/-- `𝒟` is odd iff `2b = 0` in `E`. -/
theorem corpus_odd_iff (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (qinv b : R) :
    corpusDirac qinv b D Γ * Γ = -(Γ * corpusDirac qinv b D Γ) ↔ (2 * b) • (1 : E) = 0 := by
  rw [← corpus_anticomm hΓ hD qinv b, eq_neg_iff_add_eq_zero]

/-- **Commutators with the even algebra.** If `a` commutes with `Γ`, `[𝒟, a] = q⁻¹ [D, a]`. -/
theorem corpus_comm_even {a : E} (ha : Γ * a = a * Γ) (qinv b : R) :
    corpusDirac qinv b D Γ * a - a * corpusDirac qinv b D Γ = qinv • (D * a - a * D) := by
  simp only [corpusDirac, add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, ha,
    smul_sub]; abel

/-- **Harmonic spinors.** On a module, `Dv = 0` and `𝒟v = 0` force `b v = 0`. -/
theorem corpus_harmonic {M : Type*} [AddCommGroup M] [Module R M] {Γ D : Module.End R M}
    (hΓ : Γ * Γ = 1) (qinv b : R) {v : M} (hDv : D v = 0)
    (h𝒟v : corpusDirac qinv b D Γ v = 0) : b • v = 0 := by
  have h1 : b • Γ v = 0 := by simpa [corpusDirac, hDv] using h𝒟v
  have h2 : Γ (b • Γ v) = 0 := by rw [h1, map_zero]
  rwa [map_smul, ← Module.End.mul_apply, hΓ, Module.End.one_apply] at h2

variable {H X Y : E}

/-- The Reeb lift `H` commuting with `D` commutes with `𝒟 = q⁻¹ D + c H`. -/
theorem corpus_comm_reeb (hDH : D * H = H * D) (qinv c : R) :
    corpusDirac qinv c D H * H = H * corpusDirac qinv c D H := by
  simp only [corpusDirac, add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, hDH]

/-- A left operator commuting with `D` and `H` commutes with `𝒟`. -/
theorem corpus_comm_left (hDY : D * Y = Y * D) (hHY : H * Y = Y * H) (qinv c : R) :
    corpusDirac qinv c D H * Y = Y * corpusDirac qinv c D H := by
  simp only [corpusDirac, add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, hDY,
    hHY]

/-- **Right symmetry breaking.** If `[H, X] = 2X` and `[D, X] = 0`, then `[𝒟, X] = 2c X`. -/
theorem corpus_comm_right_raise (hDX : D * X = X * D) (hHX : H * X - X * H = (2 : R) • X)
    (qinv c : R) :
    corpusDirac qinv c D H * X - X * corpusDirac qinv c D H = (2 * c) • X := by
  have : c • (H * X) - c • (X * H) = c • ((2 : R) • X) := by rw [← smul_sub, hHX]
  simp only [corpusDirac, add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, hDX,
    smul_smul] at this ⊢
  rw [mul_comm 2 c, ← this]; abel

end Abstract

/-! ## §1 The spinor module of the Podleś sphere -/

section Podles

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- Both half-spinor spans are modules over the Podleś sphere `F 0`. -/
theorem podles_mul_spinor_le (n : ℤ) : F (R := R) q 0 * F q n ≤ F q n := by
  simpa using wtSpan_mul_le (R := R) q 0 n

/-- `F 1 · F (−1) = F 0`. -/
theorem spinor_invertible_plus : F (R := R) q 1 * F q (-1) = F q 0 := by
  simpa using oqSU2_strongly_graded (R := R) q 1 (-1)

/-- `F (−1) · F 1 = F 0`. -/
theorem spinor_invertible_minus : F (R := R) q (-1) * F q 1 = F q 0 := by
  simpa using oqSU2_strongly_graded (R := R) q (-1) 1

/-- The right torus scaling `(uα, u⁻¹β, uγ, u⁻¹δ)` on a generator is `u^{wt}`. -/
theorem torus_gen (u : Rˣ) (i : Fin 4) :
    torusScaleAlgHom q u u⁻¹ (gen q i) = (((u ^ wt i : Rˣ)) : R) • gen (R := R) q i := by
  fin_cases i
  · show torusScaleAlgHom q u u⁻¹ (α q) = _ • α q
    simp [torusScaleAlgHom, wt, liftQuadruple_alpha]
  · show torusScaleAlgHom q u u⁻¹ (β q) = _ • β q
    simp [torusScaleAlgHom, wt, liftQuadruple_beta]
  · show torusScaleAlgHom q u u⁻¹ (γ q) = _ • γ q
    simp [torusScaleAlgHom, wt, liftQuadruple_gamma]
  · show torusScaleAlgHom q u u⁻¹ (δ q) = _ • δ q
    simp [torusScaleAlgHom, wt, liftQuadruple_delta]

theorem torus_mono (u : Rˣ) (l : List (Fin 4)) :
    torusScaleAlgHom q u u⁻¹ (mono q l) = (((u ^ wordWt l : Rˣ)) : R) • mono (R := R) q l := by
  induction l with
  | nil => simp [mono, wordWt]
  | cons i l ih =>
    have hw : wordWt (i :: l) = wt i + wordWt l := by simp [wordWt]
    have hm : mono (R := R) q (i :: l) = gen q i * mono q l := by simp [mono]
    rw [hm, map_mul, torus_gen, ih, hw, zpow_add, smul_mul_smul_comm, Units.val_mul]

/-- **The torus acts on `F n` by `uⁿ`.** -/
theorem torus_F (u : Rˣ) (n : ℤ) {x : OqSU2 R q} (hx : x ∈ F q n) :
    torusScaleAlgHom q u u⁻¹ x = (((u ^ n : Rˣ)) : R) • x := by
  induction hx using Submodule.span_induction with
  | mem y hy => obtain ⟨l, hl, rfl⟩ := hy; rw [torus_mono, hl]
  | zero => simp
  | add y z _ _ hy hz => rw [map_add, hy, hz, smul_add]
  | smul r y _ hy => rw [map_smul, hy, smul_comm]

/-- The same, as right translation by the diagonal character `χ_u = (u, 0, 0, u⁻¹)`. -/
theorem rightTrans_F (u : Rˣ) (n : ℤ) {x : OqSU2 R q} (hx : x ∈ F q n) :
    rightTrans q (diagCharAlgHom q u) x = (((u ^ n : Rˣ)) : R) • x := by
  rw [rightTrans_diagChar]; exact torus_F q u n hx

/-- On the positive half-spinors the torus acts by `u`. -/
theorem torus_spinor_plus (u : Rˣ) {x : OqSU2 R q} (hx : x ∈ F q 1) :
    torusScaleAlgHom q u u⁻¹ x = (u : R) • x := by simpa using torus_F q u 1 hx

/-- On the negative half-spinors the torus acts by `u⁻¹`. -/
theorem torus_spinor_minus (u : Rˣ) {x : OqSU2 R q} (hx : x ∈ F q (-1)) :
    torusScaleAlgHom q u u⁻¹ x = ((u⁻¹ : Rˣ) : R) • x := by simpa using torus_F q u (-1) hx

/-- **Podleś spinors are total-torus invariants of `O_q(SU(2)) ⊗ R²`.** With spin weight `+1`
on the first slot and `−1` on the second, `F (−1) ⊕ F 1` is fixed by the total action. -/
theorem spinor_total_weight_zero (u : Rˣ) {x y : OqSU2 R q} (hx : x ∈ F q (-1))
    (hy : y ∈ F q 1) :
    (u : R) • torusScaleAlgHom q u u⁻¹ x = x ∧
      ((u⁻¹ : Rˣ) : R) • torusScaleAlgHom q u u⁻¹ y = y := by
  rw [torus_spinor_minus q u hx, torus_spinor_plus q u hy, smul_smul, smul_smul]
  simp

end Podles

/-! ## §4 Bring's canonical quadric is smooth when `5` is a unit -/

section Bring

variable {R : Type*} [CommRing R]

/-- On `x₅ = −(x₁ + ⋯ + x₄)` the quadric `Σ xᵢ²` is `Σ xᵢ² + (Σ xᵢ)²`, Gram matrix `1 + J`. -/
theorem bring_quadric_restrict (x : Fin 4 → R) :
    (∑ i, x i ^ 2) + (-(∑ i, x i)) ^ 2 =
      x ⬝ᵥ ((1 + Matrix.of fun _ _ => (1 : R)).mulVec x) := by
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

/-- **The Gram determinant of Bring's quadric is `5`.** -/
theorem bring_quadric_gram_det :
    (1 + Matrix.of fun _ _ => (1 : R) : Matrix (Fin 4) (Fin 4) R).det = 5 := by
  rw [Matrix.det_succ_row_zero, Fin.sum_univ_succ]
  simp only [Matrix.det_fin_three, Matrix.submatrix_apply, Fin.sum_univ_succ, Matrix.add_apply,
    Matrix.one_apply, Matrix.of_apply, Fin.succAbove, Fin.lt_iff_val_lt_val]
  simp [Fin.ext_iff, Fin.castSucc, Fin.succ]
  norm_num

/-- **Fraction-free inverse.** `(1 + J)(5 − J) = 5`, so the quadric is non-degenerate as soon as
`5` is a unit (no `1/5` enters the statement). -/
theorem bring_quadric_gram_adj :
    (1 + Matrix.of fun _ _ => (1 : R) : Matrix (Fin 4) (Fin 4) R) *
        ((5 : R) • 1 - Matrix.of fun _ _ => (1 : R)) = (5 : R) • 1 := by
  ext i j
  simp [Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply, sub_eq_add_neg, mul_add, add_mul]
  fin_cases i <;> fin_cases j <;> simp <;> ring

end Bring

end QOU.QuantumGroup.PodlesSpinorModule
