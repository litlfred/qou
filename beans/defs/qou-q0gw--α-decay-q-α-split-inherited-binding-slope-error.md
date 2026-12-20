---
# qou-q0gw
$schema: bean/1.0.0
title: 'α-decay Q_α: split inherited binding-slope error from α-specific (B_α, preformation)'
status: completed
type: task
priority: high
tags:
    - compute-accuracy
    - alpha-decay
created_at: 2026-11-27T19:46:04Z
updated_at: 2026-12-20T11:06:00Z
parent: qou-myts
---

Accuracy-scorecard vector 5 (α-decay): derived Q_α is 585 % off (median 320 %) on 1,051 emitters; WKB half-lives at Q_exp are 0.35 dex. Goal: derive, no fitting; separate what Q_α inherits from the binding term (qou-brng / C2) from what is α-specific.

## Finding 1 (2026-11-27, probe computations/probes/alpha_qalpha_inheritance/)
Q_α = B_α − ΔB, ΔB = B(Z,N) − B(Z−2,N−2) (Lean QOU.Nuclear.AlphaQInheritance, sorry-free, generic CommRing).
- Production mass table (mass-table-comprehensive, Q-CLT −8G m_e Σ ln|V|) has ONE alpha-line slope on all 1,051 pairs: ΔB_pred = 9.5366 MeV (2.384 MeV/nucleon). So Q_pred is a single number for every emitter and carries no information about which nuclei α-decay.
- Error split at medians: total +15.08 MeV = α-cluster +1.03 (M3a B_α 29.33 vs 28.30) + inherited +14.05 (ΔB 9.54 vs 23.59). Median row-wise inherited share 93 %.
- Model mixing: the scorecard pairs the M3a K4 ⁴He with the Q-CLT chain parent/daughter. The chain's own ⁴He (B(8Be) − ΔB = 6.84 MeV) gives Q_α = −2.70 MeV for every nucleus (no α emitters at all). Neither pairing is self-consistent; the 585 % number measures the mixture.
- Target for the binding term (comparison only, not an input): with the derived Coulomb slope ΔE_C (Form-B α_q, CAL-3 r0_FCC; median 34.82 MeV), the nuclear α-line slope must be ≈ 57.86 MeV = 14.47 MeV/nucleon (median). This is a sharp number for qou-brng / C2 in place of "A ≥ 5 underbound ~69 %".

## α-specific remainder
- B_α: M3a 29.33, 64 m_e G 29.96, AME 28.30 (+3.6 % / +5.9 %).
- WKB: open-shell 0.14–0.89 dex at Q_exp, ²¹⁰Po closed by Mayer–Jensen S_α = 1/20 (+0.044 dex). Open-shell S_α = 1 is an assumption, not derived.

## Next
1. Report the split to C2 / B1 threads; Q_α accuracy waits on the binding slope (inherited, not α work).
2. Scorecard: show Q_α with a self-consistent B_α (same model for parent, daughter, α), label the current row as mixed.
3. Derive open-shell preformation (seniority overlap for 2g9/2, 1i11/2...) with the same Mayer–Jensen rule as ²¹⁰Po; record if it worsens the fit.


## 2026-11-27 update
- Scorecard relabel: PR #9672. The mixed rows are labelled, and a chain-only row gives Q_alpha = -2.70 MeV for every nucleus (0/1051 exothermic).
- Preformation bound (Lean AlphaPreformationBound, sorry-free): since 0<S<=1, T = T_WKB/S >= T_WKB. Of the 7 bare-WKB emitters, 4 cannot be closed by any preformation (8Be, 222Rn, 226Ra, 238U, S_req 7.7/1.39/1.55/2.54). Their miss is on the barrier side: Q, radius or deformation. 3 can be closed (212Po S_req 0.447, 214Po 0.726, 210Po 0.0553, the last already matched by MJ 1/20).
- Scope (a) negative: reading the 210Po Mayer-Jensen rule literally for 212Po/214Po gives S=0.01 and dex +1.65/+1.86. That is worse than bare WKB. Open-shell pair coherence is missing from the counting rule.
- Still open: a derived open-shell (coherent-pair) preformation for 212Po/214Po, and the barrier-side miss for the deformed actinides.



2026-11-27 note from the Coulomb (G3) thread, PR #9691: the 34.82 MeV α-line Coulomb slope used the uniform-ball f = (3/5)^{3/2} = 0.464758. With the derived q-Hankel f = 0.520011 (PR #9665) and the same CAL-3 length, every Coulomb energy scales by 1.118885, so the slope is about 38.96 MeV and the nuclear-part target shifts with it. The length is still conditional: its coefficient was selected and A^{1/3} was assumed. Re-derive the split once G3 lands.

2026-11-28 (merge-steward): PR #10004 (`AlphaSeniorityPreformation.lean` 0 sorry + 3 two-step SHA-stamped 80-dps proton-pinned witnesses, 19/19 passed) landed on `origin/main` (`ef0b7571363f020ecc4cb69a0c66b14e42c96c88`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T3-binding-decay-residuals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.

## 2026-12-15 — re-check for the binding hand-off (thread "Derive the binding slope across the α step"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
The hand-off said preregistration c505af1f2 ("one radius law for Coulomb and α") "has not been run". It has: commit 763c6c9d80 (2026-12-04), `computations/probes/coulomb_alpha_one_radius/coulomb-alpha-one-radius.witness.json`, `checks` all true (R1, R2, R3, P1, P2). P1 settles "Next 3" above as ratios: quasi-spin W = N(Ω−N+1) gives S(²¹²Po)/S(²¹⁰Po) = 5 and S(²¹⁴Po)/S(²¹⁰Po) = 8 against empirical 8.09 and 13.14 (−0.21 and −0.22 dex); the Mayer–Jensen rule misses by −1.61 dex. "Next 1" and "Next 2" were done 2026-11-27 (#9672). The inherited binding-slope part is the α-step slope work (PR #14510, merged 2026-12-15).
Still open, so the bean stays todo: the radial-overlap constant κ (only ratios are derived), and the barrier-side miss for ²²²Rn, ²²⁶Ra, ²³⁸U (S_req > 1, which no preformation S ≤ 1 can close).

## 2026-12-20 — completed (thread "Plan the attack on the proton mass law", backlog drain)
The title's goal, the split, is done and on main: Q_α = B_α − ΔB (Lean QOU/Nuclear/AlphaQInheritance.lean), probe computations/probes/alpha_qalpha_inheritance/ (inherited share 93 % at the median), scorecard relabel PR #9672 (merged), preformation bound AlphaPreformationBound.lean, seniority ratios AlphaSeniorityPreformation.lean (PR #10004), inherited slope work PR #14510 (merged). The two items still open are different questions and move to their own beans: qou-o6v0--α-preformation-derive-the-radial-overlap-constant (radial-overlap constant κ) and qou-pw9z--α-decay-barrier-side-miss-for-222rn-226ra-238u-s (barrier-side miss for 222Rn, 226Ra, 238U).
