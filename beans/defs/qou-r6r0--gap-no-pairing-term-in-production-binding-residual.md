---
# qou-r6r0
$schema: bean/1.0.0
title: 'GAP: no pairing term in production binding (residual ~ +10/sqrt(A) MeV)'
status: in-progress
type: task
created_at: 2026-12-04T06:50:22Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-v2g3
targets:
    - 'conj:t1-interface-pairing'
---

Opened from docs/audits/2026-12-04-binding-error-anatomy.md (owner card 2026-12-04, option B: open derivation work). Production B_pred now uses the corpus Coulomb (coulomb_energy_mev), so the residual is visible. Derive from the corpus; textbook coefficients are comparison only and must not be wired. Probe: computations/probes/binding_error_anatomy/. Related: qou-nvoq (A4 pairing = Delta_lambda chirality sign), qou-mgq3 (magic numbers).

## 2026-12-04 light-band finding (PR #11229)
Light band (A<=16) +17.3% is the asymmetry defect: |N-Z|<=1 rows are -8.2% (underbound), |N-Z|>=2 rows +28.8%. Model isobar slope ~1/3 of needed; like-nucleon edges (0.788 x pn) carry the surplus (post hoc: like=0 gives -4.6%, diagnostic only). Pairing part: odd-odd far rows +62%. Audit docs/audits/2026-12-04-light-band-overbinding.md.

## 2026-12-04 Pauli-ladder result (PR #11262, issue #11261)
Residual split: missing isobar curvature 8.30 MeV per (N-Z)^2/A (model 10.96 of 19.26); model has no odd-even staggering. Pauli filling of a spin-paired ladder (Lean PauliLadderSymmetry.lean, Derived) with Fermi-gas spacing at the corpus radius-law density (Reading; radius law underived) gives a_kin = (9pi/8)^(2/3) m_pi^2/(6 m_N) = 8.025 MeV -> remaining curvature 0.28; mean-field odd-even A*(D3e-D3o) predicted 32.1, measured 31.6/35.5. Pairing gap at odd centres NOT derived (needs G). Q_beta- median 176% -> 68%. Total binding worse (29.7 -> 32.6%) because of qou-h1e0. Nothing wired; wiring needs a Lean conjecture class + owner call. Audit docs/audits/2026-12-04-pauli-ladder-asymmetry-and-odd-even.md.

2026-12-04 (PR #11267, issue #11263): composite beta-minus reading gives pairing step coefficient -9.2 MeV/sqrt(A) on every binding column: production has none of the pairing term. With asymmetry it sets the composite Q_beta floor near 45 % (diagnostic). Preregistered pass test in docs/audits/2026-12-04-composite-qbeta-error-ablation.md section 5.
## 2026-12-04 oscillator-shell spacing + pairing shape (PR #11277)
Corpus oscillator shells (N+1)(N+2) with radius-law hbar*omega give A*d 59/56/53 MeV (A=40/100/208) vs Fermi gas 64.2: spacing scale has a discrete corpus route (still Reading via radius law). Shells remove 65% of the missing 8.30 curvature; degenerate shells give no mean-field odd-even (needs in-shell splitting, qou-jn4w). Pairing gap slope d lnD3/d lnA = -0.220 (residual = AME), outside the preregistered A^-1/3 window [-0.40,-0.25], far from SEMF -0.5. Pairing strength G not derived (scope-a negative). Audit docs/audits/2026-12-04-ladder-spacing-and-pairing-shape.md.

## 2026-12-05 — T = 1 interface pairing wired as Conditional (PR #11746, commit c6f718edf)
Owner card "A: Yes, as a Conditional row". conj:t1-interface-pairing + Lean class PairBonus (no instance, β⁻ shifts proved). Composite β⁻ median 62.2 % → 59.0 % (771 → 773 exothermic). Light band A 17–56 not helped (38.8 → 39.5 %; needs ~2.12 MeV, P = 1.2785 is ~40 % short). Production binding unchanged. Gap stays open: P is a Reading, not derived; light-band odd-even and shell scatter remain.

## 2026-12-05 — light band is level spacing, not pairing (literature)
Satuła–Dobaczewski–Nazarewicz 1998 (nucl-th/9804060) and Bertsch et al. 2009 (arXiv 0812.0747): in light nuclei the odd-even filter carries a large mean-field level-spacing part. So the A 17–56 shortfall (2.12 needed vs 1.28) most likely belongs to the shell term (qou-jn4w), not to pairing. No A-dependent pair bonus preregistered. Ingestion of both papers waits on arxiv.org network access (403). Audit: docs/audits/2026-12-05-beta-isospin-step-anatomy.md §Light band. Next: re-run the Conditional row after PR #11776 lands.

## 2026-12-07 — remaining A-shape: isospin factor and j-resolved capacity both negative (PR #12617, issue #12616)
Adopted #12132 and #12149 (strangler fixes; 12149 stacked on 12132). Preregistration 7: literature isospin factor (Hove–Jensen–Riisager 2014, comparison only) applied to all nuclei leaves spread 35 % → 33 % (heavy fall −27 % → −16 %); post hoc Z>50 only: heavy fall −10 % but spread 39 %. Preregistration 8: (2j+1)/2 capacity of the Fermi orbit (Conditional on RadialSpinOrbitReductionHypothesis order) makes spread 84 %. Closure sees a smoothly mixed shell. Remaining: peak near A 101–150, heavy fall −27 %; the literature lead (mixed-shell level density, BCS) needs a corpus G. Audit Addenda 6–7 of docs/audits/2026-12-05-pairing-scale-from-strand-network.md. Nothing wired.

- 2026-12-07 (prereg 9, PR 12654): BCS gap equation on Nilsson levels with G·A = dim_q(27)·ε: negative (T1 median r 1.24, spread 98.7%; T2 r 2.67, 31% collapse). Uses mp.findroot, which the strangler flags; owner said find an exact route. Prereg 10: exact seniority-zero diagonalisation on an orbit tower (Arb eig, t=0,1,2), owner "Write it on the tower/filtration to keep it solvable". Full run in progress.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-v2om` by the owner-approved 2026-11-22 rule (orphans get a topical epic): binding residual GAP; epic "close the low-isotope binding defect". Old parent: none.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a derivation of the pairing strength G; the wired T = 1 bonus is a reading, not derived.

## 2026-12-23 claimed (thread "Derive the asymmetry and pairing energy", session https://claude.ai/code/session_01Qmmkt7Esad6VGmhmBH7qnK)
Question taken: can the packed one-nucleon-per-site network give the missing symmetry energy or any pairing strength? Lean first, over commutative rings; no measured value enters. Not taken: qou-qve5 and qou-8d6i (other threads), the bond weight, the shell term.

## 2026-12-23 result (thread "Derive the asymmetry and pairing energy")
Pair scattering between two sites also has zero compression to the packed states, up to a factor 2 (`CAR.pairTransfer_compression`), so G is 0 in the network as it stands. Exchange averaged over the contacts gives kappa/8 (D^2 + 8D + 6(eps+eta)) for N >= Z (`ExchangeAsymmetryPairingRatio`): the odd-nucleon step is 6 times the D^2 coefficient and falls as 1/A. The measured fall is about A^(-0.22) (comparison only), so exchange is not the whole pairing term. Still open: G once nucleons can spread.
On branch claude/project-thread-tlhozq, 802a3f71d1; audit docs/audits/2026-12-23-packed-network-asymmetry-pairing.md. Owner card pending on the PR.

## 2026-12-23 PR 18356 with the merge steward
Head b3988ff79f, issue #18350, owner tap 13:55:25Z covers the merge. Follow-up (owner tap 13:57:41Z, "Yes, derive both quantities"), not yet in a PR: hop t = hbar^2/(4 m d^2) and on-site cost U = 7/6 or 3/2 of the Delta-N splitting, on premises H1-H3 of the note 2026-12-23-hop-size-and-on-site-cost.md. U/t is about 138, so nucleons stay one per site; hopping gives at most 288 t^2/U, about 4.8 MeV per nucleon, against 8.3 missing. Bean stays open: needs more sites than nucleons, or another premise.

## 2026-12-23 PR 18416 merged (3499993eea), claim released
The hop and on-site cost result is on main: docs/audits/2026-12-23-hop-size-and-on-site-cost.md, Lean `QOU/Nuclear/OnSiteCostAndHop.lean`. This bean stays open. Open work: a derivation with more sites than nucleons (or another premise for the kinetic part), the spacing d, and the pairing strength G. Not in Lean: the operator-norm step of the 288 t^2/U bound.

2026-12-24: held for accuracy (owner, 2026-12-23 16:00Z): what is left changes how a predicted value is derived, so ask on a card before a pull request.

## 2026-12-24 claimed again (thread "Derive the asymmetry and pairing energy", session https://claude.ai/code/session_01Qmmkt7Esad6VGmhmBH7qnK)
The isospin-1 bond averaged over the Fermi surface gives G*A = 0.20 MeV against 13.2 needed, and the on-site cost enters with the opposite sign, so the bond cannot supply G. On one shell G also makes (G/2) T(T+1), so this gap and the linear symmetry term share one unknown. Open: an attraction longer in range than one spacing, or pairing between levels of a finite nucleus.
Branch claude/project-thread-tlhozq; audit docs/audits/2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md; probe computations/probes/isospin_symmetric_symmetry_term/. No PR yet: owner card first.

2026-12-24, later: between valence oscillator orbits at A = 208 the bond bounds the gap at 0.049 (protons) and 0.044 MeV (neutrons) against 0.706 in production, repulsion left out (computations/probes/model_pairing_force). A new attraction has to be derived; the alpha formation factor needs the same force.

2026-12-24, later: with triangles, tetrahedra and octahedra averaged over the surroundings the neighbour attraction is 5.23 MeV and the gap bound 0.306 and 0.281 MeV, 40 to 43 percent of production, with the site-sharing cost left out. First order in that cost is repulsive by about 13 MeV. Next: treat attraction and exclusion together.

2026-12-24, last: with sharing forbidden for the pair itself, the cell attraction gives a gap only in T2g (0.27 MeV, uniform matter); the direction-independent pair gets none (computations/probes/model_pairing_force/exclusion.py). Both this bean and qou-o16c now wait on whether nucleons can move: more sites than nucleons, or a smaller sharing cost.

2026-12-24, finer spacing: at r0 = 1.172 fm motion costs 16.0 to 20.4 MeV per nucleon against 15.4 from all bonds, at every spacing tried; coefficient 7.4 MeV and no gap at the mode spacing 1.414 fm (docs/audits/2026-12-24-finer-spacing.md). Open choice: bond energies are net (motion included), or an attraction of 16 MeV or more per nucleon is missing.

2026-12-24, owner ruling 07:09:53Z: bond energies are net, so they do not give the pair attraction that pairing needs; no pairing strength derived.

2026-12-24: net bonds mean 3.50 MeV more attraction per pair; lambda/2 at A=208 is 0.50 (p), 0.45 (n) against 0.706 if sharing a site is free; with sharing forbidden the A1g pair still has no gap, T2g 1.9 MeV.

## 2026-12-26 claimed (thread "Diagonalise the ΔN=2 deformed oscillator")
Re-claimed after more than 48 h quiet (last update 2026-12-24 02:07Z; the swarm holding it is stopped). Question taken: production's pairing has one constant left, the average gap Δ̄ = 3 w_tet/√A, since G is renormalised from Δ̄ inside the LN window. Is that term derivable, or already supplied by the like-bond network (issue #18788: about 71 % of ⁴He's term may be counted twice)? First step: measure the odd-even staggering the production binding gives with the explicit term removed, model-internal only, and compare it with 3 w_tet/√A. Preregistered before any number; no measured value enters the comparison.

## 2026-12-26 result and claim released (thread "Diagonalise the ΔN=2 deformed oscillator")
Read on main c86e9601bd (`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`).
- **G is not a separate constant.** Production and c1bP fix G inside the LN window from the average gap, 1/G = Σ_{m=1}^{10} 1/√(((m − ½)d̃)² + Δ̄²). So G is an exact function of Δ̄, d̃ and the window; nothing about G is left beyond Δ̄. Stages 20–23 of qou-11j1 dealt with the window.
- **Δ̄ = 3 w_tet/√A is the one constant left, and it is not derivable on the current premises.** In the bulk formula (A > 16), the only odd-even source is `pair_four_parity(3 w_tet/√A, …)`. The volume, surface, symmetry, shell, octupole and Coulomb terms have no parity dependence. `pauli_4n_core_and_seniority_blocking_mev` only scales g_pair (even blocking). So there is no double count in the bulk; the ⁴He one (issue #18788) is a light-regime matter. Deriving Δ̄ needs a pair attraction, and the owner's ruling of 2026-12-24 07:09:53Z (bond energies are net) removes the only one the network had (see the 2026-12-23/24 notes above). That 3 w_tet ≈ 12 MeV is close to Bohr–Mottelson's 12 MeV is a closeness to a fitted constant, so it cannot be used to choose.
- Nothing computed or wired. This stays open until a new attraction premise exists, which is the owner's call. Claim released.

2026-12-26: PR 18747 merged. Two-strand main term of the action = c (q - 1/q)^2 ([2] - e), Lean (TwoStrandReebBond). On two nucleons: isospin 1 gives c (d-2)(d^2-2), isospin 0 gives -2c (d-2)(d+1), d = [2]. The single bond e on two nucleons depends on the inner channel (TwoNucleonBondCompression). Not an energy yet: c, the state, ordinary spin and distance are open. The averages 2/3 and 4/9 are withdrawn. The 0.788 error concerns production's old word, not e. Note docs/audits/2026-12-24-two-nucleon-bond-operator.md, branch claude/project-thread-tlhozq.

2026-12-26: on A nucleon doublets of total isospin T the action's main term is c (f(2T) - A f(1)), f(n) = q^(n+1) + q^(-n-1) - [2] (thread "Derive the unpaired proton-neutron pull", Lean given f; naturality is an argument). To lowest order in ln q, f(2T) = 4 (ln q)^2 T(T+1). So it has the T(T+1) form of a symmetry term, no pairing term of its own, and no dependence on nuclear size. Not an energy: c and its sign, the state and distance are open.

2026-12-26: the paper's Hamiltonian on levels of total isospin, with the constructed N (one spinor strand), so c = 1/[2]. The sign of the isospin dependence is not settled: at clock rate one (L2 - L0) isospin 1 lies below isospin 0; at unit clock momentum it lies above on the lower-spin level. Missing: the clock momentum of a nucleus, its level and norm, a spin action independent of isospin, distance. Lean TwoNucleonHamiltonianLevels, note docs/audits/2026-12-26-two-nucleon-hamiltonian-levels.md (local commit, not pushed: outside the open card).

2026-12-27: PR 20238 (two-nucleon operator) merged. TwoNucleonHamiltonianLevels waits for the owner's card before a pull request.

2026-12-27: PR 20322 (sign of the isospin term not fixed by the Hamiltonian) merged. Still open, not derived: clock momentum of a nucleus, its state, a spin action independent of isospin, distance.

2026-12-27: conditional on equal inner weights (from a second strand label) and an attractive bond energy, the bond e puts isospin 0 below isospin 1 for every q and gives a positive T(T+1) term. No size: the bond energy g and its range are open. No like-nucleon pairing at first order. Lean BondIsospinOrder, docs/audits/2026-12-27-bond-isospin-order.md, branch claude/project-thread-tlhozq, no PR.

## 2027-01-01 18:15Z claimed (thread "Drain the open-conjectures milestones")
Sorting this conjecture under the owner's 2027-01-01 rule (choice or programme -> definition; reading -> remark; proved fact plus reading -> proposition plus remark; real open question stays). Content change goes to the owner on a card before any PR.
