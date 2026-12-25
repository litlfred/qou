import QOU.Transcendental.Zeta.WeilPositivity.ReHalfOfWeilPositivity

/-!
# Weil positivity implies the Riemann hypothesis

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 rh_of_weilPositivity
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

/-- **Weil positivity ⇒ RH**, the converse half of Weil's criterion.
Refs: A. Weil, *Sur les « formules explicites » de la théorie des nombres premiers*, Comm.
Sém. Math. Univ. Lund (1952), tome suppl., 252–265; E. Bombieri, *Remarks on Weil's quadratic
functional in the theory of prime numbers I*, Rend. Mat. Acc. Lincei (9) 11 (2000) 183–233;
A. Connes, C. Consani, *Weil positivity and trace formula, the archimedean place*, Selecta
Math. 27 (2021), arXiv:2006.13771. -/
theorem rh_of_weilPositivity (h : WeilPositivity) : RiemannHypothesis := fun _ hz ht h1 =>
  re_half_of_weilPositivity h (zeroMult_ne_zero_iff.mpr (riemannXi_eq_zero_of_zeta hz ht h1))

end QOU.Transcendental.Zeta.Weil
