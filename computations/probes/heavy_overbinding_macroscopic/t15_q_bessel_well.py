"""T15 of PREREGISTRATION.md (Addendum 12): Hahn-Exton (Jackson third-kind) q-Bessel zeros as spherical-well levels.

J_nu^(3)(x;p) ~ x^nu sum_k (-1)^k p^(k(k+1)/2) x^(2k) / ((p;p)_k (p^(nu+1);p)_k), 0 < p < 1; nu = l + 1/2.
Levels eps = x_{l,k}^2 (hbar^2/2mR^2) + C hbar omega <l.s>, R = lambda_pi A^(1/3), A = 208, C = -(q0 - 1).
Model-internal; no measured value enters. Exact series in mpmath; zeros by sign change + bisection.
"""
import json, sys
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "shell_coulomb_attribution"))
sys.argv = ["x"]
import shell_coulomb_attribution_probe as P
import folded_yukawa_probe as F
mp.mp.dps = 120
Q0 = mp.mpf(P.Q0)

def J3(nu, x, p):
    s, t, k = mp.mpf(0), mp.mpf(1), 0
    pn = p ** (nu + 1)
    while True:
        s += t
        k += 1
        t = t * (-1) * p ** k * x * x / ((1 - p ** k) * (1 - pn * p ** (k - 1)))
        if abs(t) < mp.mpf(10) ** (-80) * max(1, abs(s)) and k > 5:
            break
        if k > 4000:
            raise RuntimeError("series")
    return s  # x^nu prefactor dropped (no zeros for x > 0)

def zeros(nu, p, nz=8, xmax=mp.mpf(10) ** 6):
    out, x, f0 = [], mp.mpf("0.05"), None
    f0 = J3(nu, x, p)
    while len(out) < nz and x < xmax:
        x1 = x * mp.mpf("1.01")
        f1 = J3(nu, x1, p)
        if f0 * f1 < 0:
            out.append(mp.findroot(lambda y: J3(nu, y, p), (x, x1), solver="bisect", tol=mp.mpf(10) ** -30))
        x, f0 = x1, f1
    return out

A = 208
R = float(F.LAM) * A ** (1 / 3)
unit = float(F.HB2M) / (2 * R * R)
hw = float(P.hbar_omega(A))
C = float(-(Q0 - 1))
res = {}
for label, p in (("p_q0^-2", Q0 ** -2), ("p_q0^-1_secondary", Q0 ** -1)):
    lev = []
    for l in range(13):
        zs = zeros(mp.mpf(l) + mp.mpf(1) / 2, p)
        for z in zs:
            for j2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
                ls = l / 2 if j2 == 2 * l + 1 else -(l + 1) / 2
                kR = 2 * float(z) / (1 - float(p))  # classical limit J3((1-p)x;p) -> J(2x) (erratum)
                lev.append((kR ** 2 * unit + C * hw * ls, j2 + 1, l, j2, kR))
    lev.sort()
    cum, gl = 0, []
    for i in range(len(lev) - 1):
        cum += lev[i][1]
        if cum > 184:
            break
        gl.append((lev[i + 1][0] - lev[i][0], cum))
    gl.sort(reverse=True)
    top = [(c, round(g / hw, 4)) for g, c in gl[:10]]
    hits = sorted({2, 8, 20, 28, 50, 82, 126} & {c for c, _ in top})
    res[label] = {"p": mp.nstr(p, 12), "top10_gaps_particle_number_and_gap_hw": top, "magic_hits": hits,
                  "first_zeros_l0_l1": [[mp.nstr(z, 8) for z in zeros(mp.mpf(l) + mp.mpf(1) / 2, p, 4)] for l in (0, 1)]}
(HERE / "t15-q-bessel-well.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
