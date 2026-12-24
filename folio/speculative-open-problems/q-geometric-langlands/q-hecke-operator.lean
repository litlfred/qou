import QOU.InformationTheory.QGeometricLanglands


/-!
# QOU.QHeckeOperator

q-Hecke operator: integral transform on D_q-mod(Bun_{G_q})
satisfying (T − q)(T + q⁻¹) = 0.

Co-located sibling for content block `def:q-hecke-operator`.
Full formalization: `QOU/QGeometricLanglands.lean`
-/

namespace QOU

/-- Re-export of `QOU.QGeometricLanglands.QHeckeOperator`, the library structure for
    content block `def:q-hecke-operator`. (This sibling was `def QHeckeOperator := trivial` until
    issue #11011, which shadowed the real structure.) -/
abbrev QHeckeOperator := @QOU.QGeometricLanglands.QHeckeOperator

end QOU
