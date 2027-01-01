---
# f3lk
$schema: bean/1.0.0
title: 'Lean: the witness of prop:hadron-exists (closure of sigma_1^{-2}) is non-split'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - hadron
    - fix22-2026-12-26
created_at: 2026-12-26T12:00:00Z
updated_at: 2026-12-27T12:09:22Z
---

Tracks the Lean formalisation of rem:hadron-exists-non-split
(folio/quantum-observable-universe/knots-particles-confinement/hadron-exists-non-split.md).

The re-review of 2026-12-26 (r3) failed prop:hadron-exists on the sentence
"The two constituents have linking number -1, so the link is non-split": neither the
narrative proof nor QOU.HadronExists.hadron_exists_stable proves it. Fix f3
(branch claude/fix22-f3-2026-12-26) moved the sentence to the remark (owner standing
rule 2026-12-11, case 3) with the classical argument.

To formalise:
1. the linking number of the closure of sigma_1^{-2} is -1 (the combinatorial count
   QOU.LinkCarrier.linking of the braid closure gives -2 over ordered pairs; this part is small);
2. a split PL link (MathlibExt SplitSphere.Split of linkInSphere) has linking number 0, and the
   combinatorial braid count agrees with the geometric linking number of closureLink
   (the substantial part);
3. hence the closure is not split, and hopfHadron is a hadron in the sense of def:hadron.
Once done, the non-split clause can return to the statement of prop:hadron-exists.

## 2026-12-26 update (Carl tapped "Accept, but prove non-split first")
Non-splitness is now proved in Lean on branch claude/fix22-nonsplit-2026-12-26 (merged into PR #19921):
`lean/BraidKnotOctonion/Topology/PL/ClosureLinkingNumber.lean` defines `IsSplitLink` (Δ-equivalent to a
plane-separated link), proves `not_isSplitLink_of_linkNumL_ne_zero`, and computes lk = −1 for the closures of
σ₁⁻² (B₂) and σ₁⁻³σ₂⁻²σ₃⁻³ (B₄) by `decide +kernel`. `hadron_exists_stable` carries it; the full
crossing-stable-hadron statement is restored and the remark retired to fsh-guts.

Still open (narrative only, cited):
1. Plane form ⇔ sphere form of "split": PL Alexander theorem (alexander1924) + PL isotopy = Δ-moves (reidemeister1932).
2. The components of the B₄ closure have the knot type of the left trefoil.

## 2026-12-26 21:35Z — claimed by the knot-theory Lean layer thread

Working item 2 first (each component of the B4 hadron closure is Δ-equivalent to the closure of σ₁⁻³ on two strands, the left trefoil), with the GenBraid isotopy tools. Item 1 (sphere form of split) needs the 3-dimensional PL Schönflies theorem (alexander1924) and PL isotopy ⇒ Δ (the converse of DeltaEquiv.plAmbientIsotopic, #8902, claimed under qou-bxeb); assessed after item 2.



## 2026-12-26 21:35Z claimed
Claimed by 'Build knot-theory Lean layer'.

## 2026-12-26: item 2 done in PR #20229
Each component of the hadron closure is proved Δ-equivalent to the left trefoil (`GeomBraid.closureLink_hadronWord_comp_trefoil`), and the prf:hadron-exists narrative now matches it. Item 1 (the sphere form of "split", which needs 3D PL Schönflies and PL isotopy ⇒ Δ) is still open.



## 2026-12-27 10:52Z both items proved
The knot-layer thread reports both items proved. The text change waits on the owner's card for litlfred/qou#20229.

## 2026-12-27: completed
PR #20229 merged: both items are proved (trefoil components; the sphere form of "split" via TriSphere.isSplitLink, #20463), and prf:hadron-exists no longer cites either.



## 2026-12-27 12:09Z
qou-xwim (3D PL Schönflies) is closed and signed off. Item 1's dependency is met.
