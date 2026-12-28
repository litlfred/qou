"""A3: slope of ln L_n (L_n = E(nS1/2) - E(nP1/2)) over n = 2..12 in the F2 model, with the so(4,2) Bethe logs.

Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-19-all-four-attacks-preregistration.md, item A3
(prediction: model slope within 0.0005 of the measured -2.9911 of lamb_n3_probe). Scope (a). mpmath only.
The S-state ln k0 come from bethe_log_so42_probe.py (values pasted below with the run that produced them);
the P-state ln k0 stay the n <= 8 table of hydrogen_fine_structure_lamb_probe.py, with n >= 9 held at n = 8.
Weights: the NIST uncertainties of lamb_n3_probe, so model and measured slopes are the same statistic."""
import json, os, runpy, sys
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
HERE = os.path.dirname(os.path.abspath(__file__))
fs = runpy.run_path(os.path.join(HERE, "hydrogen_fine_structure_lamb_probe.py"), run_name="fs")
ln3 = json.load(open(os.path.join(HERE, "lamb_n3_probe.out.json")))
# so(4,2) values, bethe_log_so42_probe.py N 25 (n = 1, 2 at 55 digits, truncated here)
SO42 = {2: "2.8117698931205634472", 3: "2.7676636124918210913", 4: "2.7498118404540572854",
        5: "2.7408237278545718387", 6: "2.7356642069351053735", 7: "2.7324291291870921646", 8: "2.7302672606905891824",
        9: "2.7287511660386136088", 10: None, 11: None, 12: None}
def model(use_so42):
    orig = fs["lnk0"]
    def lnk0(n, l):
        if l == 0 and use_so42 and SO42.get(n): return mp.mpf(SO42[n])
        return orig(n, l)
    fs["energy"].__globals__["lnk0"] = lnk0
    a = fs["ALPHA_CORPUS"]
    out = {}
    for r in ln3["H"]["points"]:
        n = r["n"]
        out[n] = fs["energy"](n, 0, 1, a) - fs["energy"](n, 1, 1, a)
    fs["energy"].__globals__["lnk0"] = orig
    return out
def slope(Ls, w):
    x = [mp.log(n) for n in Ls]; y = [mp.log(Ls[n]) for n in Ls]; ww = [w[n] for n in Ls]
    W = sum(ww); xb = sum(a * b for a, b in zip(ww, x)) / W; yb = sum(a * b for a, b in zip(ww, y)) / W
    return sum(a * (b - xb) * (c - yb) for a, b, c in zip(ww, x, y)) / sum(a * (b - xb)**2 for a, b in zip(ww, x))
w = {r["n"]: 1 / mp.mpf(r["rel_unc"])**2 for r in ln3["H"]["points"]}
meas = mp.mpf(ln3["H"]["slope"])
res = {}
for tag, u in (("table", False), ("so42", True)):
    s = slope(model(u), w); res[tag] = {"slope": mp.nstr(s, 7), "minus_measured": mp.nstr(s - meas, 3), "A3_held": bool(abs(s - meas) < mp.mpf("0.0005"))}
res["measured"] = mp.nstr(meas, 6)
res["so42_used_for_n"] = [n for n, v in SO42.items() if v]
json.dump(res, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
