"""Pair-mean impact diagnostic (PREREGISTRATION-pair-mean-impact.md). mpmath 50 dps. CODATA/AME: pin and comparison only."""
import json, pathlib
import mpmath as mp
mp.mp.dps = 50
vol = 2*mp.clsin(2, mp.pi/3)
MP_ME = mp.mpf("1836.152673426")          # CAL-1 pin (CODATA 2022)
cmp = {"m_mu/m_e": mp.mpf("206.7682830"), "dnp_MeV": mp.mpf("1.29333205"), "Qbeta_MeV": mp.mpf("0.78233")}
me = mp.mpf("0.51099895069")
two = lambda q: q + 1/q
t = lambda q: 3 - (q - 1/q)**4*(q**2 + 1 + q**-2)
trM = lambda q: (q**3 + q**-3 + two(q)*t(q))/two(q)**3
pair = lambda q: two(q)*t(q)/6
fac3 = lambda q: two(q)*(q**2 + 1 + q**-2)
hb = lambda q: 1 - 1/q
mp_me = lambda q, F: 2*((vol/hb(q)**2)*abs(F(q))*fac3(q)/q**3 - 6)
q0 = mp.findroot(lambda q: mp_me(q, trM) - MP_ME, mp.mpf("1.11"))
q1 = mp.findroot(lambda q: mp_me(q, pair) - MP_ME, mp.mpf("1.11"))
def rows(q):
    T = 1/(1 - hb(q)**2)
    dnp = two(q)*q**2*(t(q)/3)*T*me
    return {"m_mu/m_e": vol/hb(q)**2, "dnp_MeV": dnp, "Qbeta_MeV": dnp - me}
out = {"q0_current": mp.nstr(q0, 25), "q0_pair_mean": mp.nstr(q1, 25), "shift": mp.nstr(q1 - q0, 10)}
for name, q in [("at_q0_current", q0), ("at_q0_pair_mean", q1)]:
    r = rows(q)
    out[name] = {k: {"value": mp.nstr(v, 12), "vs_comparison_%": mp.nstr(100*(v/cmp[k] - 1), 6)} for k, v in r.items()}
pathlib.Path(__file__).with_name("result_pair_mean_impact.json").write_text(json.dumps(out, indent=2) + "\n")
print(json.dumps(out, indent=2))
