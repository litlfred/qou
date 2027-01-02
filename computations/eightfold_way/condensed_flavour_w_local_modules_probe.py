#!/usr/bin/env python3
"""Flavour W as a local module of a Frobenius algebra in SU(2)_k.

Preregistered in PREREGISTRATION_condensed_flavour_w.md (commit fc1eeb8909).

Exact arithmetic throughout: every number lives in Q(zeta_L), L = 8(k+2),
stored as exponent -> Fraction dictionaries and reduced modulo the
cyclotomic polynomial Phi_L before any comparison, so equality tests are
exact both ways.  The normalisation sqrt(2/(k+2)) is written in Q(zeta_L)
through Gauss sums.  No floating point, no mpmath, no measured input.

For D-type A = L0 + Lk (4 | k) the local modules are the simple-current
orbits on even labels, and the fixed point L_{k/2} splits into f+ and f-.
The resolved entries S(f e, f e') = (S_ff + e e' x)/2 are tested for each
fourth root of unity x against unitarity and (ST)^3 = S^2; duality is read
off C = S^2.  For E6 (k=10) and E8 (k=28) the Kirillov-Ostrik local modules
are checked by rank and exact quantum dimension.
"""
import json, os, sys
from fractions import Fraction
from qou_substrate.witness import WitnessBuilder as _WB

import sympy as sp

_Z = sp.Symbol("z")
_PHI = {}


def phi(L):
    if L not in _PHI:
        _PHI[L] = sp.Poly(sp.cyclotomic_poly(L, _Z), _Z, domain="QQ")
    return _PHI[L]


class Cyc:
    """Element of Q(zeta_L) as {exponent mod L: Fraction}."""
    __slots__ = ("L", "c")

    def __init__(self, L, c=None):
        self.L = L
        self.c = {e % L: v for e, v in (c or {}).items() if v != 0}

    @staticmethod
    def const(L, q):
        return Cyc(L, {0: Fraction(q)})

    @staticmethod
    def zeta(L, e):
        return Cyc(L, {e: Fraction(1)})

    def __add__(self, o):
        d = dict(self.c)
        for e, v in o.c.items():
            d[e] = d.get(e, 0) + v
        return Cyc(self.L, d)

    def __neg__(self):
        return Cyc(self.L, {e: -v for e, v in self.c.items()})

    def __sub__(self, o):
        return self + (-o)

    def __mul__(self, o):
        if isinstance(o, (int, Fraction)):
            return Cyc(self.L, {e: v * o for e, v in self.c.items()})
        d = {}
        L = self.L
        for e1, v1 in self.c.items():
            for e2, v2 in o.c.items():
                k = (e1 + e2) % L
                d[k] = d.get(k, 0) + v1 * v2
        return Cyc(L, d)

    def conj(self):
        return Cyc(self.L, {-e: v for e, v in self.c.items()})

    def reduced(self):
        if not self.c:
            return sp.Poly(0, _Z, domain="QQ")
        p = sp.Poly(sum(sp.Rational(v.numerator, v.denominator) * _Z ** e
                        for e, v in self.c.items()), _Z, domain="QQ")
        return p.rem(phi(self.L))

    def is_zero(self):
        return self.reduced().is_zero

    def rational(self):
        """The value as a Fraction if it lies in Q, else None."""
        p = self.reduced()
        if p.is_zero:
            return Fraction(0)
        if p.degree() == 0:
            v = p.LC()
            return Fraction(int(v.p), int(v.q))
        return None


class El:
    """a + b s with s^2 = s2 (rational)."""
    __slots__ = ("a", "b", "s2")

    def __init__(self, a, b, s2):
        self.a, self.b, self.s2 = a, b, s2

    def __add__(self, o):
        return El(self.a + o.a, self.b + o.b, self.s2)

    def __sub__(self, o):
        return El(self.a - o.a, self.b - o.b, self.s2)

    def __mul__(self, o):
        if isinstance(o, (int, Fraction)):
            return El(self.a * o, self.b * o, self.s2)
        return El(self.a * o.a + self.b * o.b * self.s2,
                  self.a * o.b + self.b * o.a, self.s2)

    def conj(self):
        return El(self.a.conj(), self.b.conj(), self.s2)

    def is_zero(self):
        return self.a.is_zero() and self.b.is_zero()


def matmul(A, B):
    n = len(A)
    return [[_sum([A[i][m] * B[m][j] for m in range(n)]) for j in range(n)] for i in range(n)]


def _sum(xs):
    out = xs[0]
    for x in xs[1:]:
        out = out + x
    return out


def _legendre(a, p):
    return pow(a % p, (p - 1) // 2, p) == 1


def sqrt_prime(L, p):
    """sqrt(p) as an element of Q(zeta_L), positive real (Gauss sums)."""
    if p == 2:
        assert L % 8 == 0
        return Cyc.zeta(L, L // 8) + Cyc.zeta(L, -L // 8)
    assert L % p == 0 and L % 4 == 0
    w = L // p
    g = Cyc(L)
    for a in range(1, p):
        g = g + Cyc.zeta(L, w * a) * (1 if _legendre(a, p) else -1)
    if p % 4 == 1:
        return g                           # Gauss: g = +sqrt(p)
    return g * Cyc.zeta(L, -L // 4)        # g = i sqrt(p), so -i g = sqrt(p)


def sqrt_rational(L, q):
    """sqrt(q) for a positive rational q = num/den, in Q(zeta_L)."""
    num, den = q.numerator, q.denominator
    m = num * den                          # sqrt(q) = sqrt(num*den)/den
    out = Cyc.const(L, Fraction(1, den))
    for p, e in sp.factorint(m).items():
        out = out * Fraction(p ** (e // 2))
        if e % 2:
            out = out * sqrt_prime(L, p)
    return out


def d_type(k):
    L = 8 * (k + 2)                       # holds zeta_{2(k+2)}, i, and the T-phases
    s2 = Fraction(2, k + 2)
    zero = Cyc(L)
    one = Cyc.const(L, 1)
    i_ = Cyc.zeta(L, L // 4)
    u = L // (2 * (k + 2))                # zeta_{2(k+2)} = zeta_L^u

    def sin_pi(m):                        # sin(pi m/(k+2)) = (z^m - z^-m)/(2i)
        num = Cyc.zeta(L, u * m) - Cyc.zeta(L, -u * m)
        return num * (-i_) * Fraction(1, 2)

    sq = sqrt_rational(L, s2)             # s = sqrt(2/(k+2)) inside Q(zeta_L)

    def S0(a, b):                         # s * sin(...), canonical in Q(zeta_L)
        return El(sq * sin_pi((a + 1) * (b + 1)), zero, s2)

    f = k // 2
    reps = list(range(0, f, 2))
    n = len(reps) + 2
    # T_j = exp(2 pi i (h_j - c/24)), h_j - c/24 = (2 j (j+2) - k) / (8 (k+2))
    labels = reps + [f, f]
    T = [[El(zero, zero, s2) for _ in range(n)] for _ in range(n)]
    for idx, j in enumerate(labels):
        T[idx][idx] = El(Cyc.zeta(L, 2 * j * (j + 2) - k), zero, s2)

    results = {}
    for name, xc in (("1", one), ("i", i_), ("-1", -one), ("-i", -i_)):
        x = El(xc, zero, s2)
        S = [[None] * n for _ in range(n)]
        for p, a in enumerate(reps):
            for q, b in enumerate(reps):
                S[p][q] = S0(a, b) * 2
            S[p][n - 2] = S[p][n - 1] = S0(a, f)
            S[n - 2][p] = S[n - 1][p] = S0(a, f)
        sff = S0(f, f)
        for e1, rr in ((1, n - 2), (-1, n - 1)):
            for e2, cc in ((1, n - 2), (-1, n - 1)):
                S[rr][cc] = (sff + x * (e1 * e2)) * Fraction(1, 2)
        Sh = [[S[j][i].conj() for j in range(n)] for i in range(n)]
        U = matmul(S, Sh)
        unitary = all((U[i][j] - El(one if i == j else zero, zero, s2)).is_zero()
                      for i in range(n) for j in range(n))
        ST = matmul(S, T)
        lhs = matmul(matmul(ST, ST), ST)
        S2 = matmul(S, S)
        modular = all((lhs[i][j] - S2[i][j]).is_zero() for i in range(n) for j in range(n))
        results[name] = (unitary and modular, S2)
    ok = [nm for nm, (good, _) in results.items() if good]
    if not ok:
        return {"k": k, "n": k // 4, "solved": False}
    S2 = results[ok[0]][1]
    swaps = (S2[n - 2][n - 1] - El(one, zero, s2)).is_zero() and S2[n - 2][n - 2].is_zero()
    fixes = (S2[n - 2][n - 2] - El(one, zero, s2)).is_zero()
    return {
        "k": k, "n": k // 4, "rank": n, "solved": True,
        "phases_that_solve": ok,
        "phase_classes": sorted({"x^2=-1" if nm in ("i", "-i") else "x^2=+1" for nm in ok}),
        "fixed_pair_non_self_dual": bool(swaps),
        "fixed_pair_self_dual": bool(fixes),
        "h_fixed": str(Fraction(f * (f + 2), 4 * (k + 2))),
        "classical_dim_of_restriction": f + 1,
    }


def qdim_cyc(k, j):
    """[j+1] at q = zeta_{2(k+2)}, as (numerator, denominator) in Q(zeta)."""
    L = 2 * (k + 2)
    num = Cyc.zeta(L, j + 1) - Cyc.zeta(L, -(j + 1))
    den = Cyc.zeta(L, 1) - Cyc.zeta(L, -1)
    return num, den


def e_type():
    out = {}
    specs = (("E6", 10, [[0, 6], [4, 10], [3, 7]]),
             ("E8", 28, [[0, 10, 18, 28], [6, 12, 16, 22]]))
    for name, k, mods in specs:
        L = 2 * (k + 2)
        den = Cyc.zeta(L, 1) - Cyc.zeta(L, -1)
        tot = [_sum([qdim_cyc(k, j)[0] for j in m]) for m in mods]   # dims times den
        A = tot[0]
        invertible = [(t - A).is_zero() for t in tot]                 # dim(M)/dim(A) == 1
        twists = [[str(Fraction(j * (j + 2), 4 * (k + 2)) % 1) for j in m] for m in mods]
        rank = len(mods)
        noninv = sum(1 for v in invertible if not v)
        # rank 2: the non-unit object is its own dual.  rank 3 with a non-self-dual
        # pair is pointed Z/3, all dimensions 1 (Rowell-Stong-Wang 2009).
        out[name] = {"k": k, "rank": rank, "invertible": invertible,
                     "twists_mod1": twists,
                     "all_self_dual": bool(rank <= 2 or noninv > 0)}
    return out


def main():
    d = [d_type(4 * n) for n in range(1, 7)]
    e = e_type()
    k4 = d[0]
    checks = [
        ("all D levels solved", all(r.get("solved") for r in d)),
        ("P1 k=4 fixed pair non-self-dual", k4["fixed_pair_non_self_dual"]),
        ("P1 k=4 h = 1/3", k4["h_fixed"] == "1/3"),
        ("P1 k=4 restriction has dimension 3", k4["classical_dim_of_restriction"] == 3),
        ("solving phase class is unique at every level",
         all(len(r["phase_classes"]) == 1 for r in d)),
        ("P3 E6, E8 all self-dual", e["E6"]["all_self_dual"] and e["E8"]["all_self_dual"]),
    ]
    parity = [(r["n"], r["fixed_pair_non_self_dual"]) for r in d]
    p2 = all(nsd == (nn % 2 == 1) for nn, nsd in parity)
    dim3 = [r["k"] for r in d if r["fixed_pair_non_self_dual"] and r["classical_dim_of_restriction"] == 3]
    checks.append(("k = 4 is the only tested level with a non-self-dual dim-3 pair", dim3 == [4]))
    for name, ok in checks:
        print(("PASS " if ok else "FAIL ") + name)
    print("P2 (open) non-self-dual iff n odd:", p2, parity)
    for r in d:
        print(r)
    print(e)
    wit = {
        "schema": "witness/v1",
        "producer": "computations/eightfold_way/condensed_flavour_w_local_modules_probe.py",
        "preregistration": "computations/eightfold_way/PREREGISTRATION_condensed_flavour_w.md",
        "q0Anchor": "independent",
        "q0AnchorReason": "exact cyclotomic arithmetic over Q(zeta_L) with L = 8(k+2); no substrate q0 evaluation",
        "arithmetic": "exact: Q(zeta_L), L = 8(k+2), sqrt via Gauss sums",
        "fitted_parameters": 0,
        "checks": {n_: bool(ok) for n_, ok in checks},
        "P2_nonselfdual_iff_n_odd": bool(p2),
        "D_type": d, "E_type": e,
        "allPassed": all(ok for _, ok in checks),
    }
    _WB.stamp_staleness_metadata(wit, script_path=__file__, engine=None, q0_anchor=False)
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        "condensed-flavour-w-local-modules.witness.json")
    with open(path, "w") as fh:
        json.dump(wit, fh, indent=2, sort_keys=True)
        fh.write("\n")
    return 0 if wit["allPassed"] else 1


if __name__ == "__main__":
    sys.exit(main())
