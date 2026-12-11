"""Singlet junction J0(m,m)/b by junction-letter handedness (PREREGISTRATION-singlet-handedness.md). Arb-exact, no AME."""
import sys, os, json, time
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()  # before the module-scope mpf reads below
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import transfer_engine_signed as TS
from flint import ctx, arb
from qou_substrate.exact import ball_to_mpf
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.witness import _mpf_strict_json_default as _j, q0_stamped
E = TS.E; SGN = TS.SGN
MAXM = int(sys.argv[1]) if len(sys.argv) > 1 else 12  # M up to chain MAXM ; J(m,m) needs M(2m)
VAR = {"MIXED": (1, -1), "PRES": (1, 1), "REV": (-1, -1), "MIXED2": (-1, 1)}
Q = os.path.join(HERE, "..", "quartet_junction_weight")
b = mp.mpf(json.load(open(os.path.join(Q, "junction-singlet.witness.json")))["result"]["b_pair_scale"])
def word(m, sg):
    w = []
    for i in range(m): w += [(3*i, 1), (3*i+1, -1)] * 3
    for i in range(m-1): w += [(3*i+2, sg[0]), (3*i+3, sg[1])] * 3
    return w
out = {}
with ctx.workprec(E.PREC):
    S = E.ns["_k2_slot1_balls"](E.qf)
    d0 = lambda j: arb(1) if j == 0 else arb(0)
    for name, sg in VAR.items():
        SGN["J"] = sg; M = {}
        for m in range(1, MAXM + 1):
            t = time.time(); M[m], d = TS.M_of(S, m)
            if m in (2, 4) and 3*m <= 12:   # V2: dense singlet evaluator, same word
                ref = S["_eval"](3*m, word(m, sg), d0)
                diff = ball_to_mpf(M[m] - ref, 20); assert abs(diff) < mp.mpf(10)**-15, (name, m, diff)
            print(name, "M", m, f"{time.time()-t:.1f}s", flush=True)
        J = {m: mp.nstr(ball_to_mpf(2*M[m] - M[2*m], 30) / b, 10) for m in range(1, MAXM // 2 + 1)}
        out[name] = {"J0(m,m)/b": J, "M": {m: mp.nstr(ball_to_mpf(M[m], 30), 18) for m in M}}
        print(name, J, flush=True)
rho = {}
for ref in ("PRES", "REV"):
    rho[f"MIXED/{ref}"] = {m: mp.nstr(mp.mpf(out["MIXED"]["J0(m,m)/b"][m]) / mp.mpf(out[ref]["J0(m,m)/b"][m]), 8) for m in out["MIXED"]["J0(m,m)/b"]}
out["rho"] = rho; print(json.dumps(rho, indent=1, default=_mpfj))
_awj(os.path.join(HERE, "singlet-handedness.witness.json"), q0_stamped(dict(probe="inter_alpha_dirac_split/singlet_handedness", result=out), "proton"), indent=1, default=_j)
