# Does charge-symmetrising the strong term reduce the beta- residual? (2026-12-05)

Coordinates with PR 12045 (qou-1pig): production strong term L(Z,N) is not charge symmetric for A>=5.
Written before any number. Diagnostic, parameter-free, nothing wired.

Replace L by its mirror average Lbar(Z,N) = (L(Z,N)+L(N,Z))/2 in both parent and daughter wherever both mirrors exist
in E.json. Then Q' = Q - (a_d - a_p)/2 with a = L(Z,N)-L(N,Z).
T1: median |Q'-Q_AME|/Q_AME is lower than for Q (same transitions) AND rms r drops by >= 10 %.
T2: Pearson corr(r, -(a_d-a_p)/2) > 0.3 (the asymmetry carries part of the residual).
No coefficient chosen; AME is comparison only.
