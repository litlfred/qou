# Loose ends and possible directions (survey, 2026-12-06)

Issue: qou#12486. Scope: a survey. Nothing is derived, wired, merged or renamed; no number, pin, witness or Lean file changes. Model register: names like "proton", "muon", "neutron" are constructions in the model; physics enters only at the comparison with AME2020, CODATA 2022 or PDG.

## 0. How this was built, and what it does not cover

Read: project memory notes (about 150), the handoff bean `qou-cohd` (head and tail only; its middle thread sections were skimmed, not all read), bean `qou-undc`, the audits dated 2026-12-03 to 2026-12-06 (file names for all; bodies for the ones cited below), `docs/audits/2026-12-06-binding-gaps-status.md` (the complete binding status, PR/issue 12278), `/mnt/project-files/exact-forms/failed-assertions-triage.md`, `/mnt/project-files/strangler-umbrella/*`, the open PR list and open issue list at about 13:30Z.

Not done: I did not re-run any producer, probe or Lean build, so every number below is quoted from the cited file and was not re-measured. I did not read every bean (about 5,400 exist); bean statuses come from memory notes and the handoff bean and may be stale. Items marked **[UNVERIFIED]** I could not check against a repo file. Items marked **[SPECULATION]** are my own suggestions, not corpus results. "Literature first" was applied by pointing to the literature the cited audits already checked; I did not run a fresh library grep for the directions in section 3, so each direction carries a "corpus-grep before starting" note.

Labels: Derived, Conditional (rests on a named Lean class with no instance), Reading, Comparison, Free datum, as in the binding status doc.

## 1. Loose ends

### 1.1 Binding and shell (details in the 2026-12-06 binding status doc; only the pointer rows are here)

| # | Open class | Bean / PR | Owner thread | What blocks it | Cheapest next test |
|---|---|---|---|---|---|
| B1 | Edge-share exponent: production share 1/2 gives 6.11 % mean; z_D^(n_t/n_e) gives 3.92 % but the cell count is underived; at least a dozen per-edge weight attempts failed (12136 to 12272) | qou-h1e0, qou-brng; PRs 12238, 12242, 12425 (one-cell Conditional, merged per memory) | edge-share threads | exponent is a count choice; per-edge rules cannot see the edges-versus-cells split | Derive the cell count as a state-sum on the complex (docs `2026-12-06-edge-share-state-sum-euler.md`, `-cell-principle.md` exist); otherwise leave it a named Lean class |
| B2 | Asymmetry and Wigner cusp: model has 0.54 of AME coefficient; ladder plus share gives 3.43 % mean but light nuclei double (14.3 to 27.3 %) | qou-o16c; PR 12275 (open), 12273 | "Derive nuclear asymmetry term" | A-shape falls with A while AME rises; uncapped class in 12275 not compiled there | Compile the class with the capped exponent (5.23 / 4.78 %) and explain the light doubling before merging |
| B3 | Alpha-multiple over-binding (8Be minus 2 4He = +4.39 vs about 0 MeV; 16O/20Ne about +25 MeV) | issues 12344, 12393; PRs 12347, 12390, 12394 (negative) | "Close nuclear binding accuracy gaps" | no share, cap or weight fixes 8Be, 12C, 16O, 20Ne together; FCC placement has no canonical rule | Derived count of alpha-alpha contacts (Hafstad-Teller style) before any weight |
| B4 | Bond length d and Coulomb scale; d and c(A) are one datum | qou-mbfv; PR 12152; docs `2026-12-06-bond-length-*` (five audits) | bond-length thread | needs a repulsive partner, epsilon (U-1), mass ratio; Lindemann no-go on rational d | none cheap; do not tune d |
| B5 | Shell closures N = 50, 82, 126 and spin-orbit factor 1/2 | qou-jn4w; PRs 12145, 12343 | shell thread | factor 1/2 underived (7 PRs); shell term net harmful outside A = 16..20 | test whether any rule beats zero on magic +-2; else make it a free-datum row |
| B6 | Pairing scale (x29.7 off every derived trial) | qou-r6r0; PRs 12132, 12149 | pairing thread | derived pair strength; scored on staggering not the mean | count j = 0 channels in the (3,3) web (outside swarm's recommendation) |
| B7 | 2H, 3H under-bound (-48.8 %, -29.8 %) | issue 12117 | none live | not a twist; scale E+ carries A <= 3 | treat as a model defect to explain |
| B8 | Heavy-nucleus kinetic/binding scale under U-1 (data needs x1.53, bond counts give x1.28) | outside question 1 (card in outside project); PR 11751 held (regenerated masses; isotope error 0.84 to 10.8 %) | none | U-1 and kinetic term | only owner can pick; see 1.5 |

### 1.2 Masses, beta decay, calibration inputs

| # | Open class | Bean / PR | Owner thread | What blocks it | Cheapest next test |
|---|---|---|---|---|---|
| M1 | **Proton "12" is a fit** (owner 2026-11-18). m_p = 2(m_mu F_Bor - 6 m_e). Round trip at the proton pin is exact; at the muon pin m_p is -243.9 ppb. The muon error +211.2 ppb is entirely the 11.614 ppb split between the two q0 pins | PR 12445 (decomposition); issues 12471 (RGB colour test), 12480/12481 (decay-fold test, negative); `proton-twelve-term-derivation-search`, `muon-identity-correction-scope-a-negative` | mass thread "1Eb7" | the constant that makes m_p exact at the muon pin is 11.99955223542 (delta 4.4776e-4 m_e); every derived muon-side correction is 5 to 7 orders too large; seven preregistered counts on beta_Bor give no 12 | none cheap. A signed bar-even lift is the only class left per the no-go note `mu-p-positive-dressing-no-go` |
| M2 | **Neutron +177 ppm cell** (m_n offset +0.166 MeV) is 100 % the scored Q_beta excess (0.94834 vs 0.78233 MeV) | issue 12418, PR 12419 (merged per memory); qou-iagg, qou-v3oz | neutron thread | Q needs factor 0.8249; tests in E0, gyrator/RLC, EM insertion all scope-(a) negative; EM insertion closes only 23 to 34 % | Owner call: lumped Q versus separate strong + EM bookkeeping (open) |
| M3 | Q_beta missing structure; needed multiplier 2.2360116 vs sqrt(5) = 2.2360680 (rel 2.5e-5, not within error) | issue (sqrt5 premise), qou-99qc (never close), qou-cds1 | Q_beta threads | sqrt(5) is not exact; per-state normalisation PR 11700 (owner tapped per handoff, still listed open); y3 Markov positivity gap | pre-register the per-state normalisation against the Gram-inverse pairing (qou-jbnv item) |
| M4 | tau_n: inner gamma-W box Delta_R^V not derivable now (needs Y = 1/3, now Conditional N41; scales M_Z, m_A, C_Born, A_g have no model counterpart) | qou-serz, qou-jbnv, qou-ibx1; PR 11766 | none live (thread done) | needs a hadronic-scale input the model lacks | Gram-inverse g_A pairing on TL_3(q0), preregistered |
| M5 | **Beta decay error floor**: 99 % of composite beta-minus Q error is the binding difference; uniform deficit cancels, isospin slope survives; median 129.5 % on the contact budget (was 166 % committed) | PR 12144 (open), 12046; qou-isow/ewhv completed | beta thread | binding gaps B1 and B2 | ACCURACY.md Table 3.4b production row is stale (166.8 % vs live 129.5 %); regeneration is an accuracy-owner call |
| M6 | **c_3 and CODATA 2022**: Q_beta(n) target moved AME-2020 to CODATA-2022 (+190.852 ppb); c_3 proton -2.0693 to -1.7605, sigma 0.786; committed c_3 corpus (-2.0693, -2.0202) is stale. The mismatch is AME2020 to CODATA2022, **not** 2018 to 2022 | qou-cds1, qou-xyk3; PR 12448 (re-derive, merged per memory), audit `2026-12-06-codata2022-c3-corpus-trace.md` | exact-forms thread | upstream witness re-baseline; 2 to 4 assertions (c3-swing-selfdual-pole-vs-ladder, kc19-phib-departure-bridge, muon-anchor attribution, h1-significance) | confirm on main which of those four are now green; re-baseline the rest in one PR |
| M7 | E0 scale: U-1 W_e = q(q-1) named Reading, no numbers change; U-2 tr_D(e) is the only candidate with a regular L | PR 11276 merged; owner must be asked before recording U-2 | E0 thread | owner consent | one card (see D-list) |
| M8 | Facet-capacitor scale: epsilon, g and the charge unit are one free datum (0 hits in 48 preregistered trials) | qou-fcep; issue 12340 | facet thread | fixed only by the Reading "one strand quantum stores E0" | none; owner wants it derived |
| M9 | Electron mass origin: m_e is CAL-1; L times W = 1/(2 q^2); f-sum stiffness functionals negative | qou-2k68, qou-ku91 | electron thread | kinetic functional for L; no single trace of the electron word gives L | state/position outside the electron word (suggested in memory) |
| M10 | m_K/m_pi (the only scoreable L2 win) is truncation-fitted and alpha_em-sorry-conditional, so 0 of 6 unconditional | `2026-08-22-mK-mpi-l2-red-team.md` | none live | Witten-kappa Gram determinant `sorry` | only if owner prioritises |
| M11 | Strange breaking m_s / m-hat (a/c): not derived; N26 forces K and pi to one word | qou-mk34, PR 11808, 11777 | none live | scope (b): any D-trace ratio is +-2^m at q = 1 | none |

### 1.3 Mathematics, Lean, corpus health

| # | Open class | Bean / PR | Owner thread | What blocks it | Cheapest next test |
|---|---|---|---|---|---|
| L1 | KZPullbackGenerators n = 3: class is equivalent to the Hecke quadratic, strengthened to the KZ-tied class (PR 11176); no substrate instance; B (construct the connection) blocked on a framework connection object; C (common conjugator) equivalent to braid relation | qou-undc, qou-d0qq; issue 11169 | none live | a framework connection object | Probe whether the lasso conjugators differ by a central element (cheap, exact Fractions) **[SPECULATION]** |
| L2 | Associator (Drinfeld/KZ, cubic order): **negative for trace quantities** (braid defect in H3(q) is exactly zero; traces gauge-invariant). Non-trace quantities (open-path/Stokes, KZ n = 3, qou-undc) remain **untested** | issue 12482, PR 12483 | associator thread | trace-gauge invariance | test the Stokes/open-path quantities; this is the honest remaining half |
| L3 | Neumann-Zagier flattening for the W12 plumbing star: Lean datum (Q,I) Lagrangian, Smith form diag(1,1,1,5); **W12 is not hyperbolic and has no triangulation NZ datum** | issue 12477, PR 12478 (stacked on 12401) | W12 thread | no triangulation | NZ datum for the hyperbolic pieces only (figure-eight 4_1), where Kashaev/volume already live |
| L4 | Strangler per-theorem debt: **8021 vs baseline 7093 (+949, 117 files grew)**; baseline must not be edited. Largest growth in S2 MassTheory (BlochDefectCalculus +25, FiveTwoHornSplit +22, BlochDefectJetAssembly +19) and S1 (FiveTwoCollisionExact +11) | issue 12311; PRs 12328, 12348, 12387, 12456, 12464, 12475, 12476, 12479, 12467, 12468, 12469; qou-ifwe umbrella | strangler threads | each module needs an owner option pick | per-theorem plan in `/mnt/project-files/strangler-umbrella/per-theorem-paydown-plan-2026-12-06.md` |
| L5 | Carlson / Bohr-Mollerup: CarlsonTheorem 24, CarlsonReduction 10, GammaMultiplication 11 (34 for the first two); only 1 to 2 of 24 can go to Core; no held source proves Carlson (Boas, Titchmarsh, Artin are outside the library) | carlson-scoping-2026-12-06.md; a card is open per memory | strangler analytic thread | sources not held; arxiv.org blocked | owner action: ingest Boas/Titchmarsh or accept the analytic debt |
| L6 | Sibling-file axioms: library has 0 axioms, 38 left in content-block siblings, one false | qou-zfhp, qou-i6cn | axiom thread | triage doc `2026-12-05-sibling-axiom-triage.md` | prove or demote the one false axiom first |
| L7 | Other strangler epics: qou-4ljd (local classical use, PR 11832 draft), qou-8h7w (1,567 noncomputable defs; 712 keyword-only), qou-wb99 (Zorn), qou-b18u (choice in proofs, PR 11780 draft), base-ring BR batches, qou-j0w1 KG backfill (392 Transcendental modules) | as listed | one thread each | per-epic | none beyond their own plans |
| L8 | **Failed assertions triage (148 witnesses)**: about 15 fixed, about 90 documented negatives (fail by design), **about 43 unresolved** in six root causes: (1) convention-C-era narrative, needs retire-or-rederive (user ruled "Retired convention C", PRs 12441, 12449); (2) CODATA-2022 c_3 corpus (= M6); (3) stale hardcoded expectations, re-pin would be fitting (gap-a4-T2 1.0653 vs 0.6293, rho-k-h3a, colour-weighting-across-mixed-nuclei, ...); (4) needs pyhecke_native/clarabel/PDF (cannot run here); (5) stale thesis, retirement needs owner consent (qbeta-nucleon-crossing-count-contradiction, character-closure, em-coupling, qbeta-zd-rescore-price); (6) **real disagreements**: all-nuclides-wedderburn-spectral-v2 (2.1e-3 vs 1e-28), two-term-qed-isotope (numeric vs a Lean theorem), per-irrep-pole 4He-H12 / tritium-H9 (18Z+21N+1 vs 16Z+20N+2, bean qou-g94g), chi-convention-audit, alpha_em (2), deltalambda extensivity | PR 12421 (merged per memory) | exact-forms thread | owner decisions on groups 1, 3, 5; diagnosis for group 6 | start with group 6 (real numeric vs Lean disagreement is the one most likely to hide a defect) |
| L9 | Braid-word gate: 0 derivable, 21 first-principles, 3 unclear; annotation class is the owner's call | `braid-word-annotation-proposals.md` | exact-forms thread | owner decision | one card |
| L10 | Red-team items: spectral sequence stops at E3/E5/E7 (not E2); no c_k tail bound exists | qou-533j, qou-alds | none live | no tail bound | none cheap |
| L11 | Exactness drain is recurring: new probes reopen the non-exact gate; open children sdx1, sdx4, sdx8, sdx10, sdx12, sdx13 | milestone qou-sdx0 | exact-forms thread | none (steady-state) | trap: never `--rebaseline` |

### 1.4 Named choices and structure (the N-register)

| # | Open class | Source | Status |
|---|---|---|---|
| N1 | N34 rank-3 W is an axiom datum read as colour (N30) and as flavour (multiplet row); flagged unresolved | `2026-12-05-named-choices-sm-eightfold-strangler.md`, eightfold status report | Selected, not derived. The N30 weak-braid parameter (colour q = t^3; if weak also t^3 the two mixed pair channels coincide) is **unstated**; PR 11956 |
| N2 | N42 neutral line of V (picks sin^2 theta_W = 3/8): Higgs and Furey routes reduce to N42 again | PR 11837 (negative), qou-v42n | open |
| N3 | Q_e = -1 is a convention (owner 2026-12-05 10:34Z); deriving the sign is open | qou-h0zz | open |
| N4 | n-p strong unit x2; G5 isospin state (exchange sign, forced only by a spin-space tensor coupling); Coulomb shape A >= 5 | memory notes `g5-*`, `np-*` | open |
| N5 | y3 for the Q_beta epsilon; C9-Lambda scale (no forcing principle) | `y3-markov-positivity-gap`, `c9-lambda-scale` | open |
| N6 | Graviton stays undefined in Lean, marked open (owner ruled; PR 11740 open) | qou-9x7m | recorded |
| N7 | Mathematical parts of the 26 SM parameters: 3 calibrations, 1 clean ratio (m_tau/m_e), 1 constant (sin^2 theta_W(0) = 3/8 given N8, N42), about 5 Conditional, the rest Open (CKM, PMNS, alpha_s, Higgs, c, b, t, neutrino) | eightfold SM status report | open; top-quark row restore is an outside card |

### 1.5 Held, unmerged and waiting-on-user items

Open PRs that matter (from the list at about 13:30Z; draft = draft):

| PR | What | State |
|---|---|---|
| 10883 | Derived FccDiscretePoissonCoulomb (CAL-3), Joyce-Mano recurrence | draft, **held by owner** |
| 11751 | regenerated masses under U-1 | held |
| 11696, 11700, 11727, 11730, 11733, 11740 | axiom/core-definition/master-parameter items that need the owner's own tap (handoff says some were already tapped; they were still open in the list) | open **[UNVERIFIED which are tapped]** |
| 11748 | swarm handover notes | open |
| 12275 | ladder plus edge share combined | open |
| 12144 | beta accuracy table on contact budget | open |
| 9400 | Lean v4.24.0 to v4.35.0 for Verso Blueprint | draft since the earlier project; stale |
| 10969, 11218, 11106, 10664, 10504, 10497, 10492, 10488, 10309, 10305, 10162, 10137, 10117 | older drafts | stale; worth a keep/close card |

Owner actions pending (from the handoff bean): enable GitHub Pages and switch default branch on litlfred/mathlib4; allow arxiv.org (needed for Morrison thesis 0704.1503 and the Carlson/Hasse/Sondow sources); install the Claude GitHub App on who-iris; triage 208 Miller's-law flagged places; answer the shell thread's bond-range question; Carlson (34 debt) card; the six outside-project cards listed in the handoff (pairing route, top-quark row, N26 rule, kaon-pion route, strangler merge block, N17 reword).

## 2. Negatives never fully closed (scope-labelled)

All are scope (a) unless stated; none excludes an ingredient.

- Associator / trace quantities: closed for traces (L2); non-trace untested.
- Positive dressings of the muon or proton identity: wrong direction (`mu-p-positive-dressing-no-go`); **signed lifts of the 6 remain untested**.
- Per-edge weights for the edge share (12136 to 12272): the lesson recorded is that s tends to 1 for few cells and z_D for many, and a per-edge rule cannot see the edges/cells split. The class "state-sum on the complex" is the only family left.
- Shell/spin-orbit: knot tests, Dirac l.s, Nilsson point, centrifugal sign, square well all negative; factor 1/2 underived. Scope (b) invariant: Dirac oscillator gives l.s = -2 hbar Omega independent of q.
- Pauli column cap (a3-pauli-column-cap), connected channel, zero-point spread: negative; binding lives only in the connected channel (memory notes).
- Electron: magnon kinetic, f-sum stiffness (scope b: tracial state), localisation trace scan negative.
- Neutron: Delta_R^V (needs Y = 1/3), EM insertion, network, q-step in E0: negative; proton 12: RGB colour test and decay-fold test negative (PR 12481).
- Adelic mass tower / trace formula: answer no (PR 12083).
- Mass-gap literature review: no held paper closes a gap (918 library documents re-reviewed).

## 3. Possible new directions, ranked

Each lists literature pointers already on record, expected payoff, risk, and the thread that would own it. **[SPECULATION]** means the direction is my suggestion, not a corpus result. Corpus-grep before starting any of them (this survey did not run a fresh one).

| rank | Direction | Payoff | Risk | Owner | Literature pointers |
|---|---|---|---|---|---|
| 1 | **Re-baseline the c_3 and c_k witnesses on CODATA 2022** and settle which of the four dependent assertions go green. Hygiene, not new physics | clears 2 to 4 of the 43 unresolved assertions; stops stale c_3 = -2.0693 from being quoted; unblocks qou-cds1 re-score | low (mechanical, but a "never fit" check is needed: re-baselining is a restatement, not a retune) | exact-forms thread | audit `2026-12-06-codata2022-c3-corpus-trace.md` |
| 2 | **State-sum derivation of the edge-share cell count** (the only family left after a dozen per-edge failures) | largest single lever: 6.11 to 3.92 % mean, 63 % of squared error | high: six preregistered attempts failed; may end as a named class | edge-share thread | Tutte-Potts, Kennelly star-triangle, Turaev-Viro (octahedral weights queued in `2026-12-05-octahedral-turaev-viro-weight.md`); docs `yd-rmatrix-lit` |
| 3 | **Diagnose the group-6 real disagreements from failed assertions** (Wedderburn spectral v2 2.1e-3 vs 1e-28; two-term-qed-isotope numeric vs Lean; 18Z+21N+1 vs 16Z+20N+2) | these are the only items where two corpus artifacts disagree; one may be a defect | medium | exact-forms thread with qou-g94g owner | none needed; internal |
| 4 | **Close the strangler debt growth** (+949, 117 files) by paying down S2 MassTheory and by deciding the analytic modules (Carlson, Gamma) once | stops the ratchet from being the only gate on a growing number; clears a red category | medium; Carlson needs outside sources; per-module owner picks | strangler umbrella | Boas, Titchmarsh, Artin (not in library; need ingest) |
| 5 | **Associator on non-trace quantities plus qou-undc option C probe** **[SPECULATION]** | honest completion of the associator negative; may show whether lasso conjugators differ by a central element | low payoff if central; the trace-gauge argument suggests little | associator/KZ thread | Drinfeld, Kohno; `2026-12-03-triple-collision-residue-eigenvalue-route.md` |
| 6 | **Signed bar-even lift for the mu-p split** **[SPECULATION]** | would be the first non-fit route to the 11.614 ppb | high: positive dressings, hbar-derivative, decay-fold, RGB all negative; risk of selection against target | mass thread | `mu-p-positive-dressing-no-go`, Kashaev value-carrier audit |
| 7 | **Inter-alpha contact count** from Hafstad-Teller | would fix 8Be, 12C, 16O, 20Ne if a derived count exists; alpha class is 0.07 % of squared error but visible in the paper | medium; every weight tried so far is negative | binding accuracy thread | Hafstad-Teller; memory notes on 12394 |
| 8 | **NZ datum for hyperbolic pieces only** (figure-eight), reusing W12 Lean | bridges Kashaev and volume leg; W12 itself has none | low payoff for the mass path | W12 thread | Neumann-Zagier 1985 |
| 9 | **Library ingestion unblock** (arxiv.org access, Morrison 0704.1503, Carlson sources) | unblocks the skein-convention check on the Yang-Baxter table and L5 | none (owner action) | owner | `2026-12-06-qbeta-sqrt5-premise-test.md` |

## 4. Recommended directions for decision cards

Each below can become a card; the full six-part frame (what is decided, blast radius, default, per-option means/costs/risks/commits, one recommended) is for the coordinator to fill. My recommendation is a judgement, not a finding.

1. **Edge-share exponent: derive, adopt as Conditional, or park.**
   - Options: (a) one more derivation attempt via a state-sum on the complex, with a preregistered stop; (b) state z_D^(n_t/n_e) as a Lean class and wire it as a Conditional row (3.92 % mean, 12238); (c) park and keep the 1/2 row.
   - Pro/con: (a) is the only unexplored family but six attempts failed; (b) is permitted by the owner's standing rule but the cell count is a choice, so it is a Reading; (c) leaves 63 % of the squared error unexplained.
   - Default if unanswered: (c).
   - Recommendation: (a) with a written stop rule, then (b) as the fallback. Judgement.

2. **c_3 re-baseline on CODATA 2022 and the stale-expectation group.**
   - Options: (a) re-baseline the upstream c_3 witnesses and report outcomes as measured; (b) retire the dependent probes to fsh-guts (as with convention C); (c) leave red and documented.
   - Default: (c).
   - Recommendation: (a) for the four c_3 assertions only; do not re-pin group 3 (that would be fitting). Judgement.

3. **Proton "12" and the 11.614 ppb pin split: how to label it.**
   - Options: (a) keep "12 is a fit" and the two-pin accounting as the standing statement; (b) open a signed-lift search with a preregistered stop; (c) add a named-choice register entry.
   - Default: (a).
   - Recommendation: (a) plus a one-line pointer in the intro; do not start (b) before one derived candidate exists. Judgement.

4. **Strangler debt: pay down, freeze, or raise the baseline.**
   - Options: (a) per-theorem paydown starting with S2 and S1 growth; (b) freeze new Transcendental modules until debt returns to 7093; (c) raise the baseline (owner-only, against the standing rule).
   - Default: (a) continues as now.
   - Recommendation: (a) plus (b). Judgement.

5. **Unblock the literature and the real disagreements.**
   - Options: (a) allow arxiv.org and ingest Morrison 0704.1503 and Carlson sources; (b) assign a thread to the six group-6 disagreements; (c) both.
   - Default: nothing changes; the Yang-Baxter skein check and Carlson stay open.
   - Recommendation: (c); (a) costs the owner one setting.

## 5. Reproduction

All claims point to files in `docs/audits/`, `computations/probes/` or project memory. A fresh coordinator should first check which of the PRs marked "merged per memory" are on main, since memory notes are point-in-time.
