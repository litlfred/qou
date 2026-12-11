"""Junction increment J(a,b) vs block size (PREREGISTRATION.md). Arb-exact, no AME."""
import sys, os, inspect, json, time
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", "..")); sys.path.insert(0, os.path.join(COMPD, "probes", "quartet_junction_weight")); sys.path.insert(0, os.path.join(COMPD,"probes"))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import tetrahedral_3d_simplicial_binding as T
from q_parameter import q_at
from qou_substrate.exact import to_fraction, ball_to_mpf, _bits
from flint import ctx
set_compute_dps(50)
src = inspect.getsource(T._k2_slot1_balls)
marker = '    return {\n        "b1_k2_markov": b1_k2_markov,'
assert marker in src
src = src.replace(marker, '    return {"_eval": eval_word_m1, "_markov": markov_fn, "_two": two,\n        "b1_k2_markov": b1_k2_markov,')
ns = dict(T.__dict__); exec(src, ns)
qf = to_fraction(q_at(85))
prec = _bits(85) + 64
def nuc(i): return [(3*i, 1), (3*i+1, -1)] * 3
SG = [1, -1]
def junc(i): return [(3*i+2, SG[0]), (3*i+3, SG[1])] * 3
def chain(m):
    w = []
    for i in range(m): w += nuc(i)
    for i in range(m-1): w += junc(i)
    return w

out = {}
with ctx.workprec(prec):
    S = ns["_k2_slot1_balls"](qf); ev, mk = S["_eval"], S["_markov"]
    f = lambda x: ball_to_mpf(x, 40)
    for name, sg in (("mixed_s2_s3inv", (1,-1)), ("preserving_s2_s3", (1,1)), ("reversing_s2inv_s3inv", (-1,-1)), ("mixed_s2inv_s3", (-1,1))):
        SG[0], SG[1] = sg
        M = {m: ev(3*m, chain(m), mk) for m in (1, 2, 4)}
        J11 = 2*M[1]-M[2]; J22 = 2*M[2]-M[4]
        out[name] = dict(J11=mp.nstr(f(J11), 15), J22=mp.nstr(f(J22), 15), J22_over_J11=mp.nstr(f(J22)/f(J11), 12))
        print(name, out[name], flush=True)
print(json.dumps(out, indent=1, default=_mpfj))
_awj(os.path.join(HERE, "junction-handedness.witness.json"), q0_stamped(dict(probe="inter_alpha_dirac_split/junction_handedness", result=out), "proton"), indent=1, default=_mpf_json_default)
