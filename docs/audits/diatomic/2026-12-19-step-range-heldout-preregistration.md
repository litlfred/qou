# Preregistration: Morse range equals the q-spiral period step (held-out, bean qou-zf3c)

Written 2026-12-19, before any page is fetched. Scope (a), Conditional at most, nothing wired.

## Literature first
`2026-12-19-bond-dependent-range-gap-note.md` (PR 15810): the strand-decay class gives only an exponential shape. Kratzer (omega_e x_e/B_e = 3) fails; Morse period
rules (2026-12-14 findings) fail across a group. The lead below was formed after reading the in-sample table and is unadopted until it passes the held-out test here.

## Rule (frozen, no free constant)
Range = the q-spiral period step: a r_e = r + pbar - 1, with r = sqrt(q+1+1/q) = 1.7352, pbar = mean of the two atoms' periods. Morse gives omega_e x_e/B_e = (a r_e)^2, so

    R_pred = (r + pbar - 1)^2   (pbar = 3: 13.95; 3.5: 17.62; 4: 21.59; 4.5: 26.40; 5: 31.66)

Only observed omega_e x_e and B_e enter the comparison; r_e is not used.

## Held-out set (fixed now, before any page is read)
Heteronuclear p-block diatomics with p-bar of 3 and above that no earlier test used: SiS, CSe, SeO, GeO, GeS, SnO, SnS, GeSe, SiSe, SnSe.
Whichever have an X-state row with omega_e x_e and B_e on the NIST Huber-Herzberg page are scored; a molecule is dropped only if the page has no such row
(reported with the reason). Nothing is dropped after reading values. Periods: C 2, O 2, Si 3, S 3, Ge 4, Se 4, Sn 5.

## Pass test and predictions
Pass: |R_obs/R_pred - 1| <= 20 %. P1: at least 6 of the scored molecules pass. P2: if the rule fails, the observed ratio is below the prediction for the heavy-atom
molecules (as the earlier homonuclear dimers over-predicted width). Disclosure: I recall no omega_e x_e or B_e for these molecules; I know the ratio runs 4 to 10 for diatomics in general, which is not specific.
