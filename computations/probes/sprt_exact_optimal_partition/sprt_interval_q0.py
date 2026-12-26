#!/usr/bin/env python3
"""Stage 2 of PREREG.md: the A = 3 certificate as rational functions of q, on an
interval that contains q₀ (bean qou-sprt).

Stage 1 (sprt_exact_optimal_partition.py) found, at q = 11099/10000 and 111/100,
the same strictly complementary pair for T and for ³He:
  binding row j = σ₁⊗σ₁⊗σ₁, dual y = λ e_j with λ = min_i t_i / G_{j i};
  primal vertex x = (u_j / G_{j k}) e_k at k = σ₁⊗σ₁⊗σ₁ (one point of the face).
The optimal partition is B = {σ₁, L₊, L₋}^{⊗3}, because t_i / G_{j i} factorises
and each factor ties exactly: z/(1 + h z) for σ₁, L₊ and L₋ (identity in ℚ(q)).

Here every sign condition is a rational function of q and is checked on
I = [11099/10000, 111/100] ∋ q₀ = 1.1099785… exactly: no root of the numerator or
denominator in I (sympy count_roots, exact), and the sign at one rational point.
Conditions, for each nucleus:
  (D) λ G_{j i} < t_i on N and = t_i on B          (dual feasible, strict on N)
  (P) G_{j' k} u_j / G_{j k} ≥ u_{j'} for all rows j'  (primal feasible)
A vertex is enough for (P): with (D) strict on N it fixes the column partition
only together with an x > 0 on all of B, which stage 1 exhibits at the endpoints;
on I the face {x ≥ 0, x_N = 0, (Gx)_j = u_j} keeps an interior point because the
27 columns of B are proportional on row j and (P) holds at every vertex x^{(k)},
k ∈ B (checked for all 27 here), so their average is feasible with x_B > 0.
Strictness on the slack rows S is checked at that average.
"""
from __future__ import annotations

import sys
from itertools import product

import sympy as sp

q = sp.symbols("q", positive=True)
LO, HI = sp.Rational(11099, 10000), sp.Rational(111, 100)
NF_BASIS = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
NF_NAMES = ["γ", "σ₀", "σ₁", "L₊", "L₋", "e⁻"]
S1, LP, LM = 2, 3, 4


def reduce_nf(terms, h):
    changed = True
    while changed:
        changed = False
        new = {}
        for w, c in terms.items():
            done = False
            for p in range(len(w) - 1):
                if w[p] == w[p + 1]:
                    i, pre, suf = w[p], w[:p], w[p + 2:]
                    new[pre + (i,) + suf] = new.get(pre + (i,) + suf, 0) + c * h
                    new[pre + suf] = new.get(pre + suf, 0) + c
                    done = changed = True
                    break
            if done:
                continue
            for p in range(len(w) - 2):
                a, b, cc = w[p], w[p + 1], w[p + 2]
                if a == cc and abs(a - b) == 1 and (b, a, b) < (a, b, a):
                    nw = w[:p] + (b, a, b) + w[p + 3:]
                    new[nw] = new.get(nw, 0) + c
                    done = changed = True
                    break
            if not done:
                new[w] = new.get(w, 0) + c
        terms = {w: sp.cancel(c) for w, c in new.items() if sp.cancel(c) != 0}
    return terms


h = q - 1 / q
z = q ** 3 / (q ** 2 + 1)
tr = [sp.Integer(1), z, z, z * z, z * z, h * z * z + z]
G3 = [[sp.cancel(sum(reduce_nf({NF_BASIS[i] + NF_BASIS[j]: sp.Integer(1)}, h).get(b, 0) * tr[k]
                     for k, b in enumerate(NF_BASIS))) for j in range(6)] for i in range(6)]


def hm(nf, c, d, gen):
    r = [sp.Integer(0)] * 6
    if gen == 0:
        tab = [(0, [(1, c), (0, d)]), (1, [(1, c * h), (0, c), (1, d)]), (2, [(3, c), (2, d)]),
               (3, [(3, c * h), (2, c), (3, d)]), (4, [(5, c), (4, d)]), (5, [(5, c * h), (4, c), (5, d)])]
    else:
        tab = [(0, [(2, c), (0, d)]), (1, [(4, c), (1, d)]), (2, [(2, c * h), (0, c), (2, d)]),
               (3, [(5, c), (3, d)]), (4, [(4, c * h), (1, c), (4, d)]), (5, [(5, c * h), (3, c), (5, d)])]
    for si, tg in tab:
        for ti, co in tg:
            r[ti] += nf[si] * co
    return [sp.cancel(v) for v in r]


def nucleon(kind):
    nf = [sp.Integer(1)] + [sp.Integer(0)] * 5
    for _ in range(3):
        nf = hm(nf, 1, 0, 0); nf = hm(nf, 1, -h, 1)
    if kind == "p":
        nf = hm(nf, 1, 0, 0); nf = hm(nf, 1, -h / 2, 0); nf = hm(nf, 1, -h / 2, 1)
    else:
        nf = hm(nf, 1, -h / 2, 0); nf = hm(nf, 1, -h / 2, 0); nf = hm(nf, 1, -h, 1)
    return hm(hm(nf, 1, 0, 0), 1, 0, 0)


def sign_on_I(expr, strict=True):
    """+1 / -1 / 0 if expr has constant sign (or is ≡ 0) on I, else None."""
    e = sp.cancel(sp.together(expr))
    if e == 0:
        return 0
    num, den = sp.fraction(e)
    for p in (num, den):
        P = sp.Poly(sp.expand(p), q)
        if P.degree() > 0 and P.count_roots(LO, HI) > 0:
            return None
    v = e.subs(q, (LO + HI) / 2)
    return 1 if v > 0 else -1


def main() -> int:
    ok = True
    # the per-factor tie, in Q(q)
    ratios = [sp.cancel(tr[i] / G3[S1][i]) for i in range(6)]
    tie = sp.cancel(ratios[S1] - ratios[LP]) == 0 and sp.cancel(ratios[S1] - ratios[LM]) == 0
    print(f"tie  t_i/G[σ₁,i] equal for σ₁, L₊, L₋ in ℚ(q): {tie};  value {sp.factor(ratios[S1])}")
    ok &= tie
    r = ratios[S1]
    others = [i for i in range(6) if i not in (S1, LP, LM)]
    strict = (all(sign_on_I(ratios[i] - r) == 1 for i in others)
              and all(sign_on_I(tr[i]) == 1 and sign_on_I(G3[S1][i]) == 1 for i in range(6)))
    # every factor ratio is positive and ≥ r, with equality exactly on {σ₁, L₊, L₋}, so
    # t_i / G_{j i} = Π_m ratio(i_m) ≥ r³ with equality iff i ∈ B: (D) holds, strict on N
    print(f"(D)  t_i, G[σ₁,i] > 0 on I for all i, and t_i/G[σ₁,i] > z/(1+hz) on I for γ, σ₀, e⁻: {strict}")
    ok &= strict
    nuc = {k: nucleon(k) for k in "pn"}
    w = {k: [sp.cancel(sum(G3[l][m] * nuc[k][m] for m in range(6))) for l in range(6)] for k in "pn"}
    Bset = [c for c in product((S1, LP, LM), repeat=3)]
    for name, seq in (("T", "pnn"), ("He3", "ppn")):
        a = [w[s] for s in seq]                           # u_{j'} = Π_m a_m[j'_m]
        uj = a[0][S1] * a[1][S1] * a[2][S1]
        good = True
        # primal: at each vertex x^{(k)} = (u_j/G_jk) e_k,  (G x)_{j'} = u_j Π_m G3[j'_m][k_m]/G3[S1][k_m]
        avg = {}
        for k in Bset:
            scale = sp.Integer(1)
            for km in k:
                scale *= 1 / G3[S1][km]
            for jp in product(range(6), repeat=3):
                gx = uj * scale * G3[jp[0]][k[0]] * G3[jp[1]][k[1]] * G3[jp[2]][k[2]]
                avg[jp] = avg.get(jp, 0) + gx / 27
        slack_ok, tight = True, 0
        for jp in product(range(6), repeat=3):
            ujp = a[0][jp[0]] * a[1][jp[1]] * a[2][jp[2]]
            s = sign_on_I(avg[jp] - ujp)
            if jp == (S1, S1, S1):
                tight += (s == 0)
            elif s != 1:
                slack_ok = False
                print(f"   {name}: row {'⊗'.join(NF_NAMES[x] for x in jp)} not strictly slack on I (sign {s})")
        pos = sign_on_I(uj) == 1 and all(sign_on_I(G3[S1][km]) == 1 for km in (S1, LP, LM))
        good = slack_ok and tight == 1 and pos
        val = sp.factor(uj * r ** 3)
        print(f"{name}: binding row σ₁⊗σ₁⊗σ₁ tight, all 215 other rows strictly slack on I, x_B > 0: {good}")
        print(f"     value = u_j · (z/(1+hz))³,  u_j = {' · '.join('a_' + s for s in seq)}  (a_x = (G₃·NF_x)_σ₁)")
        ok &= good
    ap, an = w["p"][S1], w["n"][S1]
    ratio = sp.factor(ap / an)
    print(f"value(³He)/value(T) = a_p/a_n = {ratio}  ≈ {float(ratio.subs(q, sp.Rational(11099785827513808, 10**16))):.12f} at q₀")
    print("VERDICT on I:", "same optimal partition {σ₁,L₊,L₋}^⊗3 for T and ³He; values differ by a_p/a_n" if ok else "UNDECIDED")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
