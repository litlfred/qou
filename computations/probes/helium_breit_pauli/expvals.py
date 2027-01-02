#!/usr/bin/env python3
"""Helium ground state: finite-mass and order-alpha^2 expectation values (preregistered).

Matrix elements are exact in Q + Q ln2 + Q pi^2 (class Num). Basis functions are
(r1+r2)^a (r1-r2)^(2b) r12^c exp(-zeta (r1+r2)), as in ../helium_hylleraas/hylleraas.py.
Integration measure: r1 r2 r12 dr1 dr2 dr12 (the common factor 8 pi^2 is restored only where an
absolute normalisation is needed, i.e. for the delta functions).
"""
import json
import sys
from fractions import Fraction as F
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(1, k + 1):
        r = r * (n - k + i) // i
    return r

def factorial(n: int) -> int:
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r
from pathlib import Path

_HERE = Path(__file__).resolve().parent
if str(_HERE.parents[2] / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[2] / "tools" / "qou-substrate" / "python"))
if str(_HERE.parent / "helium_hylleraas") not in sys.path:
    sys.path.insert(0, str(_HERE.parent / "helium_hylleraas"))

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402

set_compute_dps(50)


class Num:
    """a + b ln2 + c pi^2, exact rationals."""
    __slots__ = ("a", "b", "c")

    def __init__(self, a=0, b=0, c=0):
        self.a, self.b, self.c = F(a), F(b), F(c)

    def __add__(self, o):
        return Num(self.a + o.a, self.b + o.b, self.c + o.c)

    def scale(self, r):
        return Num(self.a * r, self.b * r, self.c * r)

    def iszero(self):
        return self.a == 0 and self.b == 0 and self.c == 0

    def mpf(self):
        q = lambda x: mp.mpf(x.numerator) / x.denominator
        return q(self.a) + q(self.b) * mp.log(2) + q(self.c) * mp.pi ** 2

    def __repr__(self):
        return f"({self.a} + {self.b} ln2 + {self.c} pi^2)"


# ---- basic integrals on [0,1] -------------------------------------------------------------
def P0(n):  # int x^n
    return Num(F(1, n + 1))


def L0(n):  # int x^n ln(1/x)
    return Num(F(1, (n + 1) ** 2))


def A(n):  # int x^n/(1+x)
    s = sum(F((-1) ** (k + 1), k) for k in range(1, n + 1))
    return Num(-s, 1).scale((-1) ** n)


def B(n):  # int x^n ln(1/x)/(1+x)
    s = sum(F((-1) ** (k + 1), k * k) for k in range(1, n + 1))
    return Num(-s, 0, F(1, 12)).scale((-1) ** n)


def C(n):  # int x^n ln(1/x)/(1-x)
    s = sum(F(1, k * k) for k in range(1, n + 1))
    return Num(-s, 0, F(1, 6))


def polyexp(i, j):
    """coefficients of (1+x)^i (1-x)^j for i, j >= 0."""
    p = [F(0)] * (i + j + 1)
    for u in range(i + 1):
        for v in range(j + 1):
            p[u + v] += comb(i, u) * comb(j, v) * (-1) ** v
    return p


DIV = "div"


def xint(i, j, k):
    """int_0^1 (1+x)^i (1-x)^j R_k(x) dx with R_k = (1-x^(k+1))/(k+1) (k>=0),
    ln(1/x) (k=-1), (1/x - 1) (k=-2). Returns (Num, divcoef) where divcoef multiplies the
    divergent int_0^1 dx/x (must cancel in a full matrix element)."""
    assert i >= -1 and j >= -1 and k >= -2
    den_p = i == -1  # 1/(1+x)
    den_m = j == -1  # 1/(1-x)
    poly = polyexp(max(i, 0), max(j, 0))
    tot = Num()
    div = F(0)

    def term(n, kind):  # int x^n * kind
        nonlocal div
        if kind == "plain":
            return P0(n)
        if kind == "ln":
            return L0(n)
        if kind == "p":
            return A(n)
        if kind == "lnp":
            return B(n)
        if kind == "lnm":
            return C(n)
        raise ValueError(kind)

    for n, cn in enumerate(poly):
        if cn == 0:
            continue
        # R_k times x^n, divided by denominators
        if k >= 0:
            # (1 - x^(k+1))/(k+1)
            if den_m and den_p:
                # (1-x^(k+1))/((1-x)(1+x)) = sum_{m<=k} x^m /(1+x)
                for m in range(k + 1):
                    tot = tot + A(n + m).scale(cn / (k + 1))
            elif den_m:
                for m in range(k + 1):
                    tot = tot + P0(n + m).scale(cn / (k + 1))
            elif den_p:
                tot = tot + (A(n) + A(n + k + 1).scale(-1)).scale(cn / (k + 1))
            else:
                tot = tot + (P0(n) + P0(n + k + 1).scale(-1)).scale(cn / (k + 1))
        elif k == -1:
            if den_m and den_p:
                # 1/(1-x^2) = (1/(1-x) + 1/(1+x))/2
                tot = tot + (C(n) + B(n)).scale(cn / 2)
            elif den_m:
                tot = tot + C(n).scale(cn)
            elif den_p:
                tot = tot + B(n).scale(cn)
            else:
                tot = tot + L0(n).scale(cn)
        else:  # k == -2: R = (1 - x)/x
            if den_m and den_p:
                # (1-x)/(x (1-x)(1+x)) = 1/(x(1+x)) = 1/x - 1/(1+x)
                if n == 0:
                    div += cn
                    tot = tot + A(0).scale(-cn)
                else:
                    tot = tot + (P0(n - 1) + A(n).scale(-1)).scale(cn)
            elif den_m:
                if n == 0:
                    div += cn
                else:
                    tot = tot + P0(n - 1).scale(cn)
            elif den_p:
                # (1-x)/(x(1+x)) = 1/x - 2/(1+x)
                if n == 0:
                    div += cn
                    tot = tot + A(0).scale(-2 * cn)
                else:
                    tot = tot + (P0(n - 1) + A(n).scale(-2)).scale(cn)
            else:
                if n == 0:
                    div += cn
                    tot = tot + P0(0).scale(-cn)
                else:
                    tot = tot + (P0(n - 1) + P0(n).scale(-1)).scale(cn)
    return tot, div


def K(i, j, k, beta):
    """int r1^i r2^j r12^k e^{-beta(r1+r2)} dr1 dr2 dr12 over the triangle.
    Returns (Num, div). r1 = s(1+x)/2, r2 = s(1-x)/2 for t>0 and swapped for t<0."""
    D = i + j + k + 2
    assert D >= 0, (i, j, k)
    sfac = F(factorial(D)) / F(beta) ** (D + 1)
    pre = F(1, 2) * F(1, 2) ** (i + j) * sfac
    n1, d1 = xint(i, j, k)
    n2, d2 = xint(j, i, k)
    return (n1 + n2).scale(pre), (d1 + d2) * pre


# ---- Laurent polynomials in (r1, r2, r12) ------------------------------------------------
def padd(p, q, c=1):
    r = dict(p)
    for kk, v in q.items():
        r[kk] = r.get(kk, 0) + c * v
        if r[kk] == 0:
            del r[kk]
    return r


def pmul(p, q):
    r = {}
    for (a1, b1, c1), x in p.items():
        for (a2, b2, c2), y in q.items():
            kk = (a1 + a2, b1 + b2, c1 + c2)
            r[kk] = r.get(kk, 0) + x * y
    return {kk: v for kk, v in r.items() if v != 0}


def pscale(p, c):
    return {kk: v * c for kk, v in p.items() if v * c != 0}


def pdiff(p, var):
    r = {}
    for (a, b, c), v in p.items():
        e = (a, b, c)[var]
        if e:
            kk = list((a, b, c))
            kk[var] -= 1
            r[tuple(kk)] = r.get(tuple(kk), 0) + v * e
    return r


def mono(a, b, c, coef=1):
    return {(a, b, c): F(coef)}


def basis_poly(f):
    a, b, c = f
    # (r1+r2)^a (r1-r2)^(2b) r12^c
    p = {(0, 0, c): F(1)}
    for _ in range(a):
        p = pmul(p, {(1, 0, 0): F(1), (0, 1, 0): F(1)})
    for _ in range(2 * b):
        p = pmul(p, {(1, 0, 0): F(1), (0, 1, 0): F(-1)})
    return p


class Fn:
    """P(r1,r2,r12) * exp(-zeta (r1+r2))."""

    def __init__(self, P, zeta):
        self.P, self.z = P, zeta

    def d(self, var):  # var 0: r1, 1: r2, 2: r12
        q = pdiff(self.P, var)
        if var in (0, 1):
            q = padd(q, self.P, -self.z)
        return Fn(q, self.z)


def lap1(f):
    """nabla_1^2 f in (r1, r2, r12)."""
    f1, f3 = f.d(0), f.d(2)
    f11, f33, f13 = f1.d(0), f3.d(2), f1.d(2)
    out = padd(f11.P, f33.P)
    out = padd(out, pmul(mono(-1, 0, 0, 2), f1.P))
    out = padd(out, pmul(mono(0, 0, -1, 2), f3.P))
    cosine2 = {(1, 0, -1): F(1), (-1, 0, 1): F(1), (-1, 2, -1): F(-1)}  # (r1^2+r12^2-r2^2)/(r1 r12)
    out = padd(out, pmul(cosine2, f13.P))
    return out


JAC = mono(1, 1, 1)


def integ(P, beta):
    tot, div = Num(), F(0)
    for (i, j, k), v in pmul(P, JAC).items():
        n, d = K(i, j, k, beta)
        tot = tot + n.scale(v)
        div += d * v
    if div != 0:
        raise ArithmeticError(f"divergent part does not cancel: {div}")
    return tot


C12 = {(1, -1, 0): F(1, 2), (-1, 1, 0): F(1, 2), (-1, -1, 2): F(-1, 2)}   # r1^.r2^
C1_12 = {(1, 0, -1): F(1, 2), (-1, 0, 1): F(1, 2), (-1, 2, -1): F(-1, 2)}  # r1^.r12^
C2_12 = {(2, -1, -1): F(1, 2), (0, 1, -1): F(-1, 2), (0, -1, 1): F(-1, 2)}  # r2^.r12^


def grads(f):
    """components: grad1 = f1 r1^ + f3 r12^, grad2 = f2 r2^ - f3 r12^."""
    return f.d(0).P, f.d(1).P, f.d(2).P


def dot12(f, g):
    """grad1 f . grad2 g as a Laurent polynomial (times e^{-2 zeta s})."""
    f1, _, f3 = grads(f)
    _, g2, g3 = grads(g)
    out = pmul(pmul(f1, g2), C12)
    out = padd(out, pmul(pmul(f1, g3), C1_12), -1)
    out = padd(out, pmul(pmul(f3, g2), C2_12))
    out = padd(out, pmul(f3, g3), -1)
    return out


def dot11(f, g):
    """grad1 f . grad1 g."""
    f1, _, f3 = grads(f)
    g1, _, g3 = grads(g)
    out = padd(pmul(f1, g1), pmul(f3, g3))
    out = padd(out, pmul(padd(pmul(f1, g3), pmul(f3, g1)), C1_12))
    return out


def oo_kernel(f, g):
    """grad1 f . (1 + r^ r^)/r12 . grad2 g."""
    f1, _, f3 = grads(f)
    _, g2, g3 = grads(g)
    a_r = padd(pmul(f1, C1_12), f3)          # grad1 f . r12^
    b_r = padd(pmul(g2, C2_12), g3, -1)      # grad2 g . r12^
    out = padd(dot12(f, g), pmul(a_r, b_r))
    return pmul(out, mono(0, 0, -1))


def eval_at(P, r1, r2, r12):
    """substitute monomials r1->r1 etc.; r's are linear forms {power_of_R: coef}: here
    used only for r1,r2,r12 in {0, R, 2R...}: returns dict power->coef in R."""
    out = {}
    for (a, b, c), v in P.items():
        val = v
        powr = 0
        for e, lin in ((a, r1), (b, r2), (c, r12)):
            if e == 0:
                continue
            if lin == 0:
                val = 0
                break
            if e < 0:
                raise ValueError("negative power at evaluation")
            val *= F(lin) ** e
            powr += e
        if val:
            out[powr] = out.get(powr, 0) + val
    return out


def radial(Pr, gamma):
    """int_0^inf R^2 (sum c_p R^p) e^{-gamma R} dR."""
    return sum(F(v) * factorial(p + 2) / F(gamma) ** (p + 3) for p, v in Pr.items())


def square_poly(d):
    out = {}
    for p, x in d.items():
        for q, y in d.items():
            out[p + q] = out.get(p + q, 0) + x * y
    return out


def run(omega, zeta, coeffs=None):
    sys.path.insert(0, "../helium_hylleraas")
    import hylleraas as h
    B = h.basis(omega)
    fns = [Fn(basis_poly(f), zeta) for f in B]
    beta = 2 * zeta
    n = len(B)
    if coeffs is None:
        _, S0, H0 = h.matrices(omega, zeta)
        Sm = mp.matrix([[mp.mpf(x.numerator) / x.denominator for x in r] for r in S0])
        Hm = mp.matrix([[mp.mpf(x.numerator) / x.denominator for x in r] for r in H0])
        L = mp.cholesky(Sm)
        Li = mp.inverse(L)
        Am = Li * Hm * Li.T
        Am = (Am + Am.T) / 2
        ev, Q = mp.eigsy(Am)
        k0 = min(range(n), key=lambda k: ev[k])
        y = Q[:, k0]
        c = Li.T * y
        E = ev[k0]
    else:
        c, E = coeffs, None
    laps = [lap1(f) for f in fns]
    M = {name: [[None] * n for _ in range(n)] for name in ("S", "T", "P4", "PP", "OO", "D1", "D12")}
    for i in range(n):
        for j in range(i, n):
            vals = {
                "S": integ(pmul(fns[i].P, fns[j].P), beta),
                "T": integ(dot11(fns[i], fns[j]), beta),
                "P4": integ(pmul(laps[i], laps[j]), beta),
                "PP": integ(pscale(padd(dot12(fns[i], fns[j]), dot12(fns[j], fns[i])), F(1, 2)), beta),
                "OO": integ(pscale(padd(oo_kernel(fns[i], fns[j]), oo_kernel(fns[j], fns[i])), F(1, 2)), beta),
            }
            # delta(r1): r1 = 0, r2 = R, r12 = R ; delta(r12): r1 = r2 = R, r12 = 0
            pi_ = eval_at(fns[i].P, 0, 1, 1)
            pj_ = eval_at(fns[j].P, 0, 1, 1)
            prod = {}
            for p, x in pi_.items():
                for q, y in pj_.items():
                    prod[p + q] = prod.get(p + q, 0) + x * y
            vals["D1"] = Num(radial(prod, beta))  # times 4pi / (8pi^2) restored below
            pi_ = eval_at(fns[i].P, 1, 1, 0)
            pj_ = eval_at(fns[j].P, 1, 1, 0)
            prod = {}
            for p, x in pi_.items():
                for q, y in pj_.items():
                    prod[p + q] = prod.get(p + q, 0) + x * y
            vals["D12"] = Num(radial(prod, 2 * beta))
            for kname, v in vals.items():
                M[kname][i][j] = M[kname][j][i] = v

    def qform(name):  # quadratic form c^T M c of the exact matrix, not numeric integration
        tot = mp.mpf(0)
        for i in range(n):
            for j in range(n):
                tot += c[i] * c[j] * M[name][i][j].mpf()
        return tot

    norm = qform("S")
    out = {
        "T": qform("T") / norm,
        "P4_1": qform("P4") / norm,
        "p1p2": qform("PP") / norm,
        "orbit_orbit_kernel": qform("OO") / norm,
        # delta normalisation: 4 pi int / (8 pi^2 * norm)
        "delta_r1": qform("D1") * 4 * mp.pi / (8 * mp.pi ** 2 * norm),
        "delta_r12": qform("D12") * 4 * mp.pi / (8 * mp.pi ** 2 * norm),
    }
    if E is not None:
        out["E"] = E
    return out


def selftest():
    z = F(27, 16)
    r = run(0, z, coeffs=[mp.mpf(1)])
    zz = mp.mpf(27) / 16
    checks = {
        "P4_1": (r["P4_1"], 5 * zz ** 4),
        "delta_r1": (r["delta_r1"], zz ** 3 / mp.pi),
        "delta_r12": (r["delta_r12"], zz ** 3 / (8 * mp.pi)),
        "p1p2": (r["p1p2"], mp.mpf(0)),
    }
    ok = True
    for kname, (got, want) in checks.items():
        good = abs(got - want) < mp.mpf(10) ** -40
        ok &= good
        print(kname, mp.nstr(got, 20), mp.nstr(want, 20), "OK" if good else "FAIL")
    return ok


if __name__ == "__main__":
    if sys.argv[1:] == ["selftest"]:
        sys.exit(0 if selftest() else 1)
    wit = json.loads((_HERE.parent / "helium_hylleraas" / "helium-hylleraas.witness.json").read_text(encoding="utf-8"))
    res = []
    for rec in wit["results"]:
        if rec["omega"] not in (4, 6, 8):
            continue
        r = run(rec["omega"], F(rec["zeta"]))
        row = {"omega": rec["omega"], "zeta": rec["zeta"]}
        row.update({k: mp.nstr(v, 25) for k, v in r.items()})
        print(json.dumps(row, default=_mpf_strict_json_default), flush=True)
        res.append(row)
    atomic_write_json(
        _HERE / "helium-breit-pauli.witness.json",
        q0_stamped({"scriptFile": Path(__file__).name, "probe": "helium_breit_pauli", "preregistration": "PREREGISTRATION.md",
                   "units": "Hartree atomic units, infinite nuclear mass", "dps": 50,
                   "results": res}, "independent", "atomic problem at classical coupling; the producer never reads q0"),
        indent=1, ensure_ascii=True)
