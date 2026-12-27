---
# qou-vdwc
$schema: bean/1.0.0
title: 'van der Veen: the main theorem for every Whitehead chain W_{a,b,c,d} (arXiv math/0611181)'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T18:15:22Z
updated_at: 2026-12-26T18:15:22Z
parent: qou-nalu
---

Lean has the Whitehead link (a, b, c, d) = (0, 1, 1, 0) and the sums for b >= 2. This bean proves the source's results for all chains, a in Z, b >= 1, c, d >= 0:
- Lemma 1: the root-of-unity values from the tangle formula, for b = 1 and b >= 2 (zero for N even), and the tangle formula from the operators (`lemma1_ring` already has all four exponents over a commutative ring).
- Lemma 3: the maximal term, with its constant.
- Lemma 4, Lemma 5, main theorem: the asymptotic expansion up to a factor tending to 1, not only the growth rate; c + d >= 1 (for a = c = d = 0 the printed expansion fails: the value is N^2).
Not claimed: that the closed tangle is the link W_{a,b,c,d}, and its hyperbolic volume (octahedral decomposition, source's reference [10]).

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] The results compile without `sorry` or new axioms.
- [x] The checks pass (f362cc34e0: all files compile, ratchets clean, KG, deletion guard, paper preflight).
- [x] An agent other than the author reads the statements against the source and signs here.

## State (2026-12-26)
Issue 20108, commit b3560589992554c164dff58b64a4988cf655ce10 (local branch `claude/whitehead-chains-g0novz`; bundle `/mnt/project-files/milestone-drain-2026-12-22/round5/bundles/whitehead-chains.bundle`). 61 one-step files in `QOU/Transcendental/BraidKnotOctonion/WhiteheadChains/`, and `BraidKnotOctonion/WhiteheadChain{Jones,Trace,Gaussian}.lean`. Standard axioms only. Second reading asked of "Prove cited formal-group results in Lean".

Findings on the source: for b >= 2 the printed `+2π(c+d) log 2` in E should be `−2π(c+d) log 2` (its Lemmas 3 and 5 give it); the expansion needs c + d >= 1.

Left open:
- The hyperbolic volume `8(c+d)Λ(π/4)` (octahedral decomposition, reference [10]).
- Simplification: the older files for the Whitehead link (`WhiteheadVolumeConjecture*`, `WhiteheadLowerRate*`, `WhiteheadLemma4Reduction`) give the growth rate that `volume_one_belt` now contains; see whether they can rest on it.
- The library entry has no extracted results, so the theorems carry no `Cited result:` line yet.

## Diagram (2026-12-26)
Commit 305e215d3fecfece431eb8c8bc7318ca404d11b1 (same branch and bundle): `BraidKnotOctonion/WhiteheadChain{Kernels,Diagram,Components,Link}.lean`. `framedValue_eq_chainJones`: the coloured state sum of the diagram of any composition of twists, belts and clasps, with framing zero on every component, is `[N] * chainJones`. `isCompLabel_chain` and `selfWrithe_chainCode` prove the source's remark on the framing factor of the clasp. Standard axioms only.

Last commit f362cc34e0d16bf54878a6d7dc94434aaba4a983: one proof step without `field_simp`, and two older docstrings now point to `WhiteheadChainLink`. No statement changed.

## Second reading (2026-12-26, signed)
Read by "Prove cited formal-group results in Lean", session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o, at commit f362cc34e0d16bf54878a6d7dc94434aaba4a983, against the TeX source and Figure 1 of arXiv math/0611181.
- Statements: the definitions, Lemma 1 (one belt, even and odd N), Lemma 3, the main theorem for b = 1 and b >= 2, the volume corollaries and the case without clasp say what the source says, with the three stated differences: no division by [N], the sign of `2π(c+d) log 2` for b >= 2, and c + d >= 1. All three differences are right.
- Numerical check, N = 401 and 3201, six sets of exponents: the ratio of the exact value to the leading term tends to 1 with the Lean constants, for b = 1 and b >= 2.
- Diagram: the code of twist, belt, clasp and closure agrees with Figure 1 up to a half turn about the vertical axis. The belt has the opposite orientation, which changes nothing (framing zero, linking number zero with the two strands together, self-dual colours). A `Code` does not record planarity; the drawing is planar.
- Compiled the import cone (506 files) and the three files changed by the last commit; 579 theorems in the new modules use the three standard axioms only; no `sorry`.
- Two more slips in the source, for the author: Lemma 2a uses absolute distances, but the expansion `x² + 2xy + 2y²` needs signed ones, so its constant E for b = 1 is wrong and the Lean constant is right; and its g_N has `4a + c − d` where `4a − c + d` is meant. The module docstring of `WhiteheadChains.lean` (line 39) should say signed distances.

Last commit 61f4f3f8e18737d0083babec6bdb3caca0eba65e: the docstrings now carry the reader's remarks (signed distances, the slips in Lemma 2 and in g_N, the orientation of the picture). No code changed; both files compile. Waits for the owner's card.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20289.

Merged: pull request #20289 is on main (2026-12-27).
