---
# qou-0nqs
$schema: bean/1.0.0
title: 'GAP: derive nu_q = hbar_q/2 or record it as a modelling choice'
status: in-progress
type: task
priority: normal
created_at: 2026-11-25T15:52:43Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-a3n3
targets:
    - 'rem:schrodinger-jet-coaction'
    - 'rem:madelung-fluid'
    - 'rem:hamilton-jacobi-phase'
    - 'def:q-heat-equation'
---

q-navier-stokes.md introduces nu_q = (1 - q^-1)/2 in the equation; q-navier-stokes.lean has it as a default field. Searched fluid-dynamics/ and stochastic-mechanics/ for a diffusion coefficient, eta/s or horizon condition fixing nu: nothing found (negative is about those surfaces). Candidate: Nelson diffusion hbar/(2m) has the same 1/2 but governs an osmotic term of an inviscid fluid. Open; do not close by renaming.

2026-11-25 (epic qou-i6e2, PR #9434): corpus-grep paths 0-7 found no derivation (table in docs/audits/2026-11-25-qns-literature-formalisation.md). Exact fact: nu_q = Nelson D = hbar_q/(2m) at the m=1 the corpus's Q_q uses (nelson_consistency, Lean, sorry-free). Not a dissipation mechanism. Put to owner: (1) record as modelling choice [recommended] (2) keep open (3) research a regularity condition. Stays open until owner rules.

2026-11-25T16:45Z: regularity routes tested (qou-gd5s): none forces hbar_q/2; Habiro integrality would exclude the 1/2. Strengthens option 1 (modelling choice).

2026-11-30: OWNER RULING 'Keep open' (card, relayed by coordinator). nu_q = hbar_q/2 stays a derivation target; paper unchanged. Three regularity negatives + nelson_consistency kept as recorded results (merged in PR #9434). Recorded in docs/coordination/owner-rulings.md.

2026-11-30 (research child, branch claude/nu-q-derivation-options-2026-11-30): options memo docs/audits/2026-11-30-qns-nu-q-derivation-options.md. Key: Q_q coefficient 1/2 hbar_q^2 is Madelung at m=1, but rem:schrodinger-jet-coaction has -1/2 hbar_q Delta (m=hbar_q => Nelson D=1/2). Options M (normalisation, first), C (Euclidean Cole-Hopf: Bohm <-> viscosity, exact 1-D), B (q-BGK from q-PV=NT), A (Jackson truncation), D (Yasue). Beans qou-s7gn qou-la5e qou-jvlg qou-u8n4 qou-a9s4 qou-ep3y. Stays open.

2026-12-07 (thread "Derive the quantum pressure coefficient nu_q", PR #13091): given nu = Nelson D, the 1/2 is derived (D m/hbar = 1/2 in every normalisation), and nu = 1/(2c), where c is the fluid time per Reeb unit. In the q-connection chart (Reeb step weight hbar_q, one edge per step at c_q), nu = hbar_q c_q^2/2, which is hbar_q/2 in units with c_q = 1. OWNER chose this chart (card 21:39Z, "q-connection: Reeb step weight hbar_q"). The spinor q-half q^-1/[2]_q of #13051 is a different 1/2 (the Hecke coin). Lean: QOU/FluidDynamics/NuQWhichHalf.lean. Follow-up for the dependants: qou-jwjg.

2026-12-14: PR #13091 merged (c20aface1e). nu_q = hbar_q/2 now reads as Nelson D in the owner-chosen q-connection chart, in units with c_q = 1. Still open: the identification nu = D (a modelling step; exact only in the Euclidean reading, route C), and the chart sentence for rem:madelung-fluid / rem:hamilton-jacobi-phase and def:q-heat-equation (audit 2026-12-07-nu-q-which-half §5).

2026-12-17 (session_01EucfRm6SxmV46zcaaJMjVb, PR #15427 draft): chart check, probe M1-M4 exact. Jet-coaction (kinetic -1/2 hbar_q Delta in Reeb phase s) split in fluid time t = c s gives m = hbar_q c, Bohm prefactor hbar_q/(2c), D = 1/(2c). The Madelung/HJ blocks as written hold iff c = t_P (the owner-chosen q-NS chart, c_q = 1), where m = 1; in Reeb time m = hbar_q. So the m=1 vs m=hbar_q "inconsistency" is two time units, not two masses. Chart sentences drafted for rem:madelung-fluid and rem:hamilton-jacobi-phase (owner review). def:q-heat-equation: coefficient 1 or hbar_q^2 in the q-NS chart depending on the reading of "t in units of t_P"; never nu_q; owner question, not edited.

2026-12-31: CLAIMED by session_01EucfRm6SxmV46zcaaJMjVb (swarm-2 slot, manager session_01EucfRmMzrEARLFNgZfhwsQ, work item qou-sw31). Goal: bring to a decision (Lean/probe result or two options for the owner).

2026-12-31 (session_01EucfRm6SxmV46zcaaJMjVb): state on origin/main. rem:q-navier-stokes-viscosity derives nu_q = hbar_q/2 from "take the viscosity to be Nelson D" (1/2 = D m/hbar; hbar_q from the owner chart). prop:viscosity-half-not-forced (Lean ViscosityRoutes.viscosity_half_not_forced) records the negatives; prop:euclidean-cole-hopf-viscosity (Lean) gives nu = D exactly in the Euclidean sign only. Only open item: the identification nu = D, which is not in intro-named-choices (neither counted nor identification). Decision question sent to swarm manager #2 for an owner card: (1, rec.) register as an identification (not counted) and close; (2) counted named choice; (3) keep open for a real-time derivation. Default: keep open. Status stays in-progress until the owner answers.

2026-12-31: OWNER taps ~17:15Z (via swarm manager #2): "A Uncounted identification (Recommended)" and "A Merge paragraphs (Recommended)". PR #22245 (head 84c6e9d29) adds N75 "Viscosity reading" (uncounted identification) and merges the two rem:madelung-fluid chart paragraphs. Ready, label ready-to-merge, handed to the acting merge manager. Close on merge with the merge commit.

2026-12-31T22:50Z (session_01EucfRm6SxmV46zcaaJMjVb): COMPLETED. PR #22245 merged, merge commit 1cf403b2ef3686305949beee0e39a619be8fdfdf. Result: folio/meqou-foundations/introduction/intro-named-choices.md row N75 "Viscosity reading" (uncounted identification; exact in the Euclidean sign, an identification in real time; q-NS results with nu_q > 0 cite it as a hypothesis), owner taps "A Uncounted identification (Recommended)" then "A Uncounted, scoped (Recommended)". The derivation status is in rem:q-navier-stokes-viscosity, prop:viscosity-half-not-forced and prop:euclidean-cole-hopf-viscosity. Follow-ups: the hypothesis wording in the q-NS result blocks, and the double viscous term (qou-ep3y item 2, awaiting the owner card).

2026-12-31T23:45Z (session_01EucfRm6SxmV46zcaaJMjVb): REOPENED (status todo) on the swarm manager's AGENTS.md rule 13a check: N75 is an adopted identification, so a bean whose subject is deriving nu_q may not be closed because the value was recorded. Results on main: PR #22315 (merge 596b64cc863eb0d9803c17f5c11300cbfc1e1767), owner tap "A Those six (Recommended)": conj:q-ns-wellposedness, conj:q-ns-nonlinear-uniqueness, conj:critical-exponent, conj:regularity-breakdown and def:qns-unit-layers carry the sentence "Here nu_q is read as a viscosity through the identification N75, which this statement uses as a hypothesis."; prop:kelvin-dispersion-derivation carries a variant. PR #22295 (merge 0c3f2fe4849309c5519530800e4cdcbfc828fa51) leaves one viscous term nu_q Delta_q v in def:q-navier-stokes. STILL MISSING to close by derivation: (a) a real-time mechanism that makes Nelson's D dissipative (the Madelung fluid is dispersive; only the Euclidean sign gives nu = D exactly, prop:euclidean-cole-hopf-viscosity); (b) an intrinsic reason for the chart factor hbar_q (one Reeb step, c_q = 1) that is not a unit convention. If either is derived, N75 moves from identification to proposition. Literature leads in docs/audits/2026-11-30-qns-nu-q-derivation-options.md (Nelson, Kirkwood, KMO). Not claimed.

2027-01-01 (session_01EucfRm6SxmV46zcaaJMjVb): CLAIMED for owner card "a b c" (relayed by swarm manager #2), three steps, each a DRAFT PR with no page change:
1. #22375: Lean QOU.FluidDynamics.ReversibleViscosityNoGo (additive groups, axioms propext only). A trajectory whose reversal solves the same equation has a zero viscous term (no 2-torsion). The Madelung parities are checked. Scope: closed systems only (no bath, coarse-graining or averaging). Memo section 3b.
2. #22378: effective-velocity probe. Pre-registered Q1-Q3 FAIL: the prediction from memory of Juengel was wrong. The exploratory scan finds one closing pair: nu d_x(n u_x) maps to (nu/2) d_xx(n w), with diffusion nu/2 and kappa' = kappa - nu^2/2. At the Madelung kappa = 2D^2 the Bohm term cancels at nu = 2D, where the new diffusion and viscosity equal D (m=1 WARNING: a special point in a free (kappa, nu) plane, so it does not derive N75). Literature: Antonelli-Spirito 1605.03510 and 1512.07496, and Chen-Zhao 2204.06196, verified (nu free). Juengel 2010 and Brull-Mehats 2010 unverified (arxiv.org blocked). Memo section 3c.
3. #22380: curvature term. Unit S^3, Ric = 2g. The stress divergence is Delta_q v + 2 Ric(v) + (1/3) grad div v, so the difference is 4 nu_q v against the owner-sign Laplacian (probe v2 PASS; v1 FAIL on frame orientation, kept). Flat-connection reading: a torsion term. Memo section 3d.
Still missing to close: see the 2026-12-31T23:45Z entry. Step 1 shows the real-time term needs an irreversible input, and step 2 shows the literature supplies one only by hypothesis.
