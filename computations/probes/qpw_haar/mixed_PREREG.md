# Preregistration: mixed block (1,1) (adjoint) and q=5 check (written before run, 2026-12-13)
(1) Coefficient c = u_11 S(u_33) is a highest-weight coefficient of the adjoint block (weight e1-e3, no trivial-rep component since the weight is nonzero). With S^2(u_ij) = q^{2(i-j)} u_ij (so S^2(u_33)=u_33; checked modulo the ideal (D-1) at degree 4 before use) S(c) = u_33 S(u_11). Prediction: h(c S(c)) = q^{-4}/dim_q(1,1), dim_q(1,1)=[2][4]; at q=2: [2]=5/2, [4]=85/8, so h = (1/16)/(425/16) = 1/425 (hand arithmetic before running). Degree of c S(c) is 6: modular solve at N=6.
(2) q=5, k=1: h(u_11 S(u_11)) = 1/(q^4+q^2+1) = 1/651, h(u_22 .)=q^2/651=25/651, h(u_33 .)=625/651 (N=4).
Falsified by any mismatch. Fixed q only.
