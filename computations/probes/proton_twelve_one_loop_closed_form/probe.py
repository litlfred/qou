"""Held-out n=8 check of |tau(M_{V^n})|^2 = n^2 (T_n-2)^2/3 (PREREGISTRATION.md)."""
import sys, json, warnings; warnings.filterwarnings("ignore")
sys.path.insert(0, __file__.rsplit("/", 4)[0] + "/computations")
import snappy; from snappy import Link
from mpmath import mp, mpf
import one_loop_torsion as olt
mp.dps = 60; Z6 = complex(0.5, 3 ** 0.5 / 2)
T = [2, 5]
for _ in range(10): T.append(5 * T[-1] - T[-2])
out = {}
for n in range(1, 9):
    M = Link(braid_closure=[1, -2] * n + [3, 2, 1, 1, 2, 3]).exterior(); M.canonize()
    for _ in range(800):
        if M.num_tetrahedra() == 4 * n and M.solution_type() == 'all tetrahedra positively oriented' \
           and all(abs(z - Z6) < 1e-9 for z in M.tetrahedra_shapes('rect')): break
        M.randomize()
    reg = M.num_tetrahedra() == 4 * n and all(abs(z - Z6) < 1e-9 for z in M.tetrahedra_shapes('rect'))
    a = abs(olt.one_loop(M)) ** 2
    pred = n * n * (T[n] - 2) ** 2 // 3
    out[n] = dict(tets=M.num_tetrahedra(), cusps=M.num_cusps(), regular=reg, abs_tau_sq=mp.nstr(a, 45),
                  predicted=pred, match=bool(reg and abs(a - pred) < mpf(10) ** -35 * pred))
    print(n, out[n], flush=True)
out["held_out_n8_pass"] = out[8]["match"]
json.dump(out, open("result.json", "w"), indent=1)
