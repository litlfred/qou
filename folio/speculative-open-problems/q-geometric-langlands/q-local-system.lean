import QOU.InformationTheory.QGeometricLanglands


/-!
# QOU.QLocalSystem

q-Local system: a functor from the fundamental groupoid Π₁(X) to
Rep(G_q) with q-monodromy condition.

Co-located sibling for content block `def:q-local-system`.
Full formalization: `QOU/QGeometricLanglands.lean`
-/

namespace QOU

/-- Re-export of `QOU.QGeometricLanglands.QLocalSystem`, the library structure for
    content block `def:q-local-system`. (This sibling was `def QLocalSystem := trivial` until
    issue #11011, which shadowed the real structure.) -/
abbrev QLocalSystem := @QOU.QGeometricLanglands.QLocalSystem

end QOU
