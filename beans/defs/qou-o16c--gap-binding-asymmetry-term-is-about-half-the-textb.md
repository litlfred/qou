---
# qou-o16c
$schema: bean/1.0.0
title: 'GAP: binding asymmetry term is about half the textbook size in the 3D tetrahedral network'
status: in-progress
type: task
created_at: 2026-12-04T06:50:21Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-v2g3
---

Opened from docs/audits/2026-12-04-binding-error-anatomy.md (owner card 2026-12-04, option B: open derivation work). Production B_pred now uses the corpus Coulomb (coulomb_energy_mev), so the residual is visible. Derive from the corpus; textbook coefficients are comparison only and must not be wired. Probe: computations/probes/binding_error_anatomy/. Related: qou-nvoq (A4 pairing = Delta_lambda chirality sign), qou-mgq3 (magic numbers).

## 2026-12-04 light-band finding (PR #11229)
Light band (A<=16) +17.3% is the asymmetry defect: |N-Z|<=1 rows are -8.2% (underbound), |N-Z|>=2 rows +28.8%. Model isobar slope ~1/3 of needed; like-nucleon edges (0.788 x pn) carry the surplus (post hoc: like=0 gives -4.6%, diagnostic only). Pairing part: odd-odd far rows +62%. Audit docs/audits/2026-12-04-light-band-overbinding.md.

## 2026-12-04 Pauli-ladder result (PR #11262, issue #11261)
Residual split: missing isobar curvature 8.30 MeV per (N-Z)^2/A (model 10.96 of 19.26); model has no odd-even staggering. Pauli filling of a spin-paired ladder (Lean PauliLadderSymmetry.lean, Derived) with Fermi-gas spacing at the corpus radius-law density (Reading; radius law underived) gives a_kin = (9pi/8)^(2/3) m_pi^2/(6 m_N) = 8.025 MeV -> remaining curvature 0.28; mean-field odd-even A*(D3e-D3o) predicted 32.1, measured 31.6/35.5. Pairing gap at odd centres NOT derived (needs G). Q_beta- median 176% -> 68%. Total binding worse (29.7 -> 32.6%) because of qou-h1e0. Nothing wired; wiring needs a Lean conjecture class + owner call. Audit docs/audits/2026-12-04-pauli-ladder-asymmetry-and-odd-even.md.

2026-12-04 (PR #11267, issue #11263, composite Q_beta ablation): on production B_pred the composite beta-minus median is 176 % (not the 60.5 % scorecard, which sits on the old weak Coulomb). Diagnostic reading over 1009 transitions: asymmetry step missing ~14.0 MeV coefficient, stable across all three binding columns; Coulomb gradient right. The ~3 MeV per-transition constant is NOT its own term: a surface-symmetry shape (N-Z)^2/A^(4/3) absorbs it (rms 2.886 vs 2.929 MeV), so it belongs here as the A-dependence of the missing symmetry energy (volume ~21 MeV, surface ~-27 MeV in the reading). Supplying this gradient alone would take composite Q_beta 176 % -> 54 % (diagnostic ceiling). Preregistered pass test in docs/audits/2026-12-04-composite-qbeta-error-ablation.md section 5.
## 2026-12-04 oscillator-shell spacing + pairing shape (PR #11277)
Corpus oscillator shells (N+1)(N+2) with radius-law hbar*omega give A*d 59/56/53 MeV (A=40/100/208) vs Fermi gas 64.2: spacing scale has a discrete corpus route (still Reading via radius law). Shells remove 65% of the missing 8.30 curvature; degenerate shells give no mean-field odd-even (needs in-shell splitting, qou-jn4w). Pairing gap slope d lnD3/d lnA = -0.220 (residual = AME), outside the preregistered A^-1/3 window [-0.40,-0.25], far from SEMF -0.5. Pairing strength G not derived (scope-a negative). Audit docs/audits/2026-12-04-ladder-spacing-and-pairing-shape.md.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-v2om` by the owner-approved 2026-11-22 rule (orphans get a topical epic): binding asymmetry GAP; same epic. Old parent: none.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a derivation of the missing symmetry-energy curvature (about 8.30 MeV per (N-Z)^2/A); the ladder spacing that supplies it rests on an underived radius law.

## 2026-12-23 claimed (thread "Derive the asymmetry and pairing energy", session https://claude.ai/code/session_01Qmmkt7Esad6VGmhmBH7qnK)
Question taken: can the packed one-nucleon-per-site network give the missing symmetry energy or any pairing strength? Lean first, over commutative rings; no measured value enters. Not taken: qou-qve5 and qou-8d6i (other threads), the bond weight, the shell term.

## 2026-12-23 result (thread "Derive the asymmetry and pairing energy")
With one nucleon per site, any hop between sites has zero compression to the packed states (Lean `PackedNetworkNoTransfer`: `CAR.hop_compression`). So the kinetic half of the symmetry energy cannot come from the bond network; it needs the premise that nucleons spread over several sites, with a hop size (through d) and a double-occupancy cost U. At second order label exchange survives (`CAR.hop_mul_hop`). For filled levels the sign of the symmetry term is proved for any non-decreasing spectrum (`LevelFillingAnySpectrum.sym_nonneg`). Not excluded: another like/unlike bond weight. Still open: the hop, U, d.
On branch claude/project-thread-tlhozq, 802a3f71d1; audit docs/audits/2026-12-23-packed-network-asymmetry-pairing.md. Owner card pending on the PR.

## 2026-12-23 PR 18356 with the merge steward
Head b3988ff79f, issue #18350, owner tap 13:55:25Z covers the merge. Follow-up (owner tap 13:57:41Z, "Yes, derive both quantities"), not yet in a PR: hop t = hbar^2/(4 m d^2) and on-site cost U = 7/6 or 3/2 of the Delta-N splitting, on premises H1-H3 of the note 2026-12-23-hop-size-and-on-site-cost.md. U/t is about 138, so nucleons stay one per site; hopping gives at most 288 t^2/U, about 4.8 MeV per nucleon, against 8.3 missing. Bean stays open: needs more sites than nucleons, or another premise.

## 2026-12-23 PR 18416 merged (3499993eea), claim released
The hop and on-site cost result is on main: docs/audits/2026-12-23-hop-size-and-on-site-cost.md, Lean `QOU/Nuclear/OnSiteCostAndHop.lean`. This bean stays open. Open work: a derivation with more sites than nucleons (or another premise for the kinetic part), the spacing d, and the pairing strength G. Not in Lean: the operator-norm step of the 288 t^2/U bound.

2026-12-24: held for accuracy (owner, 2026-12-23 16:00Z): what is left changes how a predicted value is derived, so ask on a card before a pull request.

## 2026-12-24 claimed again (thread "Derive the asymmetry and pairing energy", session https://claude.ai/code/session_01Qmmkt7Esad6VGmhmBH7qnK)
The linear part is twice the quadratic one for bonds and one-shell pairing (Lean `IsospinSectorBondCount`, `IsovectorPairingIsospin`). The underived second half of production's coefficient and kappa_ss can be replaced by the model's bonds, 4.4 to 5.0 MeV; the medians then become 1.35 / 30.4 / 16.7 percent (binding / beta / alpha), or 0.95 / 21.7 / 17.7 with the kinetic linear part, which is a premise (strong isovector pairing). Production: 0.54 / 12.0 / 17.9. Not wired.
Branch claude/project-thread-tlhozq; audit docs/audits/2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md; probe computations/probes/isospin_symmetric_symmetry_term/. No PR yet: owner card first.

2026-12-24, later: the canted isospin state (lowest state with one isospin direction per site; Lean `CantedIsospinTetrahedron`) replaces the placement average. Bond coefficient 6.4 to 7.8 MeV; with a_kin D^2/A alone 0.60 / 22.2 / 18.4 percent. Assumes the product-state rule. Left: beta energies about 1 MeV too large, near constant in A. A Weyl surface factor on a_kin was tested and its sign is not fixed by the model.

2026-12-24, correction: the canted bonds and a_kin D^2/A exclude each other (Lean `CantedHopOverlap.motion_never_raises`), so 0.60 percent is not evidence for the sum. Consistent states give a bulk coefficient of 8 to 11 MeV, against 23 for the sum. Next: a pair that attracts and cannot share a site.

2026-12-24, finer spacing: at r0 = 1.172 fm motion costs 16.0 to 20.4 MeV per nucleon against 15.4 from all bonds, at every spacing tried; coefficient 7.4 MeV and no gap at the mode spacing 1.414 fm (docs/audits/2026-12-24-finer-spacing.md). Open choice: bond energies are net (motion included), or an attraction of 16 MeV or more per nucleon is missing.

2026-12-24, owner ruling 07:09:53Z: bond energies are net (motion included). Under it the bulk symmetry coefficient is a_kin 11.67 + bonds 6.16 = 17.8 MeV against 23.3 in production; 5.5 MeV not derived. Open: how the motion energy is shared between like and unlike bonds. Note and Lean (NetBondSymmetryTerm) wait for PR 18747 to merge.

2026-12-24: share of motion in the bonds. Inside the nucleus it is equal per pair at N = Z; with the bond law to first order the bulk symmetry coefficient is 20.2 MeV (bonds act on pairs alike in space only) or 15.9 (on all pairs), against 23.4 in production. Open: which pairs a bond acts on. The isolated-pair rule (22.3) is not used, its motion is 2 to 3 times too large.

2026-12-24: with bonds and cells at the neighbour distance (the model counting) the bulk symmetry coefficient is 16.9 MeV, replacing 15.9 and 20.2; 6.4 MeV of production not derived.

2026-12-24, after the owner asked for derivation from first principles (07:39:36Z): NOT DERIVED. 15.9, 16.9, 20.2 and 32.6 MeV differ only by the rule for which nucleons share a bond; no operator fixes it. No more variants. Next link: the pair operator on spin, isospin and position from the postulates (docs/audits/2026-12-24-symmetry-term-assumptions.md, on the branch, waits for PR 18747).

2026-12-24: w_like/w_pn = 0.788 averages over all six-strand flavour states (20 pn, 15 pp); only 8 and 4 of them are two nucleons (isospin doublets). On those the ratio is 4.41 and the isospin 0 weight is negative. The pair word has no spin and no position. Probe pair_word_two_nucleon_states (branch, waits for PR 18747).

## 2026-12-25 note from thread "Derive the missing strong binding" (qou-h1e0), for whoever holds this bean
FCC Pauli ladder findings (on main, or on branch claude/h1e0-layer-spacing-cojh; nothing wired):
- The exact ladder on the FCC taxicab layers (four spin-isospin cosets, per-label counts C(N+2,2), closures 4,16,40,80,140,224; Lean FccLayerOscillatorCount) is piecewise LINEAR in |N-Z| at real nuclei (Lean LadderTransferLinear): one level per nucleon moved across a closed layer, zero within an open layer. Its smooth average is quadratic, about 5.7 D^2/A MeV at the corpus hbar*omega(A).
- With step = corpus hbar*omega(A) (shell-term value) it fixes the light neutron-rich band (median +20.9% -> -0.3%) but overbinds A>150 (mean 0.94% -> 2.92%) (computations/probes/quartet_count_shape/RESULTS-layer-quantum-ladder.md). Along isobars the base (with the quartet term) still overbinds at a ladder-sized slope (heavy 2.43 vs 2.38 MeV per |D|, post hoc), so the heavy miss is a D-independent shortfall, not a double count with the quartet Wigner term (1.588 MeV per |D|).
- Layer-signature test (preregistered 8901a48283): at matched |N-Z| there is no oscillator-layer fine structure in the residual (p = 0.25 without the shell term); the production shell term carries spin-orbit steps (28, 50, 82, 126) with the opposite sign. So only the smooth a_kin part is left for a ladder; its scale (epsilon of docs/audits/2026-12-23-pauli-ladder-spacing-not-fixed.md) stays free.
Audit: docs/audits/2026-12-25-layer-spacing-exact-ladder.md (branch claude/h1e0-layer-spacing-cojh).

2026-12-26: PR 18747 merged. Two-strand main term of the action = c (q - 1/q)^2 ([2] - e), Lean (TwoStrandReebBond). On two nucleons: isospin 1 gives c (d-2)(d^2-2), isospin 0 gives -2c (d-2)(d+1), d = [2]. The single bond e on two nucleons depends on the inner channel (TwoNucleonBondCompression). Not an energy yet: c, the state, ordinary spin and distance are open. The averages 2/3 and 4/9 are withdrawn. The 0.788 error concerns production's old word, not e. Note docs/audits/2026-12-24-two-nucleon-bond-operator.md, branch claude/project-thread-tlhozq.

2026-12-26: on A nucleon doublets of total isospin T the action's main term is c (f(2T) - A f(1)), f(n) = q^(n+1) + q^(-n-1) - [2] (thread "Derive the unpaired proton-neutron pull", Lean given f; naturality is an argument). To lowest order in ln q, f(2T) = 4 (ln q)^2 T(T+1). So it has the T(T+1) form of a symmetry term, no pairing term of its own, and no dependence on nuclear size. Not an energy: c and its sign, the state and distance are open.

2026-12-26: the paper's Hamiltonian on levels of total isospin, with the constructed N (one spinor strand), so c = 1/[2]. The sign of the isospin dependence is not settled: at clock rate one (L2 - L0) isospin 1 lies below isospin 0; at unit clock momentum it lies above on the lower-spin level. Missing: the clock momentum of a nucleus, its level and norm, a spin action independent of isospin, distance. Lean TwoNucleonHamiltonianLevels, note docs/audits/2026-12-26-two-nucleon-hamiltonian-levels.md (local commit, not pushed: outside the open card).

2026-12-27: PR 20238 (two-nucleon operator) merged. TwoNucleonHamiltonianLevels waits for the owner's card before a pull request.

2026-12-27: PR 20322 (sign of the isospin term not fixed by the Hamiltonian) merged. Still open, not derived: clock momentum of a nucleus, its state, a spin action independent of isospin, distance.

2026-12-27: conditional on equal inner weights (from a second strand label) and an attractive bond energy, the bond e puts isospin 0 below isospin 1 for every q and gives a positive T(T+1) term. No size: the bond energy g and its range are open. No like-nucleon pairing at first order. Lean BondIsospinOrder, docs/audits/2026-12-27-bond-isospin-order.md, branch claude/project-thread-tlhozq, no PR.
