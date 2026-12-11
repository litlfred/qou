#!/usr/bin/env python3
"""Markov-lens probes for E0 (bean qou-8pt8) and flavour C1 (bean qou-jm0v).

Preregistration: PREREGISTRATION.md in this directory (committed before this file ran).
Exact sympy arithmetic throughout; mpmath at 60 dps only to print values at the proton pin.
No fitted parameter. Photon: gamma = 1 + p0*s0 + p1*s1 + p01*s0*s1^{-1}.
"""
import itertools
import json
import os
import sys

import sympy as sp
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

q = sp.Symbol("q", positive=True)
Q = q**2
h = q - 1 / q
qd2 = q + 1 / q

# Two-site crossing in the ASEP gauge, copied from computations/asep_hecke_probe.py (SIG).
P_R, R_L = sp.Integer(1), q**-2
U = sp.zeros(4, 4)
U[2, 2] = P_R; U[1, 2] = -P_R
U[1, 1] = R_L; U[2, 1] = -R_L
SIG = sp.cancel((Q * sp.eye(4) - (Q + 1) / (P_R + R_L) * U) / q)
I2 = sp.eye(2)
kp = sp.kronecker_product
s0 = kp(SIG, I2)
s1 = kp(I2, SIG)
s0i = sp.cancel(s0 - h * sp.eye(8))  # sigma^{-1} = sigma - h (Hecke quadratic)
s1i = sp.cancel(s1 - h * sp.eye(8))

configs = list(itertools.product((0, 1), repeat=3))  # index = 4*e0 + 2*e1 + e2 (kron order)
N = [sum(c) for c in configs]
X = [sum(x * e for x, e in enumerate(c)) for c in configs]
rho = Q / (1 + Q)
mu = [rho**n * (1 - rho)**(3 - n) for n in N]

checks = []


def report(name, ok, detail=""):
    checks.append({"check": name, "pass": bool(ok), "detail": detail})
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))


def zero(M):
    return all(sp.cancel(x) == 0 for x in M)


# sanity: Hecke + braid, sigma/q column-stochastic
ok = zero(s0 * s0 - h * s0 - sp.eye(8)) and zero(s0 * s1 * s0 - s1 * s0 * s1)
ok &= zero(s0 * s0i - sp.eye(8))
ok &= all(sp.cancel(sum((s0 / q)[:, j]) - 1) == 0 for j in range(8))
report("S1 ASEP rep on 3 sites: Hecke, braid, inverse, sigma/q stochastic", ok)


def colsum(M):
    cs = [sp.cancel(sum(M[:, j])) for j in range(8)]
    assert all(sp.cancel(c - cs[0]) == 0 for c in cs), "column sum not constant"
    return cs[0]


def flux(M, sectors=None, weight=None):
    c = colsum(M)
    tot = 0
    for j in range(8):
        if sectors is not None and N[j] not in sectors:
            continue
        w = weight(N[j]) if weight else 1
        tot += w * mu[j] * sum(M[i, j] / c * (X[i] - X[j]) for i in range(8))
    return sp.factor(sp.cancel(tot))


def sector_trace(M, n):
    return sp.cancel(sum(M[j, j] for j in range(8) if N[j] == n))


# ---------------------------------------------------------------- Probe E
w_e = s0 * s1 * s0
J_e = flux(w_e)
ratio_e = sp.factor(sp.cancel(J_e / (q * (q - 1))))
const = sp.cancel(sp.diff(ratio_e, q)) == 0
s = sp.Symbol("s")
lead = sp.series(J_e.subs(q, 1 + s), s, 0, 3).removeO()
order = min(sp.Poly(lead, s).monoms())[0] if lead != 0 else None
per_sector = {n: str(flux(w_e, sectors={n})) for n in range(4)}
report("E1 J_e = flux of sigma0 sigma1 sigma0 under Bernoulli(rho_D)", True, f"J_e = {J_e}")
report("E2 order of vanishing of J_e at q = 1 equals 1", order == 1, f"order = {order}")
report("E3 [prereg verdict] J_e/(q(q-1)) is q-independent (positive iff true)", const,
       f"ratio = {ratio_e}")

# ---------------------------------------------------------------- Probe C
V = s0 * s1i
V3 = V * V * V
p0, p1, p01, r0, r1, r01 = sp.symbols("p0 p1 p01 r0 r1 r01")
gam = lambda a, b, c: sp.eye(8) + a * s0 + b * s1 + c * s0 * s1i
gens = [sp.eye(8), s0, s1, (s0 * s1i).applyfunc(sp.cancel)]
# The photon pair gam(p)*gam(r) is a linear combination of the 16 pair words gens[a]*gens[b];
# every functional below is linear, so "f = k*epsIso on every photon pair" is equivalent to
# "f = k*epsIso on all 16 pair words" (exact, no sampling).
pair_words = [(gens[a] * gens[b]).applyfunc(sp.cancel) for a in range(4) for b in range(4)]
Gam = pair_words[0]  # identity pair (all colour weights 0); full check uses pair_words


def eps_iso(M):
    # epsIso with W_p = two-particle sector (K weight q), W_n = one-particle sector (K weight 1/q)
    return sp.cancel((sector_trace(M, 1) / q - q * sector_trace(M, 2)) / qd2**3)


# corpus closed form tr V^3 = -P(q)/q^6 on each nucleon sector
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
ok = all(sp.cancel(sector_trace(V3, n) + P / q**6) == 0 for n in (1, 2))
report("C0 gauge map: tr V^3 on each nucleon sector = -P(q)/q^6 (corpus closed form)", ok)
ok = all(sp.cancel(sector_trace(W, 1) - sector_trace(W, 2)) == 0 for W in pair_words)
report("C0b pair words: tr_p = tr_n on all 16 photon-pair words (corpus photonPair_trace_n_eq_p)", ok)


def Ca(M):
    return sp.cancel(sum((3 - 2 * N[j]) * mu[j] * M[j, j] for j in range(8) if N[j] in (1, 2)))


def Cb(M):
    t = sp.Symbol("t", positive=True)
    F = sum(t**N[j] * M[j, j] for j in range(8)) / (1 + t)**3
    return sp.cancel((t * sp.diff(F, t)).subs(t, Q))


def Cc(M):
    return flux(M, sectors={1, 2}, weight=lambda n: 3 - 2 * n)


res = {}
for name, M in (("V3", V3), ("Gamma", Gam)):
    e = eps_iso(M)
    res[name] = {"epsIso": e}
    for fn, f in (("C-a", Ca), ("C-b", Cb), ("C-c", Cc)):
        v = f(M)
        res[name][fn] = v

ok = all(sp.cancel(Ca(W) - eps_iso(W)) == 0 for W in pair_words + [V3])
report("C1a [identity] 2T3-weighted Bernoulli(rho_D) return amplitude = epsIso (k = 1) on V^3 and all 16 pair words", ok)

for fn in ("C-b", "C-c"):
    kV = sp.factor(sp.cancel(res["V3"][fn] / res["V3"]["epsIso"]))
    f = Ca if fn == "C-a" else Cb if fn == "C-b" else Cc
    kG = sp.factor(sp.cancel(res["Gamma"][fn] / res["Gamma"]["epsIso"]))
    same = sp.cancel(sp.diff(kV, q)) == 0 and all(
        sp.cancel(f(W) - kV * eps_iso(W)) == 0 for W in pair_words)
    report(f"C1{fn[-1]} [prereg verdict] {fn} = k*epsIso, k constant, on V^3 and all 16 pair words (positive iff true)",
           same, f"k(V3) = {kV};  k(identity pair) = {sp.cancel(kG) if len(str(kG)) < 300 else 'non-constant (long)'}")

# numbers at the proton pin, for reading only
try:
    import mpmath as mp
    from qou_substrate.precision import set_compute_dps
    set_compute_dps(60)
    sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "..", "..",
                                    "tools", "qou-substrate", "python"))
    from qou_substrate.constants import Q_50_DIGIT_STR
    q0 = mp.mpf(Q_50_DIGIT_STR)
    ev = lambda expr: mp.nstr(mp.mpf(str(sp.N(expr.subs(q, sp.Float(Q_50_DIGIT_STR, 60)), 55))), 20)
    pin = {"q0": Q_50_DIGIT_STR, "J_e": ev(J_e), "J_e_over_q(q-1)": ev(ratio_e),
           "epsIso(V3)": ev(res["V3"]["epsIso"]), "C-b(V3)": ev(res["V3"]["C-b"]),
           "C-c(V3)": ev(res["V3"]["C-c"])}
    print(json.dumps(pin, indent=1, default=_mpf_json_default))
except Exception as exc:  # reading only; never part of a verdict
    pin = {"error": repr(exc)}
    print("pin values skipped:", exc)

out = {
    "probe": "markov_lens_probe",
    "preregistration": "computations/probes/markov_lens/PREREGISTRATION.md",
    "beans": ["qou-8pt8", "qou-jm0v"],
    "E": {"J_e": str(J_e), "ratio_to_q(q-1)": str(ratio_e), "vanishing_order": order,
          "per_sector": per_sector},
    "C": {k: {f: str(v) for f, v in d.items()} for k, d in res.items() if k == "V3"},
    "C_Gamma_epsIso": str(sp.factor(res["Gamma"]["epsIso"])),
    "proton_pin_reading_only": pin,
    "checks": checks,
}
with open(os.path.join(os.path.dirname(__file__), "markov_lens_probe.result.json"), "w") as fh:
    json.dump(out, fh, indent=1, default=_mpf_json_default)
