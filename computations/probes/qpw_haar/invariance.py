"""Haar invariance on O_q(SU(2)) solved exactly: find all linear h on monomials of degree<=N with
(id (x) h) Delta(x) = h(x) 1 for all x of degree<=N. Exact Rationals at several rational q. No floats."""
import sys, itertools
import sympy as sp
Rat = sp.Rational
def make(q):
    qi = 1 / q
    rules = {('a','b'):[(q,'ba')], ('a','c'):[(q,'ca')], ('d','b'):[(qi,'bd')], ('d','c'):[(qi,'cd')],
             ('c','b'):[(1,'bc')], ('a','d'):[(1,''),(q,'bc')], ('d','a'):[(1,''),(qi,'bc')]}
    cache = {}
    def reduce(word):
        if word in cache: return cache[word]
        for i in range(len(word) - 1):
            r = rules.get((word[i], word[i+1]))
            if r:
                out = {}
                for c, rep in r:
                    for w, cc in reduce(word[:i] + rep + word[i+2:]).items():
                        out[w] = out.get(w, 0) + c * cc
                out = {w: sp.nsimplify(c) for w, c in out.items() if c != 0}
                cache[word] = out; return out
        cache[word] = {word: 1}; return cache[word]
    def mul(X, Y):  # X,Y: dict word->coef
        out = {}
        for w1, c1 in X.items():
            for w2, c2 in Y.items():
                for w, c in reduce(w1 + w2).items():
                    out[w] = out.get(w, 0) + c1 * c2 * c
        return {w: c for w, c in out.items() if c != 0}
    def mul2(X, Y):  # tensor: dict (w1,w2)->coef
        out = {}
        for (a1, a2), c1 in X.items():
            for (b1, b2), c2 in Y.items():
                P = reduce(a1 + b1); Q = reduce(a2 + b2)
                for w1, d1 in P.items():
                    for w2, d2 in Q.items():
                        out[(w1, w2)] = out.get((w1, w2), 0) + c1 * c2 * d1 * d2
        return {k: v for k, v in out.items() if v != 0}
    D = {'a': {('a','a'):1, ('b','c'):1}, 'b': {('a','b'):1, ('b','d'):1},
         'c': {('c','a'):1, ('d','c'):1}, 'd': {('c','b'):1, ('d','d'):1}}
    def delta(word):
        X = {('',''): 1}
        for ch in word: X = mul2(X, D[ch])
        return X
    return reduce, mul, delta

def normal_monomials(N):
    out = []
    for n in range(N + 1):
        for w in itertools.product('bcad', repeat=n):
            w = ''.join(w)
            if w.count('a') and w.count('d'): continue
            if sorted(w, key=lambda ch: 'bcad'.index(ch)) == list(w):
                out.append(w)
    return out

def solve(qv, N):
    q = Rat(qv); reduce, mul, delta = make(q)
    mons = normal_monomials(N); idx = {m: i for i, m in enumerate(mons)}
    rows = []
    for x in mons:
        D2 = delta(x); byleft = {}
        for (w1, w2), c in D2.items():
            if w2 not in idx: raise SystemExit("degree escaped " + w2)
            byleft.setdefault(w1, {}); byleft[w1][w2] = byleft[w1].get(w2, 0) + c
        for w1, terms in byleft.items():
            row = [0] * len(mons)
            for w2, c in terms.items(): row[idx[w2]] += c
            if w1 == '': row[idx[x]] -= 1
            rows.append(row)
    M = sp.Matrix(rows); ns = M.nullspace()
    return q, mons, idx, ns

if __name__ == "__main__":
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    for qv in ["2", "3/2", "5/3"]:
        q, mons, idx, ns = solve(qv, N)
        print(f"q={qv} N={N} monomials={len(mons)} invariant-functional space dim={len(ns)}")
        if len(ns) == 1:
            v = ns[0]; v = v / v[idx['']]
            reduce, mul, delta = make(q)
            # S(a)=d, S(b)=-b/q, S(c)=-q c, S(d)=a ; weights h(u_ii S(u_ii))
            def h(X): return sum(c * v[idx[w]] for w, c in X.items())
            ha = h(reduce('ad')); hd = h(reduce('da')); hb = h(reduce('bc')) * (-1 / q); hc = h(reduce('cb')) * (-q)
            print("  h(a S(a))=", ha, " h(d S(d))=", hd, " h(b S(b))=", hb, " h(c S(c))=", hc)
            print("  expected 1/[2]=", 1 / (q + 1 / q), " ratio ha/hd=", sp.nsimplify(ha / hd), " q^2=", q**2)
            print("  h(a S(a)) + h(b S(c)) = eps(u_11) h(1) =", ha + (-q) * h(reduce('bc')), "(expect 1)")
