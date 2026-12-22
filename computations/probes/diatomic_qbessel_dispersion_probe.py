"""Preregistered: docs/audits/diatomic/2026-12-12-qbessel-dispersion-preregistration.md"""
import json
from mpmath import mp, mpf, asin, sinh, log, pi, sqrt, nstr
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
q = q_at(); p = 1/q; P = q+1/q-2
L = log(q)
theta = 2*asin(sinh(L/2)); N = pi/theta; N0 = pi/L
r = sqrt(q+1+1/q)
out = {"q": nstr(q,12), "P": nstr(P,10), "theta": nstr(theta,12), "N_half_wave": nstr(N,10),
       "pi_over_lnq": nstr(N0,10), "rel_dev_N_vs_pi_over_lnq": nstr(abs(N-N0)/N0,6), "r": nstr(r,10), "1/r": nstr(1/r,10)}
def HE(x, nu, K=330):  # Hahn-Exton J^(3)_nu(x;p), p<1, cumulative products
    s = mpf(0); den = mpf(1); x2 = x*x; pw = mpf(1)
    for k in range(K):
        if k > 0:
            den *= (1 - p**k) * (1 - p**(nu+k))
            pw *= p**(k-1) * x2
        s += (-1)**k * pw / den
    return s
def regula(f, a, b):
    fa, fb = f(a), f(b)
    for _ in range(200):
        c = (a*fb - b*fa)/(fb - fa); fc = f(c)
        if fc*fa < 0: b, fb = c, fc
        else: a, fa = c, fc
    return c
res = {}
for nu in (mpf(0), mpf(1)/2, mpf(1)):
    zs = []; x = mpf('0.5'); prev = HE(x,nu); step = mpf('0.08')
    while len(zs) < 5 and x < 60:
        x2 = x*(1+step); v = HE(x2,nu)
        if v*prev < 0:
            zs.append(regula(lambda t: HE(t,nu), x, x2))
        x, prev = x2, v
    rat = [nstr(zs[i+1]/zs[i],8) for i in range(len(zs)-1)]
    res[str(nu)] = {"zeros": [nstr(z,8) for z in zs], "ratios": rat}
out["hahn_exton"] = res
out["PQ1"] = bool(abs(N-N0)/N0 < mpf('0.001'))
json.dump(out, open("docs/audits/diatomic/2026-12-12-qbessel-dispersion-output.json","w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
