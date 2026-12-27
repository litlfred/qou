import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.SumTauNeg

/-!
# The jump of the double series: `summable_tau`

A step of `Reflect`.

Archimedean step: T2 summable_tau
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem summable_tau {a : ℂ} (h : a ∈ cutImag) : Summable fun j : ℕ => tau (a + I * j) :=
  ((summable_term h).comp_injective (i := fun j : ℕ => ((0 : ℕ), j))
    fun _ _ h => (Prod.ext_iff.1 h).2).congr fun j => by simp

end MathlibExt.EisensteinHalf
