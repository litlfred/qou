import QOU.Transcendental.MathlibExt.CechChernClassReal.PostcompApply

/-!
# `CechChernClassReal`, step 2 of 13: `toAdd_intToReal`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 toAdd_intToReal
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension

/-! ### The exponential sequence `ℤ → ℝ → U(1)` -/

namespace Cech

/-- `k ↦ 2πk`, written multiplicatively. -/
noncomputable def intToReal : Multiplicative ℤ →* Multiplicative ℝ :=
  AddMonoidHom.toMultiplicative ((AddMonoidHom.mulRight (2 * Real.pi)).comp (Int.castAddHom ℝ))

theorem toAdd_intToReal (k : Multiplicative ℤ) :
    Multiplicative.toAdd (intToReal k) = ((Multiplicative.toAdd k : ℤ) : ℝ) * (2 * Real.pi) := rfl

end Cech
end CentralExtension
