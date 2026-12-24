"""Groebner framing (S3 cross-check): eliminate q, qi from the class relations."""
import sympy as sp
q, qi, gN, gD, vud, vus = sp.symbols('q qi gN gD vud vus')
two = q + qi; h = q - qi; D = two**2 + 4*h**2
I = [q*qi - 1, 3*gN - 5*(two**2 - 1), gD - two**2, D*vud - two**2, D*vus - 4*h**2]
G = sp.groebner(I, q, qi, vud, vus, gN, gD, order='lex')
elim = [g for g in G.exprs if not (g.has(q) or g.has(qi))]
for g in elim: print(sp.factor(g))
