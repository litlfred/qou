import Mathlib.Algebra.Ring.Commute
import Mathlib.Tactic.NoncommRing

/-!
# No invariant map couples a photon element with strength equal to the electric charge

A charged strand `X` beside three strands `Z`. All operators live in one ring, and operators of `X`
commute with operators of `Z`.

* On `X`: the charge `D = T₃ + Y`, raising `E`, with `D E - E D = E` since raising adds one unit.
* On `Z`: raising `F`, and an element `h` built from crossings, so `h` commutes with `F`.
* On the pair, raising is `E K + K' F`, where `K` on `Z` and `K'` on `X` are the group-like factors
  of the coproduct. At `q = 1` both are `1`.

The operator "act by `h`, with strength the charge of `X`" is `D h`.

* `coupling_obstruction`: if `D h` commutes with raising of the pair, then `E h = 0`. On a doublet
  strand `E` is not zero, and then `h = 0` when `X` and `Z` are free. So before the symmetry is
  broken no such map exists, for the photon or for any other element.
* `coupling_after_breaking`: if only the total charge has to be respected, `D h` is allowed for
  every `h` that conserves charge. So after breaking the map exists and singles out no element.

-- Ref: [leitner2026] def:photon
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonChargeCouplingObstruction

variable {A : Type*} [Ring A]

/-- **No invariant coupling with strength equal to the charge.** -/
theorem coupling_obstruction (D E K' h F : A) (K : Aˣ)
    (hDE : D * E - E * D = E)
    (hDK' : Commute D K') (hhF : Commute h F) (hhK : Commute h (K : A))
    (hhE : Commute h E) (hhK' : Commute h K')
    (hDK : Commute D (K : A)) (hDF : Commute D F)
    (hinv : Commute (D * h) (E * K + K' * F)) : E * h = 0 := by
  have h2 : Commute (D * h) (K' * F) :=
    (hDK'.mul_right hDF).mul_left (hhK'.mul_right hhF)
  have h1 : Commute (D * h) (E * (K : A)) := by
    have := hinv.sub_right h2
    rwa [add_sub_cancel_right] at this
  have h3 : D * E * (h * K) = E * D * (h * K) := by
    calc D * E * (h * K) = D * (h * E) * K := by rw [hhE.eq]; noncomm_ring
      _ = D * h * (E * K) := by noncomm_ring
      _ = E * K * (D * h) := h1.eq
      _ = E * (K * D) * h := by noncomm_ring
      _ = E * D * (K * h) := by rw [← hDK.eq]; noncomm_ring
      _ = E * D * (h * K) := by rw [hhK.eq]
  have h4 : E * h * (K : A) = 0 := by
    calc E * h * (K : A) = (D * E - E * D) * (h * K) := by rw [hDE, mul_assoc]
      _ = 0 := by rw [sub_mul, h3, sub_self]
  exact (Units.mul_left_eq_zero K).1 h4

/-- **After breaking, every charge-conserving element is allowed.** `D'` is the charge on `Z`. -/
theorem coupling_after_breaking (D D' h : A) (hDD' : Commute D D') (hhD : Commute h D)
    (hhD' : Commute h D') : Commute (D * h) (D + D') :=
  ((Commute.refl D).add_right hDD').mul_left (hhD.add_right hhD')

end QOU.StandardModel.PhotonChargeCouplingObstruction
