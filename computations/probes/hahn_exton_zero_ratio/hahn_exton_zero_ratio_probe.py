"""Option C: scale-free Hahn-Exton zero ratio j2/j1 vs the rho radial ratio.

Preregistered in PREREGISTRATION.md (written before this file). Scored once.
J_nu(x; Q) = x^nu (Q^{nu+1};Q)_inf/(Q;Q)_inf * 1phi1(0; Q^{nu+1}; Q, Q x^2).
The prefactor is positive for x > 0, so zeros are those of the 1phi1 series.
mpmath throughout; no float64. Nothing is wired.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in (ROOT / "tools" / "qou-substrate" / "python", ROOT / "computations", ROOT / "computations" / "substrate"):
    sys.path.insert(0, str(p))
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402

WORK_DPS = 120          # guard digits: the alternating series cancels for large x
R_RHO = mp.mpf("1465") / mp.mpf("775.26")
SIG_RHO = mp.mpf("0.032")


def phi11(b, Q, z, tol):
    """1phi1(0; b; Q, z) = sum_k (-1)^k Q^{k(k-1)/2} z^k / ((b;Q)_k (Q;Q)_k)."""
    s, term, k = mp.mpf(0), mp.mpf(1), 0
    while True:
        s += term
        k += 1
        term = term * (-Q ** (k - 1)) * z / ((1 - b * Q ** (k - 1)) * (1 - Q ** k))
        if k > 10 and abs(term) < tol * max(abs(s), 1):
            return s


def zeros(nu, Q, nzeros, x_max, steps):
    b = Q ** (nu + 1)
    tol = mp.mpf(10) ** (-60)
    f = lambda x: phi11(b, Q, Q * x * x, tol)  # noqa: E731
    out, xs = [], [x_max * mp.mpf(i) / steps for i in range(1, steps + 1)]
    prev_x, prev_f = xs[0], f(xs[0])
    for x in xs[1:]:
        fx = f(x)
        if fx == 0 or mp.sign(fx) != mp.sign(prev_f):
            lo, hi, flo = prev_x, x, prev_f
            while hi - lo > mp.mpf(10) ** (-40):
                mid = (lo + hi) / 2
                fm = f(mid)
                if mp.sign(fm) == mp.sign(flo):
                    lo, flo = mid, fm
                else:
                    hi = mid
            out.append((lo + hi) / 2)
            if len(out) >= nzeros:
                return out
        prev_x, prev_f = x, fx
    return out


def ratios(nu, Q, nz=6, x_max=60, steps=6000):
    z = zeros(nu, Q, nz, mp.mpf(x_max), steps)
    return z, [z[i + 1] / z[i] for i in range(len(z) - 1)]


def main():
    mp.mp.dps = WORK_DPS
    q0 = q_at(60)
    Q = 1 / q0 ** 2
    nu = mp.mpf(1) / 2
    z, r = ratios(nu, Q)
    # precision check: the same zeros at higher working precision
    mp.mp.dps = WORK_DPS + 60
    z_chk, _ = ratios(nu, mp.mpf(Q), nz=2)
    mp.mp.dps = WORK_DPS
    prec_gap = max(abs(a - b) for a, b in zip(z[:2], z_chk))
    j21 = r[0]
    miss = abs(j21 - R_RHO)
    null_miss = abs(2 - R_RHO)
    out = {
        "Q": mp.nstr(Q, 30), "nu": "1/2", "q0_pin": "proton (q_at)",
        "zeros": [mp.nstr(x, 30) for x in z],
        "ratios": [mp.nstr(x, 20) for x in r],
        "j2_over_j1": mp.nstr(j21, 20),
        "Q_pow_minus_half": mp.nstr(Q ** (-mp.mpf(1) / 2), 20),
        "r_rho": mp.nstr(R_RHO, 12), "sigma_rho": mp.nstr(SIG_RHO, 3),
        "miss": mp.nstr(miss, 12), "null_bessel_miss": mp.nstr(null_miss, 12),
        "precision_check_max_zero_shift": mp.nstr(prec_gap, 5),
    }
    z4 = {}
    for lab, nu4, Q4 in (("nu_3_2_Q_q0m2", mp.mpf(3) / 2, Q), ("nu_1_2_Q_q0m1", nu, 1 / q0)):
        zz, rr = ratios(nu4, Q4, nz=3)
        z4[lab] = {"zeros": [mp.nstr(x, 20) for x in zz], "j2_over_j1": mp.nstr(rr[0], 20)}
    out["Z4_reported_not_judged"] = z4
    checks = {
        "Z1_within_2sigma": bool(miss <= 2 * SIG_RHO),
        "Z2_beats_bessel_null": bool(miss < null_miss),
        "precision_ok": bool(prec_gap < mp.mpf(10) ** (-30)),
    }
    out["checks"] = checks
    print(json.dumps(out, indent=1))
    (HERE / "hahn-exton-zero-ratio.witness.json").write_text(json.dumps(
        {"id": "hahn-exton-zero-ratio", "prereg": "PREREGISTRATION.md", "q0Anchor": "proton",
         "q0Value": mp.nstr(q0, 50), "mpmath": mp.__version__, "data": out}, indent=1) + "\n")


if __name__ == "__main__":
    main()
