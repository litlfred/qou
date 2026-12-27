import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.NormRingSub

/-!
# The winding number on a disc with finitely many punctures: `isVar_exp`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 isVar_exp
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma isVar_exp : IsVar (fun s => Circle.exp (2 * π * s)) 0 1 (2 * π) :=
  ⟨fun s => 2 * π * s, by fun_prop, fun _ _ => rfl, by ring_nf⟩

end MathlibExt.KhesinClosed
