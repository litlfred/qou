/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# Drinfeld–Kohno for two strands: the algebraic part, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KohnoTwoPoint`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the KZ transport, its
uniqueness and the exchange identities at `q = e^c`.

There the matrices were defined over a field of characteristic zero. Here they are defined over a
commutative ring `R` in which `2` is a unit (`[Invertible (2 : R)]`, the halves written `⅟2`), and
`q⁻¹` is `Ring.inverse q`, which is `q⁻¹` in a field (`Ring.inverse_eq_inv'`). The hypotheses
`q ≠ 0` and `q ^ 2 + 1 ≠ 0` become `IsUnit q` and `IsUnit (q ^ 2 + 1)`, which say the same over
a field.

* `antiProj_mul_self`, `casimir_eq`, `flip_eq`, `casimir_eq_flip`, `flip_mul_flip`: the singlet
  projector is idempotent and `Ω = ½ − 2 P_anti = flip − ½`.
* `rCheck_mul_conj`, `classicalExchange_eq_conj`: `Ř(q) S = S (q P_sym − q⁻¹ P_anti)`, with
  a conjugator `S` that commutes with the weight `K ⊗ K` (`conj_commute_weight`).
* `trace_weight_classicalExchange_pow`: the weighted traces of all powers agree.
* `classicalExchange_hecke`: `(β − q)(β + q⁻¹) = 0`.

Basis order of `V ⊗ V`: `0 = ↑↑, 1 = ↑↓, 2 = ↓↑, 3 = ↓↓`.

No `sorry`, no axiom, no empirical input.
-/

open Matrix

namespace QOU.Mass.KohnoTwoPoint

section Integral

variable {R : Type*} [CommRing R]

/-- The flip `x ⊗ y ↦ y ⊗ x`. -/
def flip : Matrix (Fin 4) (Fin 4) R :=
  !![1, 0, 0, 0;
     0, 0, 1, 0;
     0, 1, 0, 0;
     0, 0, 0, 1]

/-- The flip is an involution. -/
theorem flip_mul_flip : (flip : Matrix (Fin 4) (Fin 4) R) * flip = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [flip, Matrix.mul_apply, Fin.sum_univ_four]

/-- The Jimbo R-matrix `Ř(q)` of `U_q(𝔰𝔩₂)` on `V ⊗ V`
(eigenvalue `q` on the triplet, `-q⁻¹` on the singlet), `q⁻¹ = Ring.inverse q`. -/
noncomputable def rCheck (q : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0;
     0, 0, 1, 0;
     0, 1, q - Ring.inverse q, 0;
     0, 0, 0, q]

/-- The weight operator `K ⊗ K`, `K = diag(1, q²)`. -/
def weightKK (q : R) : Matrix (Fin 4) (Fin 4) R :=
  Matrix.diagonal ![1, q ^ 2, q ^ 2, q ^ 4]

/-- If `q` and `q² + 1` are units, so is `q + q⁻¹`. -/
lemma qq_ne {q : R} (hq0 : IsUnit q) (hq : IsUnit (q ^ 2 + 1)) :
    IsUnit (q + Ring.inverse q) := by
  have hu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq0
  have e : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
    linear_combination (-q) * hu
  rw [e]
  exact hq.mul (hq0.ringInverse)

end Integral

section Half

variable {R : Type*} [CommRing R] [Invertible (2 : R)]

/-- The split Casimir `Ω = e⊗f + f⊗e + ½ h⊗h` on `V ⊗ V`. -/
def casimir : Matrix (Fin 4) (Fin 4) R :=
  !![⅟2, 0, 0, 0;
     0, -⅟2, 1, 0;
     0, 1, -⅟2, 0;
     0, 0, 0, ⅟2]

/-- The projector onto the antisymmetric (singlet) line. -/
def antiProj : Matrix (Fin 4) (Fin 4) R :=
  !![0, 0, 0, 0;
     0, ⅟2, -⅟2, 0;
     0, -⅟2, ⅟2, 0;
     0, 0, 0, 0]

/-- The weight-preserving conjugator: identity on `↑↑` and `↓↓`, and on the
weight-zero block it sends the classical eigenvectors `↑↓ ± ↓↑` to the
`q`-eigenvectors of `Ř`. -/
noncomputable def conj (q : R) : Matrix (Fin 4) (Fin 4) R :=
  !![1, 0, 0, 0;
     0, 1, 0, 0;
     0, ⅟2 * (q - Ring.inverse q), ⅟2 * (q + Ring.inverse q), 0;
     0, 0, 0, 1]

/-- Its inverse, when `q + q⁻¹` is a unit. -/
noncomputable def conjInv (q : R) : Matrix (Fin 4) (Fin 4) R :=
  !![1, 0, 0, 0;
     0, 1, 0, 0;
     0, -(q - Ring.inverse q) * Ring.inverse (q + Ring.inverse q),
       2 * Ring.inverse (q + Ring.inverse q), 0;
     0, 0, 0, 1]

lemma antiProj_mul_self : (antiProj : Matrix (Fin 4) (Fin 4) R) * antiProj = antiProj := by
  have h : (⅟2 : R) * 2 = 1 := invOf_mul_self 2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [antiProj, Matrix.mul_apply, Fin.sum_univ_four] <;> grind

lemma casimir_eq : (casimir : Matrix (Fin 4) (Fin 4) R) = (⅟2 : R) • 1 - (2 : R) • antiProj := by
  have h : (⅟2 : R) * 2 = 1 := invOf_mul_self 2
  ext i j
  fin_cases i <;> fin_cases j <;> simp [casimir, antiProj] <;> grind

lemma flip_eq : (flip : Matrix (Fin 4) (Fin 4) R) = 1 - (2 : R) • antiProj := by
  have h : (⅟2 : R) * 2 = 1 := invOf_mul_self 2
  ext i j
  fin_cases i <;> fin_cases j <;> simp [flip, antiProj] <;> grind

/-- The split Casimir is the flip minus one half. This is why the
`n`-point KZ residues are `s_{ij} − ½` in the symmetric-group algebra
(content block `def:kz-connection-sl2`). -/
lemma casimir_eq_flip :
    (casimir : Matrix (Fin 4) (Fin 4) R) = flip - (⅟2 : R) • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [casimir, flip] <;> ring

lemma conj_mul_conjInv {q : R} (hq0 : IsUnit q) (hq : IsUnit (q ^ 2 + 1)) :
    conj q * conjInv q = 1 := by
  have h : (⅟2 : R) * 2 = 1 := invOf_mul_self 2
  have hu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq0
  have hv : (q + Ring.inverse q) * Ring.inverse (q + Ring.inverse q) = 1 :=
    Ring.mul_inverse_cancel _ (qq_ne hq0 hq)
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [conj, conjInv, Matrix.mul_apply, Fin.sum_univ_four] <;> grind

lemma conjInv_mul_conj {q : R} (hq0 : IsUnit q) (hq : IsUnit (q ^ 2 + 1)) :
    conjInv q * conj q = 1 := by
  have h : (⅟2 : R) * 2 = 1 := invOf_mul_self 2
  have hu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq0
  have hv : (q + Ring.inverse q) * Ring.inverse (q + Ring.inverse q) = 1 :=
    Ring.mul_inverse_cancel _ (qq_ne hq0 hq)
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [conj, conjInv, Matrix.mul_apply, Fin.sum_univ_four] <;> grind

/-- The conjugator preserves total weight: it commutes with `K ⊗ K`. -/
lemma conj_commute_weight (q : R) : conj q * weightKK q = weightKK q * conj q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [conj, weightKK, Matrix.mul_apply, Matrix.diagonal] <;> ring

/-- The classical exchange shape `q·P_sym − q⁻¹·P_anti`, written with `P_anti`. -/
noncomputable def classicalExchange (q : R) : Matrix (Fin 4) (Fin 4) R :=
  q • (1 - antiProj) - Ring.inverse q • antiProj

/-- **Algebraic core.** `Ř(q) · S = S · (q P_sym − q⁻¹ P_anti)`. -/
theorem rCheck_mul_conj {q : R} (hq0 : IsUnit q) :
    rCheck q * conj q = conj q * classicalExchange q := by
  have h : (⅟2 : R) * 2 = 1 := invOf_mul_self 2
  have hu : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq0
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rCheck, conj, classicalExchange, antiProj, Matrix.mul_apply, Fin.sum_univ_four] <;>
    grind

theorem classicalExchange_eq_conj {q : R} (hq0 : IsUnit q) (hq : IsUnit (q ^ 2 + 1)) :
    classicalExchange q = conjInv q * rCheck q * conj q := by
  rw [Matrix.mul_assoc, rCheck_mul_conj hq0, ← Matrix.mul_assoc, conjInv_mul_conj hq0 hq,
    Matrix.one_mul]

/-- The weighted trace of every power of the classical exchange equals that of
`Ř(q)`, because the conjugator preserves weight. -/
theorem trace_weight_classicalExchange_pow {q : R} (hq0 : IsUnit q) (hq : IsUnit (q ^ 2 + 1))
    (k : ℕ) :
    trace (weightKK q * classicalExchange q ^ k) = trace (weightKK q * rCheck q ^ k) := by
  have hpow : classicalExchange q ^ k = conjInv q * rCheck q ^ k * conj q := by
    induction k with
    | zero => simp [conjInv_mul_conj hq0 hq]
    | succ k ih =>
      rw [pow_succ, ih, classicalExchange_eq_conj hq0 hq, pow_succ]
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc (conj q) (conjInv q), conj_mul_conjInv hq0 hq, Matrix.one_mul]
  have hcomm' : weightKK q * conjInv q = conjInv q * weightKK q := by
    have h1 := conj_commute_weight q
    calc weightKK q * conjInv q
        = conjInv q * conj q * (weightKK q * conjInv q) := by
          rw [conjInv_mul_conj hq0 hq, Matrix.one_mul]
      _ = conjInv q * (conj q * weightKK q) * conjInv q := by simp only [Matrix.mul_assoc]
      _ = conjInv q * (weightKK q * conj q) * conjInv q := by rw [h1]
      _ = conjInv q * weightKK q * (conj q * conjInv q) := by simp only [Matrix.mul_assoc]
      _ = conjInv q * weightKK q := by rw [conj_mul_conjInv hq0 hq, Matrix.mul_one]
  rw [hpow]
  have hre : weightKK q * (conjInv q * rCheck q ^ k * conj q) =
      conjInv q * (weightKK q * rCheck q ^ k) * conj q := by
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hcomm']; simp only [Matrix.mul_assoc]
  rw [hre, Matrix.trace_mul_comm, ← Matrix.mul_assoc, conj_mul_conjInv hq0 hq, Matrix.one_mul]

/-- **The Hecke quadratic of the classical exchange.** `q P_sym − q⁻¹ P_anti` has the two
eigenvalues `q` and `−q⁻¹`, so `(β − q)(β + q⁻¹) = 0`. This is the relation the corpus
calls the "curvature" `F(σ) = σ² − (q − q⁻¹)σ − 1`; here it is an eigenvalue relation. -/
theorem classicalExchange_hecke {q : R} (_hq : IsUnit q) :
    (classicalExchange q - q • (1 : Matrix (Fin 4) (Fin 4) R)) *
      (classicalExchange q + Ring.inverse q • 1) = 0 := by
  have h1 : classicalExchange q - q • (1 : Matrix (Fin 4) (Fin 4) R) =
      -(q + Ring.inverse q) • antiProj := by
    unfold classicalExchange; module
  have h2 : classicalExchange q + Ring.inverse q • (1 : Matrix (Fin 4) (Fin 4) R) =
      (q + Ring.inverse q) • (1 - antiProj) := by
    unfold classicalExchange; module
  rw [h1, h2, smul_mul_smul_comm, Matrix.mul_sub, Matrix.mul_one, antiProj_mul_self,
    sub_self, smul_zero]

end Half

end QOU.Mass.KohnoTwoPoint
