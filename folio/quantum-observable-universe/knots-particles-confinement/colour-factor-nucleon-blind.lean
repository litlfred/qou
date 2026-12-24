/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.ColourTensorNucleonBlind

/-!
# Content-Block Formalisation: `prop:colour-factor-nucleon-blind`

The three items of the proposition, from `QOU.Nuclear.ColourTensorNucleonBlind`, for any field
`R`, `q ≠ 0`, `q² + 1 ≠ 0`, any finite colour set `m`, any four colour matrices `C` and every
element `x` of the free algebra on the four letters:

1. `intertwine_rhoc`: `(1 ⊗ P) ρ_p(x) = ρ_n(x) (1 ⊗ P)`;
2. `trace_colour_insert_eq`: `tr((M ⊗ 1) ρ_n(x)) = tr((M ⊗ 1) ρ_p(x))` for every colour matrix `M`;
3. `tauNc_eq`: `q² τ_n(x) = τ_p(x)`.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Nuclear.ColourTensorNucleonBlind Matrix
open scoped Kronecker

/-- **`prop:colour-factor-nucleon-blind`, items 1–3.** -/
theorem colour_factor_nucleon_blind {R : Type*} [Field R] {m : Type*} [Fintype m]
    [DecidableEq m] (C : Fin 4 → Matrix m m R) (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (x : FreeAlgebra R (Fin 4)) :
    Pc q * rhoAc C q x = rhoBc C q x * Pc q ∧
    (∀ M : Matrix m m R, trace ((M ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R)) * rhoBc C q x) =
      trace ((M ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R)) * rhoAc C q x)) ∧
    (∀ Kc : Matrix m m R, q ^ 2 * tauNc C Kc q x = tauPc C Kc q x) :=
  ⟨intertwine_rhoc C q (isUnit_iff_ne_zero.mpr hq) x,
    fun M => trace_colour_insert_eq C M q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2) x,
    fun Kc => tauNc_eq C Kc q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2) x⟩

end QOU.Confinement
