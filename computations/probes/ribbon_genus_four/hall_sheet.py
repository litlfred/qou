"""The chain at q = 1 as the form of a quantum Hall state. Exact."""
import sympy as sp
q = sp.symbols("q", positive=True); br = lambda n: sum(q**(n-1-2*j) for j in range(n))
if __name__ == "__main__":
    for p in range(1, 11):
        K = sp.eye(p)+sp.ones(p, p); t = sp.ones(p, 1)                                         # form and charges of the Jain state p/(p+1)
        W = sp.Matrix(p, p, lambda i, j: 1 if i == j else -1 if j == i-1 else 0)               # new basis x_1, x_2 - x_1, ...
        A = W*K*W.T; C = sp.Matrix(p, p, lambda i, j: 2 if i == j else -int(abs(i-j) == 1))
        assert W.det() == 1 and A == C and list(W*t) == [1]+[0]*(p-1)
        assert (C.inv())[0, 0] == sp.Rational(p, p+1) and C.det() == p+1
    print("Jain form with charges (1,...,1) = Cartan form of the chain with charge at the end; value p/(p+1), determinant p+1: p = 1..10")
    print("steps p -> p+1 at q = 1:", [sp.Rational(p+1, p+2)-sp.Rational(p, p+1) for p in range(1, 9)])
    for m in range(1, 9):                                                                       # one more curve as a continued fraction
        R = lambda k: br(k)/(q*br(k+1)) if k else 0
        assert sp.cancel(R(m)-1/(1+q**2-q**2*R(m-1))) == 0
        for A in (sp.Matrix(m, m, lambda i, j: 1+q**2 if i == j else -1 if j == i+1 else -q**2 if i == j+1 else 0),):
            x = sp.Matrix([q**(j-1)*br(m-j)/br(m+1) for j in range(m)]); y = sp.Matrix([q**(-1-j)*br(m-j)/br(m+1) for j in range(m)])
            assert all(sp.cancel(sp.together(e)) == 0 for e in (A*x-sp.eye(m)[:, 0])) and all(sp.cancel(sp.together(e)) == 0 for e in (A.T*y-sp.eye(m)[:, 0])) and x[0] == y[0]
    print("response: continued fraction; the same at the end for the form and the turned form: m = 1..8")
    print("symmetric form at q = 2:", sp.Matrix(3, 3, lambda i, j: 1+q**2 if i == j else -q*int(abs(i-j) == 1)).subs(q, 2).tolist(), "- at q = 3/2:", [1+sp.Rational(9, 4), -sp.Rational(3, 2)])
