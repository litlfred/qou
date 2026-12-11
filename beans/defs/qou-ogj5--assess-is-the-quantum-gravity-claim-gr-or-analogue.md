---
# qou-ogj5
$schema: bean/1.0.0
title: 'Assess: is the quantum-gravity claim GR or analogue/acoustic gravity'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-14T18:08:47Z
updated_at: 2026-12-07T13:40:22Z
parent: qou-ddmn
---

MEASURED (subagent + own verification). THE FINDING: 'G' IS A GLYPH COLLISION. Two propositions assert the IDENTICAL formula alpha = m_e * 8G with two different G. prop:binding-scale-catalan (mass-theory/binding-scale-catalan.md:20-26) says G = CATALAN'S CONSTANT 0.9159655941772190 and Vol(B_3) = 8G is the Borromean hyperbolic volume — which is a correct, sorry-free theorem of hyperbolic geometry. prop:gravity-spectral-prefactor (observations/gravity-spectral-prefactor.md:7) says 'G is NEWTON's gravitational constant in Planck units (G_Planck = 1)'. VERIFIED NUMERICALLY MYSELF: m_e*8*Catalan = 3.744459659941610 MeV vs corpus's quoted 3.7445 (err 4.0e-5); m_e*8*1 = 4.08799160552 MeV (err 0.343). The number is CATALAN. Newton's G is ABSENT from the repo: no witness, no producer, no CODATA comparison, no 6.674 anywhere; gravity-spectral-prefactor.lean:29 DEFINES newtonG U := U.alpha/(8*U.m_e) and then 'proves' alpha = m_e*8*newtonG U by field_simp — i.e. x = y*(x/y). The corpus's OWN adversarial watcher already caught it: gravity-spectral-prefactor.qa.json carries THREE criteria at result=fail severity=critical (da-hidden-dof, da-empirical-fragility, da-physical-implausibility), reviewed 2026-07-07 sha 3d013432, note 'Severe numerology / post-hoc rationalization suspected... The factor of 8 appears fitted.' Still live. NO EINSTEIN EQUATIONS: GaugeTheory.lean:159 makes the Einstein equation a CLASS FIELD and :198 projects it; einsteinTensor/stressTensor are typed (1_C) -> (1_C), i.e. SCALARS, not rank-2 tensors. categorical-action.lean:88 proves it with the proof term 'id'. NO GRAVITON (2 mentions: one about Penrose's own CCC, one inside a conjecture). NO BACKREACTION (no equation lets stress-energy determine a metric). ZERO gravitational observables: post-Newtonian 0, light deflection 0, redshift 0, perihelion 0, PPN 0, Shapiro 0. The 'gravity' present is UNCITED analogue/acoustic gravity (Unruh's metric verbatim; no Unruh/Visser/Barcelo/Liberati entry in references.ts). Corpus's own honest line: swampland-connections-intro.md:3 'This paper does not model quantum gravity.' VERDICT: not quantum gravity, not gravity; analogue-gravity vocabulary over a glyph collision.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-14 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8462, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — physics-scope re-check on main 2ae54ab40 (bean-drain sibling, issue #8810)

Partly superseded: the Newton-G glyph collision was withdrawn 2026-09-14 (`gravity-spectral-prefactor.md` now says G is Catalan's constant). Still holds: `variational-equations.md` says varying ∫_A *yields* the Einstein equation, but `hasCategoricalEOM_of_facts` (`GaugeTheory.lean:208-218`) takes it as a `Fact`; `archimedean-realisations.md:5` asserts a reduction to Ric = T with no Ricci tensor in Lean. No gravitational observable anywhere. Scoping edit proposed (audit §6 item 3). Audit: `docs/audits/2026-11-21-physics-claim-scope-recheck.md` on branch `claude/physics-scope-audit-2026-11-21` (4df574c79).

## 2026-11-21 — superseded-premise check (owner instruction 2026-11-21, physics-scope sibling)

Checked against `docs/coordination/owner-rulings.md` on main: no superseded premise found (L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, one-term trace, trefoil-as-electron, c₂ = −1, χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory).

## 2026-12-07 — closed (owner card "Close 7 beans whose work already landed?", tap "Close all 7", 13:40:04Z, card cmsg_01H9cBvdoT3vcjHkS7QAyTqg5cwMtCcAdPKyq9AsqBTy6e, thread "Derive the Standard Model scope")
Evidence: assessment complete (docs/audits/2026-11-21-physics-claim-scope-recheck.md); the proposed scoping edit landed in PR #8824 (merged 2026-11-21, owner card "PR: audit doc + 4 edits").
