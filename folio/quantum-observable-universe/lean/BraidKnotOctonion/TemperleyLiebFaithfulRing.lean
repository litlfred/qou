import BraidKnotOctonion.TwoRowMultiplicity
import HeckeTemperleyLieb.TLRectFibreFunctor

/-!
# The Temperley–Lieb algebra acts faithfully on `(R²)^{⊗n}`, over every commutative ring
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TwoRow

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebDimCatalan
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd endOf)
open CategoryTheory

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ) (m : ℕ)

/-- The action of `TL_{m+1}(q + q⁻¹)` on `(R²)^{⊗(m+1)}`, `e_a ↦ q - σ_a`. -/
def tlAct : TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) m →ₐ[R] Module.End R (Tensor R 2 (m + 1)) :=
  (endOf R 2 (m + 1)).toAlgHom.comp (tlRep (q : R) ((q⁻¹ : Rˣ) : R) m (Units.mul_inv q))

theorem tlAct_e (a : Fin m) : tlAct q m (e R _ adjFin a) = eEnd q a := (eEnd_eq a).symm

end

end QOU.SchurWeyl.TwoRow
