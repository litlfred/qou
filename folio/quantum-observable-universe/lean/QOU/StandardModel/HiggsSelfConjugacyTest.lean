/-
# A test that tells `4₁` from `T(2,8)`: self-conjugacy against the component count

Beans `qou-pgzo`, `qou-ukqh` (front `8f-ew`, sibling S4, 2026-12-04). Carl's tap of 2026-12-04 keeps
both Higgs readings open: `4₁` (field / mass mechanism) and `T(2,8)` (boson). Audit:
`docs/audits/2026-12-04-electroweak-gap-map.md` §7.

Two structural tests, both read on three-strand words with the linking sum `linkSum = 2·lk` of
`RingMassLinkingThreeStrand` and the antiparticle map `mirror` (`def:antiparticle`: reverse every
crossing).

1. **Self-conjugacy.** The Higgs boson is neutral and is its own antiparticle (as are `Z` and `γ`).
   If a word is its own antiparticle up to isotopy of the oriented closure, every closure
   invariant takes the same value on `w` and `mirror w`. The mirror negates `linkSum`
   (`LeptonNumberBraidLevel.linkSum_mirror`), so a self-conjugate word has `linkSum = 0`
   (`selfConjugate_linkSum_zero`). `T(2,8)` (`σ₀⁸σ₁`, `linkSum = 8`) and `T(2,6)` (`linkSum = 6`)
   fail; `4₁` (`(σ₀σ₁⁻¹)²`, `linkSum = 0`) passes this necessary condition, and `4₁` is amphichiral
   (Rolfsen, Appendix C).
2. **Component count.** `prop:fermion-boson-knot-link` reads statistics from the component count
   in the `T(2,n)` family: one component is a fermion, two a boson. Extended to any carrier, `4₁`
   (one component) reads as a fermion and `T(2,8)` (two components) as a boson
   (`higgs_component_counts`).

So the two tests point in opposite directions: no candidate on the table passes both
(`no_torus_or_fig8_passes_both`). A boson word that passes both needs two components and
`lk = 0`. That is a necessary condition for a third candidate, not a proposal. The physics premise
used is qualitative (the Higgs boson is self-conjugate and a boson); no measured value enters.

-- Ref: [rolfsen] D. Rolfsen, Knots and Links (1976), §5.D (linking number), Appendix C
--   (`4₁` amphichiral).
-- Ref: [birman1974] J. S. Birman, Braids, Links, and Mapping Class Groups (1974), Thm 2.3.
-/
import QOU.StandardModel.LeptonNumberBraidLevel

namespace QOU.StandardModel.HiggsSelfConjugacyTest

open QOU.Observations.RingMassLinkingThreeStrand
open QOU.StandardModel.LeptonNumberBraidLevel

/-- **A self-conjugate word has linking sum `0`.** The hypothesis is what self-conjugacy gives for
the closure invariant `linkSum`. -/
theorem selfConjugate_linkSum_zero (w : List Letter) (h : linkSum (mirror w) = linkSum w) :
    linkSum w = 0 := by
  rw [linkSum_mirror] at h; omega

/-- `T(2,8)` as the three-strand word `σ₀⁸σ₁`: two components, `linkSum = 8`. -/
def higgsT28 : List Letter := [s1, s1, s1, s1, s1, s1, s1, s1, s2]

/-- `T(2,6)` as `σ₀⁶σ₁` (the `Z` word of the torus-link triplet). -/
def zT26 : List Letter := [s1, s1, s1, s1, s1, s1, s2]

/-- `4₁` as `(σ₀σ₁⁻¹)²`. -/
def fig8 : List Letter := [s1, s2i, s1, s2i]

theorem higgs_linkSums :
    linkSum higgsT28 = 8 ∧ linkSum zT26 = 6 ∧ linkSum fig8 = 0 := by
  decide

/-- **`T(2,8)` and `T(2,6)` are not self-conjugate.** -/
theorem t28_t26_not_selfConjugate :
    linkSum (mirror higgsT28) ≠ linkSum higgsT28 ∧ linkSum (mirror zT26) ≠ linkSum zT26 := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have := selfConjugate_linkSum_zero _ h; rw [higgs_linkSums.1] at this; omega
  · have := selfConjugate_linkSum_zero _ h; rw [higgs_linkSums.2.1] at this; omega

/-- `4₁` passes the linking test. -/
theorem fig8_selfConjugate_linkSum : linkSum (mirror fig8) = linkSum fig8 := by
  rw [linkSum_mirror, higgs_linkSums.2.2]; rfl

/-- Component counts: `T(2,8)` and `T(2,6)` have two, `4₁` has one. -/
theorem higgs_component_counts :
    S3.comps (perm higgsT28) = 2 ∧ S3.comps (perm zT26) = 2 ∧ S3.comps (perm fig8) = 1 := by
  decide

/-- **Neither candidate passes both tests.** Passing means: two components (boson by the
component rule) and linking sum `0` (necessary for self-conjugacy). -/
theorem no_torus_or_fig8_passes_both :
    ¬ (S3.comps (perm higgsT28) = 2 ∧ linkSum higgsT28 = 0) ∧
    ¬ (S3.comps (perm fig8) = 2 ∧ linkSum fig8 = 0) := by
  decide

end QOU.StandardModel.HiggsSelfConjugacyTest
