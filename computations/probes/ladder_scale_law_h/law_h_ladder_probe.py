"""Pauli-ladder scale from the Law H density (local-density average of eps_F). See PREREGISTRATION.md.

Scope (a), nothing wired. g(A) = (1/A) * integral rho (rho/rho_core)^(2/3) d^3r for the Helm density (uniform core
R0 = c_fcc lambda_pi A^(1/3), Gaussian fold sigma from Law H's anchor c_eq(3) = q0^2). AME enters only via `need`.
"""
import json, os, random, sys
import mpmath as mp
here = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(here, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations"))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped  # noqa: E402
set_compute_dps(80)
from coulomb_energy import cell_coefficient  # noqa: E402  (q0^2, production)

q0sq = mp.mpf(cell_coefficient("q0sq"))
c_fcc = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * mp.mpf(3) / 2
s5 = mp.cbrt(9) * (q0sq ** 2 - c_fcc ** 2)          # 5 sigma^2 / lambda^2  (lambda units below)
sig = mp.sqrt(s5 / 5)
A_FCC = mp.mpf(json.load(open(os.path.join(ROOT, "computations/pauli-ladder-conditional.witness.json")))["data"]["inputs"]["a_kin_MeV"])

def helm(r, R0):                                      # density / rho_core
    s2 = mp.sqrt(2) * sig
    if r == 0:
        return mp.erf(R0 / s2) - mp.sqrt(2 / mp.pi) * (R0 / sig) * mp.e ** (-R0 ** 2 / (2 * sig ** 2))
    return (mp.erf((R0 - r) / s2) + mp.erf((R0 + r) / s2)) / 2 + \
        sig / (mp.sqrt(2 * mp.pi) * r) * (mp.e ** (-(R0 + r) ** 2 / (2 * sig ** 2)) - mp.e ** (-(R0 - r) ** 2 / (2 * sig ** 2)))
_g = {}
def g(A):
    if A in _g: return _g[A]
    R0 = c_fcc * mp.cbrt(A); top = R0 + 14 * sig; pts = [0, max(R0 - 4 * sig, R0 / 2), R0, R0 + 4 * sig, top]
    norm = mp.quad(lambda r: 4 * mp.pi * r * r * helm(r, R0), pts)
    num = mp.quad(lambda r: 4 * mp.pi * r * r * mp.power(max(helm(r, R0), 0), mp.mpf(5) / 3), pts)
    vol = 4 * mp.pi * R0 ** 3 / 3                     # integral of the core profile (= A / rho_core)
    _g[A] = (num / vol, norm / vol)                   # g(A), normalisation check (must be 1)
    return _g[A]

rows = json.load(open(os.path.join(ROOT, "computations/probes/g2_twist_isospin_slope/per_row.json")))
f = lambda x: mp.mpf(str(x))
r0 = [f(x["need"]) - f(x["model"]) for x in rows]; P = [f(x["pauli"]) for x in rows]
G = [g(x["A"])[0] for x in rows]
norm_err = max(abs(v[1] - 1) for v in _g.values())
LH = [p * gg for p, gg in zip(P, G)]
sse = lambda s: mp.fsum((y - v) ** 2 for y, v in zip(r0, s))
fixed = lambda a: [p * a / A_FCC for p in P]
K = {"K1_fcc": A_FCC, "K2_sphere": A_FCC * c_fcc ** 2}
rng = random.Random(20261207)
dec = [sse(fixed(mp.e ** (mp.log(30) * mp.mpf(rng.random())))) for _ in range(2000)]
sLH = sse(LH)
As = sorted(_g)
res = {"sigma_over_lambda": mp.nstr(sig, 20), "c_fcc": mp.nstr(c_fcc, 20), "max_normalisation_error": mp.nstr(norm_err, 5),
       "g_by_A": {str(A): mp.nstr(_g[A][0], 10) for A in [a for a in As if a in (6, 16, 28, 40, 65, 100, 120, 150, 200, 250)] },
       "a_eff_mean_MeV": mp.nstr(A_FCC * mp.fsum(G) / len(G), 10),
       "SSE": {"L_H": mp.nstr(sLH, 8), **{k: mp.nstr(sse(fixed(a)), 8) for k, a in K.items()}, "none": mp.nstr(sse([0] * len(r0)), 8)},
       "pct_decoys_worse_L_H": mp.nstr(mp.mpf(sum(1 for d in dec if d > sLH)) / len(dec), 4)}
mono = all(_g[As[i]][0] < _g[As[i + 1]][0] for i in range(len(As) - 1))
held = {"H1": all(0 < _g[a][0] < 1 for a in As) and mono,
        "H2": 7 <= A_FCC * mp.fsum(G) / len(G) <= 10,
        "H3": sLH < sse(fixed(K["K1_fcc"])), "H4": not (sLH < sse(fixed(K["K2_sphere"]))),
        "H5": mp.mpf(res["pct_decoys_worse_L_H"]) >= mp.mpf("0.95")}
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); print(held)
json.dump(q0_stamped({"results": res, "predictions_held": held,
                      "inputs_note": "per_row.json float64 comparison rows; g(A) by mp.quad at 80 dps",
                      "scope": "(a) diagnostic; nothing wired"}, "proton"),
          open(os.path.join(here, "law-h-ladder.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
