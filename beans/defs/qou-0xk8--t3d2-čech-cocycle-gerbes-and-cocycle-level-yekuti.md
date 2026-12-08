---
# qou-0xk8
$schema: bean/1.0.0
title: 'T3/D2: Čech-cocycle gerbes and cocycle-level Yekutieli Thm 4.17'
status: completed
type: task
priority: high
created_at: 2026-10-12T20:38:55Z
updated_at: 2026-11-28T21:10:00Z
parent: qou-533l
---

Owner: try all T3 designs. Front D2: Čech-cocycle gerbes.

A gerbe banded by an abelian presheaf A on a cover is given by cocycle data. Define a central extension of such gerbes, and prove the cocycle-level analogue of Yekutieli Thm 4.17 using the T2 machinery.

State explicitly that the equivalence between a gerbe and its cocycle is assumed and not proved. Source: Nikolaus–Waldorf, library/arxiv-1103.4815v3.

## 2026-10-12: D2 landed on branch `t3-d2-cech` (sub-agent d2-cech)

`QOU/MathlibExt/CechGerbe.lean` (517 lines) compiles with lean-direct
`-DautoImplicit=false`: exit 0, 0 sorry. Axioms are only propext,
Classical.choice and Quot.sound, checked on 11 headline declarations.

- Proved: `TwoCocycle` / `Rel` (an equivalence relation) / `H2`;
  `TwistedCocycle ζ β`, the global objects of a gerbe bound by lien(𝒢) with a
  central twist; isomorphisms preserve the twist; retwisting by a coboundary;
  `CentralGerbeExtension` (Def 3.21, cocycle form); obstruction 2-cocycle;
  `cl2` independent of the local lift; **Thm 4.17** both exactly
  (`cl2_eq_one_iff`) and up to isomorphism (`exists_iso_lift_iff`, under a
  hypothesis that sections over each `U i` lift).
- ASSUMED, not proved: that a gerbe is equivalent to its cocycle data. NOT
  covered: non-inner outer twisting. Also a single fixed cover, and the local
  lift is a hypothesis.
- Audit: `docs/audits/2026-10-12-t3-d2-cech-gerbes.md`.

The status is left `in-progress` for the parent (`qou-533l`) to adjudicate
against D1 and D3. The gerbe ≃ cocycle equivalence remains open.


**2026-11-20T08:32:31Z — owner-approved status change (coordinator session_01VQDpPdnjTBLBcPi6D5gj61, PR #8542 batch C):** in-progress → todo. Open conjecture: stale claim released; never to be completed while the conjecture is open (AGENTS rule 13a).

## 2026-11-21 (bean-drain sibling bring-gerbe-ns, session_01Qmmkt6JCxoNkQcgaG1tFNF, issue #8808)

Superseded-premise check (owner, 2026-11-21: photon L±, virtual photons, old γγ letters, T(2,n_s), convention C, single-term trace, trefoil electron, c_2 = −1, χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean; its subject is surface topology / gerbes / NS and touches none of them.
State on main: CechGerbe.lean (cocycle-level Thm 4.17, cl2_eq_one_iff, exists_iso_lift_iff) plus the colimit layer CechColimit / CechColimitConverse (PRs #7945, #7969) make the class cover-independent. The gerbe ≃ cocycle equivalence is still ASSUMED. Not attempted in this pass.

## 2026-11-22 applicability review (wave-2 sibling bring-riemann-gerbes, session_01Qmmkt7Jw9nSDCzSdsd8hLX)

APPLIES. Premises checked against owner-rulings.md on origin/main (all rows to 2026-11-22: photon with fixed constant 1, γγ linking neutrality, derived quark charges, potential-energy sign, m_p = m_n at q = 1, gluon open, electron σ₀σ₁σ₀ with T(2,n) as backup, S₅ two-test rule, T(A) tangent algebra) and git log on the Lean/content paths since the last update. Cocycle-level Thm 4.17 exists; gerbe ≃ cocycle equivalence is still assumed, as the bean requires it be stated.


2026-11-27: PR #9770 (MathlibExt/TorsorLift.lean): exists_liftAlong_iff. A G-torsor with sections s_i on the cover has a reduction along pi : E -> G carrying sections to s_i iff its transition cocycle lifts to an E-cocycle. Sorry-free. Remaining: gerbe vs 2-cocycle comparison, Def 3.21 central extension of gerbes.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10145 (`39ddd9f8470d08cefc3e267c7412832b92f3afa4`).
