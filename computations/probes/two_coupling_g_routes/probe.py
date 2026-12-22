"""Three-route test for two-coupling g. Preregistration beside this file. mpmath, no float64; comparison only, scope (a)."""
import json, pathlib, itertools
from mpmath import mp, mpf, pi, log, sqrt
import qou_substrate.precision as _P; _P.set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
HERE = pathlib.Path(__file__).resolve().parent
r = json.loads((HERE.parent / "two_coupling_scale_g" / "result.json").read_text(), parse_float=str)
A = r["bands_A"]; g = [mpf(x) for x in r["T1_g_needed_over_E0_at_band"]]
spread = lambda v: max(v) / min(v)
out = {"label": "comparison only; scope (a); nothing wired"}
out["R1_spread_g_times_Aminus1"] = mp.nstr(spread([x * (a - 1) for x, a in zip(g, A)]), 6)
out["R1_spread_g_times_A"] = mp.nstr(spread([x * a for x, a in zip(g, A)]), 6)
out["R1_spread_g_over_A_over_2"] = mp.nstr(spread([x / (mpf(a) / 2) for x, a in zip(g, A)]), 6)
out["R1_pass_bar_1.3"] = bool(min(spread([x * (a - 1) for x, a in zip(g, A)]), spread([x * a for x, a in zip(g, A)])) <= mpf("1.3"))
W = mpf("1.34466"); G0 = W / 12; rho_c = 1 / (8 * pi * G0)
rho = mpf("0.7860815798587181991564887266363847301127"); q = q_at()  # proton pin, full precision (was a 16-digit literal)
base = {"1/G0": 1 / G0, "G0": G0, "8pi": 8 * pi, "1/8pi": 1 / (8 * pi), "dimq27": mpf("29.43"), "q(q-1)": q * (q - 1), "4(1+rho)": 4 * (1 + rho)}
vals = {}
for (a, x), (b, y) in itertools.combinations_with_replacement(base.items(), 2):
    vals[f"{a}*{b}"] = x * y
vals.update({f"{k}": v for k, v in base.items()})
tgt = sum(g) / 4
hits = {k: mp.nstr(v, 6) for k, v in vals.items() if abs(v / tgt - 1) <= mpf("0.10")}
lg = [log(v) for v in vals.values()]; sp = max(lg) - min(lg)
null = len(vals) * (log(mpf("1.1")) - log(mpf("0.9"))) / sp
out["R3"] = {"G0": mp.nstr(G0, 6), "core_ratio": mp.nstr(rho_c, 6), "mean_g_over_E0": mp.nstr(tgt, 6), "N": len(vals), "hits": hits,
             "n_hits": len(hits), "null_expected": mp.nstr(null, 5), "null_plus_2sigma": mp.nstr(null + 2 * sqrt(null), 5)}
out["R2"] = "untried, no run (needs a stated weight family)"
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default)); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
