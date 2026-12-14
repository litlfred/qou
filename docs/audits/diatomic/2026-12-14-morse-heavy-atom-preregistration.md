# Preregistration: heavier atom sets the Morse width (scope a)

Bean qou-zf3f. Follows 2026-12-14-morse-atom-width-findings.md (PR 14376): the geometric mean overweights hydrogen (HCl +4.8, HBr +14.4, HI +23.3%), and the hydrogen-halide widths track the heavy atom alone. That pattern was seen after scoring, so this rule is trend-informed and the molecules it was read from (all 12 + 5 used so far) are not evidence. Owner card tap 2026-12-14 20:27Z, verbatim option: "Plan heavy-atom rule test". Written and committed BEFORE any target value below is obtained. Nothing wired; Conditional at most.

## Rule (frozen, one rule, no free constant)
g_X = q^{-(p_X - 1)/2} as before; the bond width is set by the narrower (heavier-period) atom: a = min(g_A, g_B)/a0 = q^{-(max(p_A,p_B) - 1)/2}/a0, a0 = lambda_C/alpha. w_e x_e = hbar^2 a^2/(2 mu h c). Inputs: reduced mass and periods; r_e not used. Scope: H and p-block atoms of periods 3 to 5 (first-row C N O F and alkali/alkaline-earth atoms out).

## Post-hoc reference on the used molecules (computed from the earlier outputs, not evidence)
HCl -5.6%, HBr -2.2%, HI 0.0%, ICl -3.6%; Cl2, Br2, I2 and H2/HD/D2 unchanged (+4.5, +3.5, +1.7; -1.5, -2.2, -3.3%).

## Held-out targets (not yet in the repo; NIST WebBook Huber-Herzberg X-state rows)
- Mixed halogens: BrCl (pmax 4), IBr (5).
- Hydrides of periods 3 to 5: SiH, PH, SH (3); GeH, AsH, SeH (4); TeH (5).
Whichever of these the NIST "Constants of diatomic molecules" pages give w_e x_e for are scored; none are dropped after reading. The ground states of the hydrides are open-shell (2Pi, 3Sigma-); the rule does not use the state, and this is recorded before scoring.
Pass |error| <= 15%; also report 30%. The geometric-mean rule of the previous test is scored alongside as the rival.

## Contamination
I do not recall w_e x_e for any of these nine molecules. I know the hydrides' w_e is roughly 2000 to 2700 cm-1, which says nothing about the anharmonicity.

## Predictions
P1: both BrCl and IBr pass at 15% under the heavy-atom rule.
P2: at least 5 of the 7 hydrides pass at 15% under the heavy-atom rule, and the geometric-mean rule does worse on every hydride (its error is the heavy-atom error plus about +11% per period above 1, half-way).
P3: if a hydride fails, its error is positive (width too large), as the open-shell bond is weaker.
