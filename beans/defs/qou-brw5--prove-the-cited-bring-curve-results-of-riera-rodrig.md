---
# qou-brw5
$schema: bean/1.0.0
title: 'Prove the cited Bring-curve results of Riera-Rodriguez and Braden-Disney-Hogg in Lean'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - library
parent: qou-pcit
created_at: 2026-12-22T23:50:00Z
updated_at: 2026-12-22T23:50:00Z
---

The library links of these results pointed at unrelated theorems (qou-ld71). Prove them: pjm-v154-n1-p09-s Theorems 1, 2, 3; s40879-023-00706-0 Theorems 2.12 and 3.4, Propositions 3.3, 3.9, 4.6.

## Done when

Each is proved in Lean on main with its library entry linked, or its `Cited result:` line says which part is missing and why.

Claimed 2026-12-22 by thread "Prove cited descent and Bring results in Lean", session https://claude.ai/code/session_01Qmmkt5SFscHwDpFEuB2awc

2026-12-22: written and compiling (axioms propext, Classical.choice, Quot.sound), branch claude/bring-curve-results-1766444, not yet pushed; PR waits for the owner's card.
- Full: Theorem 2.12 (A5 acts on the plane sextic by collineations); also Proposition 2.9 (the sextic is birational to the power-sum curve).
- Theorem 1: the half-plane, the stabilizer S5 x Gamma_0(5) and its action. Missing: that Bring's own period satisfies no integral quadratic equation (last sentence of the theorem).
- Proposition 4.6: the splitting of the period torus. Missing: that the Jacobian is that torus.
- Proposition 3.9 (and 3.8 in the canonical model): all fixed points of permutations of order 4 and 5. Missing: Aut = S5, and the identification with the vertices and face centres of the tessellation.
- Proposition 3.3: the points where a plane has contact of order 4 are exactly 60, one S5-orbit. Missing: that the differentials are the linear forms, and Aut = S5.
- Theorem 3: for the q-expansions, the Schottky relation is a polynomial in the one-variable theta constants at 5 tau and tau, and begins with -65536 q^20, so it is not trivial. Missing: convergence, the one zero modulo N.
- Theorem 2, algebraic part: the quotients by a cyclic group of order 4 and a Klein four-group are elliptic curves with j = -25/2 and -5 29^3/2^5; explicit 5-isogeny. Missing: the link of these j-values to tau_0 and 5 tau_0, and uniqueness modulo Gamma_0(5).
- Theorem 3.4 is not started and cannot be stated yet: Mathlib has no compact Riemann surfaces with genus, Weierstrass points or Riemann-Hurwitz. Its proof needs all three.
Patch: /mnt/project-files/milestone-drain-2026-12-22/round5/bring-curve/bring.patch
Library entries updated on the branch. KG check passes.

2026-12-23: the first seven proofs are PR 17837 (with the merge steward). Missing steps now proved, not yet in qou (files Y1-Y12, /mnt/project-files/weil-riemann-roch/Y-README.md; axioms propext, Classical.choice, Quot.sound):
- the coordinates are the canonical map of the function field (`model_canonical`), and every automorphism of the function field permutes them (`IsBring.automorphism`);
- exactly 60 Weierstrass points, defined by pole orders at the valuations, equal to the 60 explicit points (`IsBring.weierstrass_points`; k algebraically closed, 30 != 0).
Still missing: the converse (each permutation is an automorphism, Aut = S5), asked of the Bring lower-bound thread; the link with Riemann surfaces; Theorem 3.4 (classification for every genus, needs Riemann-Hurwitz, qou-vfmg). The second PR waits for K4-K9 and V6 in qou main and for the owner's card.

2026-12-23 01:50Z: PR 17837 merged (5577bd6d7c). Also proved, not yet in qou: the automorphisms permute the 60 Weierstrass points transitively (Y13 `IsBring.weierstrass_transitive`), Aut(F/k) = S5 (N5, bean qou-bnhy), and the Riemann-Hurwitz arithmetic of Theorem 3.4 (`TransitiveWeierstrassSignatures.signature_table`, 14 numerical cases, genus 3 to 6). Open: Riemann-Hurwitz (qou-vfmg), which of the 14 cases come from a curve, the link with Riemann surfaces. Next PR waits for the function-field files of branch claude/project-thread-dvvvf6 and the owner's card.

2026-12-23 02:25Z: second set ported onto PR 17900 (branch claude/bring-weierstrass-1766555, local until the owner's card): Propositions 3.3, 3.8, 3.9 with the automorphism group and the 60 Weierstrass points of the function field; for Theorem 3.4 the 14 numerical cases, and three of them excluded because no group of order 60 with signature (2,3,15), 72 with (2,3,9) or 420 with (2,3,7) exists.
Theorem 3.4, still open, 11 cases: genus 3, group order 24, signatures (2,2,2,3), (2,4,12), (2,6,6), (3,3,6), (3,4,4); genus 3, order 48, (2,3,12), (2,4,6); genus 3, order 168, (2,3,7) (Klein); genus 4, order 60, (2,5,5); genus 4, order 120, (2,4,5) (Bring); genus 5, order 120, (2,3,10). Plan: a hyperelliptic curve has at most 2g+2 Weierstrass points, which removes the cases with an involution whose quotient has genus 0; the cases that extend to a larger triangle group need the larger group to act; Klein and Bring need uniqueness of the curve with that group. The Galois Riemann-Hurwitz formula is `riemannHurwitz_galois` in PR 17900.
