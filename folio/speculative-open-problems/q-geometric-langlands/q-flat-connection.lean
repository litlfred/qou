import QOU.InformationTheory.QGeometricLanglands


/-!
# QOU.QFlatConnection

q-Flat connection: ∇_q² = (q−1)·F_q where F_q = HKR⁻¹(κ₀).

Co-located sibling for content block `def:q-flat-connection`.
Full formalization: `QOU/QGeometricLanglands.lean`
-/

namespace QOU

/-- Re-export of `QOU.QGeometricLanglands.QFlatConnection`, the library structure for
    content block `def:q-flat-connection`. (This sibling was `def QFlatConnection := trivial` until
    issue #11011, which shadowed the real structure.) -/
abbrev QFlatConnection := @QOU.QGeometricLanglands.QFlatConnection

end QOU
