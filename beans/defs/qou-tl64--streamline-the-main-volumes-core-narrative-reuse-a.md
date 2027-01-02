---
# qou-tl64
$schema: bean/1.0.0
title: 'Streamline the main volumes: core narrative, reuse, and a destination for every other block'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T21:53:03Z
updated_at: 2027-01-02T02:10:00Z
---
Owner, 2027-01-01: is it a core point of the narrative? does it have broad reuse? assess existing content to streamline and move to MathlibContrib or speculations. Assessment only; no page moves before an owner card. Document: docs/audits/2027-01-01-streamline-core/core-narrative.md. Steps: (1) list of core claims, to the owner first; (2) support and reuse, with text links and Lean imports; (3) read the rest by chapter, one proposal and one reason per block; (4) blocks and words per chapter. Order: nuclear-interactions, mass-habiro-plancherel, mass-archimedean-realisation, knots-particles-confinement.

_2027-01-01T21:54:16Z_ — Step 1 done: 35 claims and five themes for the owner, draft https://github.com/litlfred/qou/pull/22647. Waiting for the owner's card; then step 2.

### 2027-01-01, later

- Owner decisions, relayed by the swarm manager: the 35 claims stand; all five themes stay with their main results.
- Points told in two ways: `two-ways-told.md`, sent to the manager for a card.
- First chapter proposal, knots-particles-confinement: 321 blocks to 145, 91,684 words to about 28,000, 76 results to 33. Nothing is moved.
- Corrected count over 1906 results: 290 needed by the claims, 45 more by the themes, 41 reused, 1530 to be judged. The earlier count missed the dependencies of 1018 proofs.
- Next: mass-habiro-plancherel, mass-archimedean-realisation, nuclear-interactions. To repeat the work, use `docs/audits/2027-01-01-streamline-core/scripts` on the branch of #22647.

### 2027-01-01, the first four chapters are read

- Proposals, blocks before and after (nothing is moved; the owner has not answered yet):
  - knots-particles-confinement: 321 to 145
  - mass-habiro-plancherel: 309 to 58
  - mass-archimedean-realisation: 548 to 80
  - nuclear-interactions: 547 to 119
- Points told in two ways: the owner decided; the text is in https://github.com/litlfred/qou/pull/22664, for the owner to read.
- Before any move: check that every conjecture proposed for the speculations has its work item (12, 28 and 24 in the last three chapters).
- Three conjectures that the flavour audit would put in the Recycle Bin are proposed for the speculations instead: `isospin-from-canonical-bowtie`, `qbeta-trace-counit-convergence`, `periodic-table-demand`.
- Next: Observations, because the choices of the production binding model are spread over it and nuclear-interactions.

### 2027-01-01, Observations is read; pause

- The owner accepted the plans of the first four chapters, and the main results of the five themes as listed (cards, relayed by the swarm manager). https://github.com/litlfred/qou/pull/22664 is accepted subject to a second reader.
- Fifth proposal, Observations: 430 blocks to 56, for the owner to read. 32 conjectures would go to the speculations and stay open; their beans are not checked.
- Finding: the paper has no single model of nuclear binding. Proposal: the baseline of `ACCURACY.md` (`tetrahedral_3d_simplicial`) with its premises on one page; the other rules for the share of a bond to the speculations.
- Paused here. Next, after the owner's answer: one small section as the first moving draft, read in full, so that the owner sees what a cut looks like.

## 2027-01-02
Owner, relayed by swarm manager #2: "yes to all recommnded". Observations accepted (430 to 56); binding model A (the accuracy table's baseline, on one page); def:inter-nucleon-channel-color-tube to speculations with a note; #22664: kaon ratio "selected, which is also a fit", no page says the algebra forbids a fourth generation. Both are in #22664; four result pages wait for a fresh reading by session_01EucfRo1d3Tbd3Qt1AzUh2p.
First moving draft: branch claude/move-confinement-phases-2027-01-02, five pages on the values of q at which a particle is bound; waits for the owner.
Conjectures leaving without an open bean (script, beans named on the page): nuclear 3, habiro 1, archimedean 8, observations 1. Each gets one when it moves.

### 2027-01-02, state after four cuts
Merged: cut 1 (#22744, values of q at which a particle is bound), cut 2 (#22772), cut 3 (#22789, last section of the nuclear chapter), cut 4 (#22815, composite atomic braid). Corrections on the way: #22801 (Bring's surface), #22822 (speed of sound in dense matter). Before/after pages: `docs/audits/2027-01-02-*-move-*.md`.
Next: cut 5, "Atomic Braid Mass: Discrete Symmetries and CPT Closure", branch claude/move-braid-mass-cpt-2027-01-02.
Open from cut 4: the Lean theorem `h2_wedderburn_bare_unstable_and_dressed_stable` and the header of `atomic_lp_stability.lean` claim too much in name and comment (ratio +q^-10; the dressed eigenvalues give -q^-10).
Method: a moved Lean file counts as new in the matrix ratchet; leave it in its folder. Rows for owner-rulings.md go into the request text, not into the file.

### 2027-01-02, state after six cuts
Merged: cut 5 (#22837, discrete symmetries of the atomic braid) and cut 6 (#22860, typed Garside element).
Open question kept in `rem:gram-weighted-qvalue` (speculations): is every difference of lengths Delta_k positive in the basis T_w, for every row of nucleons? It holds for all 128 cases with 2 to 5 nucleons at q = 1.1085. In the basis of the inverse crossings the same statement has the opposite sign, so the formula needs a reason for one basis.
Found on the way, not fixed: the remark on the per-nucleon channels lets a product over pairs of nucleons, an element of H_A, act on 3A strands.
Next: cut 7, "Derived Light-Atom Normal Forms".

### 2027-01-02, state after seven cuts
Merged: cut 7 (#22890, derived light-atom normal forms). Helium's two electrons are now in the chapter on molecules.
For later cuts:
- `prop:demand-stability` ends with a sentence on demand-free helium-3 and trace-minimal helium-4; the helium-4 value is a three-strand normal form, the helium-3 value is not traced.
- `rem:periodic-table-demand`, part (ii): noble gas atoms have no negative coefficient. Its own table gives helium-4 the value 0.098, so the table speaks against part (ii).
- `notation-collisions.md` says the conjecture describes |dem| = 0; it asks for the smallest |dem|.
- Empirics: `electron-shells-hopf.md` and `noble-gas-ionization-affinity.md` say as facts that the helium pair rejects a third electron. Nothing computes this.
- `def:derived-atom` gives each electron one strand; the electron word has three.
Next: cut 8, "Kirchhoff-Tellegen Port Reduction and Few-Body Primordial Binding".

_2027-01-02T15:15:00Z_ — Found while reading for cut 8 (draft 22906): `prop:kirchhoff-tellegen-ckm-light-binding`, item 3, compares 1 + 4g^2 with (1 + g^2)^2 at g_tri^2 = 2g^2, but the determinant printed above it is 1 + 3 g_tri^2 = 1 + 6g^2 there. Same sign (excess g^2(4 - g^2)). The Lean has 1 + 2(2g^2), so page and Lean need the same repair. The signs remark uses the right value. Mathlib candidates from the same pages, not yet compared with Mathlib: `sturm_liouville_summation_by_parts`, and a form for n momenta of `hall_post_k3_kinetic_decomposition`.

_2027-01-02T15:25:00Z_ — State after eight cuts: #22906 merged (few-body nuclei to the speculations). Cut 9 (thm:twisted-koszul-and-parametric-width-pullback): proposal to split, owner has not chosen, nothing moves. Cut 10 (thm:generic-qou-supertrace-diophantine-and-veltman with its Annex page): proposal to move to the speculations and shorten prose:smc-supertrace-and-veltman; card with the owner. Open with the owner: does the dark SU(7) sector have one flavour (eightfold-way and information-theory threads, supertrace theorem) or none (three-calibration-inputs-context, beyond-sm-evidence)? Next nuclear section by the plan after these: "Semidefinite selection, shell closure, and level sufficiency".

_2027-01-02T15:55:00Z_ — Cut 10 merged (#22920): vacuum supertrace in the speculations, new chapter dark-sector-questions. Still open with the owner: one flavour (that theorem, sum 0) or none (thm:koszul-uv-cutoff-and-all-six-unwanted-terms, sum +28 / +34). Cut 9 waits for the owner's choice. Cut 11 reported to the manager, nothing moved: close section sec:confinement-selection-confinement-sdp-vs (13 pages). Findings: prop:shell-closure-stability is empty, because under cost splitting the dual optimum cannot grow and under block domination it cannot shrink, so the index is constant; its own witness sigma-f-electron-shell-chain reports claim1_supported false. prop:level-sufficiency repeats rem:markov-trace-inductive-limit, and its remark takes idle strands for quark strands. rem:confinement-sdp-vs-lp has the bound the wrong way round. Mathlib candidate: markovTrace_unfold_eq.

_2027-01-02T16:15:00Z_ — Cut 11 ready as #22936 (head 2724dc5968), owner: "Yes, close it (Recommended)". Cuts paused by the manager after this one; cut 9 stays on file. Correction to the last note: markovTrace_unfold_eq was in the block file and is in the Recycle Bin; the library theorem is trFam_inclLE. Open points found on the way: (1) item 4 of conj:confinement-phase-boundaries (bean qou-cpb4) cannot stand as worded, draft card with the manager; (2) rem:confinement-category-markov-functor: not a functor as it stands, the trace is not invariant when a strand is replaced by its constituent braid (one nucleon strand 1, its three strands 0.998562 at q0); (3) rem:confinement-sdp-spectral-gap and rem:confinement-sdp-multi-operator contradict prop:confinement-sdp (always feasible; an optimum with all block multipliers zero exists); (4) audit/shell-closure-stability-probe.md still names the closed proposition; computations/probes/strand_count_is_a_two_by_two_probe.py reads a closed page and was failing before.

_2027-01-02T16:30:00Z_ — Cut 11 merged (#22936, b7d17236cb). Cuts paused. Draft texts for three remarks in Volume II and the pages that repeat them are on draft request #22647, docs/audits/2027-01-02-volume-two-draft-trace-and-semidefinite-remarks.md; the mathematics is confirmed by the second reader, the owner has not decided, no page is changed.

_2027-01-02T16:30:30Z_ — Draft for Volume II: second reader PASS for sections 1 to 8 at 1852548ed0. To remember when the pages are written: new titles in the .ts files; for the functor remark also the comment, the tag "functor", and rem:markov-trace-inductive-limit under uses. NobleGasMultiOperator is also a hypothesis of shell_closure_terminality_barrier and shell_closure_terminality (QOU/BraidsAndKnots/ShellClosureStability.lean). Later: "SDP-feasible" excludes nothing in rem:dressed-particle-properties and def:confinement-category, as the program is always feasible.

_2027-01-02T17:01:00Z_ — #22967 merged (feefbc3bb6): three remarks of Volume II corrected, conj:confinement-phase-boundaries withdrawn (owner cards 2027-01-02). Waiting for an owner card: rem:confinement-phase-stratification-interpretation, BEFORE / AFTER in docs/audits/2027-01-02-volume-two-remarks-and-phase-boundaries.md, point 4. For later, same page: points 1 to 3, and the header of confinement-phase-stratification.lean still speaks of claims (2) to (5). Cuts paused.

_2027-01-02T17:20:00Z_ — #22982 merged: rem:confinement-phase-stratification-interpretation replaced by two sentences (owner card "Replace, two sentences (Recommended)"). No card is open. Cuts paused until the swarm manager writes. Small leftover: prop:confinement-phase-stratification still has the tag "regime-switch".
