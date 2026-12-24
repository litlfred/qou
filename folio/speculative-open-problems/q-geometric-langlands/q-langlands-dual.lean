import QOU.InformationTheory.QGeometricLanglands


/-!
# QOU.QLanglandsDual

q-Langlands dual group: Ǧ_q = G_{q⁻¹}^∨, substrate inversion
q ↦ q⁻¹ composed with root system duality.

Co-located sibling for content block `def:q-langlands-dual`.
Full formalization: `QOU/QGeometricLanglands.lean`
-/

namespace QOU

/-- Re-export of `QOU.QGeometricLanglands.QLanglandsDual`, the library structure for
    content block `def:q-langlands-dual`. (This sibling was `def QLanglandsDual := trivial` until
    issue #11011, which shadowed the real structure.) -/
abbrev QLanglandsDual := @QOU.QGeometricLanglands.QLanglandsDual

end QOU
