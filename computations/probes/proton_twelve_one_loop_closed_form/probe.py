"""Held-out n=8 check of |tau(M_{V^n})|^2 = n^2 (T_n-2)^2/3 (PREREGISTRATION.md). Exact (Q(sqrt -3))."""
import sys, json, warnings; warnings.filterwarnings("ignore")
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import sympy as sp
from proton_twelve_regular_exact import one_loop_abs2
from proton_twelve_family import regular_MVn
T = [2, 5]
for _ in range(10): T.append(5 * T[-1] - T[-2])
out = {}
for n in range(1, 9):
    M = regular_MVn(n); a = one_loop_abs2(M); pred = sp.Rational(n * n * (T[n] - 2) ** 2, 3)
    out[n] = dict(tets=M.num_tetrahedra(), cusps=M.num_cusps(), regular_exact=True, abs_tau_sq=str(a),
                  predicted=str(pred), match=bool(a == pred))
    print(n, out[n], flush=True)
out["held_out_n8_pass"] = out[8]["match"]
json.dump(out, open(Path(__file__).with_name("result.json"), "w"), indent=1)
