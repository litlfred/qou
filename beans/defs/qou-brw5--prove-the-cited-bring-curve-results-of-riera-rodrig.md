---
# qou-brw5
$schema: bean/1.0.0
title: Prove the cited Bring-curve results of Riera-Rodriguez and Braden-Disney-Hogg in Lean
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - library
created_at: 2026-12-22T23:50:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg4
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

2026-12-23 03:10Z: `RiemannRoch.transitive_weierstrass` proved: for a function field of genus g >= 3 (k algebraically closed, char 0) with exactly g^3 - g Weierstrass points permuted transitively by a finite group G, |G| and the ramification indices are one of the 14 cases. On branch claude/bring-weierstrass-1766555 (owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqgD5cVHMsohBM4BvR3ZVrMCE).
Plan for the rest of Theorem 3.4, all algebraic (replaces the plan above; no covering theory needed):
1. Lewittes: if P is not a Weierstrass point and sigma of order m fixes P, the quotient by sigma has genus floor(g/m). Proof: the pole orders at P are 0, g+1, g+2, ...; average a function of pole order mj over sigma; count the gaps at the image of P.
2. Every place with stabiliser order different from e is not a Weierstrass point (all Weierstrass points are one orbit). Riemann-Hurwitz for the cyclic stabiliser then gives the number of fixed points of each power of sigma. Genus 3: 6 and 9 cannot divide such a stabiliser order; genus 4: 15 cannot; genus 5: 10 cannot. This removes (3,1;2,4,12), (3,1;2,6,6), (3,1;3,3,6), (3,2;2,3,12), (3,2;2,4,6), (3,3;2,3,9), (4,1;2,3,15), (5,1;2,3,10).
3. A curve with an involution with quotient of genus 0 has at most 2g+2 Weierstrass points. Genus 6, order 420: an involution commutes with an element of order 7, all involutions are conjugate and fix 14 points, so the quotient has genus 0; contradiction.
4. Genus 3, order 24, (2,2,2,3) or (3,4,4): count elements by fixed points; G = S4.
5. Left: genus 3, order 168 (Klein) and genus 4, order 60 or 120 (Bring): uniqueness of the curve with that group.

2026-12-23 04:50Z: more on branch claude/bring-weierstrass-1766555 (local, owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqgLw1BesEGUNrPpUaD3WX25r). All in Lean, axioms propext, Classical.choice, Quot.sound only.
- Theorem 3.4: genus 3 gives S4 or Klein's quartic, genus 4 gives Bring's curve or a group of order 60 (`transitive_curves`, `transitive_aut`). The order 60 case is being proved in the thread on Weierstrass weights.
- Propositions 3.1 and 4.1 (`IsBring.orbits`, `IsBring.quotient_table`). The table of the paper gives genus 0 for the class of (123)(45); the proved value is 1.
- Proposition 2.13 (`quarter_turn`), Proposition 5.6 and Corollary 5.7 (`tritangent_planes`).
- Propositions 2.8 and 5.12, Corollary 5.10, Theorem 5.11 on the function field (`IsBring.theta`, `IsBring.unique_theta`).
- Proposition 2.11 (`card_le_of_genus_four`): a finite group of automorphisms in genus 4 has at most 120 elements, with 120 only for Bring's curve.
Still open:
- 5.6: that there are no other tritangent planes. The equations for a plane with r = -1 have a solution space of dimension 200 (Singular, mod 32003), so a direct Groebner certificate is large; a count of 2-torsion classes would need the Jacobian.
- 2.11: that the automorphism group of each curve of genus 4 is finite. `finite_autEquiv` gives it from more than g + 1 Weierstrass points, which the sum of the Weierstrass weights gives.
- 3.6 (coordinates of the Weierstrass points on the sextic), 5.9 (orbits of the even characteristics), 4.4, 5.13, 2.10; the link from Riemann surfaces to function fields.



## 2026-12-28 14:36Z claimed
Claimed by 'Complete the mass theory results, I–P' (session_01Qmmkt4y4ks9fy9jda4aR4p), which takes over from the stale 12-23 claim: Riera–Rodríguez Theorems 1 and 3 and the missing part of Theorem 2. For Theorem 1 it is already proved that j is an algebraic integer at quadratic points, so a point with j = −25/2 is not quadratic.



## 2026-12-28 16:38Z
Proved; waits for the owner's card in 'Complete the mass theory results, I–P'.

## 2026-12-28 17:00Z
litlfred/qou#21326 is with the merge manager (session_01Qmmkt4y4ks9fy9jda4aR4p). It proves Propositions 3.8 and 3.9 completely, and the main parts of Theorems 1-3: j is an algebraic integer at quadratic points; j(tau) and j(N tau) determine tau modulo Gamma_0(N); the Schottky relation has exactly one zero modulo Gamma_0(5), with j(tau_0) = -5*29^3/2^5 and j(5 tau_0) = -25/2 (the source prints them in the opposite order).
Still missing: that the period matrix of Bring's curve has these values (it needs the Jacobian as a quotient by the period lattice, as does Proposition 4.6), and the index-4 subgroup with the square-root form in Theorem 3.

## 2026-12-28 17:25Z
Theorem 3 of Riera and Rodriguez, on branch claude/project-thread-e5cdx0-nk29 (local; owner card posted): the subgroup N of index 4 exists (`GammaZeroFiveQuotient.exists_epi`). The statement that the relation with square roots is a differential form for N is false (`BringSchottkyZeros.no_holomorphic_root`): the product r1 changes sign on Re tau = 1/2. Still missing for Theorems 1-3: that tau_0 is the period of Bring's curve.



## 2026-12-28 17:21Z
The rest of Theorem 3 is proved. It shares an owner card with qou-my13.


## 2026-12-28 17:40Z
PR #21354 (Theorem 3, owner card, DR-3660) is with the merge manager. Left for Theorems 1, 2, 3 and Prop. 4.6 of s40879-023-00706-0: the period matrix of Bring's curve is τ₀P. Thread "Complete the mass theory results, I–P" takes this next.


## 2026-12-28 18:57Z
Next target for 'Complete the mass theory results, I–P': prove that the period matrix of Bring's curve is the known multiple of the matrix P. That one statement closes Riera–Rodríguez Theorems 1, 2 and 3 and Proposition 4.6 of s40879-023-00706-0.


## 2026-12-28 20:10Z
PR #21354 merged 19:21Z. The period matrix of Bring's curve is proved on branch claude/project-thread-e5cdx0-nk32 (session_01Qmmkt4y4ks9fy9jda4aR4p), with the orientation of the complex curve, the lattice of all closed paths, Riera-Rodriguez Theorems 1-3 for the curve itself, and the Jacobian (Prop. 4.6). Axioms propext, Classical.choice, Quot.sound only. The checks run now; the owner card for the PR follows.


## 2026-12-28 20:55Z
PR #21404 (owner card, DR-3664) is with the merge manager: the period matrix, Theorems 1-3 and Prop. 4.6, complete.


## 2027-01-02 16:15Z
PR #21404 was closed into #21506 and is NOT on main: the period matrix, Theorems 1-3 and Prop. 4.6 are there on Lean 4.24 only. session_01Qmmkt4y4ks9fy9jda4aR4p ports these files to Lean 4.35.

## 2027-01-02 18:20Z
The port to Lean 4.35 is done on branch claude/project-thread-e5cdx0-bring435 (session_01Qmmkt4y4ks9fy9jda4aR4p): `exists_bring_period_matrix`, `exists_bring_riemann_matrix`, `exists_bring_schottky`, `exists_bring_jacobian`. An owner card asks whether to open and merge the PR.
