---
# qou-pj0t
$schema: bean/1.0.0
title: 'Unified Fock-Slater exchange + un-diffused Coulomb + zero-fit charge-symmetry breaking (resolve the Y1 vs Davies-Nix Coulomb split)'
status: todo
type: task
priority: normal
tags:
    - accuracy-frontier
    - nuclear
    - coulomb
    - unstaffed
parent: qou-10v9
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-10T15:00:00Z
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** Two merged Coulomb readings disagree by regime. #13354 arm_5 (Davies-Nix 1/r) brings the 6-emitter WKB median to 0.3588 dex but worsens 150..209 Q_alpha (24.17 % -> 29.76 %) and 210Po; arm_4 (single-Yukawa Y1 + Pauli 4N) keeps binding at 0.556 % but leaves actinides about +6 % over-exothermic. #13355 arm_2 shows Fock-Slater proton exchange on top of Y1 fixes A >= 210 Q_alpha (7.48 %) and light Q_beta- bias, but doubles the 37-pair T = 1/2 Nolen-Schiffer residual (0.603 -> 1.308 MeV) and raises binding to 1.72 %: Y1's Yukawa range already absorbs part of short-range CSB.

**Lead.** One functional: Fock-Slater exchange on point-Fermi / Watson-FCC Coulomb, with CSB from rho-omega mixing / pion-mass split at zero fit. Related open beans: Nolen-Schiffer topological channel (qou-4waf), CSB magnitude (qou-6k8b).

**Done when.** One pre-registered arm scored on 2,548 B, 1,009 Q_beta-, 1,051 Q_alpha, the 37 mirror pairs and the 6-emitter WKB cohort together.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Tracking only; no pre-registered unified arm on main. Grouped under Theme C (Coulomb radius and shape).
