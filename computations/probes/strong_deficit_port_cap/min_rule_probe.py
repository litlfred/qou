"""P = 3 with the MIN of the vertex caps on every simplex (edges, faces, tets, hinges) vs production's
geometric mean (diagnostic; thread "Test the nuclear binding conjectures", 2026-12-04)."""
import os, json
HERE = os.path.dirname(os.path.abspath(__file__))
import sys; sys.path.insert(0, HERE)
import strong_deficit_port_cap_probe as S
mp, TB = S.mp, S.TB
OLD = """            prod = cap_v[idxs[0]]
            for ix in idxs[1:]:
                prod = prod * cap_v[ix]
            val = mp.sqrt(prod) if expo is None else prod ** expo"""
NEW = """            val = min(cap_v[ix] for ix in idxs)"""
assert S.SRC.count(OLD) == 1
ns = dict(TB.__dict__); exec(S.SRC.replace(OLD, NEW), ns)
MIN_FN, GEO_FN = ns["precompute_complex_for_a"], S.ORIG
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV
COMP = S.COMP
s = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
rows = [(int(e["Z"]), int(e["N"]), mp.mpf(str(e["binding_energy_total_keV"])) / 1000) for e in ame
        if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None]
res = {}
for name, fn in (("geometric_mean_production", GEO_FN), ("min_rule", MIN_FN)):
    TB.precompute_complex_for_a = fn
    ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=430)
    out = []
    for Z, N, Bame in rows:
        st = ev.evaluate(Z, N)["b_strong_MeV"]; C = mp.mpf(coulomb_energy_mev(Z, Z + N))
        out.append({"A": Z + N, "Z": Z, "st": st, "B": st - C, "Bame": Bame})
    r = {"all": S.stats(out, "B")}
    for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
        r[f"{lo}-{hi}"] = S.stats([o for o in out if lo <= o["A"] <= hi], "B")
    for A0, Z0 in ((4, 2), (16, 8), (40, 20), (56, 26), (120, 50), (208, 82)):
        o = [x for x in out if x["A"] == A0 and x["Z"] == Z0]
        if o: r[f"strong_{Z0}_{A0}_MeV"] = mp.nstr(o[0]["st"], 8)
    res[name] = r
    print(name, S.pformat(r) if hasattr(S, "pformat") else r, flush=True)
m, g = res["min_rule"], res["geometric_mean_production"]
data = {"count": m["all"]["n"], "mean_abs_pct": mp.nstr(mp.mpf(m["all"]["mean_abs"]) * 100, 6),
        "median_abs_pct": mp.nstr(mp.mpf(m["all"]["median_abs"]) * 100, 6),
        "production_same_coulomb_mean_abs_pct": mp.nstr(mp.mpf(g["all"]["mean_abs"]) * 100, 6),
        "production_same_coulomb_median_abs_pct": mp.nstr(mp.mpf(g["all"]["median_abs"]) * 100, 6),
        "status": "Conditional on QOU.Nuclear.NuclearBindingConjectures.PerNucleonPortBudget (no instance); "
                  "owner card 2026-12-04 'Add it as a Conditional row'",
        "coulomb": "corpus coulomb_energy_mev (same for both columns)"}
for b in ("2-16", "17-56", "57-150", "151-400"):
    data[f"signed_pct_{b}"] = mp.nstr(mp.mpf(m[b]["mean_signed"]) * 100, 5)
S.atomic_write_json(os.path.join(HERE, "min-rule-simplex-cap.witness.json"), {
    "description": __doc__, "exploratory": False, "q0Anchor": "proton", "data": data, "results": res})
