"""Which corpus density sets the Pauli-ladder scale? See PREREGISTRATION.md. Scope (a), nothing wired.

The ladder step is linear in eps_F, so a candidate kinetic scale a gives step = pauli * a / A_FCC, with
A_FCC = 11.6732 MeV the ruled value baked into per_row.json's `pauli`. AME enters only via `need` (comparison).
"""
import json, os, random, sys
import mpmath as mp
here = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(here, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations"))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped  # noqa: E402
set_compute_dps(80)
from coulomb_energy import cell_coefficient  # noqa: E402  (c = q0^2, production)

w = json.load(open(os.path.join(ROOT, "computations/pauli-ladder-conditional.witness.json")))["data"]["inputs"]
A_FCC = mp.mpf(w["a_kin_MeV"])
r0_fcc_over_lpi = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * mp.mpf(3) / 2
A_SPH = A_FCC * r0_fcc_over_lpi ** 2                      # a ~ 1/r0^2
c = mp.mpf(cell_coefficient("q0sq"))
A_COUL = A_SPH / c ** 2
A_BAND = A_FCC / mp.mpf("2.4366")                        # DOS mass, audit 2026-12-06 (4 digits as published there)
cands = {"K1_fcc": A_FCC, "K2_sphere": A_SPH, "K3_coulomb_cell": A_COUL, "K4_lattice_band": A_BAND}

rows = json.load(open(os.path.join(ROOT, "computations/probes/g2_twist_isospin_slope/per_row.json")))
f = lambda x: mp.mpf(str(x))
def run(sel):
    r0 = [f(x["need"]) - f(x["model"]) for x in sel]; P = [f(x["pauli"]) for x in sel]
    sse = lambda a: mp.fsum((y - p * a / A_FCC) ** 2 for y, p in zip(r0, P))
    a_star = A_FCC * mp.fsum(y * p for y, p in zip(r0, P)) / mp.fsum(p * p for p in P)
    rng = random.Random(20261207)
    dec = [sse(mp.e ** (mp.log(1) + (mp.log(30) - mp.log(1)) * mp.mpf(rng.random()))) for _ in range(2000)]
    out = {k: {"a_MeV": mp.nstr(a, 10), "SSE": mp.nstr(sse(a), 8),
               "pct_decoys_worse": mp.nstr(mp.mpf(sum(1 for d in dec if d > sse(a))) / len(dec), 4)} for k, a in cands.items()}
    out["a_star_diagnostic_MeV"] = mp.nstr(a_star, 10); out["SSE_zero"] = mp.nstr(sse(0), 8)
    out["order"] = sorted(cands, key=lambda k: sse(cands[k]))
    return out
res = {"all": run(rows), "odd_A": run([x for x in rows if x["A"] % 2 == 1])}
order = res["all"]["order"]; pcts = {k: mp.mpf(res["all"][k]["pct_decoys_worse"]) for k in cands}
held = {"Q1": order[0] != "K1_fcc",
        "Q2": A_BAND < mp.mpf(res["all"]["a_star_diagnostic_MeV"]) < A_FCC,
        "Q3": not any(pcts[k] >= mp.mpf("0.99") and all(pcts[j] < mp.mpf("0.5") for j in cands if j != k) for k in cands),
        "Q4": res["odd_A"]["order"] == order}
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); print(held)
_awj(os.path.join(here, "ladder-scale-density.witness.json"), q0_stamped({"results": res, "predictions_held": held, "c_coulomb_cell": mp.nstr(c, 20),
                      "inputs_note": "per_row.json float64 comparison rows; candidate scales at 80 dps",
                      "scope": "(a) diagnostic; nothing wired"}, "proton"), indent=1, default=_mpf_strict_json_default)
