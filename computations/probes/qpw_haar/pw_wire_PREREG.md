# Preregistration: wiring Haar values to prop:quantum-peter-weyl (2026-12-19)

Claim tested (exact rationals, no solver, no floats): the Haar values already computed in
`sun_haar/` and `closed_form_out.txt` are instances of the twisted orthogonality (a) of
prop:quantum-peter-weyl, with extremal-weight value q^{-<lambda,2rho>} / dim_q(lambda).

Checks, fixed before running:
1. SU(n) fundamental, n=2,3,4, q in {2,3,5/4}: w_j = q^{2(j-1)}/sum_k q^{2(k-1)} equals q^{2j-n-1}/[n]_q.
   (n=2 is the Woronowicz j=1/2 diagonal F^{-1}/[2].)
2. SU(3) (a,b): q^{-2(a+b)}/dim_q(a,b) equals the recorded exact values
   1/21, 1/357, 1/5797, 1/425, 1/7161 at q=2 for (1,0),(2,0),(3,0),(1,1),(2,1), and 1/671671 for (2,1) at q=3.
Fail means the wiring statement is withdrawn. Scope: consistency of recorded values with the
cited formula's weights; not a proof of Woronowicz Thm 5.7 for SU(n).
