"""PREREGISTRATION_REP.md. Exact q-dimensions (sympy), evaluated at q0."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..")))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from q_parameter import q_at
q0 = sp.Float(mp.nstr(q_at(85), 30), 30); Q = sp.symbols("q", positive=True)
def br(n, qq): return (qq**n - qq**-n)/(qq - 1/qq)
def dimq(l1, l2, qq):  # SU(3) highest weight (l1,l2): positive roots pair with rho as 1,1,2
    r = [(l1+1, 1), (l2+1, 1), (l1+l2+2, 2)]
    out = 1
    for a, b in r: out *= br(a, qq)/br(b, qq)
    return out
reps = {"1": (0, 0), "8": (1, 1), "10": (3, 0), "10bar": (0, 3), "27": (2, 2)}
res = {"classical": {k: int(sp.limit(sp.simplify(dimq(*v, Q)), Q, 1)) for k, v in reps.items()}, "q": {}, "q2": {}}
vq = {}; vq2 = {}
for k, v in reps.items():
    e = sp.simplify(dimq(*v, Q)); vq[k] = mp.mpf(str(e.subs(Q, q0).evalf(30))); vq2[k] = mp.mpf(str(e.subs(Q, q0**2).evalf(30)))
K3s = {}
for key, name in (("q", "q"), ("q2", "q2")):
    d = vq if key == "q" else vq2
    res[key] = {k: mp.nstr(v, 30) for k, v in d.items()}
    res[f"check_8x8_{key}"] = [mp.nstr(d["8"]**2, 12), mp.nstr(d["1"]+2*d["8"]+d["10"]+d["10bar"]+d["27"], 12)]
    K3s[key] = d["1"]+d["8"]+d["27"]; res[f"K3_{key}"] = mp.nstr(K3s[key], 30)
win = (28.5, 31.0)
K = {"K1": vq["27"], "K2": vq2["27"], "K3": K3s["q"]}
res.update({k: mp.nstr(v, 30) for k, v in K.items()})
res["in_window"] = {k: bool(mp.mpf("28.5") <= v <= mp.mpf("31.0")) for k, v in K.items()}
res["needed_c_wide_bands"] = ["29.66", "30.25", "29.38"]
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); json.dump(q0_stamped(res, "proton"), open(os.path.join(HERE, "rep.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
