#!/usr/bin/env python3
"""Probe for PREREGISTRATION.md in this directory (pushed before this file)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps()
mp.mp.dps = 20  # quadrature of a slowly converging q-product; reported to 8 digits


def fb(n):
    n = mp.mpf(n)
    return 2**8 * n**5 * (n - 1)**(2*n - 4) / (3 * (n + 1)**(2*n + 4))


dfdE = lambda k: 2**8 * mp.exp(-4 / k * mp.atan(k)) / (3 * (1 + k**2)**4 * (1 - mp.exp(-2 * mp.pi / k)))
dEb = lambda n: (1 - 1 / mp.mpf(n)**2) / 2
dEc = lambda k: (1 + k**2) / 2


_cache = {}


def lqp2(a, p):  # ln |(a; p)_inf|^2, summed until the terms fall below the working precision
    s = mp.mpf(0); t = a; eps = mp.mpf(2)**(-mp.mp.prec)
    while True:
        term = mp.log(abs(1 - t)**2)
        s += term
        if abs(t) < eps:
            return s
        t *= p


def gq2(p, eta):  # |Gamma_p(1 + i eta)|^2
    key = (p, eta)
    if key not in _cache:
        _cache[key] = mp.exp(lqp2(p, p) - lqp2(p**(1 + 1j * eta), p))
    return _cache[key]


def lnk0(q):
    p = 1 / mp.mpf(q)
    if q == 1:
        w = lambda k: mp.mpf(1)
    else:
        w = lambda k: gq2(p, 1 / k) / abs(mp.gamma(1 + 1j / k))**2
    pts = [0, mp.mpf('0.05'), mp.mpf('0.2'), 1, 10, mp.inf]
    trk = mp.nsum(fb, [2, mp.inf]) + mp.quad(lambda k: dfdE(k) * w(k) * k, pts)
    den = (mp.nsum(lambda n: fb(n) * dEb(n)**2, [2, mp.inf])
           + mp.quad(lambda k: dfdE(k) * w(k) * dEc(k)**2 * k, pts))
    num = (mp.nsum(lambda n: fb(n) * dEb(n)**2 * mp.log(dEb(n)), [2, mp.inf])
           + mp.quad(lambda k: dfdE(k) * w(k) * dEc(k)**2 * mp.log(dEc(k)) * k, pts))
    return num / den + mp.log(2), trk


q0 = mp.mpf(Q_50_DIGIT_STR)
ref = mp.mpf('2.98412855576549761')
out = {}
for label, q in [("q0", q0), ("1.05", mp.mpf('1.05')), ("1.02", mp.mpf('1.02'))]:
    l, t = lnk0(q)
    out[f"ln_k0_{label}"] = mp.nstr(l, 15)
    out[f"trk_{label}"] = mp.nstr(t, 12)
    print(label, mp.nstr(l, 15), mp.nstr(t, 12), flush=True)
d1 = abs(mp.mpf(out["ln_k0_1.05"]) - ref); d2 = abs(mp.mpf(out["ln_k0_1.02"]) - ref)
out["P1_monotone_approach"] = bool(d2 < d1)
out["P2_shift_q0"] = mp.nstr(mp.mpf(out["ln_k0_q0"]) - ref, 8)
out["P2_held_shift_over_0.03"] = bool(abs(mp.mpf(out["ln_k0_q0"]) - ref) > mp.mpf('0.03'))
out["P3_held_trk_off_over_1pct"] = bool(abs(mp.mpf(out["trk_q0"]) - 1) > mp.mpf('0.01'))
print(out)
atomic_write_json(Path(__file__).with_name("q-continuum.witness.json"), out)
