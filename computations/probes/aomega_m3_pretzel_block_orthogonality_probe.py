#!/usr/bin/env python3
"""(-2,3,7) pretzel: the level-2 block orthogonality, the q-series lift of the GZ quadratic relation.

Bean qou-x3iv Part 19 (also qou-m3ad, qou-gz37). Builds on
aomega_m3_pretzel_index_factorisation_blocks_probe.py (Part 18, PR #9778), whose
six closed-form blocks B^alpha(x;q) factorise the 1-dim level-2 3D index.

Descendant blocks. Insert the pole value s^a on the q side and s~^b on the q^{-1}
side of the contour integrand (s = q^{n/2} z, s~ = q^{n/2}/z):

    unit family:    s_j = q^{-j}/y,        s~_i = q^{i}/y      (y = x or 1/x)
    doubled family: s_j = sigma q^{-j/2},  s~_i = sigma q^{i/2}

Gates
  G1  descendant fusion == exact descendant index I_{a,b}(m, zeta), where the
      insertion s^a s~^b = q^{(a+b)n/2} z^{a-b}; residual scales as q^8 (the
      first omitted order of the exact q^7 series).
  G2  at equal arguments x~ = x the bilinear
          O_ab(x) = sum_alpha theta_alpha c_alpha B^alpha_a(x;q) B^alpha_b(x;q^{-1}),
          theta = (x^2, x^{-2}, 1,1,1,1),  c = (1,1,1/2,1/2,1/2,1/2),
      is independent of q and equals h(a+b) for a, b in {-3..2}; the Laurent
      coefficients (Fourier fit on |x| = 0.7) are integers to 1e-30 at q = 0.15
      and q = 0.27.
  G3  h(k) is a Z-polynomial in chi = x + 1/x and the 6x6 window has det -1
      (Lean: QOU.Nuclear.PretzelLevelTwoOrthogonality.orthogonalityWindow_det).

This is the level-2 analogue of GGM 2012.00062 eq (Wortho),
W(x;q) W(x;q^{-1})^T in GL(r, Z[x^+-]). Pure q-series: no empirical input.
The q-independence is certified numerically, not proved.
"""
import json
import os
import sys

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sympy as sp
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import aomega_m3_pretzel_index_factorisation_blocks_probe as P18  # noqa: E402

b3, I_D, nu = P18.b3, P18.I_D, P18.nu
set_compute_dps(50)
NU, ND = 60, 90
WINDOW = range(-3, 3)


def poch(a, q):
    r, k = mp.mpf(1), 0
    while True:
        t = a * q**k
        r *= (1 - t)
        k += 1
        if abs(t) < mp.mpf(10) ** (-55) and k > 3:
            return r


def pn(a, q, n):
    r = mp.mpf(1)
    for k in range(n):
        r *= (1 - a * q**k)
    return r


def families(x, xt, q):
    """per family: ([(summand_j, s_j)], [(summand_i, s~_i)], theta-free weight c)."""
    F = []
    for y, yt in ((x, xt), (1 / x, 1 / xt)):
        A = [(q**(j * (j + 1)) * y**(2 * j) * poch(q**(1 + j) * y**2, q) * poch(q**(1 + 2 * j) * y**2, q)
              / pn(q, q, j), q**(-j) / y) for j in range(NU)]
        B = [(q**(-i * (i + 1)) * yt**(2 * i)
              / (pn(q**(-i), q, i) * poch(q**(-i) * yt**2, q) * poch(q**(-2 * i) * yt**2, q)), q**i / yt)
             for i in range(NU)]
        F.append((A, B, mp.mpf(1)))
    for s in (1, -1):
        for e in (0, 1):
            A = [(q**(mp.mpf(j * (j + 2)) / 4) * poch(s * q**(1 + mp.mpf(j) / 2) * x, q)
                  * poch(s * q**(1 + mp.mpf(j) / 2) / x, q) / pn(q, q, j), s * q**(-mp.mpf(j) / 2))
                 for j in range(e, ND, 2)]
            B = [(q**(-mp.mpf(i * (i + 2)) / 4)
                  / (pn(q**(-i), q, i) * poch(s * q**(-mp.mpf(i) / 2) / xt, q)
                     * poch(s * q**(-mp.mpf(i) / 2) * xt, q)), s * q**(mp.mpf(i) / 2))
                 for i in range(e, ND, 2)]
            F.append((A, B, mp.mpf(1) / 2))
    return F


def bilinear(F, thetas, arange, brange):
    fa = {(k, a): sum(t * p**a for t, p in F[k][0]) for k in range(6) for a in arange}
    gb = {(k, b): sum(t * p**b for t, p in F[k][1]) for k in range(6) for b in brange}
    return {(a, b): sum(thetas[k] * F[k][2] * fa[(k, a)] * gb[(k, b)] for k in range(6))
            for a in arange for b in brange}


def fusion_desc(m, zeta, q, a, b):
    x = q**(mp.mpf(m) / 2) * zeta
    xt = q**(mp.mpf(m) / 2) / zeta
    th = [zeta**(2 * m) * q**m, zeta**(2 * m) * q**(-m), 1, 1, 1, 1]
    return bilinear(families(x, xt, q), th, [a], [b])[(a, b)]


def index_desc(m, ef, a, b, cap, B=11):
    """exact descendant index: insertion q^{(a+b)n/2} z^{a-b}, Q = q^{1/2} powers."""
    alpha, f, K, t = (1, 1, 2), (1, -1, 0), 2, -2
    c, d = a - b, a + b
    tot = {}
    for n in range(-B, B + 1):
        M = [alpha[j] * n + f[j] * m for j in range(3)]
        for E0 in range(-B, B + 1):
            g = -K * n - c - alpha[0] * E0
            E1 = -(ef - f[0] * E0)
            r = g - E1
            if r % 2:
                continue
            E = [E0, E1, r // 2]
            w = (t + d) * n
            mds = [nu(M[j], E[j]) for j in range(3)]
            if sum(mds) + w > cap:
                continue
            prod = {0: 1}
            for j in range(3):
                prod = b3._mul(prod, I_D(M[j], E[j], cap - w - (sum(mds) - mds[j])), cap - w)
            sgn = -1 if (t * n) % 2 else 1
            for p, cc in prod.items():
                if p + w <= cap:
                    tot[p + w] = tot.get(p + w, 0) + sgn * cc
    return {p: cc for p, cc in sorted(tot.items()) if cc}


def main():
    assertions = []

    def check(name, passed, **kw):
        assertions.append({"name": name, "passed": bool(passed), **kw})
        print(("PASS " if passed else "FAIL ") + name, flush=True)

    # ---- G1 ---------------------------------------------------------------
    print("[G1] descendant fusion vs exact descendant index (to q^7)")
    rows = []
    zeta = mp.e**(1j * mp.mpf("0.7"))
    for (m, a, b) in [(0, 0, 0), (0, 1, 1), (0, 1, 0), (1, 1, -1), (-1, -1, 1), (0, 2, 0), (0, 0, 2)]:
        ser = {ef: v for ef in range(-16, 17) for v in [index_desc(m, ef, a, b, 14)] if v}
        res = []
        for qs in ("0.02", "0.005"):
            q = mp.mpf(qs)
            s = sum(cc * q**(mp.mpf(p) / 2) * zeta**ef for ef, v in ser.items() for p, cc in v.items())
            res.append(abs(s - fusion_desc(m, zeta, q, a, b)))
        ratio = res[0] / res[1]
        rows.append({"m": m, "a": a, "b": b, "resid_q0.02": mp.nstr(res[0], 4),
                     "resid_q0.005": mp.nstr(res[1], 4), "ratio": mp.nstr(ratio, 6)})
        print(f"    m={m:+d} a={a:+d} b={b:+d}: {mp.nstr(res[0],3)} -> {mp.nstr(res[1],3)}, ratio {mp.nstr(ratio,5)}")
    check("G1-descendant-fusion==descendant-index-(residual-scales-as-q^8)",
          all(32768 <= float(r["ratio"]) <= 131072 for r in rows), rows=rows)

    # ---- G2 ---------------------------------------------------------------
    print("[G2] equal-argument bilinear: q-independent Laurent polynomials, Hankel in a+b")
    Np, rad = 32, mp.mpf("0.7")
    fits = {}
    for qs in ("0.15", "0.27"):
        q = mp.mpf(qs)
        samples = []
        for k in range(Np):
            x = rad * mp.e**(2j * mp.pi * k / Np)
            samples.append(bilinear(families(x, x, q), [x**2, x**-2, 1, 1, 1, 1], WINDOW, WINDOW))
        for ab in samples[0]:
            co, err = {}, mp.mpf(0)
            for n in range(-Np // 2 + 1, Np // 2):
                c = sum(samples[k][ab] * mp.e**(-2j * mp.pi * k * n / Np) for k in range(Np)) / Np / rad**n
                ci = int(mp.nint(c.real))
                err = max(err, abs(c - ci))
                if ci:
                    co[n] = ci
            fits.setdefault(ab, []).append((co, err))
    hank = {}
    ok = True
    maxerr = mp.mpf(0)
    for (a, b), v in sorted(fits.items()):
        (c1, e1), (c2, e2) = v
        maxerr = max(maxerr, e1, e2)
        ok &= c1 == c2 and e1 < mp.mpf(10)**-30 and e2 < mp.mpf(10)**-30
        k = a + b
        if k in hank and hank[k] != c1:
            ok = False
        hank[k] = c1
    print("    h(k):", {k: hank[k] for k in sorted(hank)})
    check("G2-bilinear-q-independent-integer-Laurent-and-Hankel-on-window-a,b-in--3..2", ok,
          max_fit_error=mp.nstr(maxerr, 4), hankel={str(k): {str(n): c for n, c in hank[k].items()} for k in sorted(hank)})

    # ---- G3 ---------------------------------------------------------------
    X, chi = sp.symbols("x chi")
    hk = {k: sp.expand(sum(c * X**n for n, c in hank[k].items())) for k in hank}
    target = {-6: chi**4 - 2 * chi**2 + 2, -5: chi**3 - chi, -4: chi**2, -3: chi, -2: 1, -1: 0, 0: 0, 1: 0,
              2: 1, 3: chi, 4: chi**2 + 1}
    in_chi = all(sp.simplify(hk[k] - sp.sympify(target[k]).subs(chi, X + 1 / X)) == 0 for k in target)
    M = sp.Matrix(6, 6, lambda i, j: target[i + j - 6])
    det = sp.expand(M.det())
    check("G3-h(k)-in-Z[chi]-and-6x6-window-det==-1", in_chi and det == -1, det=str(det),
          h_in_chi={str(k): str(v) for k, v in target.items()},
          lean="QOU.Nuclear.PretzelLevelTwoOrthogonality.orthogonalityWindow_det")

    nfail = sum(1 for a in assertions if not a["passed"])
    verdict = ("With pole-value descendants, the six level-2 blocks of the (-2,3,7) pretzel satisfy a "
               "q-independent orthogonality O_ab(x) = h(a+b) with h(k) in Z[chi], chi = x + 1/x; the 6x6 "
               "window a,b in {-3..2} is unimodular (det -1). This is the q-series lift to x != 1 of the "
               "GZ quadratic relation and the level-2 analogue of GGM (Wortho). The integer Stokes matrix "
               "S+(x;0) is not extracted here.")
    out = {
        "scriptFile": os.path.basename(__file__),
        "beans": ["qou-x3iv", "qou-m3ad", "qou-gz37"],
        "passed": len(assertions) - nfail, "total": len(assertions),
        "verdict": verdict,
        "numerical_certification": "q-independence and h(k) certified at q = 0.15, 0.27 by integer Fourier fit; not a symbolic proof",
        "assertions": assertions,
    }
    with open(os.path.join(HERE, "aomega-m3-pretzel-block-orthogonality.witness.json"), "w") as fh:
        json.dump(q0_stamped(out, "independent", 'evaluates at fixed q = 0.15, 0.27 test points, not the substrate anchor'), fh, indent=1, default=str)
    print(f"{len(assertions)-nfail}/{len(assertions)} passed")
    return 1 if nfail else 0


if __name__ == "__main__":
    sys.exit(main())
