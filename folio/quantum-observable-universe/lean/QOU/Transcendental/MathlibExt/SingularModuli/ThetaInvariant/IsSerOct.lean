import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerSer3

/-!
# The modular invariant in theta nullvalues: `isSer_oct`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_oct`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem isSer_oct {f : ℂ → ℂ} (hf : IsSer A f) : IsSer A fun z => oct (f z) := by
  have k := fun n => isSer_nat (A := A) n
  exact hf.mul (((((((( k 8).add ((k 56).mul hf)).add ((k 224).mul (hf.pow 2))).add
    ((k 560).mul (hf.pow 3))).add ((k 896).mul (hf.pow 4))).add ((k 896).mul (hf.pow 5))).add
    ((k 512).mul (hf.pow 6))).add ((k 128).mul (hf.pow 7)))

end

end MathlibExt.SingularModuli
