"""R1, Dirac-Coulomb part: the alpha^2 Z^3 coefficient of the core-valence Coulomb
interaction, computed with exact hydrogenic Dirac orbitals (charge 1, fine-structure
parameter x = alpha Z) and extracted as the x^2 coefficient by Richardson
extrapolation. Configuration-average (centroid) energy of a closed core plus one
valence electron, Grant's average-level formula. Breit is not included here.

Radial Slater integrals are evaluated in closed form (Gamma times 2F1); the
orbitals are solved exactly from the Dirac recursion. Arithmetic: mpmath at
stated precision (non-exact: no closed form in elementary constants is
claimed)."""
import json
import sys
import mpmath as mp
from sympy.physics.wigner import wigner_3j
from sympy import Rational

mp.mp.dps = 60


def lj(kappa):
    l = kappa if kappa > 0 else -kappa - 1
    return l, Rational(2 * abs(kappa) - 1, 2)


def dirac_orbital(n, kappa, x):
    """Return (gamma, lam, a, b, W): P = e^{-lam r} sum a_i r^{gamma+i}, Q likewise with b."""
    c = 1 / x
    nr = n - abs(kappa)
    g = mp.sqrt(kappa ** 2 - x ** 2)
    u = x / (nr + g)
    rt = mp.sqrt(1 + u ** 2)
    W = -c ** 2 * u ** 2 / (rt * (1 + rt))  # E - c^2, without cancellation
    lam = 1 / ((nr + g) * rt)
    m = nr + 1
    rows = []
    for i in range(nr + 2):
        r1 = [mp.mpf(0)] * (2 * m)
        r2 = [mp.mpf(0)] * (2 * m)
        if i <= nr:
            r1[i] += g + i + kappa
            r1[m + i] += -1 / c
            r2[m + i] += g + i - kappa
            r2[i] += 1 / c
        if i - 1 >= 0:
            r1[i - 1] += -lam
            r1[m + i - 1] += -(2 * c + W / c)
            r2[m + i - 1] += -lam
            r2[i - 1] += W / c
        rows += [r1, r2]
    A = mp.matrix(rows)
    U, S, V = mp.svd_r(A)
    vec = [V[V.rows - 1, j] for j in range(2 * m)]
    smin = S[len(S) - 1] / S[0]
    a, b = vec[:m], vec[m:]
    # normalise: int (P^2+Q^2) dr = 1
    norm = 0
    for i in range(m):
        for j in range(m):
            norm += (a[i] * a[j] + b[i] * b[j]) * mp.gamma(2 * g + i + j + 1) / (2 * lam) ** (2 * g + i + j + 1)
    s = 1 / mp.sqrt(norm)
    return {"g": g, "lam": lam, "a": [s * t for t in a], "b": [s * t for t in b], "W": W, "svd": smin}


def density(o1, o2):
    """rho(r) = P1P2+Q1Q2 = e^{-(l1+l2) r} sum_m c_m r^{g1+g2+m}."""
    cs = {}
    for i, (a1, b1) in enumerate(zip(o1["a"], o1["b"])):
        for j, (a2, b2) in enumerate(zip(o2["a"], o2["b"])):
            cs[i + j] = cs.get(i + j, 0) + a1 * a2 + b1 * b2
    return o1["g"] + o2["g"], o1["lam"] + o2["lam"], cs


def Aint(P, S, c, d):
    """int_0^inf r^{P-1} e^{-c r} int_0^r t^{S-1} e^{-d t} dt dr."""
    return mp.gamma(P + S) / (S * (c + d) ** (P + S)) * mp.hyp2f1(1, P + S, S + 1, d / (c + d))


def Rk(k, rho1, rho2):
    g1, c1, cs1 = rho1
    g2, c2, cs2 = rho2
    tot = 0
    for m1, v1 in cs1.items():
        for m2, v2 in cs2.items():
            p1, p2 = g1 + m1, g2 + m2
            tot += v1 * v2 * (Aint(p1 - k, p2 + k + 1, c1, c2) + Aint(p2 - k, p1 + k + 1, c2, c1))
    return tot


def interaction(v, core, orb):
    """Centroid core-valence Coulomb interaction of valence subshell v."""
    lv, jv = lj(v[1])
    tot = 0
    for b in core:
        lb, jb = lj(b[1])
        tot += (2 * jb + 1) * Rk(0, density(orb[v], orb[v]), density(orb[b], orb[b]))
        for k in range(0, int(jv + jb) + 1):
            if (lv + k + lb) % 2:
                continue
            w = wigner_3j(jv, k, jb, Rational(1, 2), 0, Rational(-1, 2)) ** 2
            if w == 0:
                continue
            tot -= (2 * jb + 1) * mp.mpf(str(w.evalf(70))) * Rk(k, density(orb[v], orb[b]), density(orb[v], orb[b]))
    return tot


CORES = {"1s2": [(1, -1)], "ne": [(1, -1), (2, -1), (2, 1), (2, -2)]}


def kappas(l):
    return [-1] if l == 0 else [l, -l - 1]


def e1_centroid(core, n, l, x):
    subs = [(n, k) for k in kappas(l)]
    orb = {s: dirac_orbital(s[0], s[1], x) for s in set(CORES[core]) | set(subs)}
    num = den = 0
    for s in subs:
        w = 2 * lj(s[1])[1] + 1
        num += w * interaction(s, CORES[core], orb)
        den += w
    return num / den, max(o["svd"] for o in orb.values())


def run(core, levels, x=mp.mpf("1e-4")):
    out = {}
    for (n, l) in levels:
        e0, s0 = e1_centroid(core, n, l, mp.mpf("1e-15"))
        e1, s1 = e1_centroid(core, n, l, x)
        e2, s2 = e1_centroid(core, n, l, 2 * x)
        a = (16 * (e1 - e0) - (e2 - e0)) / (12 * x ** 2)
        a_crude = (e1 - e0) / x ** 2
        out["%d%s" % (n, "spdf"[l])] = {"e1_nonrel": mp.nstr(e0, 25), "R1_coulomb": mp.nstr(a, 20),
                                        "richardson_check": mp.nstr(a - a_crude, 5),
                                        "svd_residual": mp.nstr(max(s0, s1, s2), 3)}
    return out


if __name__ == "__main__":
    res = {"description": __doc__.split("\n")[0], "alpha_in_model": "none (coefficients of alpha^2 only)",
           "lithium_like": run("1s2", [(2, 0), (2, 1)]),
           "sodium_like": run("ne", [(3, 0), (3, 1), (3, 2)])}
    json.dump(res, sys.stdout, indent=1)
