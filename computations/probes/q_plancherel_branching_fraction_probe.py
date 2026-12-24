#!/usr/bin/env python3
"""Branching fractions H_k(q) -> H_3(q) under two weight families; exact arithmetic only.

Bean qou-alds. SkewSYT.ConvergenceBound (HeckeTemperleyLieb/SkewSYT.lean §11) asserts
|f_k - f_inf| <= C_q/(k-3) with C_q ~ 0.088 sized against a numerical error (a FITTED
INPUT, owner ruling 2026-12-04; this probe does not use it).  Here

    f_mu^(k) = sum_{lam |- k} w_k(lam) m_mu^lam / sum_nu sum_lam w_k(lam) m_nu^lam,
    m_mu^lam = number of skew SYT of shape lam/mu (paths mu -> lam in the Young graph).

(K) Kerov q-Plancherel path weight w_k(lam) = D_lam(Q)/{k!}_Q, D the generic degree
    (Feray-Meliot 2012, Def-Prop 2.1; Q is the Hecke parameter of (T-Q)(T+1)=0, Q = q^2 here).
    Check 1 (symbolic, sympy polynomials): coherence {k+1}_Q D_nu = sum_{Lam covers nu} D_Lam, k = 3..8.
    Check 2 (exact rationals at Q = 2, 3, 5/4): f^(k) = D_mu / sum D_nu for k = 3..9.
(S) the SkewSYT docstring weight d_q(lam)^2/[k]_q! (symmetric q-integers): f^(k) at q = 2, k = 3..9,
    exact rationals; it varies with k.
No floats.  Lean: HeckeTemperleyLieb/CoherentBranchingFraction.lean.
"""
from __future__ import annotations
import json, sys
from fractions import Fraction
from functools import lru_cache
from pathlib import Path
import sympy as sp


def parts(n, m=None):
    m = n if m is None else m
    if n == 0:
        yield (); return
    for k in range(min(n, m), 0, -1):
        for r in parts(n - k, k):
            yield (k,) + r


def hooks(lam):
    conj = [sum(1 for x in lam if x > j) for j in range(lam[0])] if lam else []
    return [lam[i] - j + conj[j] - i - 1 for i in range(len(lam)) for j in range(lam[i])]


def covers(lam):
    out = []
    for i in range(len(lam)):
        if i == len(lam) - 1 or lam[i] > lam[i + 1]:
            nl = list(lam); nl[i] -= 1
            out.append(tuple(x for x in nl if x))
    return out


@lru_cache(None)
def paths(lam, mu):
    if lam == mu: return 1
    if sum(lam) <= sum(mu): return 0
    return sum(paths(nu, mu) for nu in covers(lam))


def brace(Q, n): return sum(Q ** i for i in range(n))
def fact(f, n):
    r = 1
    for i in range(1, n + 1): r = r * f(i)
    return r


def D(Q, lam):
    n = sum(lam); b = sum(i * x for i, x in enumerate(lam))
    den = 1
    for h in hooks(lam): den = den * brace(Q, h)
    return Q ** b * fact(lambda i: brace(Q, i), n) / den


def symint(q, n): return sum(q ** (n - 1 - 2 * i) for i in range(n))
def dq(q, lam):
    den = 1
    for h in hooks(lam): den = den * symint(q, h)
    return fact(lambda i: symint(q, i), sum(lam)) / den


def fractions(k, wt):
    mus = list(parts(3))
    N = {mu: sum(wt(lam) * paths(lam, mu) for lam in parts(k)) for mu in mus}
    tot = sum(N.values())
    return {mu: N[mu] / tot for mu in mus}


def main():
    Qs = sp.symbols("Q")
    res = {"coherence_symbolic": {}, "kerov_constant": {}, "skewsyt_weight_q2": {}}
    for k in range(3, 9):
        res["coherence_symbolic"][k] = all(
            sp.expand(sp.cancel(brace(Qs, k + 1) * D(Qs, nu) - sum(D(Qs, L) for L in parts(k + 1) if nu in covers(L)))) == 0
            for nu in parts(k))
    for Q in (Fraction(2), Fraction(3), Fraction(5, 4)):
        base = {mu: D(Q, mu) / sum(D(Q, m) for m in parts(3)) for mu in parts(3)}
        res["kerov_constant"][str(Q)] = all(fractions(k, lambda l: D(Q, l) / fact(lambda i: brace(Q, i), sum(l))) == base
                                            for k in range(3, 10))
    q = Fraction(2)
    for k in range(3, 10):
        fk = fractions(k, lambda l: dq(q, l) ** 2 / fact(lambda i: symint(q, i), sum(l)))
        res["skewsyt_weight_q2"][k] = {str(m): str(v) for m, v in fk.items()}
    ok = all(res["coherence_symbolic"].values()) and all(res["kerov_constant"].values())
    vals = [res["skewsyt_weight_q2"][k]["(3,)"] for k in range(3, 10)]
    res["skewsyt_weight_varies_with_k"] = len(set(vals)) > 1
    print(json.dumps(res, indent=1))
    Path(__file__).with_name("q-plancherel-branching-fraction.result.json").write_text(json.dumps(res, indent=1) + "\n")
    return 0 if ok and res["skewsyt_weight_varies_with_k"] else 1


if __name__ == "__main__":
    sys.exit(main())
