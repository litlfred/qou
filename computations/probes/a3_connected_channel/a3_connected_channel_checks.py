#!/usr/bin/env python3
"""Checks for a3_connected_channel_probe.py: (1) the framed trace equals the Jones polynomial of T(A,A+1)
at t = q^-2; (2) POST-HOC word sensitivity (labelled; not part of the preregistered rule)."""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import sympy as sp
from a3_connected_channel_probe import *
t=sp.symbols('t')
def jones_torus(m,n):
    return t**sp.Rational((m-1)*(n-1),2)*(1-t**(m+1)-t**(n+1)+t**(m+n))/(1-t**2)
lam=q**-4
for A in (2,3,4):
    c=list(range(A-1)); W=word_elem(A,c*(A+1)); e=(A-1)*(A+1)
    (wc,)=word_elem(A,c).keys()
    inv=sp.cancel(lam**sp.Rational(e-A+1,2)*tr_elem(W)/tr_T(wc))
    for tt in (q**2,q**-2):
        J=sp.cancel(jones_torus(A,A+1).subs(t,tt))
        print(A,tt,sp.simplify(inv-J)==0)
def C_of(A,letters):
    W=word_elem(A,letters); c=list(range(A-1)); (wc,)=word_elem(A,c).keys()
    conn={w:v for w,v in W.items() if full_support(w)}
    return sp.cancel(tr_elem(conn)/tr_T(wc))
import mpmath as mm
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
sys.path[:0]=[str(HERE.parents[1]), str(HERE.parents[2] / 'qou-mass/src/qou_mass/_internal')]
from q_parameter import Q_MP
from codata_constants import M_E_MEV  # noqa: E402
q0=sp.Float(str(Q_MP),40)
def J(A): x=sp.Rational(3*A,2); return qint(x)*qint(x+1)
me=float(M_E_MEV)
for A in (3,4):
    alts={'T(A,A+1) prereg':list(range(A-1))*(A+1),
          'Delta^2 * s1':list(range(A-1))*A+[0],
          'chain s_i^3':[i for i in range(A-1) for _ in range(3)],
          'T(A,A+1) inverse-free c^(A+1) reversed c':list(range(A-2,-1,-1))*(A+1)}
    for k,L in alts.items():
        C=C_of(A,L); print(A,k, float(C.subs(q,q0)), float((me*J(A)/3*C).subs(q,q0)))
