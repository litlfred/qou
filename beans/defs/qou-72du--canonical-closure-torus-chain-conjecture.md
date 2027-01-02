---
# qou-72du
$schema: bean/1.0.0
title: 'Close conj:canonical-closure-torus-chain: formalise the chain form and verify the birman1974 / milnor1950 locators'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - conjecture
    - mass-theory
    - knot-theory
created_at: 2026-12-11T21:00:00Z
updated_at: 2027-01-02T12:25:57Z
parent: qou-pcit
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rules 1 and 4). prop:canonical-closure-torus-chain is now conj:canonical-closure-torus-chain; its Lean-proved part (unimodular Seifert form, continuant of T(2,2g+1)) is prop:torus-knot-seifert-alexander (Lean torus_knot_seifert_alexander). Open: (i) the chain form and exponent table of the resolved canonical word, argued block by block and checked for A <= 12 by probe, not formalised; (ii) the shared-strand connected-sum fact (prop:closed-braid-connected-sum, provedIn birman1974 'Ch. 2') and Milnor's total-curvature theorem for links (prop:milnor-total-curvature-bridge, provedIn milnor1950 '3-4, Thm 3.3 and Cor.'): neither locator could be checked against the source in two drain rounds, and Milnor 1950 treats knots, so the link version needs its own source; (iii) the expansion det(V - X V^T) = D_m identifying the continuant with the Alexander polynomial.

## Done when

Precise checked locators (or a replacement source) for the two topological inputs, including the link case of Milnor's theorem; a Lean statement of the chain form on a formal canonical word; then restore the proposition.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

2026-12-14 (issue #14291, owner card "Live Borromean word (Rec.)", thread "Prove the torus chain conjecture"): the chain form of item (i) holds only for the grouped intra ordering superseded on 2026-09-05; on the live word it is false. The block is restated on the live word as a connected sum of A three-bridge hyperbolic nucleon links (proton L9n10 / L9a21, neutron L11a252 / L11n202, by branch). Item (i) is now done in the restated form: mu = A+1 is proved in Lean (`QOU.MassTheory.CanonicalNuclearWordComponents`, prop:canonical-nuclear-word-components). Item (iii) no longer applies (no (2,odd) torus-knot component). Still open: (ii) the birman1974 locator; a checked source for bridge-number additivity of links (Schubert 1954 is for knots; candidate Doll, Math. Ann. 294 (1992)); Milnor's theorem for links; (iv) the SnapPy identifications of the nucleon links and their non-two-bridge status (`torus_chain_live_word_probe.py`). Follow-up: rem:torus-chain-pages-on-bring, rem:frenet-framing-is-not-an-invariant and rem:canonical-trace-factorises-over-chain still interpret the old torus-knot statement.



## 2026-12-27 09:30Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations': formalise the chain form for every A, and the connected-sum fact.



## 2026-12-27: chain and meridian count proved; bridge number still open

Branch wip/torus-chain, head f2c81c37d49ae9811d1089dadeddb12672a043c7, bundle /mnt/project-files/nucleon-chain/branch.bundle. Waits for the owner's card.

- The torus-chain form and its exponent table (item 1 as handed over) fail at A = 1 on the live word: the generators of a block interleave (blockGens_interleaves). They held for the superseded grouped word only.
- Proved instead, for every A, both branches, every flavour sequence: the closure is the iterated connected sum of its A nucleon links (QOU.MassTheory.NucleonChain.isChain).
- Proved: the group of the complement needs exactly 2A+1 meridians on the sigma branch (every flavour sequence) and on the inverse branch for neutrons only (meridians, canonical_closure_chain). General part over any nontrivial commutative ring with 2 invertible: MathlibExt/MeridianCount.lean.
- Item 2 (shared strand) was already proved for links in space (qou-yhwl). Milnor's theorem is also proved for links (milnor_bridge_three). No separate source is needed for links.
- Open, so conj:canonical-closure-torus-chain stays: b(L) meridians generate the group of a smooth link; b(L1 # L2) <= b(L1) + b(L2) - 1; polygonal closure isotopic to a smooth link; protons on the inverse branch (no three independent reflections found over F_p, p <= 23, or F_4, 8, 9, 16, 25, 27); SnapPy identifications (left out).
- Found on the way, not changed: rem torus-chain-pages-on-bring says that every knotted component of the conjectured chain is a (2,2g+1) torus knot, and canonical-trace-factorises-over-chain writes the word as a product of one polynomial per generator. Both describe the superseded grouped word.



## 2026-12-27 11:03Z
The owner approved it; it is litlfred/qou#20561 (nucleon chain), with the merge manager.



## 2026-12-27 16:02Z: litlfred/qou#20561 merged (40e9b7ecc2)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.

## 2027-01-01 ~04:45Z (mass-tower worker)
All four nucleon-block closures have bridge number 3. L9n10 and L11n202 are non-alternating, so not 2-bridge. L9a21 and L11a252 are not 2-bridge by exact bracket and Goeritz-form comparison with every S(p,q), p = 50 and p = 124. Audit: docs/audits/2027-01-01-nucleon-links-bridge-number.md (PR #22390). Promotion of the conjecture awaits an owner card, so this bean stays open.

2027-01-01T13:45Z (mass-tower worker): literature check for bridge additivity of LINKS under connected sum (arXiv reachable via export.arxiv.org; springer blocked).
- Schultens, arXiv math/0111032 (MPCPS 135, 2003): knots only (title and abstract).
- Doll, Math. Ann. 294 (1992): a higher-genus bridge number; Taylor–Tomova (arXiv 1606.03408, §1) state it is NOT additive under connected sum. Not usable.
- Taylor–Tomova 1606.03408: net extent is additive for knots, links, graphs, but only netext_{-2}(S^3,K) <= b(K)-1 is stated; no equality for links. Not usable as is.
- Blair, arXiv 0712.1625: ABSTRACT says "Schubert proved that, given a composite LINK ... beta(K)=beta(K1)+beta(K2)-1"; its INTRO restates it for knots. Secondary and internally inconsistent; not citable for links without reading Schubert 1954 itself.
Verdict: no published link statement verified. canonical-closure-torus-chain stays B. Next: meridional-rank route.

2027-01-01T13:55Z (mass-tower worker): meridional-rank route, double-cover part. rank H_1(Sigma_2(L)) <= b(L) - 1 and H_1 of the double cover is additive under connected sum, so non-cyclic pieces would give b >= 2A+1. Measured (computations/probes/bridge/ on PR #22390): the Goeritz Smith forms are [1,1,1,50] for L9a21 and [1,1,1,124] for L11a252, so both are CYCLIC. This route gives only b >= A+1 (scope-(a) negative for this invariant alone). Higher covers and quandle colorings are untried.

2027-01-01T15:00Z (mass-tower worker): cyclic-branched-cover route, PR #22390 commit d848f63056 (computations/probes/bridge/nucleon_links_cyclic_cover_rank.py, validated on trefoil/4_1/Hopf/T(2,4) and 30/30 resultant checks). For n<=6, p<=13, no piece reaches the 3-bridge cap 2(n-1); best dim/(n-1) = 1 for all four pieces. Proved without additivity (Birman–Hilden genus bound + Sigma_n of a connected sum): b(L) >= A+1 for any connected sum of A nucleon pieces (dim_F7 H_1(Sigma_3) = 2 each). Gap A+1 <= b <= 2A+1 remains; canonical-closure-torus-chain stays B. Caveat: Birman–Hilden 1975 not in library/references.

## 2027-01-02T12:25Z
litlfred/qou#22824 merged 2027-01-02 11:57Z (owner card tap 2027-01-02 10:11:57Z, "Yes, apply all the verdicts"; reasons in docs/audits/2027-01-02-archimedean-mass-conjectures.md). The conjecture is now prop:canonical-closure-torus-chain, for both branches, by the double branched cover and Grushko's theorem. The Lean work that is left is qou-gk72. Thread "Settle the Archimedean mass conjectures".
