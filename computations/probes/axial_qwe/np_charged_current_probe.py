#!/usr/bin/env python3
"""n<->p relabel (d->u) matrix element of the undeformed axial operator on the q-CG proton.
Corpus fact (beta-final-fold.json): n and p share the core word V0^3; n->p is a strand relabel d->u.
Here n := normalised Delta_iso(F) p (q-coproduct isospin lowering), A_+ = sum_i sigma_z^(i) E_iso^(i).
Reports g_cc = <p|A_+|n>/(<p|p><n|n>)^(1/2) against G, [5]/[3], at q0 and q=1. Spin-up p."""
from qou_substrate.constants import Q_MP  # noqa: E402
import io, sys, types, runpy, contextlib
from pathlib import Path
from mpmath import mp, mpf, matrix
import sympy as sp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
Q0 = Q_MP
stub = types.ModuleType("q_parameter"); stub.Q_MP = Q0; sys.modules["q_parameter"] = stub
old = Path(__file__).resolve().parent.parent / "magnetic_moment_definition" / "rank_projected_moment_probe.py"
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path(str(old))
s, p_sym, E_, F_, cops, kps, to_mp, sv = (g[k] for k in ("s","p_sym","E_","F_","cops","kps","to_mp","sv"))
I8 = sp.eye(8)
Fiso = kps(I8, cops(F_, 3))
sz = sp.Matrix([[1,0],[0,-1]]); I2 = sp.eye(2)
def site(X, i): return kps(*[X if k == i else I2 for k in range(3)])
Aplus = sum((kps(site(sz,i), site(E_,i)) for i in range(3)), sp.zeros(64))
Aplus_q = None
qv = Q0
def val(M, sval): return to_mp(M, sval)
def run(sval):
    p = to_mp(p_sym, sval); n = to_mp(Fiso*p_sym, sval); A = to_mp(Aplus, sval)
    pp = (p.T*p)[0]; nn = (n.T*n)[0]
    return (p.T*A*n)[0]/mp.sqrt(pp*nn), (n.T*A.T*p)[0]/mp.sqrt(pp*nn)
qint = lambda n, q: (q**n - q**-n)/(q - 1/q)
for label, sval, q in (("q=1", sp.Integer(1), mpf(1)), ("q0", sv, Q0)):
    a, b = run(sval)
    print(label, "g_cc <p|A+|n> =", mp.nstr(a, 15), "  transpose elt", mp.nstr(b, 15))
    if q != 1:
        print("   G =", mp.nstr(3-4/qint(3,q), 15), " [5]/[3] =", mp.nstr(qint(5,q)/qint(3,q), 15),
              " g_cc*d =", mp.nstr(a*qint(3,q)/qint(2,q)**2, 12))

print("scan (identification only, no target):")
for sv2 in ("1.05", "1.1", "1.2", "1.5"):
    sval = sp.Float(sv2, 60); q = mpf(sv2)**2
    a, _ = run(sval)
    G = 3-4/qint(3,q)
    print(f" s={sv2} q={mp.nstr(q,8)} g_cc={mp.nstr(a,15)} G={mp.nstr(G,15)} g_cc/G={mp.nstr(a/G,12)} "
          f"g_cc-G={mp.nstr(a-G,10)} [2]^2/..:{mp.nstr(qint(2,q),8)}")
