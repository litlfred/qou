---
# qou-f7lt
$schema: bean/1.0.0
title: 'b9cj lot: q-NS conjectures (nu_q / fluid worker) - triage and P/R work'
status: todo
type: task
priority: normal
created_at: 2027-01-01T03:45:00Z
updated_at: 2027-01-01T23:50:00Z
parent: qou-cj90
targets:
    - 'conj:critical-exponent'
    - 'conj:universality'
    - 'conj:q-aubin-lions'
    - 'conj:vorticity-lower-bound'
    - 'conj:q-ns-nonlinear-uniqueness'
    - 'conj:q-bkm'
    - 'conj:q-ns-wellposedness'
    - 'conj:helicity-conservation'
    - 'conj:ns-kummer-specialisation'
    - 'conj:ns-obstruction-computation'
    - 'conj:ns-obstruction-tower'
    - 'conj:qou-obstruction-reduction'
---

CLAIMED by session_01EucfRm6SxmV46zcaaJMjVb (nu_q / fluid worker), assigned by swarm manager #2 (session_01EucfRmMzrEARLFNgZfhwsQ). Owner 2027-01-01, verbatim: "then drain math conjecture backlog".

Triage 2027-01-01, sent to the manager:
- D: qou-obstruction-reduction (Lean proof conditional on conj:wigner-axiom); ns-kummer-specialisation (Kummer sequence + Poincare-Hopf).
- R: ns-obstruction-computation, ns-obstruction-tower (the equivalences restate their hypotheses; the true content is H^2 = 0 on a curve); universality (v0 = 0 gives Omega_max = 0, so alpha is not data-independent; restrict to divergent data).
- S(+D): helicity-conservation (Moreau-Moffatt, Moffatt-Ricca; Gamma^(q) is an identification; Lean ref broken).
- B: q-ns-nonlinear-uniqueness, q-ns-wellposedness (q > 1), q-bkm, critical-exponent, q-aubin-lions (no solution theory / no uniform compactness).
- X: vorticity-lower-bound (classical 3D Euler blow-up).
General: the Lean for q-bkm, q-ns-nonlinear-uniqueness and universality is a Context class whose fields are the conclusion, so it is vacuous.
Beans on open conjectures stay open. No kind or wording change without an owner card.

2027-01-01T04:20Z progress:
- universality R: draft #22389 (Lean UniversalityZeroDatum: the zero datum is stationary with zero enstrophy). Before/after wording sent to the manager; bean qou-wcxu stays open.
- ns-kummer-specialisation D: draft #22395 (Lean NsKummerLevel: vanishes iff n | chi, nonzero for n > |chi|, Bring n | 6). Kind change awaits a card.
- ns-obstruction-tower / computation R, qou-obstruction-reduction D, helicity-conservation S: owner questions sent via the manager (kind and wording options). No page edits until carded.
- q-ns-nonlinear-uniqueness (a): still B. The Sobolev prop gives C_q ||v||_{H1} ||dv||, not C_q ||v|| ||dv||; the missing step is a product estimate in the q-Fourier model.
- The existing Lean for q-bkm, q-ns-nonlinear-uniqueness, universality, ns-obstruction-tower, ns-obstruction-computation and ns-kummer-specialisation puts the conclusion in class fields (vacuous). Helicity's Lean ref is broken.

2027-01-01T04:00Z: Owner taps approved #22375 (merged), #22378 and #22380 (queued to land). Manager directions (owner: "dispatch agents. work tractable conjectures. restate if needed"):
- Two agents dispatched, Lean only, titled finite-mode and NOT the conjectures: (i) global existence of the Galerkin-truncated q-NS system (energy inequality, uniqueness, existence); (ii) fixed-N diagonal extraction (q-aubin-lions Steps 3-4).
- q-ns-nonlinear-uniqueness (a), MISSING STEP (recorded per manager): a product estimate in the q-Fourier model, ||v d_q v||_{L2} <= C ||v||_{L2} ||d_q v||_{L2}. prop:q-fourier-model-spectral-sobolev gives only sup|v| <= C_q ||v||_{H1}, which leaves a ||d_q v||^2 term. Trial counterexamples (single modes, two modes, flat spectra) stay bounded, because [k]_q grows exponentially. The stated constant C_q may be wrong. Left open.
- The editor (session_01EucfRqm6G9mfzrAwgFGDgH) holds the qou-obstruction-reduction and ns-kummer-specialisation blocks.
- ns-obstruction pair: exact before/after (kind to remark) sent to the manager.

2027-01-01T13:50Z: #22389 (universality restriction) and #22380 (curvature) merged. #22408 (ns-obstruction pair to remarks, helicity to cited proposition) and #22395 (Kummer Lean) are up to date with main and green.
Finite-mode propositions (Lean only, titled finite-mode, NOT the conjectures):
- #22462 finite_mode_diagonal_extraction (+ uniform, Arzela-Ascoli): the truncated q-aubin-lions Steps 3-4. Bounded / equi-Lipschitz are kept as hypotheses; nothing as N -> infinity.
- #22475 finiteMode_energy_le / finiteMode_unique / finiteMode_global_existence for x' = -nu Lambda x + B(x,x), <B(x,x),x> = 0.
Finding: QOU/Transcendental/FluidDynamics/FiniteRankFlow/ on main already proves global_wellposed (stronger hypothesis) and has Bkm / BkmCriterion, unlinked from any page. A remark citing the finite-mode facts next to conj:q-ns-wellposedness / conj:q-bkm would need an owner card. The B verdicts for the full conjectures stand.

2027-01-01T23:50Z: ALL LOT PRs ON MAIN. #22389 (universality restriction), #22395 (Kummer Lean: arithmetic only, not a proof of the conjecture), #22408 (ns-obstruction pair to remarks, helicity to cited proposition; merge ee248fad8d), #22462 (finite-mode diagonal extraction), #22475 (finite-mode global existence).
Still open, per triage: the B items (q-ns-nonlinear-uniqueness, with the product estimate as the missing step; q-ns-wellposedness; q-bkm; critical-exponent; q-aubin-lions untruncated), universality on the divergent class (bean qou-wcxu), and X vorticity-lower-bound. qou-obstruction-reduction and ns-kummer-specialisation are with the editor (session_01EucfRqm6G9mfzrAwgFGDgH).
Offered to the manager, awaiting a card: a remark citing the finite-mode facts next to conj:q-ns-wellposedness and conj:q-bkm.
Lesson recorded: under the current AGENTS.md rule, a PR does not commit gen-volume-indices output (the notation indices are written on main by notation-index-sync.yml) and edits definition-index rows only to relabel.
