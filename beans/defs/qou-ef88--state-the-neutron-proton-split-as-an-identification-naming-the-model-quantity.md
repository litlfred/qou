---
# qou-ef88
$schema: bean/1.0.0
title: 'State "the neutron-proton split is strong term + EM self-energy + recoil" as an identification that names the model quantity in Lean'
status: in-progress
type: task
priority: normal
tags:
    - accuracy
    - identification
    - neutron-proton
    - unstaffed
parent: qou-efd4
related: [qou-ef87, qou-y4ay]
created_at: 2027-01-01T03:40:00Z
updated_at: 2027-01-01T05:05:00Z
---

Split out of qou-y4ay (Cottingham half) on the swarm manager's instruction, 2027-01-01.

**Why.** The two classes cited for the Pathway A1 rows, `CottinghamTypeBNucleonSplitClass` (`QOU/EightfoldWay/DiquarkQuadrupoleIsobaricIdentity.lean:273`) and `CottinghamInelasticBreitDarwinSplitClass` (`CottinghamInelasticAndBreitDarwin.lean:200`), only define symbols by one another; the electromagnetic terms are free parameters, and the file builds an instance over the rationals with arbitrary values. So nothing in Lean says that the model's neutron-proton split is this sum.

**Task.** Write the reading as an identification block (`ident:`) whose Lean statement names the model's own quantity for the split (not a free variable) and equates it with: the Type-B (3,1) character term, plus an electromagnetic term given by a stated expression, plus the recoil factor. The electromagnetic expression is the imported Cottingham / Walker–Loud formula until qou-ef87 settles the anchor; say so in the block.

**Done when.** The block exists with non-vacuous Lean; `conj:cottingham-np-split` no longer cites a class with free electromagnetic terms as its Lean; the accuracy rows cite the identification. Draft page wording: `docs/audits/2027-01-01-hypothesis-classes-cited-on-accuracy-page.md` section 4 (PR #22376).

**Rules.** This is a paper and Lean change: owner's approval before any PR is merged. No new fitted or selected quantity. Do not add an instance with chosen numbers.

Filed by the scorecard-audit session (session_01EucfRoPjLK5N2ghvXT4GRo).

- 2027-01-01 18:3xZ: claimed by the dtg4 thread ("Derive generations, chirality and mixing") to sort under the one-rule ruling of 2027-01-01; owner card pending.
