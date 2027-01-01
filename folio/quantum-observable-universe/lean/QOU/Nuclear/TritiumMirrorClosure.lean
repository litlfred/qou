import QOU.Nuclear.BetaDecayConjectureAudit
import QOU.Nuclear.ChargeSymmetryIndependence

/-!
# The tritium endpoint when the strong bond commutes with isospin lowering

The strong bindings of `³H` and `³He` on the triangle are one function `F` of the two triangle
networks; the first carries the conductance `χnn` on its equal pair, the second `χpp`. `P` and `N` are
the projections to the `pp` and `nn` states of the pair, and the strong bond `X` reads `χpp` and `χnn`
on them.

`tritium_closure_of_lowering`: if `X` commutes with an operator `Lo` that carries `P` to `N` without
killing it by a scalar, then `χpp = χnn`, and the tritium endpoint is the neutron release minus the
Coulomb difference. That `X` commutes with `Lo` is a hypothesis on the model. It does not follow from
charge and braiding (`ChargeSymmetryIndependence.exists_braided_not_symmetric`).

No measured value appears. Bean qou-af5p.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TritiumMirrorClosure

open QOU.Nuclear.NineStrandConditionalDischarge QOU.Nuclear.NineStrandBetaAmplitude
  QOU.Nuclear.BetaDecayConjectureAudit QOU.Nuclear.ChargeSymmetryIndependence

/-- **A strong bond that commutes with isospin lowering closes the tritium mirror balance.** -/
theorem tritium_closure_of_lowering {R A K : Type*} [CommRing R] [Ring A] [Algebra R A] [CommRing K]
    {X Lo P N : A} {χpp χnn : R} (hL : Lo * P = N * Lo)
    (hfree : ∀ r : R, r • (Lo * P) = 0 → r = 0) (hX : X * Lo = Lo * X)
    (hP : X * P = χpp • P) (hN : X * N = χnn • N)
    (F : Matrix (Fin 2) (Fin 2) R → R → K) (χnp : R) (mn mp me E_H3 E_He3 : K) :
    χpp = χnn ∧
      qValueTritium mn mp me (F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) - E_H3)
          (F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) - E_He3) =
        qValue mn mp me - (E_He3 - E_H3) := by
  have h := pp_eq_nn_of_lowering hL hfree hX hP hN
  refine ⟨h, (tritium_closure_iff_strong_equal ..).2 ?_⟩
  exact (sub_eq_zero.1 (mirror_doublet_k3_strong_tellegen_eq χnn χpp χnp h F).2.2.2).symm

end QOU.Nuclear.TritiumMirrorClosure
