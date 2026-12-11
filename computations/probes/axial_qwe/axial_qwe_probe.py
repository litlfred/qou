#!/usr/bin/env python3
"""Pre-registered in PREREGISTRATION.md. Reuses the q-CG proton and q-adjoint projection of
computations/probes/magnetic_moment_definition/rank_projected_moment_probe.py (50 dps).
q0 is the recorded proton pin literal (the q_parameter import is broken in this container,
E_CROSS_MP missing), passed to the old probe through a stub module."""
from qou_substrate.constants import Q_MP  # noqa: E402
import io, sys, types, runpy, contextlib
from pathlib import Path
from mpmath import mp, mpf
import sympy as sp

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
Q0 = Q_MP  # recorded proton pin (same literal the rank probe uses for sv)
stub = types.ModuleType("q_parameter"); stub.Q_MP = Q0
sys.modules["q_parameter"] = stub
HERE = Path(__file__).resolve().parent
old = HERE.parent / "magnetic_moment_definition" / "rank_projected_moment_probe.py"
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path(str(old))
run, sv = g["run"], g["sv"]
q = Q0
qint = lambda n: (q**n - q**-n) / (q - 1/q)
h = q - 1/q
res = {}
for label, qiso in (("primary", q), ("secondary", 1/q)):
    r = run(q, sv, qiso)
    res[label] = r
    print(f"{label}: S up/down = {mp.nstr(r['S']/r['S_down'],20)}  G up/down = {mp.nstr(r['G']/r['G_down'],20)}"
          f"  -q^-2 = {mp.nstr(-q**-2,20)}")
    print(f"   invariants q*up: S {mp.nstr(q*r['S'],15)}  G {mp.nstr(q*r['G'],15)}  G/S {mp.nstr(r['G']/r['S'],15)}")
    print(f"   check |up/down + q^-2| = {mp.nstr(abs(r['S']/r['S_down']+q**-2),3)}, "
          f"{mp.nstr(abs(r['G']/r['G_down']+q**-2),3)}")
print("undeformed G on q-CG proton:", mp.nstr(res['primary']['G_undeformed'], 15),
      " 3-4/[3] =", mp.nstr(3 - 4/qint(3), 15))
print("undeformed up/down needs the down element; not computed here.")
print("P3  [2]^2-[3]-1 =", mp.nstr(qint(2)**2 - qint(3) - 1, 3), "  d - [3]/([3]+1) =",
      mp.nstr(qint(3)/qint(2)**2 - qint(3)/(qint(3)+1), 3), "  1-d-1/[2]^2 =",
      mp.nstr(1 - qint(3)/qint(2)**2 - 1/qint(2)**2, 3))
print("P4  [5]-3[3]+4-h^2(q^2+q^-2) =", mp.nstr(qint(5) - 3*qint(3) + 4 - h**2*(q**2 + q**-2), 3))
print("P4' [5]/[3] =", mp.nstr(qint(5)/qint(3), 12), " G =", mp.nstr(3-4/qint(3), 12))
d = qint(3)/qint(2)**2
print("g_A: G*d =", mp.nstr((3-4/qint(3))*d, 12), "  [5]/[3]*d =", mp.nstr(qint(5)/qint(3)*d, 12),
      "  PDG comparison 1.2754 only at this line")
