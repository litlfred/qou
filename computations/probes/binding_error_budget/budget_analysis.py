"""Stage 2: class x term error budget from rows_cache.json (see PREREGISTRATION.md). Diagnostic; mpmath."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
import os, sys, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python")]
import mpmath as mp
set_compute_dps(30)
F = lambda x: mp.mpf(str(x)); S = lambda x, n=4: mp.nstr(x, n)
d = json.load(open(os.path.join(HERE, "rows_cache.json")))
zD = F(d["zD"]); half = F(1) / 2
MAGIC = (2, 8, 20, 28, 50, 82, 126)
rows = []
for r in d["rows"]:
    Z, N = r["Z"], r["N"]; A = Z + N
    o = {k: F(r[k]) for k in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame")}
    o.update(Z=Z, N=N, A=A)
    cells = o["face"] + o["tet"] + o["hinge"]; o["cells"] = cells
    o["B"] = half * o["edge_unc"] + cells - o["Cc"] + o["shell"]
    rows.append(o)

def shell_d(x): return min(abs(x - m) for m in MAGIC)
def shapes(o):
    A, Z, N = F(o["A"]), o["Z"], o["N"]
    par = 1 if (Z % 2 == 0 and N % 2 == 0) else (-1 if (Z % 2 and N % 2) else 0)
    return {"volume": A, "surface": A ** (F(2) / 3), "asymmetry": F((N - Z) ** 2) / A,
            "coulomb": F(Z * (Z - 1)) / A ** (F(1) / 3), "pairing": par / mp.sqrt(A), "shell_dist": F(shell_d(Z) + shell_d(N))}
def lstsq(X, y):
    k = len(X[0]); Mx = mp.matrix(k, k); b = mp.matrix(k, 1)
    for row, yi in zip(X, y):
        for a in range(k):
            b[a] += row[a] * yi
            for c in range(k): Mx[a, c] += row[a] * row[c]
    co = mp.lu_solve(Mx, b)
    return [co[a] for a in range(k)]
CLASSES = {
 "ALL": lambda o: True,
 "light A<=20": lambda o: o["A"] <= 20,
 "alpha multiple (N=Z, A=4k, 8..40)": lambda o: o["N"] == o["Z"] and o["A"] % 4 == 0 and 8 <= o["A"] <= 40,
 "medium 20<A<60": lambda o: 20 < o["A"] < 60,
 "heavy A>=60": lambda o: o["A"] >= 60,
 "near magic (<=2 of Z or N)": lambda o: min(shell_d(o["Z"]), shell_d(o["N"])) <= 2,
 "N=Z": lambda o: o["N"] == o["Z"],
 "N>Z": lambda o: o["N"] > o["Z"],
 "even-even": lambda o: o["Z"] % 2 == 0 and o["N"] % 2 == 0,
 "odd-A": lambda o: o["A"] % 2 == 1,
 "odd-odd": lambda o: o["Z"] % 2 == 1 and o["N"] % 2 == 1,
}
def sse(rs, key): return mp.fsum((o[key] - o["Bame"]) ** 2 for o in rs)
def stat(rs, key):
    n = len(rs); e = [o[key] - o["Bame"] for o in rs]
    return {"n": n, "mean_abs_pct": S(100 * mp.fsum(abs(x) / o["Bame"] for x, o in zip(e, rs)) / n, 4),
            "rms_MeV": S(mp.sqrt(mp.fsum(x * x for x in e) / n), 4), "mean_signed_MeV": S(mp.fsum(e) / n, 4)}
W = {"n": len(rows), "classes": {}}
tot = sse(rows, "B")
# variants of the model, each a column "B_<name>"
for o in rows:
    o["B_noCoul"] = o["B"] + o["Cc"]; o["B_noShell"] = o["B"] - o["shell"]
    o["B_noCells"] = o["B"] - o["cells"]; o["B_noEdge"] = o["B"] - half * o["edge_unc"]
    o["B_zD"] = zD * o["edge_unc"] + o["cells"] - o["Cc"] + o["shell"]
# diagnostic fitted counterparts (comparison only)
# edge share s*: minimise sum (s*E + rest - Bame)^2
num = mp.fsum(o["edge_unc"] * (o["Bame"] - (o["B"] - half * o["edge_unc"])) for o in rows); den = mp.fsum(o["edge_unc"] ** 2 for o in rows)
sstar = num / den; W["edge_share_best_global"] = S(sstar, 6)
for o in rows: o["B_sstar"] = sstar * o["edge_unc"] + o["cells"] - o["Cc"] + o["shell"]
# fitted Coulomb counterpart a_C*shape
shp = [shapes(o) for o in rows]
aC = mp.fsum(s["coulomb"] * (o["Bame"] - (o["B"] + o["Cc"])) * -1 for s, o in zip(shp, rows))  # placeholder, solved below
x = [-s["coulomb"] for s in shp]; y = [o["Bame"] - (o["B"] + o["Cc"]) for o in rows]
aC = mp.fsum(a * b for a, b in zip(x, y)) / mp.fsum(a * a for a in x); W["fitted_aC_MeV"] = S(aC, 5)
for o, s in zip(rows, shp): o["B_fitCoul"] = o["B"] + o["Cc"] - aC * s["coulomb"]
# fitted strong counterpart: volume+surface+asymmetry on (Bame + Cc - shell)
X = [[s["volume"], s["surface"], s["asymmetry"]] for s in shp]
y2 = [o["Bame"] + o["Cc"] - o["shell"] for o in rows]
co = lstsq(X, y2); W["fitted_strong_vol_surf_asym"] = [S(c, 5) for c in co]
for o, s in zip(rows, shp): o["B_fitStrong"] = mp.fsum(c * v for c, v in zip(co, [s["volume"], s["surface"], s["asymmetry"]])) - o["Cc"] + o["shell"]
# regression of the residual on six shapes
names = list(shp[0].keys()); res = [o["Bame"] - o["B"] for o in rows]
Xall = [[s[n] for n in names] for s in shp]
call = lstsq(Xall, res); W["resid_fit_coeffs_NOT_MODEL_TERMS"] = {n: S(c, 5) for n, c in zip(names, call)}
for o, row in zip(rows, Xall): o["B_allfit"] = o["B"] + mp.fsum(c * v for c, v in zip(call, row))
one_in = {}; one_out = {}
for k, n in enumerate(names):
    c1 = lstsq([[r[k]] for r in Xall], res)[0]
    cols = [i for i in range(len(names)) if i != k]
    cc = lstsq([[r[i] for i in cols] for r in Xall], res)
    for o, r in zip(rows, Xall):
        o["B_in_" + n] = o["B"] + c1 * r[k]
        o["B_out_" + n] = o["B"] + mp.fsum(c * r[i] for c, i in zip(cc, cols))
    one_in[n] = c1
VAR = ["B_noCoul", "B_noShell", "B_noCells", "B_noEdge", "B_zD", "B_sstar", "B_fitCoul", "B_fitStrong", "B_allfit"] + ["B_in_" + n for n in names] + ["B_out_" + n for n in names]
for cname, f in CLASSES.items():
    rs = [o for o in rows if f(o)]
    if not rs: continue
    c = stat(rs, "B"); c["share_of_total_SSE_pct"] = S(100 * sse(rs, "B") / tot, 4)
    base = sse(rs, "B")
    c["dSSE_pct_of_class_SSE"] = {v[2:]: S(100 * (sse(rs, v) - base) / base, 4) for v in VAR}  # negative = variant reduces error
    c["variant_rms_MeV"] = {v[2:]: stat(rs, v)["rms_MeV"] for v in VAR}
    c["variant_mean_abs_pct"] = {v[2:]: stat(rs, v)["mean_abs_pct"] for v in VAR}
    W["classes"][cname] = c
# ---- tier 2: after removing the strong deficit (best volume+surface of the residual), what is left? ----
iv, isf = names.index("volume"), names.index("surface")
c2 = lstsq([[r[iv], r[isf]] for r in Xall], res)
for o, r in zip(rows, Xall): o["B_T2"] = o["B"] + c2[0] * r[iv] + c2[1] * r[isf]
res2 = [o["Bame"] - o["B_T2"] for o in rows]
rest = ["asymmetry", "coulomb", "pairing", "shell_dist"]; ri = [names.index(n) for n in rest]
cr = lstsq([[r[i] for i in ri] for r in Xall], res2)
for o, r in zip(rows, Xall): o["T2_all"] = o["B_T2"] + mp.fsum(c * r[i] for c, i in zip(cr, ri))
for k, n in zip(ri, rest):
    c1 = lstsq([[r[k]] for r in Xall], res2)[0]
    others = [i for i in ri if i != k]; cc = lstsq([[r[i] for i in others] for r in Xall], res2)
    for o, r in zip(rows, Xall):
        o["T2_in_" + n] = o["B_T2"] + c1 * r[k]
        o["T2_out_" + n] = o["B_T2"] + mp.fsum(c * r[i] for c, i in zip(cc, others))
W["tier2"] = {"vol_surf_diag_coeffs": [S(c, 5) for c in c2], "classes": {}}
for cname, f in CLASSES.items():
    rs = [o for o in rows if f(o)]
    if not rs: continue
    b2 = sse(rs, "B_T2"); base = sse(rs, "B")
    t = {"rms_after_strong_deficit_MeV": stat(rs, "B_T2")["rms_MeV"], "mean_signed_MeV": stat(rs, "B_T2")["mean_signed_MeV"],
         "SSE_removed_by_strong_deficit_pct": S(100 * (base - b2) / base, 4),
         "only_one_in_pct_of_tier2_SSE_removed": {n: S(100 * (b2 - sse(rs, "T2_in_" + n)) / b2, 4) for n in rest},
         "unique_pct_of_tier2_SSE": {n: S(100 * (sse(rs, "T2_out_" + n) - sse(rs, "T2_all")) / b2, 4) for n in rest},
         "rms_after_all_four_MeV": stat(rs, "T2_all")["rms_MeV"]}
    W["tier2"]["classes"][cname] = t
comp_rms = {}
for cname, f in CLASSES.items():
    idx = [j for j, o in enumerate(rows) if f(o)]
    if not idx: continue
    comp_rms[cname] = {n: S(mp.sqrt(mp.fsum((c * Xall[j][i]) ** 2 for j in idx) / len(idx)), 4) for n, c, i in zip(rest, cr, ri)}
    comp_rms[cname]["strong_deficit(vol+surf)"] = S(mp.sqrt(mp.fsum((c2[0] * Xall[j][iv] + c2[1] * Xall[j][isf]) ** 2 for j in idx) / len(idx)), 4)
W["tier2"]["component_rms_MeV_diagnostic"] = comp_rms
W["tier2"]["four_term_coeffs"] = {n: S(c, 5) for n, c in zip(rest, cr)}
# liquid-drop projection of the model and of AME on the five textbook shapes (cf. 2026-12-05 binding-error-structure audit), A>=16
big = [j for j, o in enumerate(rows) if o["A"] >= 16]
five = [names.index(n) for n in ("volume", "surface", "asymmetry", "coulomb", "pairing")]
proj = {}
for lab, key in (("model", "B"), ("AME", "Bame")):
    cc5 = lstsq([[Xall[j][i] for i in five] for j in big], [rows[j][key] for j in big])
    proj[lab] = [S(c, 4) for c in cc5]
W["liquid_drop_projection_A_ge_16__volume_surface_asym_coulomb_pairing"] = proj
W["alpha_rows"] = [{"A": o["A"], "B_pred": S(o["B"], 7), "B_AME": S(o["Bame"], 7), "err_MeV": S(o["B"] - o["Bame"], 5)} for o in rows if CLASSES["alpha multiple (N=Z, A=4k, 8..40)"](o) or (o["A"] == 4 and o["Z"] == 2)]
json.dump(q0_stamped(W, "proton"), open(os.path.join(HERE, "binding-error-budget.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
print("global edge share s*", W["edge_share_best_global"], "fitted aC", W["fitted_aC_MeV"], "strong fit", W["fitted_strong_vol_surf_asym"])
print("resid coeffs", W["resid_fit_coeffs_NOT_MODEL_TERMS"])
for cname, c in W["classes"].items():
    print(f"\n== {cname}: n={c['n']} mean|%|={c['mean_abs_pct']} rms={c['rms_MeV']} signed={c['mean_signed_MeV']} SSEshare={c['share_of_total_SSE_pct']}%")
    print("  dSSE%:", {k: v for k, v in c["dSSE_pct_of_class_SSE"].items()})

print("\n=== TIER 2 (after best volume+surface of the residual; diagnostic) coeffs", W["tier2"]["vol_surf_diag_coeffs"])
for cname, t in W["tier2"]["classes"].items():
    print(cname, "rms2", t["rms_after_strong_deficit_MeV"], "signed2", t["mean_signed_MeV"], "removedBy", t["SSE_removed_by_strong_deficit_pct"], "| in:", t["only_one_in_pct_of_tier2_SSE_removed"], "| uniq:", t["unique_pct_of_tier2_SSE"], "rms4", t["rms_after_all_four_MeV"])
print("alpha rows", W["alpha_rows"])

print("component rms", json.dumps(W["tier2"]["component_rms_MeV_diagnostic"], indent=0, default=_mpf_strict_json_default)); print("4-term", W["tier2"]["four_term_coeffs"]); print("LD", W["liquid_drop_projection_A_ge_16__volume_surface_asym_coulomb_pairing"])
