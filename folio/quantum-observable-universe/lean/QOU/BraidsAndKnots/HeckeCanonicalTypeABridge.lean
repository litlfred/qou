import HeckeTemperleyLieb.HeckeTypeAPresentationEquiv
import QOU.BraidsAndKnots.HeckeModelsBridge

/-!
# The canonical type-A bridge between the two canonical Hecke presentations

Owner ruling 2026-12-07: the Lean tree has two canonical Hecke presentations,

* **A**, `QOU.MathlibExt.IwahoriHecke.HeckeAlgebra R Q M`, Iwahori's T-form
  `(T − Q)(T + 1) = 0` at any Coxeter matrix `M`; at type A it is
  `IwahoriHeckeOfSn R Q (n + 1)`, which is `A` at `strandMatrix (n + 1)` by definition;
* **C**, `QOU.SchurWeyl.Hecke R s si n`, the two-parameter σ-form
  `σ² = (s − si)σ + s·si`.

This file names the one isomorphism between them at type A (plan
`docs/plans/2026-12-15-hecke-canonical-presentation-migration.md`, step 2, bean `qou-img9`):

  `typeAEquiv : IwahoriHeckeOfSn R (s·s) (n + 1) ≃ₐ[R] QOU.SchurWeyl.Hecke R s si n`,
  `T_i ↦ s · σ_i`, whenever `s · si = 1`.

Nothing new is proved about either algebra. The map is the composite of two isomorphisms
already on `main`: `QOU.BraidKnot.Hecke.algEquiv` (A at `strandMatrix` ≅ the `Fin n`
Iwahori `RingQuot`, same `Q`, no rescaling) and `QOU.Hecke.ModelsBridge.iwahoriEquivSigma`
(the Iwahori `RingQuot` at `Q = s²` ≅ C at `(s, si)`, `T ↦ s·σ`). Its purpose is that
results proved on one canonical presentation reach the other by `AlgEquiv` transport, through
one name, instead of through whichever of the intermediate presentations a file happened to use.

Ring-first: any commutative ring `R`, `s` a unit with named inverse `si`. No square root is
adjoined (the parameter `Q = s·s` is a square by construction), no field, no division.
-/

namespace QOU.Hecke.CanonicalBridge

open QOU.IwahoriHecke.TypeA

variable (R : Type*) [CommRing R] (s si : R) (hs : s * si = 1) (n : ℕ)

/-- **The canonical type-A bridge.** Presentation A at `strandMatrix (n + 1)` and parameter
`Q = s·s` is presentation C at `(s, si)`, whenever `s · si = 1`. -/
noncomputable def typeAEquiv :
    IwahoriHeckeOfSn R (s * s) (n + 1) ≃ₐ[R] QOU.SchurWeyl.Hecke R s si n :=
  (QOU.BraidKnot.Hecke.algEquiv R (s * s) n).trans
    (QOU.Hecke.ModelsBridge.iwahoriEquivSigma R s si hs n)

/-- On generators the bridge is `T_i ↦ s · σ_i`. -/
@[simp] theorem typeAEquiv_σ (i : Fin n) :
    typeAEquiv R s si hs n (σ R (s * s) (n + 1) i) = s • QOU.SchurWeyl.Hecke.σ R s si n i := by
  simp only [typeAEquiv, AlgEquiv.trans_apply]
  erw [QOU.BraidKnot.Hecke.toTheirs_sigma]
  exact QOU.Hecke.ModelsBridge.iwahoriEquivSigma_σ R s si hs n i

/-- The inverse on generators: `σ_i ↦ si · T_i`. -/
theorem typeAEquiv_symm_σ (i : Fin n) :
    (typeAEquiv R s si hs n).symm (QOU.SchurWeyl.Hecke.σ R s si n i)
      = si • σ R (s * s) (n + 1) i := by
  apply (typeAEquiv R s si hs n).injective
  rw [AlgEquiv.apply_symm_apply, map_smul, typeAEquiv_σ, smul_smul, mul_comm si s, hs, one_smul]

end QOU.Hecke.CanonicalBridge
