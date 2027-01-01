#!/usr/bin/env python3
"""Certificate: every weight-2 3-block of S_n is in concave order (bean qou-ogrk).

Not a probe: it tests no hypothesis. It checks a proof, and exits non-zero if any
step fails. Needs sympy. Run time: a few minutes.

Setting. In a 3-block write w_l = f_l * chi^l(3-cycle) (block sum 0). The block is in
concave order when G(t) = sum_l w_l min(f_l, t) <= 0 for every t; then
sum_l w_l phi(f_l) <= 0 for every increasing concave phi, ln included, which is the
block term of Cov_Planch(ln f, omega_3) (docs/audits/2026-12-29-qou-ogrk-a2-splits-over-3-blocks.md).

Step 1 (closed form). Derive f_l up to a block constant, and the content sums
Sum c^2 up to a block constant, by telescoping the beta-set formula
f = n! Delta(beta) / prod beta_i! over the abacus of the 3-core. The core is given by
its runner tops X1 = 3 < X2 = 3 + x < X3 = 3 + x + y, so x = y (mod 3), 3 does not divide x.
Assert the result equals the table in covariance_kernel_a2_weight2_closed_form_probe.py.
Then w_i is proportional to f_i^2 (D_i - Dbar), Dbar the f^2-weighted mean of D,
because omega_3 = Sum c^2 - C(n,2) = |C_3| chi / f.

Step 2 (generic region x, y >= 4). Every quantity is a polynomial after clearing the
positive denominator. Substituting x = 4 + u, y = x + s (and the mirror y = 4 + u,
x = y + s) with u, s >= 0 real, each inequality below has only non-negative
coefficients, so it holds on the whole region:
  signs: w_1, w_4 <= 0, all other w_i >= 0;
  order (case y >= x): f_2, f_3, f_5, f_7, f_8 <= f_1 <= f_4 <= f_6 (the last two by hand:
    P_1 - P_4 = 108 x y (y - x) and P_4 - P_6 = 9 y (x - 3)^2 (y - x));
  Sum w f <= 0;  and G(f_0) <= 0, needed only when f_1 < f_0 < f_4.
Then G <= 0 everywhere: G = 0 below min f; G' = Sum_{f_i > t} w_i, which is <= 0
below f_1 (only positive weights below) and >= 0 above f_4 (only positive weights
above), so on those stretches G is bounded by G(f_1) and G(infinity) = Sum w f;
on [f_1, f_4] G is piecewise linear and can have an interior maximum only at a point
with positive weight, and f_0 is the only member that can lie strictly inside.

Step 3 (edges: x or y in {1, 2}). One variable. For y >= Y0 (13 or 17) the ordering of
the f_i and the signs of the w_i are fixed; each adjacent order relation, each sign
and each G(f_j) <= 0 is a polynomial in t = y - Y0 with non-negative coefficients.

Step 4 (finitely many small cases). Every (x, y) with x, y <= 2000 is checked exactly
by covariance_kernel_a2_weight2_closed_form_probe.py (H8 PASS), which covers y < Y0 on
the edges.
"""
import itertools
import sys

import sympy as sp

from covariance_kernel_a2_weight2_closed_form_probe import wf

x, y, u, s, t, V = sp.symbols("x y u s t V")
z = x + y
P_TABLE = [18*x*(x-3)*z*(z-3), 18*x*y*(x+3)*(y-3), 18*y*z*(y+3)*(z+3),
           18*x*(x+3)*z*(z+3), 18*x*y*(x-3)*(y+3), 18*y*z*(y-3)*(z-3),
           9*y*(x-3)*(x+3)*z, 9*x*y*(z-3)*(z+3), 9*x*z*(y-3)*(y+3)]
D_TABLE = [sp.Integer(0), -2*x*(x+2*y-9), -2*z*(x-y-9), 12*(2*x+y), -2*(x-3)*(x+2*y),
           -2*(x-y)*(z-3), -(x-3)*(x+2*y-9), -(x-y-9)*(z-3),
           -2*x*x-2*x*y+12*x+y*y+6*y-27]
# member i <-> moves (runner, depth, steps); depth 0 = top bead of that runner
MOVES = [((0, 0, 2),), ((1, 0, 2),), ((2, 0, 2),),
         ((0, 0, 1), (0, 1, 1)), ((1, 0, 1), (1, 1, 1)), ((2, 0, 1), (2, 1, 1)),
         ((0, 0, 1), (1, 0, 1)), ((0, 0, 1), (2, 0, 1)), ((1, 0, 1), (2, 0, 1))]
FAIL = []


def need(ok, what):
    print(("ok   " if ok else "FAIL ") + what, flush=True)
    if not ok:
        FAIL.append(what)


def step1():
    a, b = sp.symbols("a b")
    for e in [(1, 1), (2, 2)]:
        T = [sp.Integer(3), 3 + 3*a + e[0], 3 + 3*a + e[0] + 3*b + e[1]]
        nb = [(Tr - (int(Tr.subs({a: 0, b: 0})) % 3))/3 + 1 for Tr in T]
        N = sum(nb)
        R, Dl = [], []
        for moves in MOVES:
            r_ = sp.Integer(1)
            mv = [(T[r] - 3*d, T[r] - 3*d + 3*k, r, d, k) for (r, d, k) in moves]
            for (fr, to, r, d, k) in mv:
                for q in range(3):     # unmoved beads on runner q: telescoped product
                    full = sp.Integer(1)
                    for j in range(k):
                        full *= (V + nb[q] + j)/(V + j)
                    for (rr, dd, kk) in moves:
                        if rr == q:
                            full /= (V + k + dd)/(V + dd)
                    r_ *= sp.cancel(full).subs(V, (fr - T[q])/3)
                r_ /= sp.prod([fr + j for j in range(1, 3*k + 1)])
            for p1, p2 in itertools.combinations(mv, 2):
                r_ *= (p1[1] - p2[1])/(p1[0] - p2[0])
            R.append(sp.cancel(r_))
            Dl.append(sp.expand(sum(sum((T[r] - 3*d + j - N)**2 for j in range(1, 3*k + 1))
                                    for (r, d, k) in moves)))
        sub = {a: (x - e[0])/3, b: (y - e[1])/3}
        okR = all(sp.simplify(sp.Abs(R[i].subs(sub)) * sp.Abs(P_TABLE[i]) - 1) == 0
                  or sp.simplify((R[i].subs(sub) * P_TABLE[i])**2 - 1) == 0 for i in range(9))
        okD = all(sp.expand(Dl[i].subs(sub) - Dl[0].subs(sub) - D_TABLE[i]) == 0 for i in range(9))
        need(okR, f"step 1 residue class {e}: f_i = 1/|P_i| (block constant 1)")
        need(okD, f"step 1 residue class {e}: content sums = constant + D_i")


def nonneg(expr, vars_):
    e = sp.expand(expr)
    return all(c >= 0 for c in sp.Poly(e, *vars_).coeffs())


def weights(Pabs, Dv, Q=None):
    if Q is None:
        Q = sp.prod(Pabs)
    g = [sp.cancel(Q/p) for p in Pabs]          # g_i = Q f_i, Q > 0
    S2 = sum(v**2 for v in g)
    S2D = sum(g[i]**2*Dv[i] for i in range(9))
    W = [sp.expand(g[i]**2*(Dv[i]*S2 - S2D)) for i in range(9)]   # S2 * w_i
    return g, W


def step2():
    for name, sub, neg, top, inner, lo_hi, below in [
            ("y >= x", {x: u + 4, y: u + 4 + s}, (1, 4), 6, 0, (1, 4), (2, 3, 5, 7, 8)),
            ("x >= y", {y: u + 4, x: u + 4 + s}, (1, 4), 8, 5, (4, 1), (0, 2, 3, 6, 7))]:
        Pv = [sp.expand(p.subs(sub)) for p in P_TABLE]      # substitute first: much faster
        Dv = [sp.expand(d.subs(sub)) for d in D_TABLE]
        Q = sp.expand(sp.prod([x, y, z, x-3, x+3, y-3, y+3, z-3, z+3]).subs(sub))
        g, W = weights(Pv, Dv, Q)     # Q is positive here and every P_i divides it
        swf = sp.expand(sum(W[i]*g[i] for i in range(9)))
        c = lambda e: nonneg(e, (u, s))
        need(all(c(P) and P.subs({u: 0, s: 0}) > 0 for P in Pv), f"step 2 [{name}]: every P_i > 0")
        need(all(c(-W[i]) if i in neg else c(W[i]) for i in range(9)),
             f"step 2 [{name}]: w_1, w_4 <= 0, others >= 0")
        lo, hi = lo_hi
        need(c(Pv[lo] - Pv[hi]), f"step 2 [{name}]: f_{lo} <= f_{hi}")
        need(c(Pv[hi] - Pv[top]), f"step 2 [{name}]: f_{hi} <= f_{top}")
        need(all(c(Pv[i] - Pv[lo]) for i in below),
             f"step 2 [{name}]: f_i <= f_{lo} for i in {below}")
        need(c(-swf), f"step 2 [{name}]: Sum w f <= 0")
        G = swf - W[hi]*(g[hi] - g[inner]) - W[top]*(g[top] - g[inner])
        need(c(-G), f"step 2 [{name}]: G(f_{inner}) <= 0")


def step3():
    for x0, swap in [(1, False), (2, False), (1, True), (2, True)]:
        seq = []
        for yy in range(4, 2001):
            if (yy - x0) % 3:
                continue
            w, f = wf(*((yy, x0) if swap else (x0, yy)))
            seq.append((yy, tuple(sorted(range(9), key=lambda i: f[i])),
                        tuple((w[i] > 0) - (w[i] < 0) for i in range(9))))
        o, sg = seq[-1][1], seq[-1][2]
        Y0 = min(yy for yy, _, _ in seq
                 if all(o2 == o and s2 == sg for y2, o2, s2 in seq if y2 >= yy))
        sub = {x: Y0 + t, y: x0} if swap else {x: x0, y: Y0 + t}
        Pv = [sp.expand(p.subs(sub)) for p in P_TABLE]
        Pv = [p if p.subs(t, 0) > 0 else -p for p in Pv]
        Dv = [sp.expand(d.subs(sub)) for d in D_TABLE]
        c = lambda e: nonneg(e, (t,))
        tag = f"step 3 [{'y' if swap else 'x'} = {x0}, from {Y0}]"
        need(all(c(p) and p.subs(t, 0) > 0 for p in Pv), tag + ": every |P_i| > 0")
        need(all(c(Pv[o[k]] - Pv[o[k + 1]]) for k in range(8)), tag + f": order {o}")
        g, W = weights(Pv, Dv)
        need(all(c(sg[i]*W[i]) for i in range(9) if sg[i]), tag + f": signs {sg}")
        pos = {o[k]: k for k in range(9)}
        need(all(c(-sum(W[i]*(g[i] if pos[i] <= pos[j] else g[j]) for i in range(9)))
                 for j in range(9)), tag + ": G(f_j) <= 0 for every j")


if __name__ == "__main__":
    step1()
    step2()
    step3()
    print("Step 4 is the exact check of covariance_kernel_a2_weight2_closed_form_probe.py (H8).")
    print("CERTIFICATE", "FAILED: " + "; ".join(FAIL) if FAIL else "PASSED")
    sys.exit(1 if FAIL else 0)
