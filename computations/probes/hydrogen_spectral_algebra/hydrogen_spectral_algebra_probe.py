"""Exact algebraic relations on the spectral side of hydrogen and H2/HD/D2.
Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-13-preregistration.md (committed f0235077f before this run).
Scope (a): empirical comparison only. mpmath throughout; no fitted constant, no masses in relation B."""
import json, os, sys
import mpmath as mp
ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
S = lambda x: mp.nstr(x, 12)
out = {}
# ---- Relation A: E(n)/E(2) = (1 - 1/n^2)/(3/4)
lv = json.load(open(os.path.join(ROOT, "computations/data/nist-asd-h-i/lyman-upper-levels.json")))["Ek_cm1"]
E = [mp.mpf(x) for x in lv]
E2 = mp.mpf("82258.9191133")  # 2p_1/2 as listed (preregistered reference)
R_guess = E2 / (mp.mpf(3) / 4)   # used ONLY to attach the integer label n
rows = []
for e in E:
    n = int(mp.nint(1 / mp.sqrt(1 - e / R_guess)))
    rat = (1 - mp.mpf(1) / n**2) / (mp.mpf(3) / 4)
    dev = (e / E2) / rat - 1
    rows.append({"Ek": S(e), "n": n, "dev": mp.nstr(dev, 4)})
devs = [abs(mp.mpf(r["dev"])) for r in rows]
q0 = mp.mpf("1.1099785827513808075916690956107688798744991218736")
qn = lambda n: (q0**n - q0**-n) / (q0 - 1 / q0)
qrat = (1 - 1 / qn(3)**2) / (1 - 1 / qn(2)**2)
meas3 = [mp.mpf(r["Ek"]) for r in rows if r["n"] == 3][0] / E2
out["A"] = {"levels": rows, "n_values": sorted({r["n"] for r in rows}), "max_abs_dev": mp.nstr(max(devs), 4),
            "A1_held": bool(max(devs) <= mp.mpf("2e-5")), "A2_held": bool(max(devs) > mp.mpf("1e-7")),
            "A3_qdim_miss_n3": mp.nstr(qrat / meas3 - 1, 6), "A3_held": bool(abs(qrat / meas3 - 1) > mp.mpf("0.01"))}
# ---- Relation B: Z(H2) + Z(D2) - 2 Z(HD) = 0
def load(k):
    c = json.load(open(os.path.join(ROOT, f"computations/data/nist-webbook-{k}/constants.json")))
    return {a: mp.mpf(str(b)) for a, b in (c.get("X_state") or c["X_1Sigma_g_plus"]).items()}
H2, HD, D2 = load("h2"), load("deuterium-hydride"), load("deuterium")
charges = {"B_e": lambda c: c["B_e"], "omega_e^2": lambda c: c["omega_e"]**2, "omega_e x_e": lambda c: c["omega_e_x_e"],
           "alpha_e^(2/3)": lambda c: c["alpha_e"]**(mp.mpf(2) / 3), "D_e^(1/2)": lambda c: mp.sqrt(c["D_e_centrifugal"])}
tol = {"B_e": "5e-4", "omega_e^2": "2e-3", "omega_e x_e": "3e-2", "alpha_e^(2/3)": "3e-2", "D_e^(1/2)": "3e-2"}
r = lambda f: (f(H2) + f(D2)) / (2 * f(HD)) - 1
out["B"] = {k: {"r": mp.nstr(r(f), 5), "tol": tol[k], "held": bool(abs(r(f)) <= mp.mpf(tol[k]))} for k, f in charges.items()}
wrong = {"omega_e (charge mu^-1/2)": lambda c: c["omega_e"], "1/B_e (charge mu)": lambda c: 1 / c["B_e"]}
out["B2"] = {k: {"r": mp.nstr(r(f), 5), "held": bool(abs(r(f)) > mp.mpf("0.02"))} for k, f in wrong.items()}
out["B3_held"] = bool(abs(r(charges["B_e"])) > mp.mpf("1e-6"))
print(json.dumps({k: v for k, v in out.items() if k != "A"} | {"A": {k: v for k, v in out["A"].items() if k != "levels"}}, indent=1, default=_mpf_strict_json_default))
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "hydrogen_spectral_algebra_probe.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
