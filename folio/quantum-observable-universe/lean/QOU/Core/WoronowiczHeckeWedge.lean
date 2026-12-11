import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import QOU.PreTranscription.T2BraidedPreFibre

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
(read `E = End(Ω¹ ⊗ Ω¹)`), over any commutative ring `R`, with `q : Rˣ` and `[2]_q`
`= q + q⁻¹` a unit for the idempotent, and no ordering:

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

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The `q`-antisymmetriser `[2]_q⁻¹ (q − σ)`, with `[2]_q⁻¹ = Ring.inverse (q + q⁻¹)`. -/
noncomputable def wedgeProj (q : Rˣ) (σ : E) : E :=
  Ring.inverse ((q : R) + ((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : E) - σ)

/-- Hecke relation `σ² = (q − q⁻¹) σ + 1`. -/
def IsHecke (q : Rˣ) (σ : E) : Prop := σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1

private lemma key (q : Rˣ) (σ : E) (h : IsHecke q σ) :
    ((q : R) • (1 : E) - σ) * ((q : R) • (1 : E) - σ) =
      ((q : R) + ((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : E) - σ) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have e : ((q : R) • (1 : E) - σ) * ((q : R) • (1 : E) - σ)
      = ((q : R) * q) • (1 : E) - ((q : R) + q) • σ + σ * σ := by
    simp only [sub_mul, mul_sub, one_mul, mul_one,
      Algebra.smul_mul_assoc, Algebra.mul_smul_comm]
    module
  rw [e, h]
  match_scalars <;> first | ring1 | linear_combination (-1 : R) * hqq | linear_combination hqq

theorem wedgeProj_idem (q : Rˣ) (σ : E) (h : IsHecke q σ)
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) :
    wedgeProj q σ * wedgeProj q σ = wedgeProj q σ := by
  have hD := Ring.mul_inverse_cancel _ h2
  unfold wedgeProj
  rw [smul_mul_smul_comm, key q σ h, smul_smul]
  congr 1
  linear_combination Ring.inverse ((q : R) + ((q⁻¹ : Rˣ) : R)) * hD

private lemma sigma_mul (q : Rˣ) (σ : E) (h : IsHecke q σ) :
    σ * ((q : R) • (1 : E) - σ) = (-((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : E) - σ) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  rw [mul_sub, Algebra.mul_smul_comm, mul_one, h]
  match_scalars <;> first | ring1 | linear_combination (-1 : R) * hqq | linear_combination hqq

private lemma mul_sigma (q : Rˣ) (σ : E) (h : IsHecke q σ) :
    ((q : R) • (1 : E) - σ) * σ = (-((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : E) - σ) := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  rw [sub_mul, Algebra.smul_mul_assoc, one_mul, h]
  match_scalars <;> first | ring1 | linear_combination (-1 : R) * hqq | linear_combination hqq

theorem hecke_mul_wedgeProj (q : Rˣ) (σ : E) (h : IsHecke q σ) :
    σ * wedgeProj q σ = (-((q⁻¹ : Rˣ) : R)) • wedgeProj q σ := by
  unfold wedgeProj
  rw [Algebra.mul_smul_comm, sigma_mul q σ h, smul_comm]

theorem wedgeProj_mul_hecke (q : Rˣ) (σ : E) (h : IsHecke q σ) :
    wedgeProj q σ * σ = (-((q⁻¹ : Rˣ) : R)) • wedgeProj q σ := by
  unfold wedgeProj
  rw [Algebra.smul_mul_assoc, mul_sigma q σ h, smul_comm]

/-- At `q = 1` the projector is the classical antisymmetriser `(1 − σ)/2`. -/
theorem wedgeProj_at_one (σ : E) :
    wedgeProj (1 : Rˣ) σ = Ring.inverse (2 : R) • ((1 : E) - σ) := by
  unfold wedgeProj
  norm_num [one_smul, one_add_one_eq_two]

export QOU.PreTranscription.T2BraidedPreFibre
  (IsCategoricalHeckeBraiding braidedWedgeProj braidedWedgeProj_idem
   braided_comp_wedgeProj wedgeProj_comp_braided braidedWedgeProj_at_one)

end QOU.Core.WoronowiczHeckeWedge
