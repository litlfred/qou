"""Stokes corner-term probe (PREREGISTRATION.md): 1-loop extensivity on M_{V^n}, n=1..4."""
import sys, json, warnings
warnings.filterwarnings("ignore")
sys.path.insert(0, __file__.rsplit("/", 4)[0] + "/computations")
import snappy
from snappy import Link
from mpmath import mp, identify, mpf
import one_loop_torsion as olt
mp.dps = 60
Z6 = complex(0.5, 3 ** 0.5 / 2)

def rat(x):
    s = identify(x, tol=mpf(10) ** -40, maxcoeff=10 ** 6)
    return s

out = {}
g = olt.one_loop(snappy.Manifold("m004"))
gate = abs(g) ** 2
out["gate_m004_abs_tau_sq"] = mp.nstr(gate, 40)
out["gate_pass"] = bool(abs(gate - mpf(3) / 4) < mpf(10) ** -40)
print("gate", out["gate_m004_abs_tau_sq"], out["gate_pass"])
if not out["gate_pass"]:
    json.dump(out, open("result.json", "w"), indent=1); sys.exit(1)
vals = {}
for n in range(1, 5):
    M = Link(braid_closure=[1, -2] * n + [3, 2, 1, 1, 2, 3]).exterior()
    M.canonize()
    for _ in range(400):
        if M.num_tetrahedra() == 4 * n and M.solution_type() == 'all tetrahedra positively oriented' \
           and all(abs(z - Z6) < 1e-9 for z in M.tetrahedra_shapes('rect')):
            break
        M.randomize()
    reg = M.num_tetrahedra() == 4 * n and all(abs(z - Z6) < 1e-9 for z in M.tetrahedra_shapes('rect'))
    t = olt.one_loop(M)
    a = abs(t) ** 2
    vals[n] = a
    out[f"n{n}"] = dict(tets=M.num_tetrahedra(), cusps=M.num_cusps(), regular=reg,
                        abs_tau_sq=mp.nstr(a, 40), recognised=rat(a))
    print(n, out[f"n{n}"])
rho = [vals[n + 1] / vals[n] for n in (1, 2, 3)]
out["ratios"] = [mp.nstr(r, 40) for r in rho]
out["ratios_recognised"] = [rat(r) for r in rho]
T1 = all(abs(rho[i] - rho[0]) < mpf(10) ** -30 for i in (1, 2))
out["T1_extensive"] = T1
if T1:
    out["T2_per_tet_factor"] = mp.nstr(rho[0] ** (mpf(1) / 4), 40)
    out["T2_recognised"] = rat(rho[0] ** (mpf(1) / 4))
print(json.dumps(out, indent=1))
json.dump(out, open("result.json", "w"), indent=1)
