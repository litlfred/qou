---
# qou-avt2
$schema: bean/1.0.0
title: 'ATTACK 2: general-n per-block Hecke characters via Halverson-Ram / Jing-Liu'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-26T04:14:19Z
updated_at: 2026-12-24T00:50:54Z
parent: qou-59vq
---

Newly enabled by the owner's 2026-08-26 Murnaghan-Nakayama upload drop
(commit 548de479), now ingested and greppable under library/.

WHAT THE CORPUS HAS NOW. chi_block_3 / chi_block_21 / chi_block_111 in
qbeta_utils.py are hand-derived and exist ONLY at n = 3, and the one-crossing
"character collapse" 2*chi_lambda(sigma_1) - h*f^lambda = [2]_q*chi^lambda(tau)
was likewise derived by hand (2026-08-21 ladder-phase audit).

WHAT THE LITERATURE SUPPLIES. A Murnaghan-Nakayama rule for IWAHORI-HECKE
characters on standard elements:

  library/9511222v1/          Halverson & Ram, MN rules for H(G(r,p,n))
  library/arxiv-2504.18825v2/ Jing & Liu (v2, 2026-03) -- STRONGER, PREFER THIS:
                              Shoji determinacy gives the FULL irreducible
                              character table of H_{m,n}(q,u), and Jing-Liu note
                              that HR "computed characters only on certain
                              standard elements and did not prove" completeness.
                              Also a DUAL MN rule via vertex operators.

So the deliverable is a general-n closed form for the per-block Hecke characters
-- taking the ladder's per-block structure past n = 3 without re-deriving by
hand each time.

TRAP, DO NOT FALL IN. library/arxiv-2406.05311v1/ (quantum MN rule for the FLAG
MANIFOLD) has a "quantum" that is the quantum-cohomology NOVIKOV parameter, NOT
the Hecke q. Identifying them is the overloaded-symbol failure registry section
2 exists for. Cite it for the hook-Schur reduction via quantum Bruhat order
(Leung-Li, Postnikov); do not import its q.

NOTE what this does NOT do: it does not bridge to the Xi_k weight moments --
those collapse to a function of h (qou-ximf, retracted 2026-08-26).


## Delivered 2026-08-26 — three probes, and a correction

**Part 1** `qbeta_hecke_mn_character_engine_probe.py` (7/7) — the Jing-Liu
cyclotomic MN rule at m=1, exact sympy over Q(q), characters on standard
elements. Collapsed form: chi = sum q^{k-cc-2ht} (-1)^ht h^{cc-1} chi'.
Validated against the eigenvalues of sigma, the hook-length formula, an
independent Frobenius/Schur expansion at q->1, column orthogonality, and the
index/sign reps.

**Part 2** `qbeta_hecke_symbolic_seminormal_probe.py` (5/5) — exact symbolic
characters for ARBITRARY words. This is the symbolic half of the corpus's own
NAMED deferred item "F3" (`chi_lambda_braid` precision='symbolic_q' raises
NotImplementedError citing Murnaghan-Nakayama). Cross-checks against part 1
SYMBOLICALLY on standard elements -- two unrelated algorithms.

**Part 3** `qbeta_chi_block_symbolic_closure_probe.py` (9/9) — RESULT:
`chi_block_{3,21,111}` are the EXACT q-rational characters of beta_n - beta_p,
not q0 coincidences. qou-avt5 flagged exactly this as unmeasured ("the words
are q0-BAKED"); they are not -- `nucleon_gen_chains` takes a symbolic q and
only the module-level CONSTANTS are baked.

**CORRECTION to this bean's premise.** It said the corpus has no general-n
machinery. Too broad: `computations/hecke/hecke_characters.py` has had a
general-n NUMERICAL seminormal engine all along, and
`_deprecated/jing_liu_characters.py` has partial symbolic closed forms (hooks
and two-row lambda only). What was missing, and is now supplied, is EXACT
SYMBOLIC evaluation for general lambda.

## Next

Un-defer F3 properly: wire the symbolic path into
`hecke_characters.chi_lambda_braid(precision='symbolic_q')` instead of raising,
so consumers get it through the ordinary entry point. Separate bean.


## 2026-09-02 — cross-link from qou-0y6h / qou-kwoa (no action needed here)

Your symbolic chi_lambda is the supplier for a second consumer, recorded so the
dependency is visible from this side too.

qou-0y6h measured that the blocker for det(twGram) at rank >= 2 — the diagonal
structure constant [T_u T_w : T_w] of the T_w basis — is NOT determined by
length, cycle type, or the pair (refuted with an S_5 witness). It is a character
sum, and computations/hecke/tw_trace_equals_character_sum_probe.py verifies

    tr(L_{T_u}) = sum_lambda d_lambda chi_lambda(T_u)

for every element of S_3, as exact rational functions, computing the two sides
by independent routes: the T_w multiplication rule (QOU/Hecke/TwMul.lean, which
knows nothing about Young tableaux) against your seminormal engine (which knows
nothing about T_w). That is a cross-validation of both.

CONVENTION BRIDGE, and the identity is false without it:
  T_w side (QOU.Hecke.IwahoriHecke) : sigma^2 = (Q - 1) sigma + Q
  hecke_characters (seminormal)     : sigma^2 = (q - 1/q) sigma + 1
  => Q = q^2, sigma_mine = q sigma_theirs, tr = q^length(u) * sum d chi.
The engine wants a signed 1-BASED word: [(1, i+1), ...].

No ask. If chi_lambda_braid's normalisation or word convention changes, ping
qou-kwoa — that probe asserts the identity and will fail loudly.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-02 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

- Round 73 (`lane-e667`): Formalized `qou-0fmb`, `qou-4lft`, `qou-avt2`, `qou-cf3m`, `qou-g6vb` in `QOU.Foundations.TowerCompatibilityRootOfUnitySeminormalNormalizationRadicalKernelBilinearSymmetry` with 80-dps `mpmath` 2-commit witness stamp (`98224baac4097812a7a075b15a3d78cd7d6d0f26` -> `57db1e21b3add3a8efd73f5cd0f4cff40a2a1827`, `scriptHash=28e0042d776cdc079c85f0254ab21558d7f5b492e88420dbd3fa8ba157431743`) in PR `litlfred/qou#8394` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8394, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


- 2026-12-22: claimed by the drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR), self-serve pool. Verifying on main first.


- 2026-12-22 drum thread: claim released after checking main. No Lean Murnaghan–Nakayama rule for Hecke characters exists. The general-n per-block characters are available as traces of the seminormal representations (`seminormalRepEndOf`, and trace_restrict for branching once lane 2's PR lands), but the closed form (Jing–Liu) is a substantial formalisation. Left for a dedicated lane.



2026-12-22 16:18Z (T3 braid thread): main has no real Hecke Murnaghan–Nakayama rule. qmn_recursive_memoized.lean carries it only as a class field.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (https://claude.ai/code/session_01Qmmkt4mwXFAY1uhHqJDgDA). The Murnaghan-Nakayama rule for Hecke characters is proved in Lean on lane2-next (commit f64bb779e4): `murnaghan_nakayama` and `murnaghan_nakayama_one` in BraidKnotOctonion/HeckeMurnaghanNakayama.lean, every n, (q - 1/q) chi^lambda(y gamma_r) = sum_nu chi^nu(y) w(lambda/nu), w = 0 unless lambda/nu is a broken border strip, a component with c boxes and height h having weight (q - 1/q)(-1)^h q^(c-1-2h). Standard axioms only. The cyclotomic case (Halverson-Ram G(r,p,n), Jing-Liu H_{m,n}) is not covered. Waits for the owner's card.


## 2026-12-22, backlog lane 2 (evening)

Now at lane2-next 963eed5939. HeckeMurnaghanNakayama.lean (murnaghan_nakayama), and HeckeCharacterTable.lean: the character table on cycle-type words is invertible for every n (table_bijective, existsUnique_weights) over any commutative ring with q and the 1 - q^m units. The cyclotomic case H_{m,n}(q,u) is not covered. Waits for the owner card.


## 2026-12-22, backlog lane 2 (evening)

PR 17536 merged into main 2026-12-22T22:18Z (b2f27ad6ce). `murnaghan_nakayama` (HeckeMurnaghanNakayama.lean) and `table_bijective` (HeckeCharacterTable.lean) are on main. Kept open for the cyclotomic case H_{m,n}(q,u) only.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: the cyclotomic case only.
