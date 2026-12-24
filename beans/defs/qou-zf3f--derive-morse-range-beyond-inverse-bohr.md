---
# qou-zf3f
$schema: bean/1.0.0
title: 'Derive the Morse range beyond a = 1/a0'
status: todo
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T21:15:00Z
updated_at: 2026-12-22T17:22:39Z
parent: qou-zfe3
---

Open derivation. R22 uses a = 1/a0 (Herring-Flicker exchange exponent), an unadopted candidate. The Herring-Flicker prefactor route is a no-go (R23). Target: a derived range a for each bond, mass- and length-free test omega_e x_e / B_e = (a r_e)^2.

Source: vibrational-ladder handoff (qou-zf3c, PR litlfred/qou#13600, R22 is the current usable ladder for zf1e/zf1f).
Preregistration rule: see milestone qou-zfm0.

## Progress 2026-12-14 (PR litlfred/qou#14376, negative)
Preregistered (908cb29d0, pushed before scoring) a = g(pbar)/a0 with four frozen period rules, r_e not an input, 12 NIST molecules. Every rule passes only H2/HD/D2 (a a0 = 1.008 to 1.017, errors -1.5 to -3.3 %), so a = 1/a0 (R22) holds for the H family only. Needed a a0: period 2 (N2, O2, F2, CO, NO) 1.23 to 1.33; Cl2, Br2, I2 0.88, 0.84, 0.80; HCl 0.93. Not monotone in mean period, and F2 (single bond) is in the high group, so neither period nor bond order alone fixes it. Lead seen after scoring, untested: per-atom width with a near-constant per-period factor (x0.95), combined geometrically (HCl near the H/Cl geometric mean). Needs new molecules with w_e x_e and a fresh preregistration. Findings: docs/audits/diatomic/2026-12-14-morse-range-period-findings.md.

## Progress 2026-12-14b (PR litlfred/qou#14376, held-out test)
Preregistered (59b1baf85) per-atom width g_X = q^{-(p_X-1)/2}, a = sqrt(g_A g_B)/a0, scope H and periods 3-5. Held out: HBr +14.4% (pass), ICl +7.0% (pass), HI +23.3% (fail at 15%); Li2/Na2 fail +490% as predicted (alkali range about 2.6 a0). In-sample in scope all within 5%; first-row p-block all -40 to -49%. Lead seen after scoring: in hydrogen halides the width tracks the heavy atom alone (HI g_obs 0.812 = g_I); needs its own preregistration and new molecules. Findings: docs/audits/diatomic/2026-12-14-morse-atom-width-findings.md.

## Progress 2026-12-14c (PR litlfred/qou#14376, heavy-atom rule)
Preregistered (4af77aee6 + amendments) a = min(g_A, g_B)/a0, rivals q-mean / K0 mean / geometric. Held out on owner-uploaded NIST sheets: BrCl -1.4% (pass), PH +12.5% (pass), SiH +41.5%, GeH +19.7%, SH -16.5% (fail); means also pass 2 of 5. Within period 3 the hydride width rises across the row (SiH 0.76, PH 0.85, HCl 0.93, SH 0.99 a0^-1), so the group (or open-shell state) is a second variable. Isotope check SD vs SH agrees to 0.03 points. Halogen pairs (Cl2, Br2, I2, ICl, BrCl) stay within 7%. Open: derive q^{-1/2} per period, the group dependence, first-row excess, alkali deficit. Findings: docs/audits/diatomic/2026-12-14-morse-heavy-atom-findings.md.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: a derived Morse range outside the hydrogen family: the per-period factor q^(−1/2), the dependence on the group, the first-row excess and the alkali deficit.
