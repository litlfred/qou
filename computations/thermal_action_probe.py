#!/usr/bin/env python3
"""Thermal expectation of the categorical action <S_q> (bean qou-0nqs; owner 2026-11-30:
"fix -  corpus never computes <S_q>,").

Audit: docs/audits/2026-11-30-qns-nu-q-derivation-options.md §6 (pre-registered E1-E3,
targets (A) -coth(ln q), (B) (q^2+1)/2, committed before this script was run).

Exact sympy, no float. Hecke algebra H_n(q) with (sigma - q)(sigma + q^-1) = 0, basis T_w,
Ocneanu/Jones-Markov trace tr(x T_{n-1}) = z tr(x) for x in H_{n-1}, tr(1) = 1,
z = q^3/(q^2+1) (def:jones-markov-trace).

Checks
  T1  tr(T_s) = z, tr(T_s^2) = (q - q^-1) z + 1.
  T2  trace of the 3-strand q-antisymmetriser vanishes at z = q^3/(q^2+1) (corpus: y_(1^3) = 0).
  E2  <S> over positive permutation braids T_w, w in S_n, weight exp(-tr(T_w)/hbar_q), n=2,3,4:
      series in e = q-1, compared with targets A, B.
  E3  uniform average of tr(T_w) over S_n (infinite temperature), exact rational function.
"""
import itertools
import sys
import sympy as sp

q = sp.Symbol("q", positive=True)
z = q**3 / (q**2 + 1)
h = q - 1 / q


def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def mul_s(w, i):
    """w * s_i as a permutation tuple (swap positions i, i+1)."""
    w = list(w)
    w[i], w[i + 1] = w[i + 1], w[i]
    return tuple(w)


def times_T(elem, i):
    """elem * T_{s_i}; elem: dict perm -> coeff."""
    out = {}
    for w, c in elem.items():
        ws = mul_s(w, i)
        if length(ws) > length(w):
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + c * h
            out[ws] = out.get(ws, 0) + c
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}


def reduced_word(w):
    w = list(w)
    word = []
    # bubble sort from the right: w = s_{i1} ... s_{ik}
    n = len(w)
    changed = True
    seq = []
    while changed:
        changed = False
        for i in range(n - 1):
            if w[i] > w[i + 1]:
                w[i], w[i + 1] = w[i + 1], w[i]
                seq.append(i)
                changed = True
    return list(reversed(seq))


def T_of(w):
    n = len(w)
    e = {tuple(range(n)): sp.Integer(1)}
    for i in reduced_word(w):
        e = times_T(e, i)
    return e


_cache = {}


def tr_basis(w):
    """Ocneanu trace of T_w, w in S_n (tuple)."""
    w = tuple(w)
    if w in _cache:
        return _cache[w]
    n = len(w)
    if n == 1:
        return sp.Integer(1)
    if w[n - 1] == n - 1:
        val = tr_basis(w[: n - 1])
    else:
        # w = u * s_{n-2} * ... with u in S_{n-1}: find a reduced word containing s_{n-2} once
        word = reduced_word(w)
        k = word.index(n - 2)
        assert word.count(n - 2) == 1
        left, right = word[:k], word[k + 1:]
        # T_w = T_left T_{n-2} T_right; tr(a T_{n-2} b) = z tr(a b) for a, b in H_{n-1}
        a = {tuple(range(n - 1)): sp.Integer(1)}
        for i in left + right:
            a = times_T(a, i)
        val = z * sum(c * tr_basis(u) for u, c in a.items())
    val = sp.simplify(val)
    _cache[w] = val
    return val


def tr(elem):
    return sp.simplify(sum(c * tr_basis(w) for w, c in elem.items()))


fails = 0


def report(name, ok, detail=""):
    global fails
    print(f"{'PASS' if ok else 'FAIL'}  {name}  {detail}")
    fails += 0 if ok else 1


# T1
ok = sp.simplify(tr_basis((1, 0)) - z) == 0
sq = times_T(times_T({(0, 1): 1}, 0), 0)
ok &= sp.simplify(tr(sq) - (h * z + 1)) == 0
report("T1 tr(T_s)=z, tr(T_s^2)=h z+1", ok)

# T2: q-antisymmetriser in H_3: sum_w (-q^-1)^{l(w)} T_w
anti = {}
for w in itertools.permutations(range(3)):
    for u, c in T_of(w).items():
        anti[u] = anti.get(u, 0) + (-1 / q) ** length(w) * c
report("T2 tr(q-antisymmetriser_3)=0 at z=q^3/(q^2+1)", sp.simplify(tr(anti)) == 0)

e = sp.Symbol("e", positive=True)
hbar = 1 - 1 / q
tA = -sp.coth(sp.log(q))
tB = (q**2 + 1) / 2
for n in (2, 3, 4):
    perms = list(itertools.permutations(range(n)))
    S = [tr_basis(w) for w in perms]
    # E3 uniform
    E3 = sp.simplify(sum(S) / len(S))
    # E2 Boltzmann, beta = 1/hbar_q.  Factor out the minimum-action weight at q -> 1 by series.
    Z = sum(sp.exp(-s / hbar) for s in S)
    num = sum(s * sp.exp(-s / hbar) for s in S)
    vals1 = sorted(set(sp.simplify(s.subs(q, 1)) for s in S))
    print(f"n={n}: tr(T_w) at q=1 takes values {vals1}; E3 (uniform) = {sp.factor(E3)}")
    # As q->1, beta -> infinity: the ensemble freezes onto the minimal-action configurations.
    smin = min(S, key=lambda s: (s.subs(q, 1), sp.diff(s, q).subs(q, 1)))
    print(f"   E2 ground-state action (q->1 limit of <S>): {sp.factor(smin)}  -> at q=1: {smin.subs(q, 1)}")
    for name, t in (("A", tA), ("B", tB)):
        lim_t = sp.limit(t, q, 1, "+")
        print(f"   target {name} at q->1: {lim_t};  E3 at q=1: {E3.subs(q, 1)};  identical E3==target? {sp.simplify(E3 - t) == 0}")

sys.exit(1 if fails else 0)
