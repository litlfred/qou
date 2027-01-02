"""Responses of chains and of the E8 tree, and the ninth curve. Exact (sympy rational functions, integers)."""
import io, os, sys, contextlib
from itertools import combinations
import sympy as sp
q = sp.symbols("q", positive=True)
br = lambda n: sum(q**(n-1-2*j) for j in range(n))
def form(edges, n, a, b):
    """a V + b V^T; V upper triangular: 1 on the diagonal, -1 at a meeting i < j"""
    M = sp.zeros(n)
    for i in range(n): M[i, i] = a+b
    for i, j in edges: M[i, j] -= a; M[j, i] -= b
    return M
chain = lambda n: [(i, i+1) for i in range(n-1)]
def entry(M, i, j):
    m = M.copy(); m.row_del(j); m.col_del(i)
    return sp.factor((-1)**(i+j)*m.det(method="berkowitz")/M.det(method="berkowitz"))
same = lambda x, y: sp.cancel(sp.together(x-y)) == 0
forms = {"V + q^2 V^T": (1, q**2), "V + q^-2 V^T": (1, q**-2), "q^-1 V + q V^T": (1/q, q)}
for name, (a, b) in forms.items():
    d = entry(form(chain(9), 9, a, b), 0, 0)-entry(form(chain(8), 8, a, b), 0, 0)
    k = [e for e in range(-4, 5) if same(d, q**e/(br(9)*br(10)))]
    print(name, ": R9 - R8 = q^k/([9][10]) with k =", k)
M8, M9 = form(chain(8), 8, 1, q**2), form(chain(9), 9, 1, q**2)
print("place i: [i]^2/(q[9][10]):", all(same(entry(M9, i, i)-entry(M8, i, i), br(i+1)**2/(q*br(9)*br(10))) for i in range(8)))
print("places from the other side, R_n(i) = [i][n+1-i]/(q[n+1]):", all(same(entry(M9, i, i), br(i+1)*br(9-i)/(q*br(10))) for i in range(9)))
print("there and back 1-9:", same(entry(M9, 0, 8)*entry(M9, 8, 0), 1/(q**2*br(10)**2)),
      " over (A^-1)_99:", same(entry(M9, 0, 8)*entry(M9, 8, 0)/entry(M9, 8, 8), 1/(q*br(9)*br(10))))
# tree E8: long arm of length 4 behind the branch point; the ninth curve at each place
E8 = chain(7)+[(4, 7)]
ME = form(E8, 8, 1, q**2); dE = sp.factor(ME.det(method="berkowitz")); print("det E8:", dE)
for at in range(8):
    M = form(E8+[(at, 8)], 9, 1, q**2); D = sp.factor(M.det(method="berkowitz"))
    df = sp.factor(entry(M, 0, 0)-entry(ME, 0, 0)) if at else None
    print("  ninth curve at", at, "det", D, "| change at place 0:", df)
# the ninth curve on Bring's surface
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
with contextlib.redirect_stdout(io.StringIO()):
    import zigzag_letters as z
L = {z.lab[i]: i for i in range(20)}
ch = [(0, 2), (2, 1), (1, 3), (4, 1), (0, 4), (2, 0), (0, 3), (3, 1)]
idx = [L[a] for a in ch]; I = lambda x, y: z.pair(x, y)
F = [z.F[i] for i in idx]
print("chain", ch, "signs of meetings", [I(F[i], F[i+1]) for i in range(7)])
c9 = F[6][:]                                  # c9 = c7 + e5 c5 + e3 c3 + e1 c1, no meeting with c1..c7
co = {6: 1}
for k in (5, 3, 1):
    s = -co[k+1]*I(F[k+1], F[k])*I(F[k-1], F[k]); co[k-1] = s
    c9 = [a+s*b for a, b in zip(c9, F[k-1])]
print("ninth curve in homology:", {ch[k]: v for k, v in sorted(co.items())}, "meets the chain:", [I(c9, f) for f in F])
print("ninth curve meets the 20 arrows:", {z.lab[i]: I(c9, z.F[i]) for i in range(20) if I(c9, z.F[i])})
# is the ninth class a longer curve: the 30 curves of the next length (trace 3+5phi), turns 1,2,2,1,2,2 or 2,2,3,2,2,3
comp, e, rp = z.comp, z.e, z.rp
cls = lambda x: max(tuple(I(x, f) for f in z.F), tuple(-I(x, f) for f in z.F))
found = set()
for word in ((1, 2, 2, 1, 2, 2), (2, 2, 3, 2, 2, 3)):
    for g in z.S5:
        x, h = [0]*120, g
        for k in word:
            x[z.darts[h]] += 1; x[z.darts[comp(h, e)]] -= 1
            h = comp(comp(h, e), rp[k])
        assert h == g
        found.add(cls(x))
print("classes of the next length:", len(found), "| the ninth class is one of them:", cls(c9) in found)
Q9 = len(co) % 2
print("value of the even quadratic form modulo 2 on the ninth class:", Q9, "(the 20 arrows have value 1)")
r = {0: 1, 1: 0, 2: 3, 3: 2, 4: 4}
print("relabel (12)(34), mirror, read backwards gives the same chain:",
      [(r[b], r[a]) for a, b in ch][::-1] == ch)
