---
# qou-507c
$schema: bean/1.0.0
title: 'NS follow-up: re-derive or re-scope the NS singularity chain after item 3 retraction'
status: completed
type: task
priority: high
created_at: 2026-10-12T20:08:02Z
updated_at: 2026-12-22T21:30:15Z
parent: qou-vo9t
---

Owner-directed (2026-10-12): NS follow-up after thm:qu-to-qou item 3 (jet-tower perpetual obstruction) was retracted and replaced by Kummer persistence (commit bc60f24b9).

Blocks: fluid-dynamics/ns-obstruction-tower, ns-obstruction-computation, ns-singularity-descartes(-proof), ns-kummer-specialisation(-consequence), and their consumers.

Task: re-derive or honestly re-scope every step that relied on kappa_n != 0 for all n in the jet tower. Decide whether the NS-singularity conclusion survives through the Kummer form (Step 1 already argues in Kummer terms) or must be retracted. Follow the AGENTS.md (a)/(b) scope rule and the no-fitting rule.

## 2026-10-12 — verdicts (branch ns-followup; audit docs/audits/2026-10-12-ns-chain-after-item3-retraction.md)

**Overall: the NS-singular conclusion does not survive in any form the chain supports.** None of "NS-singular", $\mathrm{Obs}_\partial(A)=0$, or "$\kappa_n|_\Sigma\ne0$ for all $n$" is established. Two are false as literally written: scope (b), because a 1-dimensional Σ has $H^2(\Sigma,\cdot)=0$.

- **Survives (i):** $\kappa_0=e(\xi)=-6$; $e(\xi)|_\Sigma=0$; $H^2_{\{p\}}(\mathcal S,\mathbb Z)\cong\mathbb Z$.
- **Survives via Kummer (ii):** $\chi \bmod n\in H^2(\mathcal S,\mu_n)\cong\mathbb Z/n$ is non-zero iff $n\nmid6$. It is reached as the connecting map from $[\xi]\in H^1(\mathcal S,\mathbb G_m)$. The previously stated group $H^2(\mathcal S,\mathbb G_m)/n$ is ZERO on a closed surface, so `ns-kummer-specialisation` was corrected. The same placement in `substrate-gm-torsion` and `q-bsd-classical-limit` received scope notes. This class is GLOBAL: its restriction to Σ is 0, and it carries no NS content.
- **Cannot be supported (iii):**
  - complementary subgroups (retracted);
  - $\delta_n\ne0$ (scope b: $\delta_n\in\mathrm{im}\,H^2(\mathcal O)=0$);
  - $\mathrm{res}_\Sigma$ criterion (scope b, degenerate: it would call every QOU NS-regular);
  - $e(\xi)|_p=-6\deg_p$ (scope b, wrong formula: the local class is the index of a chosen section; Poincaré–Hopf sums to −6);
  - forced Reeb zero on Σ (scope b as a topological claim, open as a dynamical one);
  - descartes Steps 3–4 (scope a: their premise is unestablished).
- **Owner decisions** (framed in audit §5):
  - kind of `thm:ns-singularity-descartes`; recommendation (judgement): restate as the topological facts, with no NS verdict;
  - two interpretive remarks plus `observability-independent-motivation`;
  - the `motivic-perpetual-obstruction` sketch (same zero-group error).
- Bean stays in-progress: the open items are owner decisions plus the open dynamical question.

## 2026-10-12: owner chose B, implemented
`thm:ns-singularity-descartes` is restated as true topology only:
1. e(ξ) = −6, so there is no nowhere-vanishing section.
2. n-th roots exist iff n ∈ {1, 2, 3, 6}.
3. Every such class restricts to 0 on a 1-dimensional Σ.

The label is kept; the title is now "Topology of the Reeb bundle of the Descartes universe". The proof covers items 1–3 and keeps the old 4-step NS argument, marked retracted. `uses` changed from thm:observability-q-independent to thm:qu-to-qou. Lean: the self-assuming `NsSingularityDescartesContext` carrier is removed; `descartes_kummer_root_levels` (sorry-free, arithmetic only, labelled as such) replaces it, and lean.ref now points to it. lean-direct exits 0; axioms are standard.

**Still open:** the interpretive blocks (ns-singularity-descartes-interpretation, ns-obstruction-computation-interpretation, observability-independent-motivation), plus the consumers leray-profile and torus-ns-regular, still speak of NS-singularity. The owner chose B only, so they are not rewritten. Rescue exploration continues in qou-ocof.

## 2026-11-15 — Consumers and interpretive blocks updated under owner ruling `Q-VO9T-2 = 1` (PR `litlfred/qou#7982`, commit `f67322a50a`)

Updated `ns-regular-qou.{md,ts,lean}`, `ns-obstruction.{md,ts,lean}`, `ns-obstruction-computation-interpretation.{md,ts}`, `leray-profile.{md,ts}`, `torus-ns-regular.{md,ts}`, `torus-ns-regular-table-data.{md,ts}`, `observability-independent-motivation.{md,ts}`, and `QOU/GaugeFieldFluidDynamics.lean` to use the global surface Euler class `NS(A) = e(ξ) ∈ H²(S, ℤ) ≅ ℤ` of degree `χ(A)` (matching `thm:ns-singularity-descartes` item 1) and to scope out any unproved 3D classical Navier–Stokes regularity or blow-up inference per `qou-hjl0`.

## 2026-11-21 (bean-drain sibling bring-gerbe-ns, session_01Qmmkt6JCxoNkQcgaG1tFNF, issue #8808)

Superseded-premise check (owner, 2026-11-21: photon L±, virtual photons, old γγ letters, T(2,n_s), convention C, single-term trace, trefoil electron, c_2 = −1, χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean; its subject is surface topology / gerbes / NS and touches none of them.
State on main: PR #7982 merged 2026-11-15 (NS(A) = global Euler class, consumers re-scoped, 3D bridge scoped open). Every item listed above as owner-pending has been applied. What remains is the open dynamical/Clay question, which this bean cannot close. Recommend (judgement) completing this bean with that evidence and leaving the open question to qou-ocof; not done here because status changes on in-progress beans with an open conjecture go through the owner.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-19 17:12Z — claimed by thread 'Build a screened start for neutral atoms' (cmsg_011bkBLBMGfXd4kzKFRJBWKu8w2Yv1KU8pRUdoJknV84hE), on the coordinator's next-bean note. Plan: verify on main that every block listed above (incl. motivic-perpetual-obstruction and ns-singularity-descartes-interpretation) no longer asserts NS-singularity, fix any leftover, and frame completion for the owner (open dynamical question stays in qou-ocof).



## 2026-12-19 17:20Z — verified on origin/main (screened-start thread)
Every block this bean named is re-scoped on main; nothing left asserts NS-singularity or 3D blow-up from the surface class:
- ns-singularity-descartes(-interpretation): topology only (e(xi) = -6, roots iff n in {1,2,3,6}, restriction to 1-dim Sigma is 0).
- ns-obstruction-tower: says res_Sigma(kappa_n) = 0 identically for 1-dim Sigma; uses the global Euler class NS(A).
- ns-kummer-specialisation-consequence: class in H^2(S, mu_n), H^2(S, G_m) = 0 stated, no PDE verdict.
- torus-ns-regular, observability-independent-motivation: categorical label only; 3D regularity scoped out (Tao barrier cited).
- motivic-perpetual-obstruction: rewritten as a Frobenius-unit statement; the zero-group error is gone.
- Lean: no NsSingular carrier remains (lean grep: only historical audit probes in docs/audits).
Only the open dynamical/Clay question remains, and it is tracked in qou-ocof (todo). Completion of this bean put to the owner on a card (rule 13a), not done unilaterally.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22: owner card posted in thread 'Clear stalled milestone items, part 2' on closing this bean together with qou-hytc.

## 2026-12-22 completed on the owner's ruling
Owner card tap 21:24:57Z, "Close both". Every block is re-scoped on main (verified 2026-12-19); the open dynamical question stays in qou-ocof.
