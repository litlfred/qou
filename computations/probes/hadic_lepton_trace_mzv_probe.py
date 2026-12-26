#!/usr/bin/env python3
"""Route R6: are the h-adic coefficients of the lepton mass traces multiple zeta values?

Exact (sympy) computation, no measured value, no fit.

Mass functional on main (BraidKnotOctonion.MassTraceMarkovClass.massClass, the gl2 fundamental,
site weight w = (1, q^2), wi = 1/(1 + q^2)):

    m(beta) = strand^n * writhe^wr(beta) * wi^n * Tr(D . R(beta))
            = q^(-n) * q^(-2 wr(beta)) * Tr(D . R(beta)),   D = diag(1, q^2)^(x n),

with R Jimbo's R-matrix action (BraidKnotOctonion.RMatrixSl2.rCheck, rc1, rc2), n = 3.
Owner-ruled words (docs/coordination/owner-rulings.md, 2026-11-28): electron sigma0 sigma1 sigma0,
muon sigma0^4 sigma1^-1.

Part 1. m_e, m_mu and m_mu/m_e as rational functions of q, and their series at q = e^h,
q = e^(h/2) and in hbar_q = 1 - 1/q.

Part 2. The formal-KZ (Drinfeld) side. With t_ij = P_ij (the gl2 Casimir on the fundamental),
sigma_1 = P12 exp(h P12 / 2), sigma_2 = Phi^-1 P23 exp(h P23 / 2) Phi, and the associator
Phi = 1 + [A,B]/24 + z * L3 modulo h^4, A = h P12, B = h P23, with z a free symbol standing for
the coefficient zeta(3)/(2 pi i)^3 of the KZ associator and L3 either degree-3 Lie candidate
[A,[A,B]] +- [B,[A,B]]. Checks, modulo h^4: the braid relation; that the weighted traces of the
two lepton words do not contain z; that they equal the Jimbo traces at q = e^(h/2).

Writes hadic-lepton-trace-mzv.witness.json next to this file.
"""

import itertools
import json
from pathlib import Path

import sympy as sp

T = list(itertools.product([0, 1], repeat=3))
q, h, z, hq = sp.symbols("q h z hbar_q")
ORDER = 7  # series order for Part 1
K = 4  # truncation h^K for Part 2


def mat(f):
    return sp.Matrix(8, 8, lambda i, j: f(T[i], T[j]))


def r_check(qq, qi, a, b):
    if a == b:
        return qq if b[0] == b[1] else (qq - qi if b[0] < b[1] else 0)
    return 1 if a == (b[1], b[0]) else 0


def jimbo(qq):
    qi = 1 / qq
    r1 = mat(lambda a, b: r_check(qq, qi, (a[0], a[1]), (b[0], b[1])) * (1 if a[2] == b[2] else 0))
    r2 = mat(lambda a, b: (1 if a[0] == b[0] else 0) * r_check(qq, qi, (a[1], a[2]), (b[1], b[2])))
    return r1, r2


def weight(qq):
    return sp.diag(*[qq ** (2 * sum(t)) for t in T])


E_WORD = [(0, 1), (1, 1), (0, 1)]
MU_WORD = [(0, 1)] * 4 + [(1, -1)]


def word_matrix(gens, w):
    out = sp.eye(8)
    for j, e in w:
        out = out * (gens[j] if e > 0 else gens[j].inv())
    return out


def mass(w):
    wr = sum(e for _, e in w)
    r1, r2 = jimbo(q)
    return sp.factor(sp.simplify(q ** -3 * q ** (-2 * wr) * (weight(q) * word_matrix([r1, r2], w)).trace()))


def series_coeffs(expr, var, sub):
    s = sp.series(expr.subs(q, sub), var, 0, ORDER).removeO()
    return [str(sp.nsimplify(s.coeff(var, k))) for k in range(ORDER)]


def part1():
    me, mm = mass(E_WORD), mass(MU_WORD)
    ratio = sp.factor(sp.simplify(mm / me))
    res = {"m_e": str(me), "m_mu": str(mm), "ratio": str(ratio),
           "at_q_1": [str(me.subs(q, 1)), str(mm.subs(q, 1)), str(ratio.subs(q, 1))]}
    for name, var, sub in (("q=e^h", h, sp.exp(h)), ("q=e^(h/2)", h, sp.exp(h / 2)),
                           ("q=1/(1-hbar_q)", hq, 1 / (1 - hq))):
        res[name] = {lab: series_coeffs(f, var, sub) for lab, f in (("m_e", me), ("m_mu", mm), ("ratio", ratio))}
    return res


def mod_h_order(m):
    """Exact reduction in the polynomial quotient ring Q[z][h]/(h^K)."""
    return m.applyfunc(lambda e: sp.series(sp.expand(e), h, 0, K).removeO())


def expo(x):
    return sum(((x ** k) / sp.factorial(k) for k in range(K)), sp.zeros(8, 8))


def part2():
    p12 = mat(lambda a, b: 1 if a == (b[1], b[0], b[2]) else 0)
    p23 = mat(lambda a, b: 1 if a == (b[0], b[2], b[1]) else 0)
    one = sp.eye(8)
    a, b = h * p12, h * p23
    br = lambda x, y: x * y - y * x  # noqa: E731
    c2 = br(a, b)
    qq = sp.exp(h / 2)
    dm = sp.diag(*[sp.series(qq ** (2 * sum(t)), h, 0, K).removeO() for t in T])
    r1, r2 = jimbo(qq)
    out = {}
    for sgn in (1, -1):
        l3 = br(a, c2) + sgn * br(b, c2)
        phi, phi_inv = one + c2 / 24 + z * l3, one - c2 / 24 - z * l3
        d1 = p12 * expo(a / 2)
        d2 = mod_h_order(phi_inv * p23 * expo(b / 2) * phi)
        d2i = mod_h_order(phi_inv * expo(-b / 2) * p23 * phi)
        braid = mod_h_order(d1 * d2 * d1 - d2 * d1 * d2)
        entry = {"braid_relation_mod_h4": braid == sp.zeros(8, 8)}
        for nm, w in (("e", E_WORD), ("mu", MU_WORD)):
            wd = sp.eye(8)
            for j, e in w:
                wd = mod_h_order(wd * {(0, 1): d1, (1, 1): d2, (1, -1): d2i}[(j, e)])
            td = sp.expand(sp.series((dm * wd).trace(), h, 0, K).removeO())
            tj = sp.expand(sp.series((dm * word_matrix([r1, r2], w)).trace(), h, 0, K).removeO())
            entry[nm] = {"drinfeld_trace_mod_h4": str(td), "contains_z": td.has(z),
                         "equals_jimbo_mod_h4": sp.simplify(td - tj) == 0}
        out["L3 = [A,[A,B]] %s [B,[A,B]]" % ("+" if sgn > 0 else "-")] = entry
    return out


def main():
    res = {"part1_jimbo_mass_traces": part1(), "part2_drinfeld_associator_independence": part2()}
    witness = {"computation": "hadic-lepton-trace-mzv", "engine": "sympy " + sp.__version__,
               "exact": True, "measured_values_used": False, "results": res,
               "q0Anchor": "independent", "q0AnchorReason": "exact symbolic h-adic series in sympy; no q0 is read"}
    path = Path(__file__).with_name("hadic-lepton-trace-mzv.witness.json")
    import sys  # noqa: PLC0415
    _sub = str(Path(__file__).resolve().parents[1] / "substrate")
    if _sub not in sys.path:
        sys.path.insert(0, _sub)
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    _WB_prov.stamp_staleness_metadata(witness, script_path=__file__, engine=witness.get("engine") or "python")
    path.write_text(json.dumps(witness, indent=2) + "\n")
    print(json.dumps(res, indent=2))


if __name__ == "__main__":
    main()
