---
name: tetra-stokes-pairing-dropped-weight
description: 2026-12-05 tetra Stokes/dual pairing error-source probe; colour-singlet weight 0 at z_D (PR 12113, issue 12112)
---
- Issue 12112, PR 12113, branch claude/project-thread-kjjzph. Probe computations/probes/tetra_stokes_pairing/ (prereg committed first), audit docs/audits/2026-12-05-tetra-stokes-pairing-dropped-eigenweights.md.
- Result: Ocneanu weight of colour-singlet rectangle (A,A,A) is exactly 0 at z_D and z=q for A=1..4; negative at z=1 (non-positive trace). All Markov mass at z_D on <=2-row shapes (0.04% classical weight at n=12). Production reaches the singlet by port cap min(1,3/deg), not a weight; not shown the cap IS the dropped weight.
- Not done: full tetrahedral Stokes walk, q-6j cell weight with colour labels, Q_beta and g channels.
- Container: no mpmath/sympy; pure Fraction probe works.
