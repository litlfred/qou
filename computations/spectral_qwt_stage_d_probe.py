#!/usr/bin/env python3
"""Bean qou-wlnx: Stage-1 q-weighted Q-value in convention D (z = q^3/(q^2+1)), proton pin, mpmath 70 dps.
Prereg: docs/audits/2026-12-13-qvalue-q-weighted-stage-convention-d-prereg.md.
Run: PYTHONPATH=computations:tools/qou-substrate/python python3 -I computations/spectral_qwt_stage_d_probe.py (drop -I to use PYTHONPATH)."""
import mpmath as mp
from qou_substrate.constants import q_at, _E_MEV
def main():
  with mp.workdps(70):
    q = q_at(70); qi = 1 / q; HA = q - qi
    Z_D = q**3 / (q**2 + 1)
    M_E = mp.mpf(_E_MEV.value_str)
    KAPPA = M_E / 3
    def T(c, d): return mp.matrix([[c * HA + d, c], [c, d]])
    def coeffs(a, b):
        if a == 'p' and b == 'p': return mp.mpf(1), mp.mpf(0)
        if a == 'n' and b == 'n': return mp.mpf(1), -HA
        return mp.mpf(1), -HA / 2
    def gen_vol(types, i):
        M = mp.eye(2)
        for j in range(i + 1, len(types)):
            c, d = coeffs(types[i], types[j]); M = M * T(c, d)
        return Z_D * M[0, 0] + M[1, 0]
    def qwt(Z, N):
        par = ['p'] * Z + ['n'] * N; dau = ['p'] * (Z + 1) + ['n'] * (N - 1); A = Z + N
        u = r = c0 = mp.mpf(0)
        for i in range(A - 1):
            Vp, Vd = gen_vol(par, i), gen_vol(dau, i)
            if abs(Vp) < mp.mpf(10) ** -60 or abs(Vd) < mp.mpf(10) ** -60: continue
            lr = mp.log(abs(Vd)) - mp.log(abs(Vp))
            ch = [(par[i] + par[j], dau[i] + dau[j]) for j in range(i + 1, A) if par[i] + par[j] != dau[i] + dau[j]]
            if not ch: c0 += lr
            else:
                nu = sum(1 for a, _ in ch if a == 'nn'); nr = sum(1 for _, b in ch if b == 'pp'); t = nu + nr
                if nr == 0: u += lr
                elif nu == 0: r += lr
                else: u += lr * nu / t; r += lr * nr / t
        return u, r, c0
    # Q_exp (MeV) as in observations/qvalue-observation-table-data.md
    CASES = [("3H", 1, 2, "0.01861"), ("14C", 6, 8, "0.15648"), ("60Co", 27, 33, "0.31817"),
             ("90Sr", 38, 52, "0.54590"), ("137Cs", 55, 82, "0.51400"), ("210Bi", 83, 127, "1.16270")]
    for name, Z, N, qe in CASES:
        u, r, c0 = qwt(Z, N)
        Qqwt = abs(q * u + qi * r + c0) * KAPPA; Qun = abs(u + r + c0) * KAPPA
        qe = mp.mpf(qe)
        print(f"{name:6s} ln(unb,reb,unch)=({mp.nstr(u,8)},{mp.nstr(r,8)},{mp.nstr(c0,8)}) "
              f"Q_qwt={mp.nstr(Qqwt,8)} ({mp.nstr((Qqwt/qe-1)*100,5)}%)  Q_unweighted={mp.nstr(Qun,8)} ({mp.nstr((Qun/qe-1)*100,5)}%)")


if __name__ == '__main__':
    main()
