"""Word scan on V_(2,1); see PREREGISTRATION.md."""
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
import itertools, json, pathlib, sys
from qou_substrate.precision import set_compute_dps  # noqa: E402
R = pathlib.Path(__file__).resolve().parents[3]
for p in ("computations","tools/qou-substrate/python"): sys.path.insert(0,str(R/p))
from mpmath import mp, mpf, matrix, sin, cos, acos, pi
set_compute_dps(40)
import qou_substrate.constants as C
q = mpf(C.Q_50_DIGIT_STR)
s0 = matrix([[q,0],[0,-1/q]])
def S1(t):
    Rm = matrix([[cos(t),-sin(t)],[sin(t),cos(t)]]); return Rm*s0*Rm.T
f = lambda t: (s0*S1(t)*s0 - S1(t)*s0*S1(t))[0,1]
# Exact: f(t) = -S1[0,1]*(1 + q*S1[0,0] - S1[1,1]/q), S1 = R(t) s0 R(t)^T; the nontrivial root
# is cos^2 t = 1/(q+1/q)^2, i.e. t = acos(1/(q+1/q)) (the root near 1 that findroot(f, 1) found).
t = acos(1/(q + 1/q)); s1 = S1(t)
assert abs(f(t)) < mpf(10)**-30
assert mp.norm(s0*s1*s0 - s1*s0*s1) < mpf(10)**-30
gens = {"a": s0, "A": s0**-1, "b": s1, "B": s1**-1}
TARGET = mpf("0.59632363")
phases = {}
for L in range(1, 5):
    for w in itertools.product("aAbB", repeat=L):
        if any(w[i].lower()==w[i+1].lower() and w[i]!=w[i+1] for i in range(L-1)): continue
        M = matrix([[1,0],[0,1]])
        for g in w: M = M*gens[g]
        d = M[0,0]*M[1,1]-M[0,1]*M[1,0]; tr = M[0,0]+M[1,1]
        if abs(d-1) < mpf(10)**-25 and abs(tr) < 2:
            ph = acos(tr/2)
            phases[mp.nstr(ph, 12)] = "".join(w)
vals = sorted((mpf(k), v) for k, v in phases.items())
hits = [(mp.nstr(k,10), v) for k, v in vals if abs(k-TARGET) < mpf("1e-3")]
chance = len(vals)*mpf("2e-3")/pi
out = {"q0": mp.nstr(q,20), "n_complex_distinct_phases": len(vals),
       "phases": [[mp.nstr(k,10), v] for k, v in vals],
       "hits_within_1e-3": hits, "chance_expectation": mp.nstr(chance, 4),
       "q0Anchor": "proton", "q0Value": C.Q_50_DIGIT_STR}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
(pathlib.Path(__file__).parent/"word-scan.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, default=_mpf_strict_json_default))
