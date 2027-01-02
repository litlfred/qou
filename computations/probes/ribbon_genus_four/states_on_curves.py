"""The 20 curves and the 30 next ones as states with letters. Exact integers."""
import os, sys
from itertools import combinations
from collections import Counter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from charge_on_loops import z, lab, L, ch, I, Gi, n
comp, e, rp = z.comp, z.e, z.rp
# orientation in which every arrow a->b has the difference value + (e_a - e_b): s(a,b) = (-1)^(a+b) sign(b-a)
sg = lambda a, b: (-1)**(a+b)*(1 if a < b else -1)
F = [[sg(*lab[i])*v for v in z.F[i]] for i in range(n)]
J = [[z.pair(F[i], F[j]) for j in range(n)] for i in range(n)]
assert all(J[i][j] == int(lab[i][0] == lab[j][1])-int(lab[i][1] == lab[j][0]) for i in range(n) for j in range(n))
cF = [F[i] for i in ch]
GG = [[z.pair(a, b) for b in cF] for a in cF]
so = [sg(*lab[i]) for i in ch]
Gin = [[so[i]*Gi[i][j]*so[j] for j in range(8)] for i in range(8)]
def coef(x):
    v = [z.pair(x, c) for c in cF]
    return [int(sum(v[b]*Gin[b][a] for b in range(8))) for a in range(8)]
def val(x):
    """5 times the sum value, and the difference value, of a loop"""
    c = coef(x); D, T = [0]*5, [0]*5
    for k, i in zip(c, ch):
        a, b = lab[i]
        for t in range(5):
            D[t] += k*(int(t == a)-int(t == b)); T[t] += k*(5*(int(t == a)+int(t == b))-2)
    return T, D
def act(f, x):
    y = [0]*120
    for g, i in z.darts.items(): y[z.darts[f(g)]] = x[i]
    return y
if __name__ == "__main__":
    print("all 20: difference e_a - e_b, sum e_a + e_b - 2/5:", all(val(F[i]) == ([5*(t in lab[i])-2 for t in range(5)],
          [int(t == lab[i][0])-int(t == lab[i][1]) for t in range(5)]) for i in range(n)))
    same = lambda x, y: [z.pair(x, c) for c in cF] == [z.pair(y, c) for c in cF]
    neg = lambda x: [-a for a in x]
    r = Counter()
    for k, s in enumerate(z.S5):
        par = 1 if sum(s[a] > s[b] for a, b in combinations(range(5), 2)) % 2 == 0 else -1
        for i in range(n):
            y = act(lambda g: comp(s, g), F[i]); t = F[L[(s[lab[i][0]], s[lab[i][1]])]]
            r[(par, 1 if same(y, t) else -1 if same(y, neg(t)) else None)] += 1
    print("symmetry of the letters (parity, sign of the image):", dict(r))
    for u in z.us:
        ui = z.inv(u); r = Counter()
        for i in range(n):
            y = act(lambda g: comp(g, ui), F[i]); t = F[L[lab[i][::-1]]]
            r[1 if same(y, t) else -1 if same(y, neg(t)) else None] += 1
        print("mirror image sends a->b to (sign) b->a:", dict(r))
    # charges times 3, letters V = (3, 0), W = -1
    w = [3, 0, -1, -1, -1]
    print("sum charges x 3:", sorted(Counter((w[a]+w[b]) for a, b in lab.values() ) .items()) if isinstance(lab, dict) else sorted(Counter(w[a]+w[b] for a, b in lab).items()))
    # the 30 curves of the next length
    seen = {}
    for word in ((1, 2, 2, 1, 2, 2), (2, 2, 3, 2, 2, 3)):
        for g in z.S5:
            x, h = [0]*120, g
            for k in word:
                x[z.darts[h]] += 1; x[z.darts[comp(h, e)]] -= 1; h = comp(comp(h, e), rp[k])
            T, D = val(x)
            if (D, T) != ([0]*5, [0]*5):
                m = max((tuple(T), tuple(D)), (tuple(-a for a in T), tuple(-a for a in D))); seen[m] = 1
    print("next length:", len(seen), "values; 5 x sum:", sorted(Counter(k[0] for k in seen).items()))
    print("   differences:", sorted({tuple(sorted(k[1])) for k in seen}))
    so9 = [F[ch[i]] for i in (0, 2, 4, 6)]
    c9 = [sum(z.F[ch[i]][j] for i in (0, 2, 4, 6)) for j in range(120)]; print("ninth curve: 5 x sum, difference:", val(c9))
    # shared letters against meetings
    t = Counter((len(set(lab[i]) & set(lab[j])), abs(J[i][j])) for i, j in combinations(range(n), 2)); print("(shared letters, meet):", dict(t))
    print("signs along the chain:", [J[ch[i]][ch[i+1]] for i in range(7)])
    # Borromean word of two neighbouring twists on homology: does it send arrows to arrows?
    tw = lambda c, k: (lambda x: [a+k*z.pair(c, x)*b for a, b in zip(x, c)])
    for tr in ((1, 2, 3), (4, 5, 6)):
        for p, r_ in ((0, 1), (1, 2)):
            A, B = tw(F[ch[tr[p]]], 1), tw(F[ch[tr[r_]]], -1)
            for name, m in (("word", 1), ("word^3", 3)):
                k = 0
                for i in range(n):
                    x = F[i]
                    for _ in range(m): x = A(B(x))
                    k += any(same(x, F[j]) or same(x, neg(F[j])) for j in range(n))
                print("triple", [lab[ch[a]] for a in tr], "curves", p, r_, name, ": arrows sent to arrows:", k)
