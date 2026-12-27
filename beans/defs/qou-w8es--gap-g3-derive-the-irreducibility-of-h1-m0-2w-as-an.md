---
# qou-w8es
$schema: bean/1.0.0
title: 'GAP G3: derive the irreducibility of H1(M0) = 2W as an A5-representation (chi = -6 chain)'
status: todo
type: task
priority: high
tags:
    - bring-foundations
    - research
    - open-derivation
created_at: 2026-11-21T07:30:00Z
updated_at: 2026-12-14T12:00:00Z
parent: qou-6qbv
targets:
    - 'prop:prolonged-periods-fixed-depth'
---

Created 2026-11-21 by W9 (session_01VQDpPcjxVSqN8ELUBjiBHk). The gap was named in `docs/audits/2026-11-17-bring-foundations-trace-sites-and-genus-attack.md` §3 and had no bean.

**Statement.** H¹(M0) ⊗ ℂ = 2W with W an irreducible A5-representation is an input of the genus-4 chain (`hdim` / `hχ` in the Lean). Derive it from the QOU axioms.

**Known.**
- With H_W, the Lefschetz/RH enumeration (audit §3 table) gives g ∈ {4, 5}; S5 then gives 4.
- Without irreducibility, A5 admits g = 6, 9, 10, … (audit table).

**Candidate source named in the audit:** a "no proper invariant subsystem of periods" statement. The natural carrier is the Gauss–Manin system rank used in `prop:prolonged-periods-fixed-depth`, which currently reads rank 8 off Bring (circular).

**Open; do not close** (AGENTS.md §13a).

## 2026-11-22 applicability review (wave-2 sibling bring-riemann-gerbes, session_01Qmmkt7Jw9nSDCzSdsd8hLX)

APPLIES. Premises checked against owner-rulings.md on origin/main (all rows to 2026-11-22: photon with fixed constant 1, γγ linking neutrality, derived quark charges, potential-energy sign, m_p = m_n at q = 1, gluon open, electron σ₀σ₁σ₀ with T(2,n) as backup, S₅ two-test rule, T(A) tangent algebra) and git log on the Lean/content paths since the last update. Nothing landed. The only named carrier (Gauss–Manin rank 8 in prop:prolonged-periods-fixed-depth) is still read off Bring, so it is circular as the bean says. Open; stays open.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-6qbv`: old parent `qou-qhcr` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.

## 2026-11-27 — χ = −6 chain thread (session_01VQDpPbyS5NspZ1YQT2xsE6, PR #9726)

PR #9726: G3 is no longer necessary for χ = −6 if the least-hyperbolic selection principle is adopted (`chi_le_neg_six_of_A5_map`: any hyperbolic A₅-map has χ ≤ −6, attained). G3 itself is unchanged and stays open.

## 2026-11-27 (χ = −6 chain thread, with the q-Bessel dictionary thread): G3 given genus 4, and why it is circular here
The q-Bessel thread (branch claude/bring-harmonics-exhaustive-2026-11-27, file `QOU/BringsSurface/BringSymmetryQuotientGenus.lean`, not pushed yet) derives H¹(B, ℂ) = 2·[2,1,1,1] as an S₅-rep, hence 2W with W irreducible 4-dim for A₅. Inputs: g = 4, an S₅-action, Riemann–Hurwitz quotient genera, Chevalley–Weil, the S₅ character table. **It starts from g = 4, so it cannot be used to derive the genus**: it confirms G3 on Bring, which the chain already reads off. As a step toward χ = −6 it is circular. For the χ = −6 chain the non-circular replacements for G3 are PR #9726 (least hyperbolic A₅-surface) and the S₅ least-genus arithmetic (next PR). Side finding filed as qou-efxy: H⁰(K) is std ⊗ sgn, not std. E⁴ splitting: quoted (Riera–Rodríguez), not derived. Stays open.


## 2026-12-03 — Bring gaps thread (session_0151ZZJwWJeKmxFdwiSoh9Gz, PR #11138)
S5EuclideanSignatures.lean (sorry-free): S5 has no generating vector of signature (2,2,2,2), (3,3,3), (2,4,4), (2,3,6). So s5_least_genus_four holds with hEuc replaced by hMono (monodromy half of Riemann existence, qou-gu23). Audit docs/audits/2026-12-03-bring-gaps-status.md. Owner decision cards posted in the thread (G2, G3, existence step). Open; do not close.

## 2026-12-03 owner ruling (card, 22:33Z): "Do A and B together"
G3 is dropped from the genus-4 chain (S5 bound, PR #11138, does not use it). This bean stays OPEN as the research front: derive irreducibility of H1 from the period equations (no proper invariant subsystem of periods) without reading rank 8 off Bring. Do not close.

## 2026-12-03 literature pass (PR #11143)
Irreducibility follows from the signature via Chevalley-Weil; on the S5 route G3 is Conditional on the S5 choice + existence step, not circular. Period route: A5 leaves a 1-parameter family of invariant Jacobians (arXiv:2208.13692 fn 8), so it does not rigidify. Next: formalise Chevalley-Weil for (0;2,4,5). Open; do not close.

2026-12-03: Chevalley-Weil character count for (0;2,4,5) proved in Lean (ChevalleyWeilS5.lean, PR #11153, issue #11152): cwTrace = 2*chi(W x sgn) on all of S5, norm 1. Conditional on Lefschetz/Chevalley-Weil formula + Riemann existence + S5 choice. Bean stays open.


2026-12-14 (branch claude/project-thread-7a4kfc, commit bb9185f59): QOU/BringsSurface/S5GenusFourSignature.lean proves every connected free S5-hypermap of genus 4 has signature (0;2,4,5) (transposition, 4-cycle, 5-cycle) and cellular Lefschetz count 2-Σfix = 2ψ(g), Σψ²=120. Sorry-free. Audit docs/audits/2026-12-14-s5-genus-four-signature.md. Removes the assumed signature from ChevalleyWeilS5 for map surfaces. STILL OPEN: Lefschetz count = trace on H1 for a general hypermap (proved only for Bring's map). Keep open.


2026-12-14 (PR #14236, commit d2f71bf59): H1 bridge closed for map surfaces. QOU/BringsSurface/S5H1Character.lean `free_hypermap_H1_character`: connected free S5-hypermap of genus 4 => tr(g | H1(-;Q)) = 2psi(g) for every g, dim H1 = 8 (with HopfTraceThreeTerm.hopf_trace and HypermapCochainTrace.trace_H1). Sorry-free, standard axioms. Character-level Chevalley-Weil H1 = 2(W x sgn) for map surfaces; no H1-irreducibility hypothesis needed. STILL OPEN: Riemann surface -> hypermap (qou-gu23), G2 (S5 base symmetry, owner-named choice). Strangler field-class/pre-transcription crossings await owner card. Keep open.

2026-12-14 (PR 14236, 5bf4c750a): the H¹ bridge was restated ring-first, per the owner's "Then restate. Not an exception." `HypermapCochain.free_hypermap_H1_character` now holds over a commutative ring, and `free_hypermap_H1_character_rat` gives the ℚ case. Both are sorry-free. This covers map surfaces only. The analytic step (a Riemann surface to a hypermap) is still open in qou-gu23, so this bean stays open.
