#!/usr/bin/env python3
"""M6: can a reading in the nucleon's own sector change the strong n-p count? (exact sympy)

On W_p (one d strand) of V^{(x)3}, with V = sigma_1 sigma_2^{-1} (Jimbo R), V^3 has det 1,
eigenvalue 1 on the q-symmetric line and lambda, 1/lambda on the (2,1) block with
lambda + 1/lambda = t - 1. Exact identity: t = 3 - h^4 [3]_q. So every spectral per-state
reading of V^3 lies in [1 - h^4[3]/2, 1]. Lean: QOU/Nuclear/NucleonSectorCountRigidity.lean.
Values at q0 are printed for scale only (no measured value enters the algebra).

Run: PYTHONPATH=tools/qou-substrate/python python3 computations/probes/np_sector_count_probe.py
"""
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

q = sp.symbols('q', positive=True)
h = q - 1/q
br3 = (q**3 - q**-3) / (q - 1/q)


def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = sp.kronecker_product(out, m)
    return out


R = sp.zeros(4)
R[0, 0] = q; R[3, 3] = q; R[1, 2] = 1; R[2, 1] = 1; R[2, 2] = h
I2 = sp.eye(2)
V3 = sp.simplify((kron(R, I2) * kron(I2, R).inv()) ** 3)
idx = [i for i in range(8) if bin(i).count("1") == 1]
M = V3.extract(idx, idx)
t = sp.simplify(M.trace())
checks = {
    "sector invariant": all(sp.simplify(V3[i, j]) == 0 for i in idx for j in range(8) if j not in idx),
    "det V^3|W_p = 1": sp.simplify(M.det() - 1) == 0,
    "eigenvalue 1 present": sp.simplify((M - sp.eye(3)).det()) == 0,
    "t = 3 - h^4 [3]_q": sp.simplify(t - (3 - h**4 * br3)) == 0,
    "V^3 = 1 on W_p at q = 1": M.subs(q, 1) == sp.eye(3),
}
for k, v in checks.items():
    print(("PASS " if v else "FAIL ") + k)

try:
    import qou_substrate.constants as C
    set_compute_dps(40)
    q0 = mp.mpf(C.Q_50_DIGIT_STR); me = mp.mpf(C.M_E_MEV_STR)
    U = (q0**4 + 1) / (q0**2 * (q0**2 - 1)) / (1 - (1 - 1/q0)**2)   # canonical U-1, in m_e
    hq = q0 - 1/q0
    lo = 1 - hq**4 * (q0**3 - q0**-3) / (q0 - 1/q0) / 2
    print(f"scale only: U*h*m_e = {mp.nstr(U*hq*me, 10)} MeV; sector per-state range "
          f"[{mp.nstr(U*hq*me*lo, 10)}, {mp.nstr(U*hq*me, 10)}] MeV")
except ImportError:
    pass
raise SystemExit(0 if all(checks.values()) else 1)
