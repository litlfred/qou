"""Stokes corner-term probe (PREREGISTRATION.md): 1-loop extensivity on M_{V^n}, n=1..4. Exact (Q(sqrt -3))."""
import sys, json, warnings; warnings.filterwarnings("ignore")
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import snappy, sympy as sp
from proton_twelve_regular_exact import one_loop_abs2
from proton_twelve_family import regular_MVn
out = {}
g = one_loop_abs2(snappy.Manifold("m004"))
out["gate_m004_abs_tau_sq"] = str(g); out["gate_pass"] = bool(g == sp.Rational(3, 4))
if not out["gate_pass"]:
    json.dump(out, open(Path(__file__).with_name("result.json"), "w"), indent=1); sys.exit(1)
vals = {}
for n in range(1, 5):
    M = regular_MVn(n); a = one_loop_abs2(M); vals[n] = a
    out[f"n{n}"] = dict(tets=M.num_tetrahedra(), cusps=M.num_cusps(), regular_exact=True, abs_tau_sq=str(a))
rho = [sp.nsimplify(vals[n + 1] / vals[n]) for n in (1, 2, 3)]
out["ratios"] = [str(r) for r in rho]
out["T1_extensive"] = bool(rho[0] == rho[1] == rho[2])
print(json.dumps(out, indent=1)); json.dump(out, open(Path(__file__).with_name("result.json"), "w"), indent=1)
