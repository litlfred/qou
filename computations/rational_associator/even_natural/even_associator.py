#!/usr/bin/env python3
"""Exact even rational Drinfeld associator, degree by degree.

Solves, over Q, for a group-like Phi = exp(psi), psi a Lie series in X, Y with only
even-degree parts, satisfying modulo degree N+1:

  pentagon (Drinfeld form, in U(t_4)):
    Phi(t12, t23+t24) Phi(t13+t23, t34) = Phi(t23, t34) Phi(t12+t13, t24+t34) Phi(t12, t23)
  hexagon (repo HexagonAction.Hexagon with E = exp(X/2), in U(t_3)):
    exp((t13+t23)/2) = Phi(t13,t12) exp(t13/2) Phi(t23,t13) exp(t23/2) Phi(t12,t23)

Normal forms (exact, no analysis):
  U(t_3) = U(Free(b1=t13, b2=t23)) (x) Q[c],  c = t12+t13+t23 central, t12 = c - b1 - b2.
  U(t_4) = U(Free(a1=t14,a2=t24,a3=t34)) (x) U(t_3), t_3 acting on Free(a) by derivations
    t13: a1 -> [a1,a3], a3 -> [a3,a1];  t23: a2 -> [a2,a3], a3 -> [a3,a2];
    c:   a_i -> [a_i, a1+a2+a3].
Each degree n: the degree-n equations are affine-linear in psi_n (Lyndon basis); solve exactly.
"""
import sys, json, itertools
from fractions import Fraction as Fr
from functools import lru_cache

N = int(sys.argv[1]) if len(sys.argv) > 1 else 8
FREE_PARAMS = {}  # degree -> list of chosen values for free parameters (default 0)

# ---------- free algebra on X(0), Y(1) ----------
def lyndon(n, k=2):
    out = []
    w = [-1]
    while w:
        w[-1] += 1
        m = len(w)
        if m == n:
            out.append(tuple(w))
        while len(w) < n:
            w.append(w[len(w) - m])
        while w and w[-1] == k - 1:
            w.pop()
    return out

def fa_mul(p, q, maxdeg):
    r = {}
    for u, a in p.items():
        for v, b in q.items():
            if len(u) + len(v) > maxdeg: continue
            w = u + v
            r[w] = r.get(w, 0) + a * b
    return {w: c for w, c in r.items() if c != 0}

def fa_add(p, q, s=1):
    r = dict(p)
    for w, c in q.items():
        r[w] = r.get(w, 0) + s * c
    return {w: c for w, c in r.items() if c != 0}

@lru_cache(None)
def lyndon_bracket(w):
    """Standard bracketing of a Lyndon word, as a free-algebra polynomial (dict)."""
    if len(w) == 1:
        return {w: 1}
    # standard factorisation: w = u v with v the longest proper Lyndon suffix
    for i in range(1, len(w)):
        v = w[i:]
        if is_lyndon(v):
            u = w[:i]
            break
    U, V = lyndon_bracket(u), lyndon_bracket(v)
    return fa_add(fa_mul(U, V, 99), fa_mul(V, U, 99), -1)

def is_lyndon(w):
    return all(w < w[i:] for i in range(1, len(w)))

def fa_exp(psi, maxdeg):
    res = {(): Fr(1)}
    term = {(): Fr(1)}
    for k in range(1, maxdeg + 1):
        term = fa_mul(term, psi, maxdeg)
        term = {w: c / k for w, c in term.items()}
        if not term: break
        res = fa_add(res, term)
    return res

# ---------- U(t_3): key = (word in b1=0,b2=1, k) ----------
def t3_gen(name):
    # elements as dict key (word, k)
    if name == 't13': return {((0,), 0): Fr(1)}
    if name == 't23': return {((1,), 0): Fr(1)}
    if name == 'c': return {((), 1): Fr(1)}
    if name == 't12': return {((), 1): Fr(1), ((0,), 0): Fr(-1), ((1,), 0): Fr(-1)}
    raise KeyError

def t3_mul(p, q, maxdeg):
    r = {}
    for (u, k), a in p.items():
        for (v, l), b in q.items():
            d = len(u) + len(v) + k + l
            if d > maxdeg: continue
            key = (u + v, k + l)
            r[key] = r.get(key, 0) + a * b
    return {w: c for w, c in r.items() if c != 0}

def lin(*pairs):
    r = {}
    for c, p in pairs:
        for w, x in p.items():
            r[w] = r.get(w, 0) + c * x
    return {w: c for w, c in r.items() if c != 0}

# ---------- U(t_4): key = (uword in a1,a2,a3 = 0,1,2 ; vword in b1,b2 = 0,1 ; k) ----------
# derivation of t3-generators on single letters a_i, result as dict uword->coef
def D_letter(g, i):
    # g in {'b1','b2','c'}; returns derivation image of a_i as dict
    def br(x, y): return {(x, y): 1, (y, x): -1}
    if g == 'b1':  # t13
        if i == 0: return br(0, 2)
        if i == 2: return br(2, 0)
        return {}
    if g == 'b2':  # t23
        if i == 1: return br(1, 2)
        if i == 2: return br(2, 1)
        return {}
    if g == 'c':
        r = {}
        for j in range(3):
            if j != i:
                for w, c in br(i, j).items(): r[w] = r.get(w, 0) + c
        return r
    raise KeyError

@lru_cache(None)
def D_word(g, u):
    r = {}
    for pos, i in enumerate(u):
        for w, c in D_letter(g, i).items():
            nw = u[:pos] + w + u[pos + 1:]
            r[nw] = r.get(nw, 0) + c
    return tuple((w, c) for w, c in r.items() if c != 0)

def t4_lmul_gen(gen, P, maxdeg):
    """gen * P, gen one of 'a1','a2','a3','b1','b2','c'. P dict (u,v,k)->coef."""
    r = {}
    for (u, v, k), a in P.items():
        if len(u) + len(v) + k + 1 > maxdeg: continue
        if gen[0] == 'a':
            key = ((int(gen[1]) - 1,) + u, v, k)
            r[key] = r.get(key, 0) + a
        else:
            # g u v c^k = u (g v) c^k + D_g(u) v c^k
            if gen == 'c':
                key = (u, v, k + 1)
            else:
                key = (u, ((0,) if gen == 'b1' else (1,)) + v, k)
            r[key] = r.get(key, 0) + a
            for w, c in D_word(gen, u):
                key = (w, v, k)
                r[key] = r.get(key, 0) + a * c
    return {w: c for w, c in r.items() if c != 0}

# generators of t4 as linear combos of normal-form generators
T4 = {
    't14': {'a1': 1}, 't24': {'a2': 1}, 't34': {'a3': 1},
    't13': {'b1': 1}, 't23': {'b2': 1}, 't12': {'c': 1, 'b1': -1, 'b2': -1},
}

def t4_lmul_lin(L, P, maxdeg):
    r = {}
    for g, c in L.items():
        for w, x in t4_lmul_gen(g, P, maxdeg).items():
            r[w] = r.get(w, 0) + c * x
    return {w: c for w, c in r.items() if c != 0}

def comb(*names):
    r = {}
    for n in names:
        for g, c in T4[n].items(): r[g] = r.get(g, 0) + c
    return r

def t4_eval_times(phi, A, B, Q, maxdeg):
    """phi(A,B) * Q in U(t4), A,B linear combos of generators. trie over words, left mult."""
    # sum_w c_w w(A,B) Q ; w = x1 x2 ... xm ; compute S[suffix] = suffix(A,B) Q recursively
    memo = {(): Q}
    res = {}
    for w in sorted(phi, key=len):
        pass
    def get(w):
        if w in memo: return memo[w]
        nxt = get(w[1:])
        val = t4_lmul_lin(A if w[0] == 0 else B, nxt, maxdeg)
        memo[w] = val
        return val
    for w, c in phi.items():
        for key, x in get(w).items():
            res[key] = res.get(key, 0) + c * x
    return {w: c for w, c in res.items() if c != 0}

ONE4 = {((), (), 0): Fr(1)}

def pentagon_defect(phi, maxdeg):
    L = t4_eval_times(phi, comb('t12'), comb('t23', 't24'),
                      t4_eval_times(phi, comb('t13', 't23'), comb('t34'), ONE4, maxdeg), maxdeg)
    R = t4_eval_times(phi, comb('t23'), comb('t34'),
          t4_eval_times(phi, comb('t12', 't13'), comb('t24', 't34'),
            t4_eval_times(phi, comb('t12'), comb('t23'), ONE4, maxdeg), maxdeg), maxdeg)
    return lin((1, L), (-1, R))

def t3_eval(phi, A, B, maxdeg):
    memo = {(): {((), 0): Fr(1)}}
    def get(w):
        if w in memo: return memo[w]
        val = t3_mul(A if w[0] == 0 else B, get(w[1:]), maxdeg)
        memo[w] = val
        return val
    res = {}
    for w, c in phi.items():
        for key, x in get(w).items():
            res[key] = res.get(key, 0) + c * x
    return {w: c for w, c in res.items() if c != 0}

def t3_exp_half(A, maxdeg):
    res = {((), 0): Fr(1)}; term = {((), 0): Fr(1)}
    for k in range(1, maxdeg + 1):
        term = t3_mul(term, A, maxdeg)
        term = {w: c / (2 * k) for w, c in term.items()}
        res = lin((1, res), (1, term))
    return res

def hexagon_defect(phi, maxdeg):
    t12, t13, t23 = t3_gen('t12'), t3_gen('t13'), t3_gen('t23')
    lhs = t3_exp_half(lin((1, t13), (1, t23)), maxdeg)
    r = t3_eval(phi, t13, t12, maxdeg)
    for f in (t3_exp_half(t13, maxdeg), t3_eval(phi, t23, t13, maxdeg),
              t3_exp_half(t23, maxdeg), t3_eval(phi, t12, t23, maxdeg)):
        r = t3_mul(r, f, maxdeg)
    return lin((1, lhs), (-1, r))

def degpart4(P, n): return {w: c for w, c in P.items() if len(w[0]) + len(w[1]) + w[2] == n}
def degpart3(P, n): return {w: c for w, c in P.items() if len(w[0]) + w[1] == n}

# ---------- exact linear algebra ----------
def solve(rows, rhs, nvar):
    """rows: list of dict var->coef; solve rows x = rhs exactly. returns (particular, nullbasis) or None"""
    M = [[r.get(j, Fr(0)) for j in range(nvar)] + [b] for r, b in zip(rows, rhs)]
    piv = []; ri = 0
    for col in range(nvar):
        p = next((i for i in range(ri, len(M)) if M[i][col] != 0), None)
        if p is None: continue
        M[ri], M[p] = M[p], M[ri]
        pv = M[ri][col]; M[ri] = [x / pv for x in M[ri]]
        for i in range(len(M)):
            if i != ri and M[i][col] != 0:
                f = M[i][col]; M[i] = [a - f * b for a, b in zip(M[i], M[ri])]
        piv.append(col); ri += 1
    for i in range(ri, len(M)):
        if M[i][-1] != 0: return None
    free = [j for j in range(nvar) if j not in piv]
    part = [Fr(0)] * nvar
    for i, col in enumerate(piv): part[col] = M[i][-1]
    null = []
    for f in free:
        v = [Fr(0)] * nvar; v[f] = Fr(1)
        for i, col in enumerate(piv): v[col] = -M[i][f]
        null.append(v)
    return part, null

def main():
    psi = {}
    record = {}
    for n in range(1, N + 1):
        if n % 2 == 1:
            # even associator: check the odd-degree equations hold with psi_n = 0
            phi = fa_exp(psi, n)
            dp = degpart4(pentagon_defect(phi, n), n); dh = degpart3(hexagon_defect(phi, n), n)
            if n == 1:
                pass
            record[n] = {'odd_consistent': not dp and not dh}
            if dp or dh:
                print(f'degree {n}: even ansatz FAILS', len(dp), len(dh)); return
            print(f'degree {n}: odd degree, psi_{n}=0 consistent', flush=True)
            continue
        lw = lyndon(n)
        basis = [lyndon_bracket(w) for w in lw]
        phi0 = fa_exp(psi, n)
        P0 = degpart4(pentagon_defect(phi0, n), n)
        H0 = degpart3(hexagon_defect(phi0, n), n)
        # linear parts: degree-n of defect is linear in psi_n via +psi_n
        cols_P, cols_H = [], []
        for b in basis:
            def e4(A, B): return t4_eval_times(b, A, B, ONE4, n)
            cols_P.append(lin((1, e4(comb('t12'), comb('t23', 't24'))), (1, e4(comb('t13', 't23'), comb('t34'))),
                              (-1, e4(comb('t23'), comb('t34'))), (-1, e4(comb('t12', 't13'), comb('t24', 't34'))),
                              (-1, e4(comb('t12'), comb('t23')))))
            t12, t13, t23 = t3_gen('t12'), t3_gen('t13'), t3_gen('t23')
            cols_H.append(lin((-1, t3_eval(b, t13, t12, n)), (-1, t3_eval(b, t23, t13, n)), (-1, t3_eval(b, t12, t23, n))))
        rows, rhs = [], []
        for cols, base in ((cols_P, P0), (cols_H, H0)):
            keys = set(base)
            for c in cols: keys |= set(c)
            for k in keys:
                rows.append({j: c[k] for j, c in enumerate(cols) if k in c})
                rhs.append(-base.get(k, Fr(0)))
        sol = solve(rows, rhs, len(basis))
        if sol is None:
            print(f'degree {n}: NO SOLUTION'); return
        part, null = sol
        vals = FREE_PARAMS.get(n, [0] * len(null))
        x = list(part)
        for t, v in zip(vals, null):
            x = [a + Fr(t) * b for a, b in zip(x, v)]
        for j, b in enumerate(basis):
            if x[j]:
                for w, c in b.items(): psi[w] = psi.get(w, 0) + x[j] * c
        psi = {w: c for w, c in psi.items() if c != 0}
        record[n] = {
            'lyndon': [''.join('XY'[i] for i in w) for w in lw],
            'coeffs': [str(v) for v in x],
            'free_dim': len(null),
            'null': [[str(v) for v in nv] for nv in null],
            'equations': len(rows),
        }
        print(f'degree {n}: {len(lw)} Lyndon unknowns, {len(rows)} eqs, free dim {len(null)}', flush=True)
        for w, v in zip(record[n]['lyndon'], x):
            if v: print('   ', w, v)
    phi = fa_exp(psi, N)
    out = {
        'N': N,
        'psi_lyndon': record,
        'phi': {''.join('XY'[i] for i in w): str(c) for w, c in sorted(phi.items(), key=lambda t: (len(t[0]), t[0]))},
    }
    json.dump(out, open(sys.argv[2] if len(sys.argv) > 2 else f'even_associator_N{N}.json', 'w'), indent=1)

if __name__ == '__main__':
    main()
