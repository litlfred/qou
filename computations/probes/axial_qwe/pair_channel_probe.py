#!/usr/bin/env python3
"""Pair-channel diagonal elements of A2 = sum_i sigma_z^i tau_3^i on q-CG spin and isospin pair states.
Pre-registered in PREREGISTRATION_singlet.md. Corpus coproduct (left K^-1, right K) as in the state derivation."""
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sympy as sp
from functools import reduce
from mpmath import mp, mpf
set_compute_dps(30)
kp = lambda *m: reduce(lambda a, b: sp.kronecker_product(a, b), m)
def run(sv):
    s = sp.Float(sv, 40); q = s**2
    E = sp.Matrix([[0,1],[0,0]]); F = E.T
    Kh = sp.diag(s, 1/s); Khi = sp.diag(1/s, s)
    dF = kp(F, Kh) + kp(Khi, F)
    up = sp.Matrix([1,0]); dn = sp.Matrix([0,1])
    t1 = kp(up, up); t0 = dF*t1; tm = dF*t0
    sing = kp(up, dn) - (1/q)*kp(dn, up)
    nrm = lambda v: v/sp.sqrt((v.T*v)[0])
    ch = {'s': nrm(sing), 't+': nrm(t1), 't0': nrm(t0), 't-': nrm(tm)}
    sz = sp.diag(1, -1); I2 = sp.eye(2)
    # ordering: spin1, spin2, iso1, iso2
    A2 = kp(sz, I2, sz, I2) + kp(I2, sz, I2, sz)
    out = {}
    for a, va in ch.items():
        for b, vb in ch.items():
            v = kp(va, vb)
            out[(a, b)] = sp.N((v.T*A2*v)[0], 15)
    return out
from qou_substrate.constants import Q_50_DIGIT_STR  # proton-pinned q0, 50 digits (read, not copied)
for label, sv in (("q=1", "1.0"), ("q0", mp.nstr(mp.sqrt(mpf(Q_50_DIGIT_STR)), 40))):   # s = sqrt(q0)
    o = run(sv)
    print(label)
    for (a, b), x in o.items():
        print(f"  spin {a:3s} iso {b:3s}  <A2> = {float(x): .10f}")
