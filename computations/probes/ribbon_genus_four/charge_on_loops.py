"""Is the charge of an arrow a linear function on the loops of the surface? Exact integers.
chi is fixed by its values on a chain of eight V-W curves (a basis of homology); try all signs."""
import os, sys
from itertools import product
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from networks import I, lab, n, z
lab = [lab[i] for i in range(n)]
L = {a: i for i, a in enumerate(lab)}
ch = [L[a] for a in [(0, 2), (2, 1), (1, 3), (4, 1), (0, 4), (2, 0), (0, 3), (3, 1)]]
G = [[Fr(I[a][b]) for b in ch] for a in ch]
def inv(M):
    m = len(M); A = [r[:]+[Fr(int(i == j)) for j in range(m)] for i, r in enumerate(M)]
    for c in range(m):
        p = next(r for r in range(c, m) if A[r][c]); A[c], A[p] = A[p], A[c]
        A[c] = [x/A[c][c] for x in A[c]]
        for r in range(m):
            if r != c and A[r][c]: f = A[r][c]; A[r] = [x-f*y for x, y in zip(A[r], A[c])]
    return [r[m:] for r in A]
Gi = inv(G)
co = [[sum(I[x][ch[b]]*Gi[b][a] for b in range(8)) for a in range(8)] for x in range(n)]   # curve x in the basis
assert all(c.denominator == 1 for r in co for c in r)
def test(name, q):
    c = [q[a]-q[b] for a, b in lab]; best = 0; ok = 0; sol = []
    for s in product((1, -1), repeat=8):
        v = [sum(co[x][a]*s[a]*c[ch[a]] for a in range(8)) for x in range(n)]
        k = sum(abs(v[x]) == abs(c[x]) for x in range(n)); best = max(best, k); ok += k == n
        if k == n and v not in sol: sol.append(v)
    print(name, "| linear functions with the right size on all 20 curves:", ok, "| different:", len(sol), "| most curves right at once:", best)
    return sol
if __name__ == "__main__":
    test("equal charge, V 3, W -2", [3, 3, -2, -2, -2])
    test("electric charge times 3, V (3,0)", [3, 0, -1, -1, -1])
    test("electric charge times 3, V (0,3)", [0, 3, -1, -1, -1])
    test("charge +1 on V, 0 on W", [1, 1, 0, 0, 0])
    test("five independent charges 0, 1, 3, 7, 12", [0, 1, 3, 7, 12])
    # the same with values in letters: is there a linear map with  arrow a->b |-> +-(e_a - e_b)?
    rt = lambda x: [(t == lab[x][0])-(t == lab[x][1]) for t in range(5)]
    maps = []
    for s in product((1, -1), repeat=8):
        im = [[int(sum(co[x][a]*s[a]*rt(ch[a])[t] for a in range(8))) for t in range(5)] for x in range(n)]
        if all(im[x] in (rt(x), [-a for a in rt(x)]) for x in range(n)): maps.append(im)
    print("linear maps with arrow a->b |-> +-(e_a - e_b) on all 20:", len(maps), "| they differ by the sign:",
          len(maps) == 2 and maps[0] == [[-a for a in r] for r in maps[1]])
    print("the ninth curve c1+c3+c5+c7 goes to", [sum(maps[0][ch[i]][t] for i in (0, 2, 4, 6)) for t in range(5)])
    # a symmetry that keeps an arrow can turn its curve round
    x = L[(0, 2)]; res = {}
    for k, s in enumerate(z.S5):
        if z.perm[k][x] != x: continue
        y = [0]*120
        for g, i in z.darts.items(): y[z.darts[z.comp(s, g)]] = z.F[x][i]
        v = [z.pair(y, z.F[c]) for c in ch]; w = [I[x][c] for c in ch]
        res[s] = 1 if v == w else -1 if v == [-a for a in w] else None
    print("symmetries that keep 1->3, and whether they keep (1) or turn round (-1) the curve:", res)
