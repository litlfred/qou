#!/usr/bin/env python3
"""N12 / O5: what (if anything) relates the torus knot T(3,5) to the
electroweak torus-link triplet T(2,4), T(2,6), T(2,8)?

PREREGISTRATION (written and committed before the first run, 2026-12-18)
-----------------------------------------------------------------------
Exact arithmetic only (sympy over ZZ[t], ZZ[t^(1/2)^±], integer matrices).
No measured values.  Each test has a stated pass condition fixed in advance.

  T1 braid word.   (s0 s1)^5 == (s0 s1 s0)^3 s1 in B_3 (checked in the
                   reduced Burau representation over ZZ[t^±]; the exact
                   group identity is proved in Lean from the braid relation).
  T2 Alexander.    Delta_{T(3,5)} = Phi_15; Delta_{T(2,2k)} = (t^{2k}-1)/(t+1).
                   Hypothesis H_fac: Delta_{T(3,5)} shares a factor over QQ with
                   the triplet product.  Predicted: FALSE (gcd = 1).  Also
                   record the integer resultants (primes where they meet mod p).
  T3 Jones.        Kauffman-bracket state sum on the braid closures
                   (calibrated on the right-handed trefoil = t + t^3 - t^4).
                   Hypothesis: gcd(V_{T(3,5)}, V_{T(2,2k)}) nontrivial for some k.
                   Predicted: trivial (up to units) for all k.
  T4 Monodromy.    Homological monodromy of the Milnor fibre of z^3+w^5
                   (companion matrix of Phi_15, rank 8 = Milnor number) vs the
                   triplet monodromies (rank 2k-1, char poly (t^{2k}-1)/(t+1)).
                   Hypothesis: a nonzero equivariant map exists.  Predicted:
                   none (coprime characteristic polynomials).
  T5 Bring / S5.   H_1(Bring) = 2 * std_4 (or 2 * std_4 (x) sgn; identical on
                   the even classes used here).  Compare char polys of h^5
                   (order 3) and h^3 (order 5) with the 3-cycle and 5-cycle on
                   2*std.  Predicted: 5-part matches, 3-part does not.
                   Same test for T(2,9) (order 18; h^9 = -I).
  T6 ADE.          Record the singularity dictionary T(2,n) = A_{n-1},
                   T(3,4) = E6, T(3,5) = E8 by Milnor number mu = (p-1)(q-1)
                   and check that A3, A5, A7 are Dynkin subdiagrams of E8 and
                   of A8 (adjacency).  Predicted: yes for both, so adjacency
                   does not single out T(3,5).

Run:  python3 computations/probes/n12_t35_triplet_relation.py
Writes computations/probes/n12_t35_triplet_relation.witness.json
"""
from __future__ import annotations

import itertools
import json
import os

import sympy as sp

t = sp.symbols("t")
A = sp.symbols("A")
out: dict = {}


# ---------------------------------------------------------------- T1 ------
def burau(n, word):
    """Reduced-free (unreduced) Burau matrices over ZZ[t^±]; word = list of ±(i+1)."""
    M = sp.eye(n)
    for g in word:
        i = abs(g) - 1
        B = sp.eye(n)
        B[i, i] = 1 - t
        B[i, i + 1] = t
        B[i + 1, i] = 1
        B[i + 1, i + 1] = 0
        if g < 0:
            B = B.inv()
        M = (M * B).applyfunc(sp.expand)
    return M


w_t35 = [1, 2] * 5
w_e3s1 = [1, 2, 1] * 3 + [2]
out["T1_burau_equal"] = bool(sp.simplify(burau(3, w_t35) - burau(3, w_e3s1)) == sp.zeros(3))


# ---------------------------------------------------------------- T2 ------
def alexander_torus(p, q):
    d = sp.igcd(p, q)
    num = (t ** (p * q // d) - 1) ** d * (t - 1)
    den = (t ** p - 1) * (t ** q - 1)
    return sp.factor(sp.cancel(num / den))


def alexander_from_burau(word, n):
    """Delta(t) ≐ det(I - B_red)·(1-t)/(1-t^n): via unreduced Burau, det(I-B) restricted.
    For a closed n-braid:  (1+t+...+t^{n-1}) Delta = det(I - Bred).  We use the
    unreduced matrix and strip the eigenvalue-1 factor by the standard identity
    det'(I-B) where ' deletes last row/col."""
    B = burau(n, word)
    Mred = (sp.eye(n) - B)[: n - 1, : n - 1]
    num = sp.factor(Mred.det())
    return num  # equals Delta(t) up to a unit ±t^k (ratio reported below)


alex = {}
for name, (p, q) in {"T(3,5)": (3, 5), "T(2,9)": (2, 9), "T(2,4)": (2, 4),
                     "T(2,6)": (2, 6), "T(2,8)": (2, 8), "T(3,4)": (3, 4)}.items():
    alex[name] = alexander_torus(p, q)
# cross-check the closed formula against Burau for T(3,5)
burau_alex = alexander_from_burau(w_t35, 3)
out["T2_burau_vs_formula_T35_ratio"] = str(sp.factor(sp.cancel(burau_alex / alex["T(3,5)"])))
out["T2_alexander"] = {k: str(v) for k, v in alex.items()}
out["T2_cyclotomic_check_T35_is_Phi15"] = bool(sp.expand(alex["T(3,5)"] - sp.cyclotomic_poly(15, t)) == 0)
trip = sp.expand(alex["T(2,4)"] * alex["T(2,6)"] * alex["T(2,8)"])
out["T2_gcd_T35_with_triplet_product"] = str(sp.gcd(sp.expand(alex["T(3,5)"]), trip))
out["T2_resultants"] = {k: int(sp.resultant(sp.expand(alex["T(3,5)"]), sp.expand(alex[k]), t))
                        for k in ("T(2,4)", "T(2,6)", "T(2,8)", "T(2,9)", "T(3,4)")}
# Bezout witness over ZZ:  u*Phi15 + v*Ptrip = N  (N nonzero integer)
s_, t_, g_ = sp.gcdex(sp.Poly(sp.expand(alex["T(3,5)"]), t, domain="QQ"),
                      sp.Poly(trip, t, domain="QQ"))
den = sp.ilcm(*[sp.fraction(c)[1] for c in (s_.all_coeffs() + t_.all_coeffs())])
u = sp.expand(s_.as_expr() * den)
v = sp.expand(t_.as_expr() * den)
N = sp.expand(u * alex["T(3,5)"] + v * trip)
out["T2_bezout_over_ZZ"] = {"u": str(u), "v": str(v), "N": str(N),
                            "Ptrip": str(trip)}


# ---------------------------------------------------------------- T3 ------
def pd_of_braid(n, word):
    """Planar diagram of a positive braid closure: list of crossings, each a
    tuple (in_left, in_right, out_left, out_right) of arc labels."""
    arcs = list(range(n))
    nxt = n
    X = []
    for g in word:
        assert g > 0
        i = g - 1
        a, b = arcs[i], arcs[i + 1]
        c, d = nxt, nxt + 1
        nxt += 2
        X.append((a, b, c, d))
        arcs[i], arcs[i + 1] = d, c  # a continues as c (pos i+1), b as d (pos i)
    # close: final arc at position j identified with initial arc j
    ident = {arcs[j]: j for j in range(n)}
    return X, ident


def kauffman_bracket_braid(n, word):
    """Bracket <L> with <O> = 1, computed by state sum.  At a crossing with
    incoming arcs (a, b) and outgoing (c, d) (strand a -> d crosses b -> c),
    the two smoothings join {a,b},{c,d} (horizontal) or {a,c},{b,d} (vertical:
    identity tangle).  Convention fixed by the trefoil calibration."""
    X, ident = pd_of_braid(n, word)
    m = len(word)
    total = 0
    d_ = -A ** 2 - A ** -2

    def find(par, x):
        while par[x] != x:
            par[x] = par[par[x]]
            x = par[x]
        return x

    narcs = n + 2 * m
    for state in itertools.product((0, 1), repeat=m):
        par = list(range(narcs))

        def union(x, y):
            rx, ry = find(par, x), find(par, y)
            if rx != ry:
                par[rx] = ry

        for k, v in ident.items():
            union(k, v)
        na = 0
        for (a, b, c, dd), s in zip(X, state):
            if s == 0:  # A-smoothing: vertical (identity)  -- calibrated
                union(a, dd); union(b, c); na += 1
            else:       # B-smoothing: horizontal (cup-cap)
                union(a, b); union(c, dd)
        loops = len({find(par, x) for x in range(narcs)})
        total += A ** (na - (m - na)) * d_ ** (loops - 1)
    return sp.expand(total)


def jones_positive_braid(n, word, sign=1):
    br = kauffman_bracket_braid(n, word)
    w = len(word)
    V = sp.expand((-A ** 3) ** (-w) * br)
    # substitute A = t^(-1/4) (sign=1) or t^(1/4) (mirror); report in s = t^(1/2)
    s = sp.symbols("s")
    Vt = sp.expand(V.subs(A, s ** (-sign * sp.Rational(1, 2))))
    return Vt, s


V_tref, s = jones_positive_braid(2, [1, 1, 1])
target = s ** 2 + s ** 6 - s ** 8  # t + t^3 - t^4 with t = s^2
sign = 1
if sp.expand(V_tref - target) != 0:
    V_tref, s = jones_positive_braid(2, [1, 1, 1], sign=-1)
    sign = -1
out["T3_trefoil_calibration_ok"] = bool(sp.expand(V_tref - target) == 0)
out["T3_convention_sign"] = sign

jones = {}
for name, (n, word) in {"T(3,5)": (3, w_t35), "T(2,4)": (2, [1] * 4), "T(2,6)": (2, [1] * 6),
                        "T(2,8)": (2, [1] * 8), "T(2,9)": (2, [1] * 9),
                        "Hopf=closure(s0 s1 s0)": (3, [1, 2, 1])}.items():
    V, _ = jones_positive_braid(n, word, sign)
    jones[name] = V
out["T3_jones_in_s=t^(1/2)"] = {k: str(sp.factor(v)) for k, v in jones.items()}
# Jones-formula cross-check for the torus knot T(3,5): t^4 (1 - t^4 - t^6 + t^8)/(1 - t^2)
tt = s ** 2
formula = sp.cancel(tt ** 4 * (1 - tt ** 4 - tt ** 6 + tt ** 8) / (1 - tt ** 2))
out["T3_T35_matches_jones_formula"] = bool(sp.expand(formula - jones["T(3,5)"]) == 0)


def strip_monomial(e):
    e = sp.factor(e)
    P = sp.Poly(sp.expand(e * s ** 200), s)
    # remove powers of s
    k = min(m[0] for m in P.monoms())
    return sp.expand(P.as_expr() / s ** k)


gcds = {}
for k in ("T(2,4)", "T(2,6)", "T(2,8)"):
    g = sp.gcd(strip_monomial(jones["T(3,5)"]), strip_monomial(jones[k]))
    gcds[k] = str(g)
out["T3_gcd_jones_T35_with"] = gcds


# ---------------------------------------------------------------- T4 ------
def companion(poly):
    P = sp.Poly(poly, t)
    c = P.all_coeffs()  # monic
    deg = P.degree()
    C = sp.zeros(deg)
    for i in range(1, deg):
        C[i, i - 1] = 1
    for i in range(deg):
        C[i, deg - 1] = -c[deg - i]
    return C


h = companion(sp.cyclotomic_poly(15, t))
order = next(k for k in range(1, 100) if h ** k == sp.eye(8))
out["T4_T35_monodromy_rank"] = 8
out["T4_T35_monodromy_order"] = order
out["T4_charpoly_h^3"] = str(sp.factor((h ** 3).charpoly(t).as_expr()))
out["T4_charpoly_h^5"] = str(sp.factor((h ** 5).charpoly(t).as_expr()))
out["T4_trace_h^3"] = int((h ** 3).trace())
out["T4_trace_h^5"] = int((h ** 5).trace())
mono_trip = {f"T(2,{2*k})": str(sp.factor(sp.cancel((t ** (2 * k) - 1) / (t + 1)))) for k in (2, 3, 4)}
out["T4_triplet_monodromy_charpolys"] = mono_trip
out["T4_common_eigenvalues"] = {k: str(sp.gcd(sp.cyclotomic_poly(15, t), sp.cancel((t ** (2 * kk) - 1) / (t + 1))))
                                for kk, k in zip((2, 3, 4), mono_trip)}


# ---------------------------------------------------------------- T5 ------
def perm_matrix(perm, n=5):
    M = sp.zeros(n)
    for i, j in enumerate(perm):
        M[j, i] = 1
    return M


def std_charpoly(perm):
    full = perm_matrix(perm).charpoly(t).as_expr()
    return sp.factor(sp.cancel(full / (t - 1)))


three = (1, 2, 0, 3, 4)
five = (1, 2, 3, 4, 0)
out["T5_H1Bring_charpoly_3cycle"] = str(sp.factor(std_charpoly(three) ** 2))
out["T5_H1Bring_charpoly_5cycle"] = str(sp.factor(std_charpoly(five) ** 2))
out["T5_h^5_vs_3cycle_equal"] = bool(sp.expand((h ** 5).charpoly(t).as_expr() - std_charpoly(three) ** 2) == 0)
out["T5_h^3_vs_5cycle_equal"] = bool(sp.expand((h ** 3).charpoly(t).as_expr() - std_charpoly(five) ** 2) == 0)
# all element orders and std-character values in S5
orders = sorted({int(sp.combinatorics.Permutation(list(p)).order())
                 for p in itertools.permutations(range(5))})
out["T5_S5_element_orders"] = orders
chis = sorted({int(perm_matrix(p).trace()) - 1 for p in itertools.permutations(range(5))})
out["T5_std_character_values"] = chis
# T(2,9): Phi6*Phi18, order 18; h^9 acts as -I on H1 (rank 8): trace -8
h29 = companion(sp.expand(alex["T(2,9)"]))
o29 = next(k for k in range(1, 100) if h29 ** k == sp.eye(8))
out["T5_T29_monodromy_order"] = o29
out["T5_T29_h^9_is_minus_identity"] = bool(h29 ** 9 == -sp.eye(8))
out["T5_minus_identity_needs_std_char"] = "-4 (on 2*std) : not among S5 std (or std(x)sgn) character values"
# Riemann-Hurwitz / Lefschetz consistency for S5 on Bring (genus 4)
out["T5_lefschetz_fixed_points"] = {
    "3-cycle": 2 - 2 * 1, "5-cycle": 2 - 2 * (-1),
    "h^5 on y^3=x^5-1": 2 - int((h ** 5).trace()), "h^3 on y^3=x^5-1": 2 - int((h ** 3).trace())}


# ---------------------------------------------------------------- T6 ------
def mu(p, q):
    return (p - 1) * (q - 1)


out["T6_milnor_numbers"] = {"T(2,2)=A1": mu(2, 2), "T(2,4)=A3": mu(2, 4), "T(2,6)=A5": mu(2, 6),
                            "T(2,8)=A7": mu(2, 8), "T(2,9)=A8": mu(2, 9), "T(3,4)=E6": mu(3, 4),
                            "T(3,5)=E8": mu(3, 5)}
# E8 Dynkin diagram (Bourbaki): chain 1-3-4-5-6-7-8 with 2 attached to 4
E8_edges = {(1, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 8), (2, 4)}


def has_path_subgraph(edges, nodes, k):
    adj = {v: set() for v in nodes}
    for a, b in edges:
        adj[a].add(b); adj[b].add(a)
    best = 0

    def dfs(v, seen):
        nonlocal best
        best = max(best, len(seen))
        for w in adj[v]:
            if w not in seen:
                dfs(w, seen | {w})
    for v in nodes:
        dfs(v, {v})
    return best >= k


out["T6_A_k_in_E8_dynkin"] = {f"A{k}": has_path_subgraph(E8_edges, range(1, 9), k) for k in (3, 5, 7, 8)}
out["T6_A_k_in_A8_dynkin"] = {f"A{k}": k <= 8 for k in (3, 5, 7)}

path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "n12_t35_triplet_relation.witness.json")
import sys as _sys_prov; _sys_prov.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))); import _path_bridge  # noqa: E402,F401  computations/ + cluster dirs (witness_base is in substrate/)
from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
with open(path, "w") as f:
    _WB_prov.stamp_staleness_metadata(out, script_path=__file__, engine=out.get("engine") or "python", q0_anchor=False, q0_anchor_reason="exact sympy arithmetic in t and A; no q0 is read")
    json.dump(out, f, indent=2, default=str)
print(json.dumps(out, indent=2, default=str))
