"""Pair-mean impact diagnostic (PREREGISTRATION-pair-mean-impact.md). Exact rationals; q0 by an exact
rational bracket (_exact_pin.pin_q); values evaluated once at the end. CODATA/AME: pin and comparison only."""
import json, pathlib, sys
import sympy as sp
sys.path.insert(0, str(pathlib.Path(__file__).parent))
from _exact_pin import q, VOL_MID as vol, ME as me, pin_q, show

cmp = {"m_mu/m_e": sp.Rational("206.7682830"), "dnp_MeV": sp.Rational("1.29333205"), "Qbeta_MeV": sp.Rational("0.78233")}
two = q + 1/q
t = 3 - (q - 1/q)**4*(q**2 + 1 + q**-2)
trM = (q**3 + q**-3 + two*t)/two**3
pair = two*t/6
q0 = pin_q(trM)
q1 = pin_q(pair)
def rows(x):
    hb = 1 - 1/x
    T = 1/(1 - hb**2)
    dnp = (two*q**2*(t/3)).xreplace({q: x})*T*me
    return {"m_mu/m_e": vol/hb**2, "dnp_MeV": dnp, "Qbeta_MeV": dnp - me}
out = {"q0_current": show(q0, 25), "q0_pair_mean": show(q1, 25), "shift": show(q1 - q0, 10)}
for name, x in [("at_q0_current", q0), ("at_q0_pair_mean", q1)]:
    r = rows(x)
    out[name] = {k: {"value": show(v, 12), "vs_comparison_%": show(100*(v/cmp[k] - 1), 6)} for k, v in r.items()}
pathlib.Path(__file__).with_name("result_pair_mean_impact.json").write_text(json.dumps(out, indent=2) + "\n")
print(json.dumps(out, indent=2))
