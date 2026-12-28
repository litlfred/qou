import HeckeTemperleyLieb.TLRectStrandCategory
import MathlibExt.LinearTensorPairs

set_option autoImplicit false

/-!
# The modules of the strands contain the unit module as a direct summand

The module of `n` strands is free with the words of length `n` in two letters as basis, and there is such a word.
-/

open CategoryTheory MathlibExt MathlibExt.LinTensor

namespace QOU.HeckeTemperleyLieb.TLRect

universe w

theorem unitSummand_strandTL {R : Type w} [CommRing R] (a : Rˣ) :
    letI := (strandTL a).cat
    UnitSummand R (strandTL a).fibre := fun Z =>
  ⟨ModuleCat.ofHom (LinearMap.single R (fun _ : Fin Z.n → Fin 2 => R) fun _ => 0),
    ModuleCat.ofHom (LinearMap.proj (φ := fun _ : Fin Z.n → Fin 2 => R) fun _ => 0),
    ModuleCat.hom_ext <| LinearMap.ext fun x => Pi.single_eq_same (M := fun _ : Fin Z.n → Fin 2 => R) (fun _ => 0) x⟩

end QOU.HeckeTemperleyLieb.TLRect
