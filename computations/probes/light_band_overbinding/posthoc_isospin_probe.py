"""POST-HOC follow-up (not preregistered) to light_band_overbinding_probe.py: after C1 showed the
light-band overbinding sits entirely in |N-Z| >= 2 rows, measure how much of it the isospin
structure of the bond carries. Counterfactuals are diagnostics, never candidates for production."""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import light_band_overbinding_probe as L
mp = L.mp
s = json.load(open(os.path.join(L.COMP, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(L.COMP, "data", "ame2020.json")), parse_float=str)["entries"]
ev = L.TB.TetrahedralSimplicialEvaluator(L.q_at(85), mp.mpf(str(L.M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=60)
out = {"b_pair_MeV": L.N(ev.b_pair_mev, 8), "w_like_over_pn": L.N(ev.w_like_ratio, 8)}
rows = []
for e in ame:
    A = int(e["A"])
    if A < 2 or A > 16 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    Z, Nn = int(e["Z"]), int(e["N"])
    k = L.comps(ev, Z, Nn)
    rows.append(dict(Z=Z, N=Nn, A=A, B=mp.mpf(str(e["binding_energy_total_keV"])) / 1000,
                     C=mp.mpf(L.coulomb_energy_mev(Z, A, cell="one")), **k))
# like-edge and pn-edge weights
for r in rows:
    r["S"] = r["E"] + r["F"] + r["T"] + r["H"]
    pn_w = r["E_pn_part"] / (ev.b_pair_mev - ev.b_pair_mev * ev.w_like_ratio)
    r["pn_w"], r["like_w"] = pn_w, r["edge_weight"] - pn_w
    # counterfactuals on the edge term only
    r["S_blind"] = ev.b_pair_mev * r["edge_weight"] + r["F"] + r["T"] + r["H"]       # like = pn
    r["S_pnonly"] = ev.b_pair_mev * pn_w + r["F"] + r["T"] + r["H"]                    # like bonds unbound
def err(r, S): return (S - r["C"] - r["B"]) / r["B"]
bands = {"|N-Z|<=1": lambda r: abs(r["N"] - r["Z"]) <= 1, "|N-Z|>=2": lambda r: abs(r["N"] - r["Z"]) >= 2, "all": lambda r: True}
for lab, f in bands.items():
    sel = [r for r in rows if f(r)]
    out[lab] = {k: L.N(L.mean(err(r, r[s_]) for r in sel), 4) for k, s_ in
                [("production", "S"), ("like=pn (diag)", "S_blind"), ("pn-only (diag)", "S_pnonly")]}
    out[lab]["n"] = len(sel)
    out[lab]["like_edge_share_of_S"] = L.N(L.mean(ev.b_pair_mev * ev.w_like_ratio * r["like_w"] / r["S"] for r in sel), 4)
# parity inside |N-Z|>=2
for lab, pz, pn in [("ee", 0, 0), ("oo", 1, 1)]:
    sel = [r for r in rows if abs(r["N"] - r["Z"]) >= 2 and r["Z"] % 2 == pz and r["N"] % 2 == pn]
    out[f"|N-Z|>=2 {lab}"] = {"n": len(sel), "mean_signed": L.N(L.mean(err(r, r["S"]) for r in sel), 4)}
sel = [r for r in rows if abs(r["N"] - r["Z"]) >= 2 and r["A"] % 2]
out["|N-Z|>=2 oddA"] = {"n": len(sel), "mean_signed": L.N(L.mean(err(r, r["S"]) for r in sel), 4)}
# isobar chains: strong part vs AME + C across an A, to see the symmetry-energy slope
chains = {}
for A in (6, 8, 10, 12, 14, 16):
    chains[A] = [{"Z": r["Z"], "N": r["N"], "S": L.N(r["S"], 5), "B_ame+C": L.N(r["B"] + r["C"], 5),
                  "like_w": L.N(r["like_w"], 4), "pn_w": L.N(r["pn_w"], 4), "F+T+H": L.N(r["F"] + r["T"] + r["H"], 5)}
                 for r in sorted(rows, key=lambda r: r["Z"]) if r["A"] == A]
out["isobar_chains"] = chains
print(json.dumps(out, indent=1, default=str))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"description": "POST-HOC isospin decomposition of light-band overbinding (diagnostic counterfactuals only).",
            "exploratory": True, "posthoc": True, "q0Anchor": "proton", "bean": "qou-h1e0", "results": out}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
L.atomic_write_json(os.path.join(HERE, "light-band-isospin-posthoc.witness.json"), _payload)
