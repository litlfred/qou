# Preregistration: which lever moves production binding error on the charge-symmetric base

Beans qou-o16c (asymmetry), qou-1pig (placement), context qou-r6r0/jn4w/h1e0/brng. Written before the run. Follows PR 12049.

Literature first: charge symmetry (Nolen-Schiffer 1969; Auerbach 1983); the symmetry energy kinetic part from a degenerate Fermi gas (Bethe-Weizsaecker lineage); the Pauli ladder a_kin = eps_F/3 is the corpus derivation (PR 11262, no retuning).

Trials (6, all fixed here, none selected by accuracy):
T0 production: B = S(Z,N) - E_C(corpus) + shell(B_pre).
T1 = T0 with S -> R1 minority-first. T2 = T0 with S -> R2 mirror average. (shell recomputed from each pre-shell binding.)
T3 = T0 - a_kin (N-Z)^2/A. T4 = T1 + ladder. T5 = T2 + ladder.
Sample: all AME2020 nuclei with 5 <= A <= 60 (evaluator cost), Z,N >= 1, B_AME > 0.

Predictions (before reading):
P1 T1/T2 change the binding-weighted mean error by < 3 points vs T0 (symmetry fixes a convention, not a mechanism).
P2 the ladder (T3) lowers the weighted error more than R1/R2 alone, for N-Z >= 4.
P3 the lever that moves error most is not a placement rule; the residual after T4/T5 is dominated by pairing (odd-even) and shell, per qou-r6r0/jn4w.
Scope (a): diagnostic; nothing wired. AME2020 is the comparison boundary only. mpmath 50 dps, proton pin.
