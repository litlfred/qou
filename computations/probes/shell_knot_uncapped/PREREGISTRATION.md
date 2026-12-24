# Preregistration: uncapped edge-row knot rule (qou-jn4w, issue 12124). Pushed before any run.

Rules R3 and R4 are R1 and R2 of ../shell_knot_per_edge_row/PREREGISTRATION.md with the cap
at 3 removed: e_i = max(g_i, 1), gains up to 6, words up to 36 crossings. Same radial ordering,
same closures C' = {4,10,14,20,25,35,41,63}, same control (seed 0), same reference set
(14 PR 12129 knots, 4_1, Borromean; matched by volume to 1e-20; links identified as links).
Trials: V-R3, V-R4. PASS: at least 5 of 8 closures differ in volume from BOTH neighbours n-1
and n+1, and control at most 3 of 8. No comparison with gaps. 2 trials. Non-hyperbolic or
SnapPy failures are recorded and counted as "no change" (not retried).
