#!/usr/bin/env python3
"""Certificate: weight-3 3-blocks of S_n with one small gap are in concave order (bean qou-ogrk).

Not a probe: it tests no hypothesis. It checks a proof and exits non-zero if a step fails.
Needs sympy. Run time: under a minute. Template: the weight-2 certificate
(covariance_kernel_a2_weight2_concave_order_certificate.py).

Setting. As for weight 2: a 3-block with runner gaps x, y (x = y mod 3, 3 does not divide
x) has members l with f_l = 1/|P_l| and w_l = f_l^2 (D_l - Dbar), from the closed form of
covariance_kernel_a2_block_closed_form.py (derived for all x, y by telescoping the
beta-set formula; checked against exact dimensions and characters for n <= 45, V3). The
block is in concave order when G(t) = Sum_l w_l min(f_l, t) <= 0 for every t, which
follows from G(f_j) <= 0 for every member j.

What this proves. Every weight-3 block with min(x, y) <= 5 is in concave order.
  Edge families x = x0 (and, by the mirror, y = x0) for x0 in {1, 2, 4, 5}. One
  variable t = y - Y0 >= 0 (real). For y >= Y0 the order of the 22 dimensions and the
  signs of the 22 weights are fixed, and every |P_l|, every adjacent order relation,
  every sign and every -G(f_j) is a polynomial in t with non-negative coefficients.
  The cases y < Y0 (Y0 <= 253) are inside the exact check of
  covariance_kernel_a2_weight3_probe.py (H9: every x, y <= 600, PASS).
Together with H9: every weight-3 block with min(x, y) <= 5 or max(x, y) <= 600.

What it does NOT prove: blocks with both gaps >= 7 and one gap > 600. Run with --scan to
print, in exact arithmetic, where a negative-weight member and a positive-weight member
change order along rays y = c x; some of these changes lie on curves y ~ x^2 / 8, which a
sector-by-sector certificate in the style of weight 2 cannot follow (audit addendum 6).
"""
import sys

import sympy as sp

from covariance_kernel_a2_weight3_probe import compile_block, wf

t = sp.symbols("t")
EDGES = [(1, 55), (2, 134), (4, 253), (5, 179)]      # (x0, Y0)
FAIL = []


def need(ok, what):
    print(("ok   " if ok else "FAIL ") + what, flush=True)
    if not ok:
        FAIL.append(what)


def edge(members, x0, swap, Y0):
    m = len(members)
    xs, ys = (Y0 + t, sp.Integer(x0)) if swap else (sp.Integer(x0), Y0 + t)
    P, D = [], []
    for cst, lin, dp in members:
        v = sp.Rational(cst.numerator, cst.denominator)
        for a, b, c in lin:
            v *= a * xs + b * ys + c
        p = sp.Poly(sp.expand(v), t)
        P.append(p if p.eval(0) > 0 else -p)
        D.append(sp.Poly(sp.expand(sum(cf * xs**i * ys**j for (i, j), cf in dp)), t))
    Q = P[0]
    for p in P[1:]:
        Q = Q.lcm(p)                     # Q > 0 for t >= 0 and every P_l divides it
    g = [Q.exquo(p) for p in P]          # g_l = Q f_l
    zero = sp.Poly(0, t)
    S2 = sum((v**2 for v in g), zero)
    S2D = sum((g[i]**2 * D[i] for i in range(m)), zero)
    W = [g[i]**2 * (D[i] * S2 - S2D) for i in range(m)]     # = Q^2 * S2 * w_l, a positive multiple
    w, f = wf(members, *((Y0, x0) if swap else (x0, Y0)))
    o = sorted(range(m), key=lambda i: f[i])
    sg = [(v > 0) - (v < 0) for v in w]
    ok = lambda p: all(c >= 0 for c in p.coeffs())
    tag = f"edge {'y' if swap else 'x'} = {x0}, from {Y0}"
    need(all(ok(p) and p.eval(0) > 0 for p in P), tag + ": every |P_l| > 0")
    need(all(ok(P[o[k]] - P[o[k + 1]]) for k in range(m - 1)), tag + ": order of the f_l fixed")
    need(all(ok(sg[i] * W[i]) for i in range(m) if sg[i]), tag + ": signs of the w_l fixed")
    pos = {o[k]: k for k in range(m)}
    need(all(ok(-sum((W[i] * (g[i] if pos[i] <= pos[j] else g[j]) for i in range(m)), zero))
             for j in range(m)), tag + ": G(f_j) <= 0 for every j")


def scan(members, cs=(50, 400, 3000)):
    """Exploratory, exact: where a negative and a positive member change order along y = c x."""
    xs = [7, 8, 10, 11, 13, 14, 16, 17, 20, 25, 31, 40, 50, 70, 100, 140, 200, 280, 400,
          560, 800, 1100, 1600, 2200, 3200]
    for c in cs:
        rows = []
        for x in xs:
            y = c * x + (x - c * x) % 3
            w, f = wf(members, x, y)
            neg = [i for i in range(len(w)) if w[i] < 0]
            pos = [j for j in range(len(w)) if w[j] > 0]
            rows.append((x, {(i, j): f[i] < f[j] for i in neg for j in pos}))
        for k in sorted(rows[0][1]):
            seq = [r[1].get(k) for r in rows]
            flips = [rows[a + 1][0] for a in range(len(seq) - 1) if seq[a] != seq[a + 1]]
            if flips:
                print(f"c = {c}: negative {k[0]} and positive {k[1]} change order near x = {flips}")


if __name__ == "__main__":
    mps, members = compile_block(3)
    if "--scan" in sys.argv:
        scan(members)
        sys.exit(0)
    for x0, Y0 in EDGES:
        for swap in (False, True):
            edge(members, x0, swap, Y0)
    print("Small cases: the exact check of covariance_kernel_a2_weight3_probe.py (H9, x, y <= 600).")
    print("CERTIFICATE", "FAILED: " + "; ".join(FAIL) if FAIL else "PASSED")
    sys.exit(1 if FAIL else 0)
