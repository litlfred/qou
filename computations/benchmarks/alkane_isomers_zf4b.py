#!/usr/bin/env python3
"""Alkane branching enthalpies on held-out C6 and C7 isomers (bean qou-zf4b, milestone qou-zfm0).

Route fixed in computations/benchmarks/PREREGISTRATION_alkane_isomers_zf4b.md (committed
before this script). Route T3 is the Table 3.3b track B3 formula of
computations/chemistry/organic_toolbox_95dps.py, unchanged; w_gem and w_gauche are read from
its witness. Status: Conditional on conj:organic-gb-confinement-toolbox-hypothesis.

Comparison target: NIST Chemistry WebBook (SRD 69), gas-phase standard enthalpy of formation,
the first value listed under "Gas phase thermochemistry data", with its original reference,
https://webbook.nist.gov/cgi/cbook.cgi?ID=<CAS id>&Units=SI&Mask=1 , accessed 2026-12-19.
Values are cited per molecule below and are used only in this comparison. Exact rationals.
"""
from __future__ import annotations
import json
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
TOOLBOX = HERE.parent / "chemistry" / "organic-toolbox-95dps.witness.json"
scales = json.loads(TOOLBOX.read_text())["data"]["substrate_and_atomic_scales"]
W_GEM, W_GAUCHE = F(scales["w_gem_r2_kJmol"]), F(scales["w_gauche_r3_kJmol"])
BAR = F(2)  # kJ/mol, Table 3.3b B3 bar


def path(n):
    return [(i, i + 1) for i in range(n - 1)]


# name -> (n_C, edges, WebBook CAS id, dfH gas kJ/mol (first listed), reference)
MOL = {
    "n-butane": (4, path(4), "C106978", "-125.6", "Pittam and Pilcher, 1972"),
    "isobutane": (4, [(0, 1), (0, 2), (0, 3)], "C75285", "-134.2", "Pittam and Pilcher, 1972"),
    "n-pentane": (5, path(5), "C109660", "-146.8", "Good, 1970"),
    "isopentane": (5, path(4) + [(1, 4)], "C78784", "-153.7", "Good, 1970"),
    "neopentane": (5, [(0, 1), (0, 2), (0, 3), (0, 4)], "C463821", "-167.9", "Good, 1970"),
    "n-hexane": (6, path(6), "C110543", "-167.1", "Good and Smith, 1969"),
    "2-methylpentane": (6, path(5) + [(1, 5)], "C107835", "-174.3", "Prosen and Rossini, 1945"),
    "3-methylpentane": (6, path(5) + [(2, 5)], "C96140", "-171.6", "Prosen and Rossini, 1945"),
    "2,2-dimethylbutane": (6, path(4) + [(1, 4), (1, 5)], "C75832", "-185.6", "Prosen and Rossini, 1945"),
    "2,3-dimethylbutane": (6, path(4) + [(1, 4), (2, 5)], "C79298", "-177.8", "Prosen and Rossini, 1945"),
    "n-heptane": (7, path(7), "C142825", "-187.8", "Prosen and Rossini, 1945"),
    "2-methylhexane": (7, path(6) + [(1, 6)], "C591764", "-195.0", "Prosen and Rossini, 1945"),
    "3-methylhexane": (7, path(6) + [(2, 6)], "C589344", "-192.3", "Prosen and Rossini, 1945"),
    "3-ethylpentane": (7, path(5) + [(2, 5), (5, 6)], "C617787", "-189.7", "Prosen and Rossini, 1945"),
    "2,2-dimethylpentane": (7, path(5) + [(1, 5), (1, 6)], "C590352", "-206.2", "Prosen and Rossini, 1945"),
    "2,3-dimethylpentane": (7, path(5) + [(1, 5), (2, 6)], "C565593", "-199.2", "Prosen and Rossini, 1945"),
    "2,4-dimethylpentane": (7, path(5) + [(1, 5), (3, 6)], "C108087", "-202.1", "Prosen and Rossini, 1945"),
    "3,3-dimethylpentane": (7, path(5) + [(2, 5), (2, 6)], "C562492", "-201.5", "Prosen and Rossini, 1945"),
    "2,2,3-trimethylbutane": (7, path(4) + [(1, 4), (1, 5), (2, 6)], "C464062", "-204.8", "Prosen and Rossini, 1945"),
}
STRAIGHT = {4: "n-butane", 5: "n-pentane", 6: "n-hexane", 7: "n-heptane"}
HELD_OUT = {6, 7}


def g(ku, kv):  # toolbox gauche floor, organic_toolbox_95dps.py g_min_edge
    du, dv = max(0, ku - 1), max(0, kv - 1)
    return du * dv - min(du, dv)


def counts(n, edges):
    deg = [0] * n
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
    assert len(edges) == n - 1 and max(deg) <= 4
    return sum(d * (d - 1) // 2 for d in deg), sum(g(deg[u], deg[v]) for u, v in edges)


def dec(x, k=4):
    s = -1 if x < 0 else 1
    x = abs(x)
    i = int(x)
    fr = int((x - i) * 10 ** k + F(1, 2))
    return ("-" if s < 0 else "") + f"{i}.{fr:0{k}d}"


rows = []
for name, (n, edges, cas, dfh, ref) in MOL.items():
    if name == STRAIGHT[n]:
        continue
    p, gg = counts(n, edges)
    p0, g0 = counts(*MOL[STRAIGHT[n]][:2])
    pred = -(p - p0) * W_GEM + (gg - g0) * W_GAUCHE
    obs = F(dfh) - F(MOL[STRAIGHT[n]][3])
    rows.append(dict(isomer=name, n_C=n, held_out=n in HELD_OUT, dP_gem=p - p0, dG=gg - g0,
                     pred_kJmol=dec(pred), nist_kJmol=dec(obs, 1), resid_kJmol=dec(pred - obs),
                     O1_pass=abs(pred - obs) <= BAR, O2_pass=(pred < 0) == (obs < 0),
                     nist_ref=f"{ref}; WebBook ID={cas} (isomer) and ID={MOL[STRAIGHT[n]][2]} (straight)",
                     _pred=pred, _obs=obs))
o3 = {}
for n in sorted(STRAIGHT):
    rs = [r for r in rows if r["n_C"] == n]
    bp, bo = min(rs, key=lambda r: r["_pred"]), min(rs, key=lambda r: r["_obs"])
    ties = [r["isomer"] for r in rs if r["_pred"] == bp["_pred"]]
    o3[n] = dict(predicted_most_stable=ties, nist_most_stable=bo["isomer"], passed=ties == [bo["isomer"]])
held = [r for r in rows if r["held_out"]]
for r in rows:
    r.pop("_pred"), r.pop("_obs")
out = dict(bean="qou-zf4b", preregistration="computations/benchmarks/PREREGISTRATION_alkane_isomers_zf4b.md",
           route="T3: Table 3.3b B3 formula, w_gem and w_gauche from organic-toolbox-95dps.witness.json (Conditional)",
           w_gem_kJmol=scales["w_gem_r2_kJmol"], w_gauche_kJmol=scales["w_gauche_r3_kJmol"], bar_kJmol="2.0",
           O1_held_out=f"{sum(r['O1_pass'] for r in held)}/{len(held)}",
           O2_held_out=f"{sum(r['O2_pass'] for r in held)}/{len(held)}",
           O3_held_out=f"{sum(o3[n]['passed'] for n in HELD_OUT)}/{len(HELD_OUT)}",
           O1_in_sample=f"{sum(r['O1_pass'] for r in rows if not r['held_out'])}/{sum(1 for r in rows if not r['held_out'])}",
           O3=o3, rows=rows)
(HERE / "alkane-isomers-zf4b.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=2) + "\n")
print(json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1))
for r in rows:
    print(r["isomer"], r["dP_gem"], r["dG"], r["pred_kJmol"], r["nist_kJmol"], r["resid_kJmol"], r["O1_pass"])
