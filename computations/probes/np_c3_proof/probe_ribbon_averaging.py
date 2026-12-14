"""Ribbon-category averaging options A1-A6 (PREREGISTRATION-ribbon-averaging.md, commit a8941de04).
sympy exact for identities and series; mpmath 50 dps at the pin. m_p/m_e is the CAL-1 pin; others comparison only."""
import json, pathlib
import sympy as sp
import mpmath as mp
mp.mp.dps = 50
q = sp.symbols("q", positive=True)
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
vol = 2*mp.clsin(2, mp.pi/3); MP_ME = mp.mpf("1836.152673426"); me = mp.mpf("0.51099895069")
CMP_MU, CMP_DNP = mp.mpf("206.7682830"), mp.mpf("1.29333205")
def f(e):
    fn = sp.lambdify(q, e, "mpmath")
    return lambda x: fn(x)
fac3 = f(two*br(3)); A1 = opts["A1 whole, quantum dims (current tr_M)"]
res = {}
for name, e in opts.items():
    F = f(e)
    mpme = lambda x: 2*((vol/(1 - 1/x)**2)*abs(F(x))*fac3(x)/x**3 - 6)
    qq = mp.findroot(lambda x: mpme(x) - MP_ME, mp.mpf("1.11"))
    hb = 1 - 1/qq
    # n-p cell with the K2 unit, using this option's nucleon-sector value X (sector value = h*X)
    X = e if "A5" in name else t/3 if name.startswith(("A1", "A2", "A3", "A4")) else e
    Xn = f(X)(qq)
    cell = (qq + 1/qq)*qq**2*Xn/(1 - hb**2)*me
    ser = sp.series(sp.simplify(e - A1), q, 1, 5).removeO()
    res[name] = {"value_at_q=1": str(sp.limit(e, q, 1)),
                 "minus_A1_series_(q-1)": str(sp.expand(ser)),
                 "q0_resolved": mp.nstr(qq, 18),
                 "muon_carrier_vs_CODATA_%": mp.nstr(100*((vol/hb**2)/CMP_MU - 1), 6),
                 "np_cell_MeV_(K2 unit, at this q0)": mp.nstr(cell, 10),
                 "np_vs_CODATA_%": mp.nstr(100*(cell/CMP_DNP - 1), 6)}
out["options"] = res
pathlib.Path(__file__).with_name("result_ribbon_averaging.json").write_text(json.dumps(out, indent=2, default=str) + "\n")
print(json.dumps(out, indent=2, default=str))
