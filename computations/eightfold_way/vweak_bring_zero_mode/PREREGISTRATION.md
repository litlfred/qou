# Preregistration: v_weak Bring zero-mode premise, backups and selection hazard (bean qou-vewd)

Written and committed BEFORE the probe is run. Branch claude/vweak-bring-zero-mode-2026-12-13.

Context. `BringZeroModeScaleIdentification` (ElectroweakConditionalDischarge.lean) is the single open premise:
Nv = T*D + P + s*(1/Nv)*H*(1 - hbar^2/Nv), with T = q[4][6][8], D = [2]/2, P = n*g/(4 pi (g-1)),
H = [2]/(8 pi), hbar = 1 - 1/q, Nv = v_weak/m_p. The corpus audit (2026-11-28) records the shipped values
(n=3, g=4, s=-1) giving 246.219644 GeV. Literature/corpus first: that audit and the cubic equivalence
`ewFixedPoint_iff_cubic` were read; nothing here re-derives them.

Question. How selective is the premise? Backups = the other structural choices of the same equation.
Variants (all exact mpmath, q0 = proton pin 1.10997858275138080759, 0 float64):
 - s in {-1,+1}; n in {1,2,3,4,6}; g in {2,3,4,5,6}; D in {1, [2]/2, [2]}; H-term on/off.
 Total 2*5*5*3*2 = 300 variants.
Procedure. For each variant multiply by Nv^2 to get a cubic in Nv, take every positive real root.
Report: (a) number of positive roots of the shipped variant; (b) how many of the 300 variants have any
positive root within 1 sigma (267 ppb relative) and within 1e-3 relative of the measured v_weak/m_p
(246.21965 GeV / 0.938272088 GeV), used ONLY at this final comparison step; (c) the shipped variant's rank.
Prediction before running: shipped variant is one of very few within 1e-3; the H-term changes Nv by ~1e-4
relative so some variants differing only in H or sign will also pass (the premise is weakly selective on the
small terms). Labels: Negative (a) if more than one variant passes at 1 sigma; the premise stays Conditional.
No measured value enters any Lean statement. Nothing is wired.
