#!/usr/bin/env python3
"""p^2 / p^4 term ratio R = (E(1S)-E(1D)) / (E(1D)-E(3P)) for C and O (bean qou-zf1c).

Content block: prop:p-shell-term-ratio, rem:p-shell-term-ratio-comparison.
Preregistered before any comparison (project file
term-energies-c-o-2026-12-11/preregistration.md). No measured value enters.

Route Z: first order of the 1/Z expansion. Determinant CI over the even-parity
n = 2 complex on a 1s^2 core with hydrogenic (Fock) orbitals; every matrix
element is Z times an exact rational, so R is a Z-independent algebraic number.
Route Q: one configuration, classical 6j replaced by the q-6j {1 1 L; 1 1 2}_q,
[n] = (q^n - q^-n)/(q - q^-1), at q = q0 and q = q0^(1/2). Reported, not promoted.
Kernel check (--kernel-check): each Slater integral equals 2 pi^2 * sum_n c_n,
c_n the U_{n-1}(u4) coefficients of a polynomial on S^3 of scale 2 p0, i.e.
Fock's omega = 1/n against the pole.

Usage: python3 computations/p_shell_term_ratio.py [--kernel-check] [--write]
"""
import functools, itertools, json, pathlib, sys
import sympy as sp
from sympy.physics.wigner import wigner_3j
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

ROOT = pathlib.Path(__file__).resolve().parents[1]
WITNESS = ROOT / "computations" / "p-shell-term-ratio.witness.json"
Q0_SOURCE = ROOT / "qou-mass" / "src" / "qou_mass" / "mass-endomorphism.witness.json"

r1, r2 = sp.symbols("r1 r2", positive=True)
# Hydrogenic radial functions P(r) = r R(r) at Z = 1 (atomic units).
P = {
    "1s": 2 * r1 * sp.exp(-r1),
    "2s": r1 * (2 - r1) * sp.exp(-r1 / 2) / (2 * sp.sqrt(2)),
    "2p": r1**2 * sp.exp(-r1 / 2) / (2 * sp.sqrt(6)),
}
ELL = {"1s": 0, "2s": 0, "2p": 1}


@functools.lru_cache(None)
def slater_R(k, a, b, c, d):
    """R^k(ab, cd) = int int P_a P_c (1) r<^k / r>^(k+1) P_b P_d (2), exact."""
    f1 = P[a] * P[c]
    f2 = (P[b] * P[d]).subs(r1, r2)
    inner = sp.integrate(f2 * r2**k, (r2, 0, r1)) / r1 ** (k + 1) + sp.integrate(
        f2 / r2 ** (k + 1), (r2, r1, sp.oo)
    ) * r1**k
    return sp.nsimplify(sp.simplify(sp.integrate(sp.expand(f1 * inner), (r1, 0, sp.oo))))


def gaunt_c(k, l1, m1, l2, m2):
    """<l1 m1 | C^k_{m1-m2} | l2 m2>."""
    q = m1 - m2
    if abs(q) > k:
        return 0
    return (-1) ** m1 * sp.sqrt((2 * l1 + 1) * (2 * l2 + 1)) * wigner_3j(l1, k, l2, 0, 0, 0) * wigner_3j(
        l1, k, l2, -m1, q, m2
    )


ORBS = [("1s", 0), ("2s", 0), ("2p", -1), ("2p", 0), ("2p", 1)]
SO = [(o, m, s) for (o, m) in ORBS for s in (1, -1)]


@functools.lru_cache(None)
def two_body(a, b, c, d):
    """<ab|1/r12|cd> on spin-orbitals."""
    if a[2] != c[2] or b[2] != d[2] or a[1] + b[1] != c[1] + d[1]:
        return sp.Integer(0)
    tot = 0
    for k in range(3):
        x = (-1) ** (a[1] - c[1]) * gaunt_c(k, ELL[a[0]], a[1], ELL[c[0]], c[1]) * gaunt_c(
            k, ELL[b[0]], b[1], ELL[d[0]], d[1]
        )
        if x != 0:
            tot += x * slater_R(k, a[0], b[0], c[0], d[0])
    return sp.nsimplify(tot)


def _ann(det, p):
    if p not in det:
        return None, 0
    i = det.index(p)
    return det[:i] + det[i + 1 :], (-1) ** i


def _cre(det, p):
    if p in det:
        return None, 0
    lst = sorted(det + (p,), key=SO.index)
    return tuple(lst), (-1) ** lst.index(p)


def matel(D, E):
    tot = 0
    n = len(SO)
    for p, q in itertools.permutations(range(n), 2):
        for r, s in itertools.permutations(range(n), 2):
            x, sg = E, 1
            for op, idx in (("a", r), ("a", s), ("c", q), ("c", p)):
                x, f = (_ann if op == "a" else _cre)(x, SO[idx])
                if x is None:
                    break
                sg *= f
            if x is None or x != D:
                continue
            tot += sp.Rational(1, 2) * sg * two_body(SO[p], SO[q], SO[r], SO[s])
    return sp.nsimplify(tot)


def sector(nval, ML, twoMS):
    core = [x for x in SO if x[0] == "1s"]
    val = [x for x in SO if x[0] != "1s"]
    dets = []
    for occ in itertools.combinations(val, nval):
        if sum(1 for x in occ if x[0] == "2s") % 2:
            continue  # even parity only
        if sum(x[1] for x in occ) == ML and sum(x[2] for x in occ) == twoMS:
            dets.append(tuple(sorted(core + list(occ), key=SO.index)))
    return sp.Matrix(len(dets), len(dets), lambda i, j: matel(dets[i], dets[j]))


def lowest_root(poly, lam):
    # Exact: the blocks are real symmetric, so every root is real; real_roots()
    # lists them in increasing order as radicals or exact CRootOf objects.
    return sp.Poly(poly, lam).real_roots()[0]


def route_z():
    lam = sp.Symbol("lam")
    out = {}
    for atom, nval in (("C", 4), ("O", 6)):
        HP = sector(nval, 1, 2)  # 3P only
        HD = sector(nval, 2, 0)  # 1D only
        H0 = sector(nval, 0, 0)  # 3P + 1D + 1S
        pP = sp.factor(HP.charpoly(lam).as_expr())
        pD = sp.factor(HD.charpoly(lam).as_expr())
        p0 = sp.Poly(H0.charpoly(lam).as_expr(), lam)
        pS = sp.Poly(sp.quo(sp.quo(p0, sp.Poly(pP, lam)), sp.Poly(pD, lam)), lam)
        EP, ED, ES = (sp.radsimp(sp.nsimplify(lowest_root(p, lam))) for p in (pP, pD, pS.as_expr()))
        R = sp.radsimp(sp.simplify((ES - ED) / (ED - EP)))
        out[atom] = {
            "block3P": [[str(x) for x in row] for row in HP.tolist()],
            "block1D": [[str(x) for x in row] for row in HD.tolist()],
            "charpoly1S": str(sp.factor(pS.as_expr())),
            "E3P_over_Z": str(EP),
            "E1D_over_Z": str(ED),
            "E1S_over_Z": str(ES),
            "R_exact": str(R),
            "R_40": str(sp.N(R, 40)),
        }
    return out


def qint(n, q):
    # Exact balanced q-integer [n] = q^{n-1} + q^{n-3} + ... + q^{1-n}.
    return sum((q ** (n - 1 - 2 * i) for i in range(int(n))), sp.Integer(0))


def qfact(n, q):
    r = sp.Integer(1)
    for i in range(1, int(n) + 1):
        r *= qint(i, q)
    return r


def q6j(j1, j2, j3, j4, j5, j6, q):
    def tri(a, b, c):
        return sp.sqrt(qfact(a + b - c, q) * qfact(a - b + c, q) * qfact(-a + b + c, q) / qfact(a + b + c + 1, q))

    pre = tri(j1, j2, j3) * tri(j1, j5, j6) * tri(j4, j2, j6) * tri(j4, j5, j3)
    s = sp.Integer(0)
    for z in range(20):
        a = [z - j1 - j2 - j3, z - j1 - j5 - j6, z - j4 - j2 - j6, z - j4 - j5 - j3]
        b = [j1 + j2 + j4 + j5 - z, j2 + j3 + j5 + j6 - z, j3 + j1 + j6 + j4 - z]
        if min(a + b) < 0:
            continue
        s += (-1) ** z * qfact(z + 1, q) / (sp.prod([qfact(x, q) for x in a]) * sp.prod([qfact(x, q) for x in b]))
    return pre * s


def route_q():
    # Exact: q0 is read as the exact rational of its recorded decimal; the q-6j
    # values are exact algebraic numbers, evaluated to 30 digits only for display.
    q0_text = str(json.loads(Q0_SOURCE.read_text())["q0Value"])
    q0 = sp.Rational(q0_text)
    res = {}
    for lab, q in (("classical", sp.Integer(1)), ("q0", q0), ("sqrt_q0", sp.sqrt(q0))):
        f = {L: (-1) ** L * q6j(1, 1, L, 1, 1, 2, q) for L in (0, 1, 2)}
        res[lab] = str(sp.N(sp.radsimp((f[0] - f[2]) / (f[2] - f[1])), 30))
    return {"q0": q0_text, "q0_source": str(Q0_SOURCE.relative_to(ROOT)), "R": res}


def kernel_check():
    """Slater integrals through Fock's omega on S^3 of scale 2 p0 (exact agreement)."""
    r, k, x = sp.symbols("r k x", positive=True)
    t = sp.Symbol("t", real=True)
    Pr = {key: v.subs(r1, r) for key, v in P.items()}
    jl = {
        0: sp.sin(k * r) / (k * r),
        1: sp.sin(k * r) / (k * r) ** 2 - sp.cos(k * r) / (k * r),
        2: (3 / (k * r) ** 2 - 1) * sp.sin(k * r) / (k * r) - 3 * sp.cos(k * r) / (k * r) ** 2,
    }

    def rho(a, b, L):
        return sp.together(4 * sp.pi * sp.integrate(sp.expand(Pr[a] * Pr[b] * jl[L]), (r, 0, sp.oo), conds="none"))

    cases = [
        ("F0(1s,1s)", "1s", "1s", "1s", "1s", 0, 2),
        ("F2(2p,2p)", "2p", "2p", "2p", "2p", 2, 1),
        ("F0(2s,2p)", "2s", "2s", "2p", "2p", 0, 1),
        ("G1(2s,2p)", "2s", "2p", "2s", "2p", 1, 1),
    ]
    out = {}
    for name, a, b, c, d, L, Pscale in cases:
        f = sp.cancel(rho(a, b, L) * rho(c, d, L))
        direct = sp.nsimplify(sp.integrate(f, (k, 0, sp.oo)) * 2 / sp.pi)
        g = sp.cancel((f * Pscale / (sp.pi**2 * (1 + x) ** 2)).subs(k, Pscale * sp.sqrt((1 - x) / (1 + x))))
        poly = sp.Poly(sp.expand(g), x)
        # Exact Chebyshev-U coefficients: g is a polynomial, so each projection
        # (2/pi) * int_{-1}^{1} g U_{n-1} sqrt(1 - t^2) dt is a rational number.
        tot = sp.Integer(0)
        for n in range(1, poly.degree() + 2):
            tot += sp.integrate(sp.expand(g.subs(x, t) * sp.chebyshevu(n - 1, t)) * sp.sqrt(1 - t * t), (t, -1, 1)) * 2 / sp.pi
        omega_sum = sp.simplify(2 * sp.pi**2 * tot)
        slater = sp.Rational(2 * L + 1, 16) * direct / sp.pi**2
        out[name] = {
            "slater_integral": str(sp.nsimplify(slater)),
            "g_degree_in_u4": poly.degree(),
            "direct": str(direct),
            "omega_sum_minus_direct": str(sp.simplify(omega_sum - direct)),
        }
    return out


def main():
    w = {
        "bean": "qou-zf1c",
        "block": "prop:p-shell-term-ratio",
        "measured_inputs": "none",
        "route_Z": route_z(),
        "route_Q": route_q(),
    }
    if "--kernel-check" in sys.argv:
        w["omega_kernel_check"] = kernel_check()
    print(json.dumps(w, indent=2, ensure_ascii=False))
    if "--write" in sys.argv:
        from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
        _WB_prov.stamp_staleness_metadata(w, script_path=__file__, engine=w.get("engine") or "python")
        WITNESS.write_text(json.dumps(q0_stamped(w, "proton"), indent=2, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
