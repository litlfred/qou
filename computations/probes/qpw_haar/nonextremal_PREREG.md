# Preregistration: (2,1) mixed block and non-extremal (1,0) weights (2026-12-13, before running)
(A) (2,1) highest-weight coefficient c = u_11 u_11 S(u_33) has degree 4 and S(c) degree 5, so h(c S(c)) lives at degree 9 (N=9, ~1e5 unknowns, ~1e8 equations). Not N=7 as suggested. Predicted value if run: q^-6/dim_q(2,1), dim_q = [3][5]; at q=2 this is 1/7161 (hand arithmetic). NOT RUN here: infeasible in this Python solver. Recorded as open.
(B) Non-extremal (1,0) weights, q=2, N=4: h(u_ij S(u_kl)) = delta_{il} delta_{jk} * q^{2(j-1)}/(q^4+q^2+1) for all 81 pairs (zero unless i=l, j=k). SU(2) analogue: h(b S(c)) = q^2/(1+q^2) checked by hand from ad-q bc=1. Falsified by any mismatch.
(C) (2,0) non-extremal: deferred (needs q-symmetrised basis).
