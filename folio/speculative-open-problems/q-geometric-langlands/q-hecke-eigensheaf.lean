import QOU.InformationTheory.QGeometricLanglands


/-!
# QOU.QHeckeEigensheaf

q-Hecke eigensheaf: eigenvalue under q-Hecke operators, with
tensor compatibility and factorisation.

Co-located sibling for content block `def:q-hecke-eigensheaf`.
Full formalization: `QOU/QGeometricLanglands.lean`
-/

namespace QOU

/-- Re-export of `QOU.QGeometricLanglands.QHeckeEigensheaf`, the library structure for
    content block `def:q-hecke-eigensheaf`. (This sibling was `def QHeckeEigensheaf := trivial` until
    issue #11011, which shadowed the real structure.) -/
abbrev QHeckeEigensheaf := @QOU.QGeometricLanglands.QHeckeEigensheaf

end QOU
