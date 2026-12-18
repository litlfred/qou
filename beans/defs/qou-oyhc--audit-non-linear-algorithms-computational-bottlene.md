---
# qou-oyhc
$schema: bean/1.0.0
title: 'Audit: non-linear algorithms (computational bottleneck)'
status: todo
type: task
priority: normal
created_at: 2026-11-29T01:42:54Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-qdpz
---

Owner, 2026-11-29 (thread "Try polytope methods for three particles"): "We should keep an audit of the algorithms that are not linear ... part of a bean to be worked on for computational bottleneck." And: "nature is linear ... It's a rule. That rule may depend on q value, but it is something that can be executed in linear time."

## Measured so far (PR #10243, exact/60-dps, proton q0)
- LINEAR: Markov trace (convention D) of the N-particle chain. The chain word reorders to V0 (V1 B0)(V2 B1)... ; each step overlaps the previous only on 2 strands (bond B_i = s_{3i+2}s_{3i+3}^-1 s_{3i+1}s_{3i+2}^-1). The conditional expectation onto the prefix then lands in H_2 of the overlap, so the transfer is a 2x2 matrix per step. Measured at H_9: cut-unfolding rank exactly 2 for all 9 bond settings and both cuts (third singular value < 1.1e-62 at 60 dps). Cost O(N).
- LINEAR-WIDTH (O(N^2) total): per-block characters chi_lambda. In the Gelfand-Tsetlin basis the product is a sum over Bratteli paths of local factors; bond index = path segment at the 2-strand overlap. Under convention D only two-row lambda carry weight, so the width is O(N). Not yet implemented; derivation only.
- NOT LINEAR (the bottleneck): the confinement ILP/LP over word choices. States = 7^N powers x 3^(N-1) bonds; reading 3 needs chi_lambda >= 0 per block, a positivity of a sum over paths, which does not split along the chain, so no DP is known. Current exact LP at N=3: 1944/3087 states, ~4.5 min.
- NOT LINEAR: dense seminormal representations (dim f^lambda grows exponentially; H_12 max 7700).
- NOT LINEAR: markov_peel.tr_M_atomic for A >= 4 (AGENTS.md long-compute class).

## Open
- Is there a q-dependent local rule (per-step admissibility test) that decides reading-3 confinement in O(N)? Candidate: the per-particle rule cos(k theta(q)) >= 0 plus a per-bond rule; not shown.
- Owner asked whether the Bring-surface triangulation gives such a path. Corpus-grep (folio md, bring + triangulation / transfer / linear) found no stated route. Hypothesis only.
- Extend this audit to other producers (Hecke reduction, SDP, PSLQ) with measured scaling.


## 2026-11-29 update (scratch scripts in /mnt/project-files/polytope-three-particle-2026-11-29/)
- N=4 (H_12): Markov-trace cut rank exactly 2 at all three cuts (middle cut 9x9), bonds (1,1,1),(2,2,2),(1,2,3); 3rd s.v. < 5e-62 at 60 dps. n4.log.
- Per-block path-sum transfer (pathsum.py) matches exact seminormal H_9 traces 1215/1215.
- TL link-pattern integer Laurent polynomials for two-row blocks (tlpoly.py) match 1215/1215 at q0.
- Chamber (chamber.py, exact fmpz_poly + arb at 300 bits): 7016 distinct switch polys, 9283 real roots in (1,1.7); q0 chamber (1.1096864527920268, 1.1103079264047926); 283 switch roots in (1,q0). Simplest rational q* = 91/82. ILP at q0 = ILP at q* = ILP at h-adic germ (q->1+): cost 30, states (3,3,3;1,2),(3,3,3;2,1), 40 feasible. Germ sign = q0 sign on 15263/15552 constraints.
- OPEN: germ rule for larger N/k (expected to fail: one particle alone fails at k=63); linear-time computation of the h-adic leading term.


## 2026-11-29 (later): N=3 ILP is a 2-state chain rule (measured) + Lean DP theorem
- Exact at q0: feasible = sites k in {3,6} AND (m0 = 2 or m1 = 2); 40 states; middle cut has exactly 2 boundary classes.
- Why (exact, N=3): at q=1 the both-bonds-odd word is cycle type (3,2,2,1,1), where chi_(5,4) of S9 = 0; next order is c(m)*x with c = -2,-11,-11,-14 independent of k; x(q0) > 0 so it fails. Branching (5,4) -> (5,2)+2(4,3) on 7 strands localises it to the two-bond window. Cross term +6 (not per-bond additive). Per-block cut ranks are up to 8 (rank 2 is only the Markov sum).
- Lean QOU.Confinement.ChainLocalDP (a597ba20c): 2-local chain ILP min = left-to-right DP, N|alpha|^2 pair evals; bond rule = 2-state automaton. Sorry-free.
- B+C (q-simplex + h-adic vertex certificates) at N=3: correct but 188,319 vertex evals vs 15,552 plain (1367 nodes, orders to 20) -- negative cost result, scope (a).
- OPEN: N=4 rule (exact run in progress), general-N proof, closed form for c(m0,m1), Pb-scale accuracy scaling.


## 2026-11-29 correction: the N=3 adjacent-pair bond rule does NOT persist to N=4
- Thread 'Prove the bond rule for any number of particles' (arb 400-bit, all 432 states): N=4 feasibility is k-independent, but feasible bond patterns are not 'one of each adjacent pair is 2'; (1,1,1) feasible; infeasible = (1,1,3),(1,3,1),(1,3,3),(3,1,2),(3,1,3),(3,3,1),(3,3,3); not mirror-symmetric, not 2-local; ILP optimum 36 at (3,3,3,3;1,1,1).
- Independent exact cross-check here (rational TL characters at 50-digit q0, /tmp/poly/n4spot.py): 8/8 states agree.
- So the N=3 2-state rule is a small-N accident (the chi_(5,4) zero on class (3,2,2,1,1) is special to n=9). ChainLocalDP (Lean) still holds as maths, but the physical ILP is NOT shown chain-local for N>=4. OPEN: whether the bond-pattern set is recognised by any bounded-memory automaton (linear time) as N grows.

## 2026-11-29 update: per-block characters are now LINEAR (thread "Prove the bond rule for any number of particles")
- Implemented: quantum Schur-Weyl on (C^2)^{(x)3N}, E = [[q,-1],[-1,1/q]] on span{|01>,|10>}; chi_(n-j,j)(W) = tr_j(W) - tr_{j-1}(W), tr_j = trace on the j-down weight space. The ordered chain word V0 (V1 B0)(V2 B1)... is a staircase with 2-strand overlaps, so tr(z^#down W) is a product of 16x16 transfer matrices over Q[z], exact fmpq at the 50-digit q0. Cost O(N) per state. Matches arb/seminormal at N=3,4 (tm.py, tmcheck.py in /mnt/project-files/bond-rule-general-n-2026-11-29/).
- Timings, all states k in {3,6}, m in {1,2,3}: N=4 432 states 2.3 s; N=5 2592 states 17 s; N=6 15552 states 158 s (prefix-shared transfer products).
- The bond rule of N=3 fails from N=4 on. Feasible bond sets at q0: N=4 20/27, N=5 63/81, N=6 196/243; feasibility is k-independent at N=3..6 (exact). The sets are NOT r-local for r < N-1 (only the full-length window closes them), so no adjacent-pair DP.
- STILL NOT LINEAR (remaining bottleneck): optimisation over the 3^(N-1) bond words, because the feasible set is not window-local. Mitigation proved in Lean (ChainILPOptimum.lean, branch claude/project-thread-z6nvwr): optimum = 10N-4 iff the all-minimal state is feasible, else 10N iff some one-2 state is feasible; so the ILP needs only O(N) state tests when those levels are populated (true at N=4: 36; N=5: 50; N=6: 60).
- Mirror symmetry is NOT available: at N=4 (1,1,3) is infeasible while (3,1,1) is feasible.

## Round-3 note 2026-12-15

Audit of non-linear algorithms; scope to be set by its owner. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".
