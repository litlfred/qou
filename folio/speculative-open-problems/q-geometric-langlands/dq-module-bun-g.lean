import QOU.QGeometricLanglands.DqModule

/-!
# QOU.DqModuleBunG

`D_q`-modules on a category with a central loop: functors to an `R`-linear category, for example the
`R`-modules, on which the loop acts as multiplication by `q`. For the exit paths of the complement of the zero section of a line bundle on
`Bun_G` these are the sheaves with monodromy `q` along the fibres.

Co-located sibling for content block `def:dq-module-bun-g`.
Library file: `QOU/QGeometricLanglands/DqModule.lean`
-/

namespace QOU

/-- The category of `D_q`-modules, `QOU.QGeometricLanglands.DqModule.DqMod`. -/
abbrev DqModuleBunG := @QOU.QGeometricLanglands.DqModule.DqMod

end QOU
