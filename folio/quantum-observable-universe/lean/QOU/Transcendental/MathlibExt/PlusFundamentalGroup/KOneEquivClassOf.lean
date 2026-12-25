import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.ClassOfSurjective

/-!
# PlusFundamentalGroup: `kOneEquiv_classOf`

* `kOneEquiv`: **Quillen's `K₁(R) = π₁(BGL(R)⁺)` is `GL(R) ⧸ E(R)`**, for every ring `R`.
* `kOneEquiv_classOf`

Archimedean step: T3 `kOneEquiv_classOf`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace KTheory

/-- **Quillen's `K₁(R) = π₁(BGL(R)⁺)` is `GL(R) ⧸ E(R)`**, for every ring `R`. -/
noncomputable def kOneEquiv (R : Type u) [Ring R] : KGroupSucc R 0 ≃* KOne R :=
  (plusSpace.piOneEquiv (stableGL R)).trans
    (QuotientGroup.quotientMulEquivOfEq (range_proj_stableGL R))

theorem kOneEquiv_classOf {R : Type u} [Ring R] (g : stableGL R) :
    kOneEquiv R (plusSpace.classOf g) = kOneMk g :=
  congrArg (QuotientGroup.quotientMulEquivOfEq (range_proj_stableGL R)) (plusSpace.piOneEquiv_classOf g)

end KTheory
