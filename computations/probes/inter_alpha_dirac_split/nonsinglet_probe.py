"""Junction J_jf(m,m)/b for total-spin sectors jf (PREREGISTRATION-nonsinglet.md). Arb-exact, no AME."""
import sys, os, json
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()  # before the module-scope mpf reads below
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import transfer_engine_signed as TS
from flint import ctx, arb
from qou_substrate.exact import ball_to_mpf
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.witness import _mpf_strict_json_default as _j, q0_stamped
E = TS.E; ns = TS.ns
Q = os.path.join(HERE, "..", "quartet_junction_weight")
b = mp.mpf(json.load(open(os.path.join(Q, "junction-singlet.witness.json")))["result"]["b_pair_scale"])
def M_j(S, m, jf):
    n = 3*m; afr = S["_a"]; d = ns["count_paths"](n, jf)
    if d == 0: return None
    tw = afr**n * ns["tr_pair"](S, n, "tr", jf); tdw = afr**(2*n) * ns["tr_pair"](S, n, "fro", jf)
    return S["_ftower"](1 / (arb(d) * tdw / (tw*tw))) - S["_f1"]
def word(m):
    w = []
    for i in range(m): w += [(3*i, 1), (3*i+1, -1)] * 3
    for i in range(m-1): w += [(3*i+2, 1), (3*i+3, -1)] * 3
    return w
out = {}
with ctx.workprec(E.PREC):
    S = E.ns["_k2_slot1_balls"](E.qf)
    for jf in (0, 2, 4, 6):
        M = {}
        for m in range(1, 13):
            if jf % 2 != (3*m) % 2: continue      # sector must have the strand-count parity
            M[m] = M_j(S, m, jf)
            if M[m] is not None and m in (2, 4) and jf in (0, 2, 4):
                ref = S["_eval"](3*m, word(m), lambda j: arb(1) if j == jf else arb(0))
                assert abs(ball_to_mpf(M[m] - ref, 20)) < mp.mpf(10)**-15, (jf, m)
        J = {}
        for m in range(1, 7):
            if m in M and 2*m in M and M[m] is not None and M[2*m] is not None:
                J[m] = mp.nstr(ball_to_mpf(2*M[m] - M[2*m], 30) / b, 10)
        out[f"jf={jf//2}"] = J; print("2j=", jf, J, flush=True)
_awj(os.path.join(HERE, "nonsinglet.witness.json"), q0_stamped(dict(probe="inter_alpha_dirac_split/nonsinglet", result=out), "proton"), indent=1, default=_j)
