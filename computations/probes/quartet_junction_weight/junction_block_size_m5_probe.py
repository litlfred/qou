"""Junction increment J(a,b) vs block size (PREREGISTRATION.md). Arb-exact, no AME."""
import sys, os, inspect, json, time
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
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
def junc(i): return [(3*i+2, 1), (3*i+3, -1)] * 3   # between nucleon i and i+1
def chain(m):
    w = []
    for i in range(m): w += nuc(i)
    for i in range(m-1): w += junc(i)
    return w
out = {}
with ctx.workprec(prec):
    S = ns["_k2_slot1_balls"](qf)
    ev, mk = S["_eval"], S["_markov"]
    M = {}
    for m in (1, 2, 3, 4, 5):
        t = time.time(); M[m] = ev(3*m, chain(m), mk); print(f"M1(chain{m}) {time.time()-t:.1f}s", flush=True)
    # sanity: J(1,1) == b1_k2_markov (published construction)
    J = {"J11": 2*M[1]-M[2], "J12": M[1]+M[2]-M[3], "J22": 2*M[2]-M[4], "J13": M[1]+M[3]-M[4], "J14": M[1]+M[4]-M[5], "J23": M[2]+M[3]-M[5]}
    b = S["b1_k2_markov"]
    f = lambda x: ball_to_mpf(x, 40)
    res = {k: mp.nstr(f(v), 15) for k, v in J.items()}
    res["b1_k2_markov"] = mp.nstr(f(b), 15)
    res["check_J11_minus_b"] = mp.nstr(f(J["J11"]-b), 5)
    res["M1"] = {str(m): mp.nstr(f(v), 15) for m, v in M.items()}
    for k in ("J12", "J22", "J13", "J14", "J23"): res[k+"_over_J11"] = mp.nstr(f(J[k])/f(J["J11"]), 12)
print(json.dumps(res, indent=1, default=_mpf_json_default))
json.dump(q0_stamped(dict(probe="quartet_junction_weight/block_size", prereg_commit="55626c112", result=res), "proton"),
          open(os.path.join(HERE, "junction-block-size-m5.witness.json"), "w"), indent=1, default=_mpf_json_default)
