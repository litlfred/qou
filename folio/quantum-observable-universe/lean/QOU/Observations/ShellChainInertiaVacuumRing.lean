import QOU.Observations.ShellChainInertiaU
import MathlibExt.PivotalDuality
import Mathlib.CategoryTheory.Monoidal.Preadditive

/-!
# Shell and chain inertia over the vacuum ring `End (𝟙_ C)`

The vacuum ring of a preadditive monoidal category with additive tensor is a commutative ring
(`MathlibExt.endUnitCommRing`, stage `T2`). Every ring-first statement of `ShellChainInertiaU`
therefore holds for scalars that are closed diagrams: take `u : 𝟙_ C ⟶ 𝟙_ C` with an inverse `ui`.
No square root, no field, no ordering.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace QOU.Observations.ShellChainInertiaVacuumRing

variable {C : Type*} [Category C] [MonoidalCategory C] [Preadditive C] [MonoidalPreadditive C]

/-- Chain mass is `u` times shell inertia for closed-diagram scalars. -/
theorem chain_eq_u_mul_shell (u ui : End (𝟙_ C)) (h : u * ui = 1) :
    QOU.Observations.ShellChainInertiaU.chain u ui
      = u * QOU.Observations.ShellChainInertiaU.shell u ui :=
  QOU.Observations.ShellChainInertiaU.chain_eq_u_mul_shell u ui h

theorem additive_ratio (n u ui : End (𝟙_ C)) (h : u * ui = 1) :
    n * QOU.Observations.ShellChainInertiaU.chain u ui
      = u * (n * QOU.Observations.ShellChainInertiaU.shell u ui) :=
  QOU.Observations.ShellChainInertiaU.additive_ratio n u ui h

theorem series_ratio (ni u ui : End (𝟙_ C)) (h : u * ui = 1) :
    ni * QOU.Observations.ShellChainInertiaU.chain u ui
      = u * (ni * QOU.Observations.ShellChainInertiaU.shell u ui) :=
  QOU.Observations.ShellChainInertiaU.series_ratio ni u ui h

end QOU.Observations.ShellChainInertiaVacuumRing
