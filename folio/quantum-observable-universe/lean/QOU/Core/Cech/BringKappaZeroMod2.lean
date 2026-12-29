import QOU.Core.Cech.BringTriSurface

/-!
# The degree-χ class on Bring's surface: nonzero over `ℤ`, zero over `ℤ/2`

The bean qou-lx8f question. The brane-tower lifting obstruction `κ₀` on Bring's surface is
written in the corpus with coefficients `ℤ` (the Euler class, degree `χ = −6`) and with
coefficients `ℤ/2` (the centre of `SU_q(2)`). This file makes the two readings precise on
the 24-vertex, 60-triangle triangulation `Bring.bring`. It does this with Čech
cohomology of the nerve, not with integer arithmetic.

`TriSurface.deg` is an isomorphism from the nerve's `H²` onto the coefficient group, natural
in that group (`deg_cob`, `exists_cob_of_deg_eq_zero`, `deg_Vg`, `deg_map`). With
`not_cob_of_deg_ne_zero` and `mod2_cob_of_deg_even` from that file:

* `Bring.euler_class_int_ne_zero`, `Bring.euler_class_mod2_eq_zero`: on `bring`, the integer
  class of degree `24 − 90 + 60 = −6` is nonzero, and its mod-2 reduction is zero.

So "the obstruction persists" is true with band `ℤ`, and "the obstruction vanishes" is true
with band `ℤ/2`, of one and the same class. Which band the tower carries is a definition the
corpus does not yet make. This file does not choose it.

No `sorry`, no axiom, no empirical input.

-- Ref: [leitner2026] lifting-and-descent, route R3 on Bring's surface (beans qou-lx8f, qou-mlo7)
-/

set_option autoImplicit false

namespace CentralExtension.Cech

open NerveNormalize (IsCocycle)

local notation "NC" => NerveNormalize.cob

namespace Bring

open TriSurface

/-- The integer class of degree `χ(bring) = 24 − 90 + 60 = −6`. -/
noncomputable def eulerClass : Fin 24 → Fin 24 → Fin 24 → ℤ := bring.Vg ((24 : ℤ) - 90 + 60)

theorem eulerClass_cocycle : IsCocycle bring.Q eulerClass := bring.Vg_cocycle _

/-- Its degree is the face sum of the integer Chern values, i.e. the discrete Gauss–Bonnet
total `Σ_f faceChernInt f`. -/
theorem deg_eulerClass : bring.deg eulerClass = ∑ f : Fin 60, bring.faceChernInt f := by
  rw [eulerClass, bring.deg_Vg, bring_sum_faceChernInt]

/-- **Band `ℤ`: the class is nonzero.** -/
theorem euler_class_int_ne_zero :
    ¬ ∃ w : Fin 24 → Fin 24 → ℤ, ∀ a b c, bring.Q {a, b, c} → eulerClass a b c = NC w a b c :=
  not_cob_of_deg_ne_zero (by rw [eulerClass, bring.deg_Vg]; norm_num)

/-- **Band `ℤ/2`: the reduction is zero.** -/
theorem euler_class_mod2_eq_zero :
    ∃ w : Fin 24 → Fin 24 → ZMod 2, ∀ a b c, bring.Q {a, b, c} →
      ((eulerClass a b c : ℤ) : ZMod 2) = NC w a b c :=
  mod2_cob_of_deg_even eulerClass_cocycle ⟨-3, by rw [eulerClass, bring.deg_Vg]; norm_num⟩

end Bring

end CentralExtension.Cech

