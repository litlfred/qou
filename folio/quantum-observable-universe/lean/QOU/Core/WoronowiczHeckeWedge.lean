import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum

/-!
# QOU.Core.WoronowiczHeckeWedge

A candidate for the missing `∧_q` of the categorical action
(`variational-equations-proof.md`: "`∧_q` is not defined in this setting").

Woronowicz's construction of the exterior algebra of a bicovariant
calculus defines `Ω² = Ω¹ ⊗ Ω¹ / ker(id − σ_W)`, with `σ_W` the calculus's
braiding (Woronowicz 1989, Commun. Math. Phys. 122, 125,
doi 10.1007/BF01221411; Beggs–Majid, *Quantum Riemannian Geometry*,
Springer 2020). When the braiding is of Hecke type,
`σ² = (q − q⁻¹) σ + 1`, the normalisation `σ_W = q⁻¹ σ` has eigenvalues
`1` and `−q⁻²`, and `Ω²` is the image of the `q`-antisymmetriser

  `P = [2]_q⁻¹ (q − σ)`.

This file proves the algebra of that projector in any `R`-algebra `E`
(read `E = End(Ω¹ ⊗ Ω¹)`), over a generic field, with no ordering:

* `wedgeProj_idem`  : `P * P = P`;
* `hecke_mul_wedgeProj`, `wedgeProj_mul_hecke` : `σ P = P σ = −q⁻¹ P`
  (the exact failure of graded commutativity: swapping two 1-forms under
  `∧_q` costs `−q⁻¹`, not `−1`);
* `wedgeProj_at_one` : at `q = 1`, `P = (1 − σ)/2`, the classical antisymmetriser.

Scope: this defines a wedge from a Hecke braiding. It does NOT show the
categorical action's `Ω¹` carries such a braiding, and it does not
construct `⋆_q`; both stay open.
-/

namespace QOU.Core.WoronowiczHeckeWedge

variable {R E : Type*} [Field R] [Ring E] [Algebra R E]

/-- The `q`-antisymmetriser `[2]_q⁻¹ (q − σ)`. -/
def wedgeProj (q : R) (σ : E) : E := (q + q⁻¹)⁻¹ • (q • (1 : E) - σ)

/-- Hecke relation `σ² = (q − q⁻¹) σ + 1`. -/
def IsHecke (q : R) (σ : E) : Prop := σ * σ = (q - q⁻¹) • σ + 1

private lemma key (q : R) (σ : E) (h : IsHecke q σ) (hq : q ≠ 0) :
    (q • (1 : E) - σ) * (q • (1 : E) - σ) = (q + q⁻¹) • (q • (1 : E) - σ) := by
  have e : (q • (1 : E) - σ) * (q • (1 : E) - σ)
      = (q * q) • (1 : E) - (q + q) • σ + σ * σ := by
    simp only [sub_mul, mul_sub, one_mul, mul_one,
      Algebra.smul_mul_assoc, Algebra.mul_smul_comm]
    module
  rw [e, h]
  match_scalars <;> field_simp
  ring

theorem wedgeProj_idem (q : R) (σ : E) (h : IsHecke q σ) (h2 : q + q⁻¹ ≠ 0) :
    wedgeProj q σ * wedgeProj q σ = wedgeProj q σ := by
  have hq : q ≠ 0 := by
    rintro rfl
    simp at h2
  unfold wedgeProj
  rw [smul_mul_smul_comm, key q σ h hq, smul_smul]
  congr 1
  field_simp

private lemma sigma_mul (q : R) (σ : E) (h : IsHecke q σ) (hq : q ≠ 0) :
    σ * (q • (1 : E) - σ) = (-q⁻¹) • (q • (1 : E) - σ) := by
  rw [mul_sub, Algebra.mul_smul_comm, mul_one, h]
  match_scalars <;> field_simp
  ring

private lemma mul_sigma (q : R) (σ : E) (h : IsHecke q σ) (hq : q ≠ 0) :
    (q • (1 : E) - σ) * σ = (-q⁻¹) • (q • (1 : E) - σ) := by
  rw [sub_mul, Algebra.smul_mul_assoc, one_mul, h]
  match_scalars <;> field_simp
  ring

theorem hecke_mul_wedgeProj (q : R) (σ : E) (h : IsHecke q σ) (hq : q ≠ 0) :
    σ * wedgeProj q σ = (-q⁻¹) • wedgeProj q σ := by
  unfold wedgeProj
  rw [Algebra.mul_smul_comm, sigma_mul q σ h hq, smul_comm]

theorem wedgeProj_mul_hecke (q : R) (σ : E) (h : IsHecke q σ) (hq : q ≠ 0) :
    wedgeProj q σ * σ = (-q⁻¹) • wedgeProj q σ := by
  unfold wedgeProj
  rw [Algebra.smul_mul_assoc, mul_sigma q σ h hq, smul_comm]

/-- At `q = 1` the projector is the classical antisymmetriser `(1 − σ)/2`. -/
theorem wedgeProj_at_one (σ : E) :
    wedgeProj (1 : R) σ = (2 : R)⁻¹ • ((1 : E) - σ) := by
  unfold wedgeProj
  norm_num [one_smul]

end QOU.Core.WoronowiczHeckeWedge
