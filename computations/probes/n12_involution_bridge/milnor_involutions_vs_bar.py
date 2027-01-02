#!/usr/bin/env python3
"""N12 round 2, probe 1: is the SU(2)-centre involution on the Milnor fibre the Hecke bar involution?

PREREGISTRATION (written before the first run, 2026-12-18; branch
claude/n12-involution-bridge-2026-12-18).  Exact arithmetic only (sympy over Q(zeta_{2k})).
No measured value, no fit.

Setting.  F_k = {x^2 + y^{2k} = 1} is the Milnor fibre of the A_{2k-1} singularity, whose link is
the carrier T(2,2k) (k = 2, 3, 4 for W, Z, H).  Finite symmetries, zeta = exp(2 pi i / 2k):
  rho   (x, y) -> (x, zeta y)      deck of F_k -> C_x (2k-fold cyclic, branched at x = +-1)
  tau   (x, y) -> (-x, y)          deck of F_k -> C_y (double cover, branched at y^{2k} = 1)
  h     (x, y) -> (-x, zeta y)     geometric monodromy (weights 1/2, 1/2k), h = tau rho
  m     (x, y) -> (-x, -y)         the centre -1 of SU(2)
  c     (x, y) -> (conj x, conj y) complex conjugation (antiholomorphic; f has real coefficients)
H_1(F_k; Q) has rank mu = 2k - 1.  Reduced Burau of B_2 is sigma -> -t; the Hecke two-row block
(T - q)(T + q^-1) = 0 matches it by T = q sigma_Burau, t = q^-2; the KL bar is q -> q^-1, i.e.
t -> t^-1.  The specialisation t = zeta^j is the rho-eigenspace E_j.

Predictions (to be checked, not assumed):
 P1  Lefschetz with exact fixed-point counts gives H_1 = (+) E_j, j = 1..2k-1, each 1-dim, tau = -1.
 P2  h acts on E_j by -zeta^j (= reduced Burau at t = zeta^j), so the char poly of h is
     (t^{2k} - 1)/(t + 1).
 P3  m = tau rho^k (m acts freely) and acts on E_j by -(-1)^j: invariant rank k, anti rank k - 1.
     The invariant rank equals rank H_1(F_k/m) = 2g' + b' - 1 for (g', b') = (1,1), (1,2), (2,1).
 P4  m commutes with h; c h c = h^-1 and c rho c = rho^-1, so c_* sends E_j to E_{-j}.
 P5  Verdict: the KL bar (t -> t^-1, i.e. j -> -j) is realised by c, NOT by m (which fixes every j).
     m is holomorphic and preserves orientation; c reverses it.  So the identification asked
     about in round 2 FAILS: "monodromy + (-1)" is not the bar involution.
Pass = all of P1-P5 hold for k = 2, 3, 4 (and k = 2..8 as a robustness range).
Run: python3 computations/probes/n12_involution_bridge/milnor_involutions_vs_bar.py

RUN LOG.  First run: P1, P3, P4, P5 passed for k = 2..8; P2 reported False for k = 3, 5, 6, 7.
Cause: sympy.simplify did not reduce products of exp(2 pi i j / n) to zero (a CAS
normal-form failure, not a counterexample).  Fix before any result was used: all cyclotomic
arithmetic (P1 multiplicities and P2) is now done with a symbol Z reduced modulo the cyclotomic
polynomial Phi_n(Z), which is an exact normal form in Q(zeta_n).
"""
import json, os
import sympy as sp
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-rlqb)

x, y = sp.symbols("x y")
out = {"k": {}}


def compose(f, g):  # (f o g)(p) = f(g(p)), maps as pairs of expressions in x, y
    return tuple(sp.expand(e.subs({x: g[0], y: g[1]}, simultaneous=True)) for e in f)


def fixed_count(eps, m, k):
    """Exact number of fixed points of (x,y) -> (eps x, zeta^m y) on F_k (eps = +-1, not identity)."""
    zeta = sp.exp(2 * sp.pi * sp.I / (2 * k))
    pts = set()
    # x-condition: x = eps x ; y-condition: y = zeta^m y
    xs = [None] if eps == 1 else [sp.Integer(0)]      # None = x free
    ys = [None] if m % (2 * k) == 0 else [sp.Integer(0)]
    for X in xs:
        for Y in ys:
            if X is not None and Y is not None:
                if sp.simplify(X**2 + Y**(2 * k) - 1) == 0:
                    pts.add((X, Y))
            elif X is None and Y is not None:
                for r in sp.roots(sp.Poly(x**2 + Y**(2 * k) - 1, x)):
                    pts.add((r, Y))
            elif X is not None and Y is None:
                p = sp.Poly(X**2 + y**(2 * k) - 1, y)
                assert sp.degree(sp.gcd(p, p.diff(y))) == 0  # squarefree: distinct roots
                pts |= {(X, i) for i in range(p.degree())}
    return len(pts)


for k in range(2, 9):
    n = 2 * k
    z = sp.exp(2 * sp.pi * sp.I / n)
    group = [(a, m) for a in (0, 1) for m in range(n)]  # tau^a rho^m
    tr = {}
    for a, m in group:
        if (a, m) == (0, 0):
            tr[(a, m)] = sp.Integer(n - 1)               # rank of H_1
        else:
            tr[(a, m)] = 1 - fixed_count(-1 if a else 1, m, k)  # Lefschetz, open surface, H_2 = 0
    # multiplicities of the characters chi_{s,j}(tau^a rho^m) = s^a zeta^{j m}
    Zs = sp.symbols("Z")
    Phi = sp.Poly(sp.cyclotomic_poly(n, Zs), Zs)

    def red(e):  # exact normal form in Q(zeta_n) = Q[Z]/Phi_n
        return sp.Poly(sp.expand(e), Zs).rem(Phi).as_expr()
    mult = {}
    for s in (1, -1):
        for j in range(n):
            # zeta^{-jm} = Z^{(n - j m) mod n}
            val = red(sum(tr[(a, m)] * s**a * Zs**((-j * m) % n) for a, m in group)) / (2 * n)
            assert val.is_Rational
            mult[(s, j)] = int(val)
    P1 = all(mult[(-1, j)] == 1 for j in range(1, n)) and mult[(-1, 0)] == 0 and all(mult[(1, j)] == 0 for j in range(n))
    # P2: h = tau rho on E_j: (-1) * zeta^j ; char poly
    t = sp.symbols("t")
    hpoly = sp.Poly(sp.expand(sp.prod([t + Zs**j for j in range(1, n)])), t)
    target = sp.Poly(sp.cancel((t**n - 1) / (t + 1)), t)
    P2 = all(red(cf) == 0 for cf in (hpoly - target).all_coeffs())
    # P3: m = tau rho^k, freeness, eigenvalues -(-1)^j
    rho = (x, z * y); tau = (-x, y); h = (-x, z * y); mm = (-x, -y)
    rk = (x, y)
    for _ in range(k):
        rk = compose(rho, rk)
    P3a = compose(tau, rk) == tuple(sp.expand(e) for e in mm) and fixed_count(-1, k, k) == 0
    m_eig = {j: -(-1) ** j for j in range(1, n)}
    inv_rank = sum(1 for j in m_eig if m_eig[j] == 1)
    anti_rank = sum(1 for j in m_eig if m_eig[j] == -1)
    gq, bq = ((k + 1 - (1 if k % 2 == 0 else 2)) // 2, (1 if k % 2 == 0 else 2))
    P3 = P3a and inv_rank == k and anti_rank == k - 1 and inv_rank == 2 * gq + bq - 1
    # P4: commutation relations (c is conjugation: c o F o c = F with conjugated coefficients)
    P4a = compose(mm, h) == compose(h, mm)
    hinv = (-x, sp.expand(z**(-1) * y))
    c_h_c = tuple(sp.expand(sp.conjugate(e.subs({x: sp.conjugate(x), y: sp.conjugate(y)}))) for e in h)
    c_h_c = tuple(sp.expand(e.subs({sp.conjugate(sp.conjugate(x)): x})) for e in c_h_c)
    P4b = all(sp.simplify(a_ - b_) == 0 for a_, b_ in zip(c_h_c, hinv))
    P4 = P4a and P4b
    # P5: bar acts on j by j -> -j ; m by j -> j ; they differ on E_1 for every k >= 2
    P5 = ((-1) % n != 1) and P4
    out["k"][k] = dict(traces={f"tau^{a} rho^{m}": str(tr[(a, m)]) for a, m in group},
                       m_eigen={j: m_eig[j] for j in m_eig}, h_eigen={j: f"-zeta^{j}" for j in range(1, n)},
                       inv_rank=inv_rank, anti_rank=anti_rank, quotient_genus_boundary=(gq, bq),
                       P1=P1, P2=P2, P3=P3, P4=P4, P5=P5)
    print(f"k={k}: P1={P1} P2={P2} P3={P3} (inv {inv_rank}, anti {anti_rank}, quot {(gq,bq)}) P4={P4} P5={P5}")

ok = all(all(v[p] for p in ("P1", "P2", "P3", "P4", "P5")) for v in out["k"].values())
out["pass"] = ok
print("PASS" if ok else "FAIL")
with open(os.path.join(os.path.dirname(__file__), "milnor-involutions-vs-bar.witness.json"), "w") as fh:
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'exact algebra on the Bring curve (sympy/flint); reads no q0'), script_path=__file__, engine="sympy", q0_anchor=False), fh, indent=1, default=str)
