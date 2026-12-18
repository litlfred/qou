"""Framing-anomaly test (PREREGISTRATION.md): Im S_2 on M_{V^n} exactly (DG 2-loop, Q(sqrt -3))."""
import sys, json, random, warnings; warnings.filterwarnings("ignore")
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import snappy, sympy as sp
from proton_twelve_regular_exact import two_loop, im_part
from proton_twelve_family import regular_MVn

def ims2(M, k=3):
    N = M.num_tetrahedra(); rng = random.Random(1); vals = []
    for p in [[0] * N] + [[rng.randrange(3) for _ in range(N)] for _ in range(80)]:
        s = two_loop(M, p, flattening=False)
        if s is not None:
            vals.append(im_part(s))
        if len(vals) >= k: break
    return vals
out = {}
v = ims2(snappy.Manifold("m004"))
out["m004_ImS2"] = [str(x) for x in v]
out["m004_gate"] = all(sp.simplify(abs(x) - sp.Rational(11, 72) / sp.sqrt(3)) == 0 for x in v)
print("gate", out["m004_gate"], out["m004_ImS2"], flush=True)
for n in (1, 2, 3, 4):
    M = regular_MVn(n); v = ims2(M)
    out[f"n{n}"] = dict(tets=M.num_tetrahedra(), ImS2=[str(x) for x in v],
                        triangulation_independent=len(set(v)) == 1)
    print(n, out[f"n{n}"], flush=True)
x3 = sp.sympify(out["n3"]["ImS2"][0])
out["A2_pass"] = bool(sp.simplify(abs(x3) - 6) == 0)
json.dump(out, open(Path(__file__).with_name("result.json"), "w"), indent=1)
print("A2_pass", out["A2_pass"])
