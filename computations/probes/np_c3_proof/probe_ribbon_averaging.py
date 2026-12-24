"""Ribbon-category averaging options A1-A6 (PREREGISTRATION-ribbon-averaging.md, commit a8941de04).
sympy exact for identities and series; exact rational bracket at the pin (_exact_pin.pin_q). m_p/m_e is the CAL-1 pin; others comparison only."""
import json, pathlib, sys
import sympy as sp
sys.path.insert(0, str(pathlib.Path(__file__).parent))
from _exact_pin import q, VOL_MID as vol, ME as me, pin_q, show
br = lambda n: sp.simplify((q**n - q**-n)/(q - 1/q))
two, four = br(2), br(4)
t = 3 - (q - 1/q)**4*br(3)
chi3, chi21 = sp.Integer(1), t - 1
opts = {
    "A1 whole, quantum dims (current tr_M)": (four*chi3 + two*chi21)/two**3,
    "A2 whole, classical dims": (4*chi3 + 2*chi21)/8,
    "A3 weight sector per state t/3": t/3,
    "A4 nucleon pair mean [2]t/6": two*t/6,
    "A5/A6 nucleon isotypic block (t-1)/2": chi21/2,
}
out = {"identity_[2]^3=[4]+2[2]": sp.simplify(two**3 - four - 2*two) == 0}
trM_corpus = (q**3 + q**-3 + two*t)/two**3
out["A1_equals_corpus_trM"] = sp.simplify(opts["A1 whole, quantum dims (current tr_M)"] - trM_corpus) == 0
CMP_MU, CMP_DNP = sp.Rational("206.7682830"), sp.Rational("1.29333205")
A1 = opts["A1 whole, quantum dims (current tr_M)"]
res = {}
for name, e in opts.items():
    qq = pin_q(e)
    hb = 1 - 1/qq
    # n-p cell with the K2 unit, using this option's nucleon-sector value X (sector value = h*X)
    X = e if "A5" in name else t/3 if name.startswith(("A1", "A2", "A3", "A4")) else e
    Xn = X.xreplace({q: qq})
    cell = (qq + 1/qq)*qq**2*Xn/(1 - hb**2)*me
    ser = sp.series(sp.simplify(e - A1), q, 1, 5).removeO()
    res[name] = {"value_at_q=1": str(sp.limit(e, q, 1)),
                 "minus_A1_series_(q-1)": str(sp.expand(ser)),
                 "q0_resolved": show(qq, 18),
                 "muon_carrier_vs_CODATA_%": show(100*((vol/hb**2)/CMP_MU - 1), 6),
                 "np_cell_MeV_(K2 unit, at this q0)": show(cell, 10),
                 "np_vs_CODATA_%": show(100*(cell/CMP_DNP - 1), 6)}
out["options"] = res
pathlib.Path(__file__).with_name("result_ribbon_averaging.json").write_text(json.dumps(out, indent=2, default=str) + "\n")
print(json.dumps(out, indent=2, default=str))
