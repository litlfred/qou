"""Kuperberg's A2 spider: the colour-singlet theta web of a baryon, exactly.

Relations (Kuperberg, Spiders for rank 2 Lie algebras, Comm. Math. Phys. 180 (1996) 109-151,
arXiv:q-alg/9712003, A2 web rules): a closed loop is [3]; a bigon reduces to -[2] times an edge.
The theta web (two trivalent vertices joined by three edges) is a bigon closed into a loop, so
theta = -[2][3]. Exact Laurent arithmetic in q; no measured value.
"""
import sympy as sp

q = sp.symbols("q", positive=True)
qint = lambda n: sp.simplify((q ** n - q ** -n) / (q - q ** -1))
loop, bigon = qint(3), -qint(2)
theta = sp.expand(bigon * loop)
fact3 = sp.expand(qint(2) * qint(3))
print("theta_A2(q)          =", theta)
print("theta = -[3]!        :", sp.simplify(theta + fact3) == 0)
print("Laurent constant term:", sp.Poly(sp.expand(theta * q ** 3), q).coeff_monomial(q ** 3))
print("theta_A2(1)          =", theta.subs(q, 1))
print("2 * theta_A2(1)      =", 2 * theta.subs(q, 1))
