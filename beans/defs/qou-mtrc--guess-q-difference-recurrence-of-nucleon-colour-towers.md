---
# qou-mtrc
$schema: bean/1.0.0
title: 'Guess the q-difference recurrence in colour k of the nucleon colour towers; test q-Askey type'
status: in-progress
type: task
priority: normal
parent: qou-mtwr
created_at: 2026-11-30T13:35:00Z
updated_at: 2026-12-31T23:35:00Z
targets:
    - 'rem:colour-tower-ladder'
---

Owner, 2026-11-30, verbatim: "bean for later - (computations/probes/mtower/f6b_link_id_probe.out.txt), not a torus or twist link. Answering the question means guessing the q-difference recurrence from symbolic J_k(q). That is the next research step if you want it." Earlier: "I wonder if we will see recurrence relations in the continued fractions that are similar to to Q Jacobi or Q Bessel".

Task: compute symbolic J_k(q) for the nucleon closures (2-component, ~11-crossing Borromean-core 3-braid closures; not torus or twist links), guess the q-difference recurrence in k (q-holonomic system, Garoufalidis–Lê 2005), and test q-Askey type (little q-Jacobi / q-Bessel). The ladder reading of rem:colour-tower-ladder (currently order 2 only) follows from the derived recurrence. Evidence: f6b_link_id_probe.out.txt, f6b_growth_probe.out.txt (#10489).

## 2026-12-07 — progress recorded (thread "Fix the mass formula", https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)

PR #10870 (merged 2026-12-02) did the q-Askey test: block prop in mtower-nucleon-colour-recurrence-and-jtp.md gives the symbolic J_k for k ≤ 6, a framing-invariant degree-span obstruction (Δ²span = 22 p, 26 n) excluding little q-Jacobi, Hahn–Exton q-Bessel, Hopf and T(2,·) recurrence types, and excludes every scalar order-2 annihilator of z-degree ≤ 145 over K = 450 colours (Lean QOU/MassTheory/MTower/NucleonColourTowerRecurrence.lean). Still open: the actual recurrence (needs ≥ 81 (p) / 93 (n) colours for a held-out guess). Kept todo.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: q-Askey test done (PR #10870): symbolic J_k for k ≤ 6 and a framing-invariant degree-span obstruction (Δ²span 22 p, 26 n) that excludes little q-Jacobi and Hahn–Exton q-Bessel type; Jacobi triple product formalised (ef0d0df727).
Still open: Guessing the q-difference recurrence in k itself (needs J_k beyond k = 6).

## 2026-12-31 — claimed (6j / q-Askey lane, https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo; swarm item qou-sw31)
Plan: exact arithmetic only; extend symbolic J_k past k = 6, then guess the recurrence in k with held-out colours. A guessed recurrence is reported as a guess until proved.

- 2026-12-31 17:30Z, branch claude/mtrc-colour-tower-recurrence (head 79f2e570cd, no PR yet), register computations/probes/mtower/briefs/f10p_two_colour_register.md (two amendments). Exact GF(P) only.
  - New route: colour the two components separately, J_{a,b} (A = strand 0, an unknot; B = strands 1, 2). New engine f10p_two_colour_engine.{py,c}, validated (inverse recoupling pairs, braid relation, Hopf, unknot, diagonal against F12f).
  - H1 (skein module of the solid torus S^3 minus A; Kauffman-Lins): J_{a,b} = sum_c beta_c(b) (-1)^{a+c} [(a+1)(c+1)], c <= W b. Fixed-annihilator test passes with wrapping number W = 2 (word a), 3 (c, d, e), 4 (b, f); re-tested at every b <= 60 by over-determined solves.
  - Word a, Habiro basis: J_{a,b}/(Delta_a Delta_b) = sum C_{n,m} h_n(X_a) h_m(X_b), support exactly n <= m <= 2n (n <= 30).
  - GUESS (accepted by the register's rule, not proved): C_{n,m} of word a obeys one bivariate recursion with shifts {(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,2)}, degree 7 in each of A^{4n}, A^{4m}, 218 monomials; nullity 1 with 625 spare rows at A = 3 and A = 5, same support. Confirmation at A = 7, b <= 80 registered before running; running now.
  - Negative: no three-term recursion in n with coefficients linear in A^{+-4b} for the polynomial factor of omega_n(b) (n >= 2), so not of the classical q-Askey three-term shape in that variable. No one-direction recursion of order <= 4 for C_{n,n+j}.
  - Open: words b, f (support ceil(n/2) <= m <= 3n and <= 2n; search running), c, d (odd W); the recursion in the single colour k (the bean's question) is the diagonal a = b = k and is not yet derived from the bivariate one.

- 2026-12-31 19:40Z: PR https://github.com/litlfred/qou/pull/22237 (draft; head 129f5c59c04d925474be3385d1b261060c90f5a9; probe files only; KG check PASS).
  - The confirmation registered before running PASSES: word a at A = 7, b <= 80, fixed 218-monomial support, nullity 1 (1833 rows). The bivariate recursion of word a is a once-confirmed GUESS, not proved.
  - Conditional on it: the one-colour sequence y_k = J_{k,k}/Delta_k^2 of word a (generated to k = 2000, equal to the engine for k <= 60) has no recursion of order <= 12 with (r+1)(D+1) <= K - r - 10, z = A^{4k}, A = 3 only. So the bean's literal recursion in k is large; the small object is the two-colour recursion.
  - Word c: first-order top-line recursions of beta, same at A = 3 and A = 5. Word f: no accepted bivariate recursion (boxes up to 3x3, degree <= 8 on the full table). Word b: search unfinished. c, d in the Habiro basis (odd W): not set up.
  - Handover: to continue, (1) finish b, f with larger shift boxes and separate degrees (f10p_biguess.try_shape, Dm and nmax arguments); (2) set up the double Newton step for odd W (c, d); (3) reconstruct the word-a recursion's coefficients as rational functions of A from several A values, then prove it (creative telescoping on the fusion sum) or state it as a conjecture block on an owner card; (4) p and n are averages of four words, so their recursions are sums of the word recursions. Lean setup not needed for this bean.

- 2026-12-31 20:30Z: PR 22237 ready, head 009a5d11560d4d38118a97747c847d34720f3377, label ready-to-merge; KG check PASS, strangler diff clean (16 ratchets). Added since 19:40Z: word f has a 7-dimensional space of bivariate recursions (box {0..3}^2, degree (9,9), both A, 1432 spare rows), none at (9,8) or (8,9); no single recursion accepted, a minimal generator is open. Word b: none in boxes up to 4x4 within the tested degrees (rows n <= 60, A = 3), lower bound only. Bean stays in-progress: the recursion in k is not obtained.

- 2026-12-31 23:35Z: PR 22237 merged 17:23:34Z as 1de38063ec (landed by the acting merge manager after the owner card "Approve (Recommended)"). Bean stays in-progress: the recursion in k is not obtained; next steps are in the 19:40Z handover note above.
