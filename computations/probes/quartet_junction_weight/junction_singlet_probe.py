"""Junction between two SU(2)-singlet blocks (j_tot = 0 sector only) vs the unprojected junction.
Same construction as junction_block_size_probe.py; Markov weight replaced by the singlet projector.
Reachable: dimer blocks (6 strands, j=0) joined to 12 strands. Arb-exact, no AME."""
import sys, os, inspect, json
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import tetrahedral_3d_simplicial_binding as T
from q_parameter import q_at
from qou_substrate.exact import to_fraction, ball_to_mpf, _bits
from flint import ctx, arb
set_compute_dps(50)
src = inspect.getsource(T._k2_slot1_balls)
marker = '    return {\n        "b1_k2_markov": b1_k2_markov,'
src = src.replace(marker, '    return {"_eval": eval_word_m1, "_markov": markov_fn,\n        "b1_k2_markov": b1_k2_markov,')
ns = dict(T.__dict__); exec(src, ns)
qf = to_fraction(q_at(85)); prec = _bits(85) + 64
def chain(m):
    w = []
    for i in range(m): w += [(3*i, 1), (3*i+1, -1)] * 3
    for i in range(m-1): w += [(3*i+2, 1), (3*i+3, -1)] * 3
    return w
f = lambda x: ball_to_mpf(x, 40)
with ctx.workprec(prec):
    S = ns["_k2_slot1_balls"](qf); ev, mk = S["_eval"], S["_markov"]
    d0 = lambda j: arb(1) if j == 0 else arb(0)
    M0 = {m: ev(3*m, chain(m), d0) for m in (2, 4)}
    Mm = {m: ev(3*m, chain(m), mk) for m in (2, 4)}
    J0 = 2*M0[2]-M0[4]; Jm = 2*Mm[2]-Mm[4]; b = S["b1_k2_markov"]
res = dict(J0_22=mp.nstr(f(J0), 15), Jmarkov_22=mp.nstr(f(Jm), 15), b_pair_scale=mp.nstr(f(b), 15),
           J0_over_Jmarkov=mp.nstr(f(J0)/f(Jm), 12), J0_over_b=mp.nstr(f(J0)/f(b), 12))
print(json.dumps(res, indent=1, default=_mpf_json_default))
json.dump(q0_stamped(dict(probe="quartet_junction_weight/singlet", prereg_commit="55626c112", result=res), "proton"),
          open(os.path.join(HERE, "junction-singlet.witness.json"), "w"), indent=1, default=_mpf_json_default)
