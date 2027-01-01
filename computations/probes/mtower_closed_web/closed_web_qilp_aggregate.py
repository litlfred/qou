"""Aggregate step-2 states: R1 q-ILP pick (fewest crossings), R2 energy pick (largest B_A),
R3 Z(q0)-average (weight 1, labelled probe), and the saturated webs K_A. Writes closed-web-qilp.witness.json."""
import os, sys, json, glob
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..")))
import mtower_colour_fidelity as MC  # noqa: E402
mp = MC.mp
q = MC.load_q_50dps()[0]
S = {}
for p in glob.glob(os.path.join(HERE, "states", "state-*.json")):
    d = json.load(open(p))
    # Step 2 is the herm chart only. Later steps write state-<chart>-K<K>-... files into
    # the same folder (commits 55ae6c469d, 343dac9762), which the glob also matches; mixing
    # them in moved every reading (bean qou-7aum, 2026-12-27).
    if d.get("chart", "herm") != "herm":
        continue
    S.setdefault(d["A"], []).append(d)
B = lambda d: mp.mpf(d["B_by_K"][-1])
B2 = B(S[2][0])
out = {"K": S[2][0]["K"], "B2": mp.nstr(B2, 12), "states": {}, "readings": {}}
for A in (3, 4):
    st = sorted(S.get(A, []), key=lambda d: d["mask"])
    out["states"][A] = [{"loop_edges": d["loop_edges"], "cost": d["cost"],
                         "BA_over_B2": mp.nstr(B(d) / B2, 6)} for d in st]
    if not st:
        continue
    r1 = min(st, key=lambda d: (d["cost"], d["mask"]))
    r2 = max(st, key=B)
    Z = sum(q ** -d["cost"] for d in st)
    r3 = sum(q ** -d["cost"] * B(d) for d in st) / Z
    sat = max(st, key=lambda d: d["mask"])
    out["readings"][A] = {
        "R1_qILP_pick": {"loop_edges": r1["loop_edges"], "ratio": mp.nstr(B(r1) / B2, 6)},
        "R2_energy_pick": {"loop_edges": r2["loop_edges"], "ratio": mp.nstr(B(r2) / B2, 6)},
        "R3_Z_average": mp.nstr(r3 / B2, 6),
        "R1_share_of_Z": mp.nstr(q ** -r1["cost"] / Z, 4),
        "saturated_K_A": mp.nstr(B(sat) / B2, 6)}
out["ame"] = {"3": "3.81", "4": "12.72"}
print(json.dumps(out, indent=1))
_wit = {"description": __doc__, "exploratory": True, "q0Anchor": "proton", "data": out}
sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python")))
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402  provenance stamp (bean qou-7aum)
_wit.setdefault("scriptFile", os.path.basename(__file__))
_WB.stamp_staleness_metadata(_wit, script_path=__file__, engine="mpmath " + __import__("mpmath").__version__,
                             q0_anchor="proton")
json.dump(_wit, open(os.path.join(HERE, "closed-web-qilp.witness.json"), "w"), indent=1)
