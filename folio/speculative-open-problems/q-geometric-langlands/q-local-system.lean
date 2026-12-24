import QOU.QLanglands.QDifferenceConnection

/-!
# q-Local system (def:q-local-system)

A rank-n q-local system is a matrix `A ∈ GL_n(𝒪)`; gauge transformations act by
`g • A = σ_q(g) A g⁻¹`. The library file `QOU/QLanglands/QDifferenceConnection.lean`
proves this is a group action for any group with an endomorphism σ; this sibling
restates the two action laws.
-/

namespace QOU.QLanglands.QLocalSystem

variable {G : Type*} [Group G] (σ : G →* G)

theorem gauge_one_law (A : G) : gauge σ 1 A = A := gauge_one σ A

theorem gauge_mul_law (g h A : G) :
    gauge σ (g * h) A = gauge σ g (gauge σ h A) := gauge_mul σ g h A

end QOU.QLanglands.QLocalSystem
