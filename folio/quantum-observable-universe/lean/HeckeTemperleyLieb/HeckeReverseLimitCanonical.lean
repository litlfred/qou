import HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality
import HeckeTemperleyLieb.HeckeTypeAPresentationEquiv

/-!
# The reverse limit `q → ∞` on the canonical T-form presentation

`HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality.evalAtInfty_comp_polyToInvPolyEquiv`
proves, on the `Fin n` Iwahori quotient `QOU.Hecke.IwahoriHecke`, that specialising the generic
Hecke algebra at `q = ∞` (through the inverse-parameter presentation) is the specialisation at
`q = 0` followed by the sign twist `π_i ↦ −π̄_i` of the 0-Hecke algebra.

This file restates it on the canonical T-form presentation A of the 2026-12-07 owner ruling,
`IwahoriHeckeOfSn S Q (n + 1)` (`QOU.MathlibExt.IwahoriHecke.HeckeAlgebra` at
`strandMatrix (n + 1)`), at `S = R[X], Q = X` and at `S = R, Q = 0`. The two are carried by
`QOU.BraidKnot.Hecke.algEquiv`, which sends `T_i ↦ σ_i` at the same parameter over any
commutative ring (no invertibility is used, so `Q = 0` is allowed). The content is the transport;
nothing new is proved. Bean `qou-img9`, card 4 option A (owner, 2026-12-15).
-/

namespace HeckeTemperleyLieb.HeckeReverseLimitCanonical

open HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality
open QOU.IwahoriHecke.TypeA (IwahoriHeckeOfSn)

variable (R : Type*) [CommRing R] (n : ℕ)

/-- The generic Hecke algebra over `R[X]` at `Q = X`, presentation A. -/
abbrev PolyHeckeA : Type _ := IwahoriHeckeOfSn (Polynomial R) Polynomial.X (n + 1)

/-- The 0-Hecke algebra over `R`, presentation A (`(T_i)(T_i + 1) = 0`). -/
abbrev ZeroHeckeA : Type _ := IwahoriHeckeOfSn R 0 (n + 1)

/-- Specialisation `X ↦ 0` on presentation A. -/
noncomputable def evalAtZeroHomA : PolyHeckeA R n →+* ZeroHeckeA R n :=
  ((QOU.BraidKnot.Hecke.algEquiv R 0 n).symm.toRingEquiv.toRingHom.comp (evalAtZeroHom R n)).comp
    (QOU.BraidKnot.Hecke.algEquiv (Polynomial R) Polynomial.X n).toRingEquiv.toRingHom

/-- The passage to the inverse-parameter presentation, from presentation A. -/
noncomputable def polyToInvPolyHomA : PolyHeckeA R n →+* InvPolyHecke R n :=
  (polyToInvPolyEquiv R n).toRingEquiv.toRingHom.comp
    (QOU.BraidKnot.Hecke.algEquiv (Polynomial R) Polynomial.X n).toRingEquiv.toRingHom

/-- The sign twist of the 0-Hecke algebra, from presentation A. -/
noncomputable def zeroHeckeNegHomA : ZeroHeckeA R n →+* RevZeroHecke R n :=
  (zeroHeckeNegEquiv R n).toRingEquiv.toRingHom.comp
    (QOU.BraidKnot.Hecke.algEquiv R 0 n).toRingEquiv.toRingHom

/-- **The reverse limit on presentation A.** Specialising the generic T-form Hecke algebra at
`q = ∞` is specialising at `q = 0` and then applying the sign twist of the 0-Hecke algebra. -/
theorem evalAtInfty_comp_polyToInvPolyHomA :
    (evalAtInftyHom R n).comp (polyToInvPolyHomA R n) =
      (zeroHeckeNegHomA R n).comp (evalAtZeroHomA R n) := by
  ext x
  have h := RingHom.congr_fun (evalAtInfty_comp_polyToInvPolyEquiv R n)
    (QOU.BraidKnot.Hecke.algEquiv (Polynomial R) Polynomial.X n x)
  simp only [RingHom.comp_apply, polyToInvPolyHomA, zeroHeckeNegHomA, evalAtZeroHomA,
    RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom]
  rw [show ∀ y, (QOU.BraidKnot.Hecke.algEquiv R 0 n).toRingEquiv
      ((QOU.BraidKnot.Hecke.algEquiv R 0 n).symm.toRingEquiv y) = y from
    fun y => (QOU.BraidKnot.Hecke.algEquiv R 0 n).apply_symm_apply y]
  exact h

end HeckeTemperleyLieb.HeckeReverseLimitCanonical
