# Preregistration: frozen Morse-width rule on homonuclear p-block dimers (bean qou-zf3c / qou-zf3f)

Written 2026-12-19. Scope (a), Conditional at most, nothing wired.

## Literature first
The vibrational ladder is a Morse-type problem: omega_e x_e = hbar^2 a^2/(2 mu h c) with a the inverse range.
Kratzer (the scale-balance curve, PR for zf3c) fixes omega_e x_e/B_e = 3 and fails (observed 2 to 13, RESULT_kratzer_zf3c).
The Morse-width series (2026-12-12 to 2026-12-14 findings) found no period-only rule passes all period 2 molecules, and left a
lead for periods 3 to 5: g = a*a0 = q^{-(p-1)/2} per atom, tested held-out on BrCl only. This test applies that rule, frozen,
to the homonuclear dimers where its variants (heavy-atom, q-mean, K0 mean, geometric) coincide.

## Rule (frozen, no free constant)
a*a0 = q^{-(p-1)/2}, a0 = lambda_C/alpha, omega_e x_e = hbar^2 a^2/(2 mu h c), p = period. Predictions, fixed by
`computations/probes/diatomic_morse_homonuclear_heldout_predict.py` (cm^-1): Si2 3.493, P2 3.155, S2 3.057, Se2 1.102, Te2 0.6106.

## Targets and pass test
NIST Huber-Herzberg X-state omega_e x_e, scored in `diatomic_morse_homonuclear_heldout_score.py`. Pass: |error| <= 15 %. Predictions: P1 at least 4 of 5 pass
(Cl2 +4.5 %, Br2 +3.5 %, I2 +1.7 % in-sample suggests the rule is good for the heavy p-block). P2 any miss is on the open-shell triplets Si2.

## Disclosure (not blind)
While reading the NIST pages for the q-spiral blind set I saw omega_e x_e for P2 (2.83), Se2 (0.96), Te2 (0.515) and Si2 (2.02) in passing,
and not S2. The predictions above were computed from masses and periods alone, before scoring, but these four targets are therefore
not blind. S2 (read after the prediction) is the only clean held-out point. Se2 and Te2 each have two spin-orbit rows (X2 1g and X1 0g+);
the 0g+ ground row is used.
