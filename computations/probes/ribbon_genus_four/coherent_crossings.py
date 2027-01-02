"""Crossings of coherent strands and the form of a chain. Exact (sympy polynomials)."""
import sympy as sp
t, q, s = sp.symbols("t q s")
def reflection(form):
    """S_i x = t x - (row i of form)(x) e_i"""
    n = form.rows
    return [t*sp.eye(n)-sp.Matrix(n, n, lambda a, b: form[i, b] if a == i else 0) for i in range(n)]
def relations(form, edges):
    G = reflection(form); n = form.rows; z = sp.zeros(n)
    two_factors = all(((g-t*sp.eye(n))*(g+sp.eye(n))).expand() == z for g in G)
    br = all(((G[i]*G[j]*G[i]-G[j]*G[i]*G[j]) if (i, j) in edges else (G[i]*G[j]-G[j]*G[i])).expand() == z
             for i in range(n) for j in range(i+1, n))
    return two_factors and br
def form(edges, n, b=-1, c=-t):
    M = (1+t)*sp.eye(n)
    for i, j in edges: M[i, j] = b; M[j, i] = c
    return M
chain = [(i, i+1) for i in range(7)]; e8 = [(i, i+1) for i in range(6)]+[(4, 7)]
if __name__ == "__main__":
    print("chain of eight satisfies the quadratic, braid and far relations:", relations(form(chain, 8), chain))
    print("tree E8 satisfies them too:", relations(form(e8, 8), e8))
    # two-letter strand, whole space of m strands: the states with one different letter
    m = 4; S2 = sp.Matrix([[t, 0, 0, 0], [0, 0, t, 0], [0, 1, t-1, 0], [0, 0, 0, t]])   # basis 00, 01, 10, 11
    G = [sp.kronecker_product(sp.eye(2**i), S2, sp.eye(2**(m-2-i))) for i in range(m-1)]
    assert all((G[i]*G[i+1]*G[i]-G[i+1]*G[i]*G[i+1]).expand() == sp.zeros(2**m) for i in range(m-2))
    pos = [2**(m-1-k) for k in range(m)]                       # position k carries the other letter
    want = lambda i: sp.Matrix(m, m, lambda a, b: {(i, i): t-1, (i, i+1): 1, (i+1, i): t, (i+1, i+1): 0}.get((a, b), t if a == b else 0))
    print("one different letter in V^(x4) gives `cross` of the Lean file:", all(G[i].extract(pos, pos) == want(i) for i in range(m-1)))
    # crossing of two bound connecting strands V_y (x) W_x^*: factors of V, W and the full turn 1/s^2
    f = [sp.simplify(a*b/s**2) for a in (s*q, -s/q) for b in (s*q, -s/q)]
    print("connecting strand crosses itself by", sorted({str(x) for x in f}), "(not quadratic)")
    print("bound unlike strands: square s^2, so factors s and -s, ratio 1")
    # the same change in the three natural scales of the crossing, at the end of 8 and 9 curves
    x = sp.symbols("x"); S_ = lambda n: sum(x**k for k in range(n))
    R = lambda n: S_(n)/S_(n+1)
    print("crossing with antisymmetric factor -1: R9 - R8 = t^8/(S9 S10):", sp.cancel(R(9)-R(8)-x**8/(S_(9)*S_(10))) == 0)
