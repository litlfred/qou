---
# cj1f2
$schema: bean/1.0.0
title: 'Conjecture carrier: q_gl_classical_limit (q_gl_classical_limit.lean) — §3b, framework/substrate §3b carrier'
status: todo
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-spm2
---

§3b conjecture-class Lean carrier `instance : q_gl_classical_limit := sorry` at folio/quantum-observable-universe/lean/QOU/QGeometricLanglands/q_gl_classical_limit.lean:50. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

## Claim reset and applicability review 2026-11-22T21:40:00Z

Reset in-progress -> todo on owner card 2026-11-22 ("Do all three", analytic-conjectures drain thread). No bean update or main commit was carrying this claim. Re-claim with `bun run beans:claim` if you pick it up.

Applicability check against the rulings in force on 2026-11-22 (docs/coordination/owner-rulings.md): strand colour states, the rescaled generator b = -qX, convention D, photon norm 1, block-level U(1)_em charge, the photon/electron words. Verdict: Still applies. The body's `instance : q_gl_classical_limit := sorry` is stale: on main the file declares `class q_gl_classical_limit (R) [Ring R]` with no instance, plus three proved eigenvalue lemmas. Generic ring, so b = -qX (a unit rescaling) does not change the class.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Generic-ring class with no instance; the body's `instance := sorry` is stale. A unit rescaling of the generator (b = -qX) does not change it.


Correction 2026-11-22T22:00:00Z: the reset note above lists "photon norm 1" among the rulings checked. That wording was wrong: the 2026-11-22 ruling keeps the photon as 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 with its fixed constant term 1, not a norm-one definition. No verdict here depended on it.

- **2026-11-28 (`#10069` landed)**: `[CommRing R]` / `PolyJetCat R` upgrade merged on `origin/main` at `75d8d91c2eb23e8eb954847693373ffd4fcd5362` (shrinking `transcendental-boundary-baseline.json` `378 -> 377`).

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 01:23Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations': find the current carrier and check it against the literature (q → 1 specialisation, forgetful fiber functor).



## 2026-12-27 01:42Z result: false as stated (so(N) thread)
Here GL means Geometric Langlands, not GL_N; the blocks are in folio/speculative-open-problems/q-geometric-langlands. cj463: the claim that the Hecke action and the fibre functor fix the equivalence has a rank-one counterexample in Lean over any non-zero commutative ring. Also proved: a linear equivalence is unique once one object goes to the unit (MathlibExt/CategoryTheory/ModuleCategoryRigidity.lean, standard axioms). cj1f2: quasi-coherent sheaves at q = 1 fail for groups other than a torus (Arinkin–Gaitsgory arXiv 1201.6343 §1.1.1). Both Lean classes q_gl_classical_limit and q_gl_fiber_functor have trivial instances, so they encode nothing; retiring them needs the owner's consent and they are untouched. Corrected statements are drafted and the gates pass; the owner card is in that thread. This bean stays open for the restated conjecture.



## 2026-12-27 03:26Z
The corrected statement is merged in litlfred/qou#20367. This bean stays open, because the conjecture is open.



## 2026-12-28 07:34Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo). The rank-one torus case on P¹ is proved for every unit q (local branch, owner card pending); next is the general statement.



## 2026-12-28 08:16Z: proved as far as it can be (session_01Qmmkt96R8sZagXRxRgRnJo)
This is on a local branch, in one PR together with the two qou-skf0 sketches. The owner card is open, and all 16 ratchets are clean.

Proved in Lean, over any commutative ring and any unit q:
- tori of any rank on P¹, by the q-Mellin transform;
- the Betti correspondence for a torus of any rank on a curve of any genus, in the sense of Ben-Zvi–Nadler (arXiv 1606.08523 §4.3, §4.10). At q = 1 this is QCoh of the classical stack of local systems, so objects at q = 1 are in general not limits;
- a formal family of linear functors around q = 1, with complete, separated and torsion-free morphism modules, is an equivalence exactly when its value at q = 1 is. This holds for ordinary categories, not derived ones.

The bean stays open for non-tori and for D-modules on curves of positive genus. For q ≠ 1 the equivalence is open in the literature; only the functor exists (Bogdanova, arXiv 2606.29585). The two Lean classes with trivial instances are untouched. Claim released.



## 2026-12-28 13:27Z
The owner approved the card. litlfred/qou#21274 is open, ready and with the merge manager.



## 2026-12-28 14:28Z
litlfred/qou#21274 merged. The bean stays open for the rest of the work.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Re-parented to `qou-spm2` under dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*) per owner directive.
