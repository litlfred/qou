#!/usr/bin/env python3
"""POST HOC (written after class_response_probe.py ran): per-direction split of c_C5u.
Explanatory only; not a preregistered test."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import class_response_probe as C
import sympy as sp
P, q = C.P, C.q
psi = sp.symbols('psi', real=True)
for name, Xw in C.DIRS.items():
    G = P.add({(): sp.Integer(1)}, {tuple(Xw): psi})
    Wd = P.mul(P.mul(G, C.W(C.Vw)), G)
    for k, lw in C.LEP.items():
        Fn = sp.expand(C.F_central(lw, P.mul(Wd, C.star(Wd, 'u'))))
        Fd = sp.expand(C.F_central(lw, P.mul(G, C.star(G, 'u'))))
        r = sp.series(sp.cancel(Fn / Fd), psi, 0, 3).removeO()
        c = sp.cancel(r.coeff(psi, 2) / r.coeff(psi, 0))
        print(f"  X={name:6s} l={k:3s}: c_X = {sp.factor(c)}   q=1: {sp.cancel(c.subs(q,1))}")
