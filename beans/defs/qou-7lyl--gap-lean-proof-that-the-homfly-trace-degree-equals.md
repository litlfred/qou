---
# qou-7lyl
$schema: bean/1.0.0
title: 'GAP: Lean proof that the HOMFLY trace degree equals word length on every homogeneous braid (MFW sharpness)'
status: completed
type: task
priority: normal
created_at: 2026-12-13T20:19:55Z
updated_at: 2026-12-15T12:21:23Z
parent: qou-rtxm
---

Owner 2026-12-13 adopted def:crossing-energy with sinh channel d(beta) = max deg_z P + n - 1 (card 'Adopt, citing MFW'), then said 'lean prove'. Proved in Lean (PR 14190): every particle word by kernel decide (QOU/StandardModel/CrossingEnergyTraceDegree.lean) and d(sigma0^m) = m for all m (TwoStrandLadderTraceDegree.lean). OPEN: the general statements (1) d <= p+m for every word (Morton 1986, Franks-Williams 1987) and (2) equality on homogeneous words (Cromwell 1989; Franks-Williams). Next honest step: formalise the Ocneanu trace on H_n generically, then the leading z-coefficient argument for positive (then homogeneous) words. Not needed for any number in the paper; citation stands meanwhile.


2026-12-13 literature for step 3 (equality), via sibling thread (PR 14210, audit docs/audits/2026-12-13-uploads-seven-knot-trace-papers-light-ingest.md): González-Meneses–Manchón arXiv:1308.1250 (bib gonzalez-meneses-manchon2013). Thm 2 (Kálmán): simple braids orthonormal for the Hecke inner product; MFW sharp on simple braids. Thm 3, Cor 5-7: for positive braids MFW strict iff a simple resolution tree has a leaf with fewer strands (check exact statement). Thm 9: positive 3-strand words with braid index 3. Covers POSITIVE words only, narrower than homogeneous. PDFs in /mnt/project-files/knot-trace-uploads-2026-12-13/. Step 2 (bound) pushed: PR 14190 commit b7a4dccf5, MFWBraidedTraceDegree.lean.


2026-12-13 step 3 partial: equality on POSITIVE words proved (positive_word_sharp, commit 3e3754844, PR 14190), via leading-coefficient positivity (Cromwell–Morton). Open: mixed-sign homogeneous words (Cromwell 1989), and a concrete Ocneanu instance of Symbol/MarkovTrace. Note: González-Meneses–Manchón Thm 3 concerns the a-degree (braid index) half, not this z-degree half.


2026-12-13 owner ruling: cite Cromwell 1989 for mixed-sign homogeneous (done, b0ab61c42), AND keep trying an algebraic Lean proof of the column product formula (backup), AND build a concrete Lean Ocneanu/HOMFLY instance of HeckeTower+MarkovTrace+Symbol (option 3).


2026-12-14 09:25Z: Cromwell's algebraic proof (MFWHomogeneousColumns) and the scalar consistency model (MFWScalarModel) merged in #14229. The owner chose option A, the full Ocneanu trace build in stages (owner-rulings row 2026-12-14). Stage 1, the exchange condition, has started on branch claude/project-thread-z5xvy2. Issue #14228.

## 2026-12-14 ~09:55Z (option A outcome)
Stages 1-3 already existed in the corpus: `HeckeTemperleyLieb/CoxeterReflectionCocycle.strong_exchange` (any word) and `BraidKnotOctonion/OcneanuMarkovTraceEveryZ.ocneanuMarkovTraceColimit` (Ocneanu trace at every z over a field, q, q^2 not roots of unity). My `MathlibExt/CoxeterExchange.lean` duplicated the first and is retired to fsh-guts (641f43ae5) — a corpus-grep miss on my part. Stage 4 done: `QOU/StandardModel/MFWOcneanuInstance.lean` adapts any braided `OcneanuTrace.MarkovTrace` to the MFW `HeckeTower`/`MarkovTrace` and instantiates it at the Ocneanu trace (a = z, delta = 1, h = q - q^-1). Sorry-free. PR #14230. The MFW homogeneous equality therefore holds for the genuine HOMFLY/Ocneanu trace. Bean stays open until the PR merges.

2026-12-14 ~10:50Z: invariant rework theme 2 (owner card A, character channels). Probe computations/probes/n26_character_channels_probe.py; six nucleon/atom blocks reworked (local commits held until #14230 merges). Owner card open on the remaining 53 net blocks (relabel recommended).

## 2026-12-15 — closed (lane 3, thread "Build knot-theory Lean layer")
PR #14230 (MFWOcneanuInstance, the last open stage) merged into main, as were #14229 (Cromwell homogeneous equality) and #14190 (bound, positive words). The bean said it stays open only until #14230 merges; nothing else is listed as open. Status todo → completed.
