---
# qou-tm3c
$schema: bean/1.0.0
title: 'Follow-ups of the topological-mass split: provable blocks now depending on conj:topological-mass, stale labels in Lean/compute/generated files'
status: todo
type: task
priority: high
created_at: 2026-11-20T09:10:00Z
updated_at: 2027-01-01T04:07:57Z
parent: qou-ncxf
---

Follow-ups to the split of `thm:topological-mass` into `conj:topological-mass` and `prop:topological-mass-upper-bound` (owner "Y", 2026-11-20; bean qou-27ys; PR on branch `claude/topological-mass-split-2026-11-20`).

## 1. Conjecture-propagation (AGENTS.md §3b): owner decision, not done
Three provable blocks now visibly depend on the open equality. It was always conjectural; the `theorem` label hid that.
- `prop:hecke-mass-trace` (`mass-theory/hecke-mass-trace.md:19`, "the topological decomposition descends to H_n(R,q)").
- `prop:topological-mass-formula` (`mass-theory/topological-mass-formula.md:29`, "derivation proceeds from the categorical decomposition").
- `cor:quantum-dilogarithm` (`lifting-and-descent/quantum-dilogarithm.md:1`, "the transient trace contribution ... evaluates to Φ_q(z_i)"). This one may only need the transient term's definition, not the equality, so it may be retargetable rather than demoted.
For each block the options are: demote to conjecture; restate as conditional per §3b-cond, which needs a non-degenerate hypothesis class; or retarget to the upper bound when only the bound is used. Not done without owner/W1 sign-off.

## 2. Stale `thm:topological-mass` mentions left on purpose
These are outside the content-block edit. W11 promised to edit no existing `.lean` file, and the compute belongs to W2.
- Lean docstrings and comments: `quantum-universes/topological-mass-formula.lean:10`, `mass-theory/mass-endomorphism-tower.lean:45`, `lean/QOU/MassDerivation.lean:57`, `lean/QOU/ArchimedeanMassFormula.lean:13`, `lean/QOU/Torsion/TopologicalMass.lean:62,135`, `mass-endomorphism/topological-mass-conjecture.lean:24,43`.
- Compute: `computations/mass-from-q-symbolic.py:425` (`w.set_content_block("thm:topological-mass")`) and its witness field `contentBlock`. Fixing it needs a producer re-run.
- Audit witnesses in `computations/audits/*.witness.json` record the old label; they are historical.
- `lean/QOU/Torsion/mass_decomposition_categorical.lean`: the self-assuming projection no longer has a content-block consumer. Delete or de-vacuify it (W8 scope).

## 3. Generated artifacts
- The `.jsonld` files of the 11 touched blocks were regenerated with `gen-block-jsonld` at the pinned platform 82b3899. Unrelated drift was reverted: a full run rewrote 3602 files, and the platform's namespace change from `folio-assistant-core:` to `folio-assistant-sci:` now shows on these 11 files only.
- `build-foreshadows` crashes at the pin (build-foreshadows.ts:163). `foreshadows.json` was hand-patched: 5 label strings changed from thm: to conj:. Re-run it once the platform tool works.

## 2026-11-20 W11b (PR #8575, branch claude/topological-mass-dependents-2026-11-20)
Claimed by W11b. The stalled-claim check passed: the bean was `todo` with no backing branch. Owner ruling 1(a) is PR #8526 comment 7041693067.
- **Item 1 done in #8575.** `cor:quantum-dilogarithm` was retargeted to `prop:topological-mass-upper-bound`, because its proof evaluates one transient term and never sums the terms. `prop:hecke-mass-trace` became `conj:hecke-mass-trace`, and `prop:topological-mass-formula` became `conj:topological-mass-formula`. `prf:hecke-mass-trace` became the remark `rem:hecke-mass-trace-sketch`. In the library file `QOU/Braiding/hecke_mass_trace.lean`, the self-projecting `def hecke_mass_trace` was removed. The trace split is now derived (`trace_split_of_phi_split`, sorry-free).
- §3b audit: violators went 257 → 250, with 0 new. Four more blocks cleared through the corollary: quantum-dilog-convergence, topological-decomposition-mass, recursive-atom-knot-atlas and rigid-monoidal-structural-gap-invariance.
- **Open: the five remaining dependents.** They are volume-tower-decomposition, cs-evaluation-faithfulness, local-substrate-q, terminal-resolution and tower-binding-energy. The framed ask is [W11b ask] on #8526, comment 7042623275. The recommendation is to cut the edges their text does not use. Not acted on.
- Item 2 partly done: the `thm:` mention in `lean/QOU/ArchimedeanMassFormula.lean` is fixed. The `topological-mass.ts` authorNote now says "Demoted from thm:".

## 2026-11-20 tm (PR #8581, branch claude/topological-mass-equality-2026-11-20)
Not a closure of anything here. Proved (sorry-free, `QOU/Torsion/TopologicalMassEquality.lean`) that `conj:topological-mass` ⟺ all trace pieces pairwise on a common ray (`mass_decomposition_eq_iff`), with strict inequality under anti-alignment. Full note on qou-27ys. Consequence for this bean's §3b dependents: anything that *uses* the equality inherits exactly the open alignment condition; a dependent can be restated conditionally on a ray-alignment hypothesis (non-degenerate: it is a hypothesis on the pieces, not the conclusion).
- **2026-11-20, later:** the owner chose option 2 live, then "retarget to CAL-2" for the q₀ pair. Both are done on #8575.
  - Edges cut: `volume-tower-decomposition` (also clears `cs-evaluation-faithfulness`) and `tower-binding-energy`.
  - `local-substrate-q` and `terminal-resolution` now point at `def:three-calibration-discipline`.
  - §3b audit: `origin/main` 247 → branch 237, 0 new. No sole-mass dependents remain.
  - **Still open:** the CAL-2 block itself reaches `conj:wigner-axiom` plus 3 others, through `prop:substrate-consistency-window` and `prop:calibration-cohomology-alignment`. Pre-existing and not framed yet.
  - Also still open: the leftover `thm:topological-mass` mentions from item 2.
- **2026-11-20, CAL split (PR #8611, stacked on #8575).** The owner asked why CAL-2 depended on conjectures, and then chose to split the definition from the claim and to fix the sl2 cycle.
  - **Findings.** The block `def:three-calibration-discipline` mixed a definition with a universal claim: every mass factors as m_e^a m_π^c Q(q₀). Its Lean headline theorem just returned the class field holding that claim. `prop:three-calibration-inputs` restated the same claim, and its Lean `∃ f, obs = f …` held for every `obs`. `prop:calibration-cohomology-alignment` had a Lean self-projection plus `2+1=3 := rfl`. The links to conjectures came from two defects: 10–14-hop chains through remarks (reaching `conj:wigner-axiom`), and a `uses[]` cycle between the sl2 recurrence and the conserved-quantity block (reaching `conj:binding-manybody`).
  - **Done.**
    - The definition is now pure: `QOU.Observations.CalibrationTriple` proves q₀ is the unique root, sorry-free.
    - `conj:three-calibration-inputs` has the class `ThreeCalibrationFactorisation`.
    - `conj:calibration-cohomology-alignment` lost its Lean sibling.
    - The sl2 back-edge is cut.
    - 20 compute producers were retargeted to the definition and re-run.
    - §3b audit: 237 → 234, with 0 new. `local-substrate-q` and `terminal-resolution` are now clear.
  - **Left.**
    - `qbeta_level_k_binding_operator_probe` crashes on main: `TypeError: mpf from list` at line 396, plausibly the mpmath version.
    - Docstring-only `prop:three-calibration-inputs` mentions remain in `binding_canonical`, `isotope_record_schema` and `rho_k_full_via_wenzl_lr`. They were left so the scriptHash and import cone don't drift.
    - `prop:sl2-prolongation-recurrence` and `prop:electron-period-base` still reach `conj:wigner-axiom` through remark chains. That path was not examined.
- **2026-11-20, later (PR #8611).**
  - **Wigner entry edge.** 108 of the 109 Wigner-axiom reaches came through one edge, `def:archimedean-condition` → `rem:three-euler-characteristics`, which is a terminology pointer. Cutting it took §3b violators from 234 to 124.
  - **Remark-only edges.** The owner chose to review them one by one. 28 blocks were reached only through remark, prose or example edges, and those came down to 15 distinct edges. All 15 were cut after reading each source block: 12 not cited, 3 cited only as pointers. Violators went from 124 to 99.
  - **Total for #8611:** 237 → 99 violators, with 0 new.
- **2026-11-20 18:00:** #8575 and #8611 are both merged.
  - **Still open:**
    - the `qbeta_level_k_binding_operator_probe` crash and the two qbeta probes failing on main (handed to W2 on #8526);
    - docstring mentions of the old label in 3 compute files;
    - the leftover `thm:topological-mass` mentions from item 2;
    - 99 remaining §3b violators with real conjecture dependencies; 47 of them go through `conj:nuclear-knot-classification`.
- **2026-11-20 19:00, PR #8647.** The one provable edge into `conj:nuclear-knot-classification` (from `prop:confined-knot-binding`) was not used by the block's text. Cutting it took §3b violators on main from 99 to 79, with 0 new.
  - **The conjecture itself has two problems, noted for the owner and not acted on:**
    - its `.md` (a pair-product modifier of the Bethe–Weizsäcker energy) and its `.lean` (knot type by `A`, a theorem that only unfolds a definition) state different things;
    - modifying the semi-empirical formula is fit-adjacent under the NO-FITTING rule.
  - **Remaining direct conjecture edges, read:** most are real dependencies stated in each block's `.ts` comments, for example "conditional on conj:crystal-graph-realization" and "reframing of conj:e-hartree". So the remaining 79 are mostly genuine. Clearing them means a per-conjecture owner decision: demote the dependent, or use a §3b-cond class.

## 2026-11-20T20:00Z — residual 78 analysed; #8663
- Entry-edge classification of all 56 conj entry edges behind the 78 §3b violators on main b3e24c8acb. Verdicts: 36 UNUSED, 6 X-IS-Y, 5 USED-OPEN, 1 USED-PROVABLE (residue-at-root), 8 via remarks.
- #8663 (labelled ready): cuts 13 unused edges (33 violators cleared, 0 new) and proves the seminormal q=0 pole-order fact that prop:crystal-r-matrix-sub-lemma attributes to the crystal hypothesis (QOU/BraidKnot/SeminormalDiagonalPoleOrder.lean, sorry-free). The lemma is not wired yet: the orientation of rho needs an owner call.
- Remaining ~45 after #8647 + #8663. Most sit on blocks whose own claim is unproved or whose Lean does not prove the .md (group A). Cutting their edges would launder, so they are held. Framed ask with five decisions posted on #8526 (comment 7048682948).
- Still open, not closing: this bean tracks open conjectures.

## 2026-11-21 — #8647 and #8663 merged; #8720 opened
- The owner merged #8647 and #8663 by direct word. Both were rebased onto main before merging: 0 new violators.
- #8720 (labelled ready):
  - proves residue-at-root (q-Habiro completion) and crystal-r-matrix (diagonal pole order);
  - keeps diophantine-birthday-trajectory and binding-closure-conditional as theorems, with their false conjecture edges cut;
  - demotes 8 blocks.
- §3b violators: 82 on main at the start of the day, 32 on #8720.
- Compute drift is flagged on #8720 (nv-pslq, phase3-deuteron, qbeta-row-cap, plus two mpf.__format__ crashes).
- Still open: lem:bond-order-eq-jet-degree, which carries the many-body chain to conj:jet-prefix-gb-filtration, and the 2πi mismatch in binding-closure.

## 2026-11-21 — #8720 merged; #8745
- #8745 demotes lem:bond-order-eq-jet-degree, because it reads the GS length through the conjectural jet-prefix order.
- binding-closure is now stated as conditional on (C) and (B), and gains the missing 2πi.
- Sec 3b: 32 -> 30.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



2026-12-11 (owner card "Apply all", worker R1): conj:force-carrier-intertwining-correspondence now defines 'dominant non-trivial channel' (channel weight W_lambda(x) = |w_lambda chi_lambda(x)| for the Markov trace at q_0; strict maximiser over lambda != (n)). Its Lean still proves only the partition-sum fact; evidence is n = 4 only.



## 2026-12-27 07:34Z
qou-mfv6 refutes conj:quantum-dilogarithm-binding-energy, so dependents of this item should not rely on it. None of tm3c's own items were done.



## 2026-12-27 11:44Z first part claimed
'Drain the exposition backlog lane' claims the first part only: conj:quantum-dilogarithm, that the transient trace at a blow-up centre is Φ_q(z_i). It looks refutable, because the trace is linear in the cycle and Φ_q(z_i) is not. The other parts stay free. Note that qou-mfv6 already refutes conj:quantum-dilogarithm-binding-energy, and that Φ_q there is a Markov-trace log, not a dilogarithm.


## 2026-12-27 11:55Z ("Drain the exposition backlog lane")
First part taken. conj:quantum-dilogarithm (transient trace = Φ_q(z_i)) is false: a trace is additive in the cycle, and both dilogarithms are positive and strictly increasing on (0, 1]. Lean: QOU/LiftingDescent/TransientTraceNotDilog.lean and JetLevelTrace.transient_trace_not_dilog, ordered commutative rings, standard axioms. Branch claude/transient-trace-dilog; owner card pending. Still open here: conj:topological-decomposition-mass (needs a non-additive source for its dilogarithm terms) and the other parts.

Owner tapped "Replace it, merge when checks pass" 12:13Z. PR litlfred/qou#20711, handed to the merge manager.

### Next step (same thread, after #20711 merges): conj:topological-decomposition-mass
Claim to prove or refute: m(ϱ) = Hol(ϱ_0) + Σ Φ_q(z_i). The mass is additive in ϱ, so m(ϱ) + m(-ϱ) = 0. If the decomposition holds at ϱ and -ϱ with N ≥ 1 coordinates in (0, 1], then Hol(ϱ_0) + Hol(-ϱ_0) = -(positive sums) < 0. This is impossible when Hol is odd, and when Hol is a non-negative number (a norm). Not yet in Lean. To check: whether the text allows -ϱ as a vortex; if only braid images are vortices, use σ^{-n}, n odd, where the Markov trace is unbounded below.


## 2026-12-27 ("Drain the exposition backlog lane"): conj:topological-decomposition-mass refuted
#20711 merged 13:10Z. m(ϱ) = Hol(ϱ_0) + Σ Φ_q(z_i) is false. Reversal: an additive mass gives a positive total at ϱ and -ϱ. Trefoils: mass t + t³ - t⁴ = 1 - (1-t)(1-t³) < 1 = mass of the unknot, for t = q^{±2}, while dilogarithms only add mass. Lean: QOU/LiftingDescent/MassNotHolonomyPlusDilog.lean (reversal_not_split, trefoil_not_split), standard axioms. Assumption: the unknot is its own core with no dilogarithm terms. Not excluded: signed coefficients. Branch claude/mass-holonomy-dilog; owner card pending; after the tap: retire topological-mass-conjecture{,-proof} and open the PR. The remaining parts of this bean stay free.

## 2026-12-27 14:36Z
Owner tapped "Replace it, merge when checks pass" 13:53Z for the mass splitting. PR litlfred/qou#20782, handed to the merge manager. The first part is then settled; the other parts stay free.

## 2026-12-27 15:18Z
#20782 merged. First part settled. "Drain the exposition backlog lane" holds no other part.



## 2026-12-27 16:45Z part claimed (session_01Qmmkt6oyMs5hky7zCh9q6w)
That session has taken the part about the blocks that depend on conj:topological-mass-formula. litlfred/qou#20881 retires the conjecture, defines Vol(K)/ħ_q² as def:vacuum-volume-scale, and proves it is not the braid-class mass. The PR waits for the owner's merge answer. The bean's other parts stay free.


## 2026-12-27 16:50Z ("Drain the exposition backlog lane")
Taken: the part on conj:topological-mass-formula and its dependents. Vol(K)/ħ_q² is not the braid-class mass: a ground-ring element m with m ħ_q² = v forces v = 0 at q = 1. PR litlfred/qou#20881 (issue #20880, branch claude/volume-scale-not-mass) retires the conjecture, adds def:vacuum-volume-scale and prop:vacuum-volume-scale-not-mass, and corrects about 45 texts. The owner chose the definition and the name; the merge waits for the owner's card. Left for later: prop:hoefsmit-scattering-pipeline Stage 4 and rem:geometric-invariant-piecewise still call Vol(K)/ħ_q² a mass scale. Other parts of this bean are free.

## 2027-01-01 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2027-01-01 (PR #22392, owner card relayed by swarm manager #2): the block this bean tracks is now a remark (calibration: 'A Make it a reading (Recommended)'; defect: 'A Yes, one rule (Recommended)', option b). The identification it records is not a theorem; left open for the owner to close or re-scope.
