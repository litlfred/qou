---
# qou-qbd8
$schema: bean/1.0.0
title: 'Sweep: which other corpus claims rest on cited-but-unchecked literature assertions?'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T09:35:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-mbg3
targets:
    - 'conj:dilog-pentagon-is-associator'
---

Follow-on from `qou-qbp5` / `qou-qbc7`. The C1 mis-citation was not a computation
error -- every number was right -- it was a **reading** error about what a cited
theorem says, and it survived months and drove a work plan.

**Question:** where else does a corpus claim rest on a paraphrase of an external
theorem whose hypotheses were never written down?

**Method (cheap, do not over-engineer):**
1. Grep audits/content for citation keys with strong structural verbs near them
   ("=>", "hence", "therefore", "so the level is", "which gives").
2. For each, ask the two questions that would have caught this one:
   - Does the cited statement carry a HYPOTHESIS the corpus quietly drops?
     (here: "integral slopes")
   - Is a defined SYMBOL being read with a different meaning than the source's?
     (here: `d` = slope difference, read as denominator)
3. Rank by how much downstream work each supports. Only chase the top few.

**Deliverable:** a short table of at-risk citations with a verdict each
(checked-OK / hypothesis-dropped / symbol-misread / unable-to-check-no-source).
"Unable to check because the PDF is not in library/" is a legitimate and useful
verdict -- record it rather than guessing.

**Note.** Several sources ARE local (`library/` has 0903.0853v3, 2410.20973v1,
Equations_aux_q-differences, and many more) and this sandbox has no pdftotext,
but text extracts fine straight from the FlateDecode streams -- see the method
used in `qou-qbp5`. So "no PDF tooling" is not a reason to skip a check.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: citation/library. Verdict: open; citation or cross-check queue; each check is a content read, not a chore. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.


## 2026-12-19T03:31:52Z — one more instance, fixed
conj:dilog-pentagon-is-associator attributed 'the shuffle–associator identification' to faddeev_kashaev1994; the held paper proves only the operator pentagon (class: attribution the source does not make). Fixed in PR #15767. Sweep itself still open.

## 2026-12-25T15:30Z — claimed by thread "Ingest the H2 binding papers"
Session https://claude.ai/code/session_01VQDpPfV48dPF9g3vp4BuLE. Working the method above against library/.

## 2026-12-25T15:50Z — first verdicts
Table: /mnt/project-files/qbd8-citation-sweep-2026-12-25/verdicts.md (pass-1 list of 305 keys beside it).
- wenzl1988 (zeta8 level-2 reading): checked-OK.
- yekutieli2010 (yekutieli-lifting-condition "More generally"): Construction 4.9 / Theorem 4.17 numbering OK, but the
  site-level, fixed-covering iff is generality Yekutieli does not state (topological space, Ȟ²(X,N)); "only if" can fail on a
  fixed covering. Group-level proposition unaffected. Fix = restrict the sentence to the source's setting (needs card: content edit).
- neumann2004: CS sign and mod π²ℤ dropped (R(β̂) = i(vol + i cs)); no downstream effect found.
- thurston1978/mostow1968 (4₁ amphichirality): OK.
Still open.

## 2026-12-25T16:20Z — round 2
Neumann re-checked: convention (corpus CS = −Neumann cs, consistent over 7 blocks), not error; orientation reversal flips both.
Yekutieli: the site-level iff holds in Lean only with `hLocalComp`; the prose omitted it.
New: hadfield-krahmer-2005 dimension drop misquoted (3 → 1, Haar modular twist). riera-rodriguez-1992, yekutieli2015-twisted-dq, kohno1987, jones1985 OK.
Fixes collected on branch claude/qbd8-citation-corrections-2026-12-25 (436f160e8ce); one owner card at end of sweep.

## 2026-12-25 round 3 (Ingest the H2 binding papers thread)
- bergman1978: text held (Carl upload). All prose uses OK against Thm 1.2 (comm. ring, monic rules, compatible DCC order, ambiguities resolvable). Two Lean comment pointers wrong (Flatness §5 -> §5.1, JetOrder §5 -> Thm 1.2): fixed in qou#19388. Library entry qou#19387, PDF qou-private#19.
- yekutieli2015: hypothesis is vanishing fake curvature, theorem is Phi(MI)=Hol. mass-identity-C and topological-mass-holonomy say "flatness" / omit Phi; leading-coefficient proof attributes its own assumption to Yekutieli; two decorative cites in tetrahedron-loop-routing. Wording fixes pending (one card at sweep end).
- gellmannoakesrenner1968: per-flavour M^2=B(m_u+m_d) etc. is Weinberg 1977 (isospin exact in GMOR); add weinberg1977-quark-masses. Others OK.
- Not-held list with full bib: /mnt/project-files/qbd8-citation-sweep-2026-12-25/verdicts.md.

## 2026-12-25 round 4: woronowicz1987 key split
Two papers share one key. CMP 111 "Compact matrix pseudogroups" (not held) vs Publ. RIMS 23 "Twisted SU(2) group" (held, key woronowicz1987-twisted-su2). Seven Lean comments name RIMS (or cite RIMS Thm 1.2) under the CMP key (q_ns_skew_block_coupling, q_ns_haar_triad_weight, F7N70, N28HSvsBM, N28Linearized, ReebLength, OqSU2PBW); one conflates both titles (OqSU2HaarYukawa). Thm 5.7 cites are CMP numbering (RIMS 5.7 is a Remark). Full list: /mnt/project-files/qbd8-citation-sweep-2026-12-25/verdicts.md round 4. Fixes held for the end-of-sweep card.

## 2026-12-25 rounds 5-6: thurston1978, rolfsen, ram1997, dubois-violette2007, reshetikhin-turaev1990
Thurston ~45 sites: one wrong source (lepton-connector-monodromy: torus-bundle hyperbolicity and its converse are Guéritaud 2006 Thm 1.1, not the notes), four loose pointers (Borromean octahedra is §3.4 not Ch. 6; 5₂ hyperbolisation; M_V triangulation unsourced; volume-conjecture wording). RT: four misattributions (Euler operator q∂_q x3, non-zero-divisor x1). DV: OK, one notation clash. Rolfsen not held as text; Ram 1997 OCR lost digits (theorem numbers unchecked). Details verdicts.md rounds 5-6.

2026-12-25 round 7 (single-use held refs, batch 1): rozansky1995 misattributed at 3 sites (Markov weight relation z(q²+1)=q³ — paper has no Markov content); habiro2004 site q-dilog-habiro-ring.md:1 states a false membership (1/(n[n]_q) ∉ Habiro ring) — math wording for Carl's card; garoufalidis-kashaev2015 §1.1 → §1.3 loose pointer; mathas1999 (Prop not Thm 3.20, minor), lam-pylyavskyy2015, kimlee2018, blitvic2012-clt OK; sniady2006 content OK, printed numbers unverified. Detail: /mnt/project-files/qbd8-citation-sweep-2026-12-25/verdicts.md.

2026-12-25 round 8: kashaev1997 + ohtsuki2016 also misattributed for z(q²+1)=q³ (replace with jones1987, wenzl1988 at all rozansky/kashaev/ohtsuki Markov sites); murakami2004a wrong source for trefoil VC (Kashaev–Tirkkonen, key kashaev-tirkkonen2014); kenyon2002 credited with a q-integer conductance formula it doesn't contain (2 sites); orellana1998, aiston-morton-1997 OK.

2026-12-25 round 9: berarducci-mantova2018 wrong source at 3 surreal sites (exp/log is Gonshor; germs/evaluation is berarducci-mantova2019); tran2014 Lean pointer NguyenTranLemma21.lean says Lemmas 3.2/3.3, held v1 numbers them 2.2/2.3; garoufalidis-yoon-2024, susskind-thorlacius1993, seiberg-witten1994b OK.

2026-12-25 sweep of held references complete (rounds 1–10). All fixes on branch claude/qbd8-citation-corrections-2026-12-25 head 63f7352adeb (citation commits + one wording commit dab7d2a6cc4 + KG nodes; KG check PASS). Card to Carl cmsg_01CLiYvjTLE97k3bqmy2GDQMCyhCPSGBrTnJFu4jcJgK7R (open as ready / citations only / hold). Summary /mnt/project-files/qbd8-citation-sweep-2026-12-25/card-summary.md. Open: Ram 1997 clean copy; Śniady printed numbers; source for the four-tetrahedron triangulation of M_V.

2026-12-25 17:39Z: all corrections merged to main via #19383 (the branch's existing PR; head 63f7352adeb is in main, merge edae1b90b76). #19387, #19388 also merged.
