"""PREREGISTRATION_REP.md. Exact q-dimensions (sympy), evaluated at q0."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..")))
import sympy as sp
from q_parameter import q_at
q0 = sp.Float(str(q_at(85)), 30); Q = sp.symbols("q", positive=True)
def br(n, qq): return (qq**n - qq**-n)/(qq - 1/qq)
def dimq(l1, l2, qq):  # SU(3) highest weight (l1,l2): positive roots pair with rho as 1,1,2
    r = [(l1+1, 1), (l2+1, 1), (l1+l2+2, 2)]
    out = 1
    for a, b in r: out *= br(a, qq)/br(b, qq)
    return out
reps = {"1": (0, 0), "8": (1, 1), "10": (3, 0), "10bar": (0, 3), "27": (2, 2)}
res = {"classical": {k: int(sp.limit(sp.simplify(dimq(*v, Q)), Q, 1)) for k, v in reps.items()}, "q": {}, "q2": {}}
for k, v in reps.items():
    e = sp.simplify(dimq(*v, Q)); res["q"][k] = float(e.subs(Q, q0)); res["q2"][k] = float(e.subs(Q, q0**2))
for key, name in (("q", "q"), ("q2", "q2")):
    d = res[key]; res[f"check_8x8_{key}"] = [round(d["8"]**2, 6), round(d["1"]+2*d["8"]+d["10"]+d["10bar"]+d["27"], 6)]
    res[f"K3_{key}"] = d["1"]+d["8"]+d["27"]
win = (28.5, 31.0)
res["K1"] = res["q"]["27"]; res["K2"] = res["q2"]["27"]; res["K3"] = res["K3_q"]
res["in_window"] = {k: win[0] <= res[k] <= win[1] for k in ("K1", "K2", "K3")}
res["needed_c_wide_bands"] = [29.66, 30.25, 29.38]
print(json.dumps(res, indent=1)); json.dump(res, open(os.path.join(HERE, "rep.witness.json"), "w"), indent=1)
