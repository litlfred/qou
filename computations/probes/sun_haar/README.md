# SU(n) Haar-state solver (exact, fixed q)

`sun_haar.py` (env `NG`=n; args `q N`) solves left/right invariance of the Haar state on O_q(SL_n) in the FRT presentation over normal-ordered monomials, modulo the ideal (qdet-1), restricted to torus weight 0 (r-c grading; qdet has weight 0). Streaming sparse elimination mod p (env `PRIME`), rational reconstruction. Full rank = unique state.

Checked: SU(2), SU(3), SU(4) fundamental weights h(u_ii S(u_ii)) = q^{2(i-1)}/(1+...+q^{2(n-1)}) at q=2 (see `sun_out.txt`; preregistered in `sun_PREREG.md`). Fixed q only; not a symbolic proof. Derived from `computations/probes/qpw_haar` (PR 13901).
