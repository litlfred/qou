"""n^-3 law of the Lamb splitting L_n = E(nS1/2) - E(nP1/2), read off NIST labelled levels (H I, D I).
Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-13-lamb-n3-preregistration.md (cc084dc13, before this run).
Scope (a). mpmath; no constants. Many NIST values are QED theory (stated in the preregistration)."""
import json, os, sys
import mpmath as mp
ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
S = lambda x: mp.nstr(x, 6)
def table(f):
    return {(x["n"], x["l"], x["j2"]): x for x in json.load(open(os.path.join(ROOT, f)))["levels"]}
def analyse(tab):
    pts = []
    for n in range(2, 13):
        s, p = tab.get((n, "s", 1)), tab.get((n, "p", 1))
        if not (s and p): continue
        L = mp.mpf(s["E"]) - mp.mpf(p["E"])
        sig = mp.sqrt(mp.mpf(s["unc"])**2 + mp.mpf(p["unc"])**2)
        if sig == 0: sig = mp.mpf("1e-9")
        pts.append({"n": n, "L": L, "sig": sig, "n3L": n**3 * L})
    good = [r for r in pts if r["sig"] / r["L"] < mp.mpf("0.01")]
    mean = sum(r["n3L"] for r in good) / len(good)
    n1 = max(abs(r["n3L"] / mean - 1) for r in good)
    # weighted LS of y = ln L on x = ln n, weights 1/(sig/L)^2
    w = [(r["L"] / r["sig"])**2 for r in pts]; x = [mp.log(r["n"]) for r in pts]; y = [mp.log(r["L"]) for r in pts]
    W = sum(w); xb = sum(a * b for a, b in zip(w, x)) / W; yb = sum(a * b for a, b in zip(w, y)) / W
    Sxx = sum(a * (b - xb)**2 for a, b in zip(w, x)); slope = sum(a * (b - xb) * (c - yb) for a, b, c in zip(w, x, y)) / Sxx
    resid = [c - (yb + slope * (b - xb)) for b, c in zip(x, y)]
    chi2 = sum(a * r**2 for a, r in zip(w, resid)); dof = len(pts) - 2
    sslope = mp.sqrt(1 / Sxx) * mp.sqrt(max(chi2 / dof, 1))
    return {"points": [{"n": r["n"], "L_cm-1": S(r["L"]), "rel_unc": S(r["sig"] / r["L"]), "n3L": S(r["n3L"])} for r in pts],
            "N1_levels": [r["n"] for r in good], "N1_max_rel_dev_from_mean": S(n1), "N1_held": bool(n1 < mp.mpf("0.05")),
            "slope": S(slope), "slope_sigma_scaled": S(sslope), "chi2_per_dof": S(chi2 / dof),
            "N2_held": bool(mp.mpf(-3.1) <= slope <= mp.mpf(-2.9) and abs(slope + 2) > 3 * sslope and abs(slope + 4) > 3 * sslope)}
out = {"H": analyse(table("computations/data/nist-asd-h-i/levels-labelled.json")),
       "D": analyse(table("computations/data/nist-asd-d-i-levels.json"))}
out["N3_held"] = out["D"]["N1_held"]
json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
