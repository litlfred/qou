import QOU.InformationTheory.QGeometricLanglands


/-!
# QOU.QOper

q-Oper: q-flat connection with transverse Borel reduction.
For SU_{q⁻¹}(2), equivalent to q-Sturm–Liouville operator ∂_q² + t(z).

Co-located sibling for content block `def:q-oper`.
Full formalization: `QOU/QGeometricLanglands.lean`
-/

namespace QOU

/-- Re-export of `QOU.QGeometricLanglands.QOper`, the library structure for
    content block `def:q-oper`. (This sibling was `def QOper := trivial` until
    issue #11011, which shadowed the real structure.) -/
abbrev QOper := @QOU.QGeometricLanglands.QOper

end QOU
