#!/usr/bin/env python3
"""Stage 2: score the arms of PREREGISTRATION.md from raw-counts.json. Scope (a); nothing wired.

B = pre + shell(pre) - ladder, pre = rest + (cells + octahedra) * b/b0 + edges + second-neighbour pairs - E_C(site sum).
Edges: sum over the edge rule's shares of b (p-n) or b * R (like). mpmath throughout."""
import itertools, json, sys
import multiprocessing as mp_pool
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "one_density_three_radii"))
sys.path.insert(0, str(HERE))
import one_density_probe as OD  # noqa: E402
from one_density_probe import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.exact import to_fraction  # noqa: E402
import slot1_variants as S1  # noqa: E402
set_compute_dps(OD.WORK_DPS)

RAW = json.loads((HERE / "raw-counts.json").read_text())
META = RAW.pop("_meta")
KEYS = sorted(tuple(map(int, k.split(","))) for k in RAW)
F = {k: {n: (v if isinstance(v, (int, list)) else mp.mpf(v)) for n, v in RAW[f"{k[0]},{k[1]}"].items()} for k in KEYS}
AME = {k: F[k]["AME"] for k in KEYS}
Q = mp.mpf(META["q"])
SL = {k: mp.mpf(v.mid().str(40, radius=False)) for k, v in S1.variants(to_fraction(Q), 400).items()}
B0 = mp.mpf(META["b_pair"])
assert abs(SL["R_prod_indicator_chain"] - mp.mpf(META["w_like_prod"])) < mp.mpf(10) ** -25
Y2 = mp.exp(-3 * (mp.sqrt(2) - 1)) / mp.sqrt(2)
MT = json.loads(OD.MASS_TABLE.read_text())["data"]
SHELL = OD.ShellAtCell(mp.mpf(MT["summary"]["m_p_pred_MeV"]), OD.Q0, OD.C_FCC); set_compute_dps(OD.WORK_DPS)

def ratio(f1, f2):
    return SL[{(0, 0): "R_prod_indicator_chain", (1, 0): "R_F1_markov_chain", (0, 1): "R_F2_indicator_appended", (1, 1): "R_F12_markov_appended"}[(f1, f2)]]

def arm(f1=0, f2=0, edge="tf", k=None, ladder=True, b_scale=1):
    """dict nuclide -> B for one arm. edge in tf (base), cap (F3), f3b. k in None, k1, k2."""
    R = ratio(f1, f2); b = B0 * b_scale; bl = b * R
    s_bulk = mp.mpf(1) / 2 if edge == "tf" else mp.mpf(1) / 4
    out = {}
    for x in KEYS:
        d = F[x]; Z, N = x[1], x[0] - x[1]
        e = b * d[edge + "_pn"] + bl * d[edge + "_like"]
        extra = Y2 * s_bulk * (b * d[k + "_pn"] + bl * d[k + "_like"]) if k else 0
        pre = d["rest"] + (d["cells"] + d["oct"]) * b_scale + e + extra - d["ecv"]
        out[x] = pre + SHELL.delta_b(Z, N, pre) - (d["lad"] if ladder else 0)
        set_compute_dps(OD.WORK_DPS)
    return out

CACHE = HERE / "arm-cache"; CACHE.mkdir(exist_ok=True)

def _job(spec):
    n, kw = spec
    return n, {f"{a},{z}": mp.nstr(v, 30) for (a, z), v in arm(**kw).items()}

def stats(t):
    err = {x: (t[x] - AME[x]) / AME[x] for x in KEYS}
    v = sorted(abs(e) for e in err.values()); n = len(v)
    res = {"mean_abs_pct": 100 * mp.fsum(v) / n, "median_abs_pct": 100 * (v[(n - 1) // 2] + v[n // 2]) / 2}
    for nm, lo, hi in OD.BANDS:
        sel = [err[x] for x in KEYS if lo <= x[0] <= hi]
        res["signed_" + nm] = 100 * mp.fsum(sel) / len(sel)
    for nm, lo, hi in OD.BANDS:
        sel = [(AME[x] - t[x]) / x[0] for x in KEYS if lo <= x[0] <= hi]
        res["short_per_A_MeV_" + nm] = mp.fsum(sel) / len(sel)
    ks = set(KEYS); da = {}
    for (A, Z) in KEYS:
        y = (A + 4, Z + 2)
        if y in ks:
            da.setdefault(y, (AME[y] - AME[(A, Z)]) - (t[y] - t[(A, Z)]))
    for nm, lo, hi in OD.BANDS:
        sel = [v_ for y, v_ in da.items() if lo <= y[0] <= hi]
        res["alpha_step_short_MeV_" + nm] = mp.fsum(sel) / len(sel) if sel else mp.mpf(0)
    res["n_alpha_pairs"] = len(da)
    return res

def fmt(r):
    return {k: (mp.nstr(v, 6) if not isinstance(v, int) else v) for k, v in r.items()}

def main():
    out = {"id": "strong-fixes-isoscalar", "prereg": "PREREGISTRATION.md", "n": len(KEYS),
           "slot1": {k: mp.nstr(v, 15) for k, v in SL.items()}, "y2": mp.nstr(Y2, 12), "arms": {}}
    caps12 = sorted({c for x in KEYS for c in F[x]["deg12_caps"]})
    out["S_F3_bulk_edge_caps_deg12"] = caps12
    print("slot1", out["slot1"], "deg12 caps", caps12, flush=True)
    T = {}
    def run_many(specs):
        todo = [(n, kw) for n, kw in specs if not (CACHE / (n + ".json")).exists()]
        with mp_pool.get_context("fork").Pool(4) as pool:
            for n, res in pool.imap_unordered(_job, todo):
                (CACHE / (n + ".json")).write_text(json.dumps(res))
        for n, _kw in specs:
            T[n] = {tuple(map(int, k.split(","))): mp.mpf(v) for k, v in json.loads((CACHE / (n + ".json")).read_text()).items()}
            out["arms"][n] = fmt(stats(T[n])); print(n, json.dumps(out["arms"][n]), flush=True)
    bc = SL["b1_chain_markov"] / SL["b1_k2_markov"]
    specs = [("B0_noladder", dict(ladder=False))]
    for f1, f2, f3 in itertools.product((0, 1), repeat=3):
        specs.append(("B0" + ("+F1" if f1 else "") + ("+F2" if f2 else "") + ("+F3" if f3 else ""), dict(f1=f1, f2=f2, edge="cap" if f3 else "tf")))
    for f1, f2 in itertools.product((0, 1), repeat=2):
        specs.append(("B0" + ("+F1" if f1 else "") + ("+F2" if f2 else "") + "+F3b(diag)", dict(f1=f1, f2=f2, edge="f3b")))
    specs += [("B0+F2alt_chain(diag)", dict(b_scale=bc)), ("B0+F1+F2alt_chain(diag)", dict(f1=1, b_scale=bc))]
    for k in ("k1", "k2"):
        specs.append(("ALL3+" + k.upper() + "(diag)", dict(f1=1, f2=1, edge="cap", k=k)))
    run_many(specs)
    med0 = out["arms"]["B0"]["median_abs_pct"]
    q = {}
    for fx in ("F1", "F2", "F3"):
        dm = mp.mpf(out["arms"]["B0+" + fx]["median_abs_pct"]) - mp.mpf(med0)
        q[fx] = {"median_change_points": mp.nstr(dm, 5), "Q_pass": bool(dm <= 1)}
    out["Q_checks"] = q
    carried = [fx for fx in ("F1", "F2", "F3") if q[fx]["Q_pass"]]
    out["carried"] = carried
    cs = dict(f1=int("F1" in carried), f2=int("F2" in carried), edge="cap" if "F3" in carried else "tf")
    cname = "B0" + "".join("+" + c for c in carried)
    out["C_star"] = cname
    run_many([(cname + "+" + k.upper(), dict(k=k, **cs)) for k in ("k1", "k2")])
    T["ALL3(diag)"] = T["B0+F1+F2+F3"]; out["arms"]["ALL3(diag)"] = out["arms"]["B0+F1+F2+F3"]
    def bar(base, cand):
        b, c = out["arms"][base], out["arms"][cand]; g = lambda r, n: mp.mpf(r[n])
        i_ = g(c, "signed_A_151_plus") - g(b, "signed_A_151_plus") >= 3
        ii = abs(g(c, "signed_A_2_to_16") - g(b, "signed_A_2_to_16")) <= 3
        iii = g(c, "median_abs_pct") < g(b, "median_abs_pct")
        iv = abs(g(c, "alpha_step_short_MeV_A_151_plus")) <= abs(g(b, "alpha_step_short_MeV_A_151_plus")) / 2
        return {"i_heavy_up_3": bool(i_), "ii_light_within_3": bool(ii), "iii_median_down": bool(iii), "iv_alpha_halved": bool(iv), "pass": bool(i_ and ii and iii and iv)}
    out["K_bars"] = {k: bar(cname, cname + "+" + k) for k in ("K1", "K2")}
    out["K_bars_diag_on_ALL3"] = {k: bar("ALL3(diag)", "ALL3+" + k + "(diag)") for k in ("K1", "K2")}
    # bulk diagnostics at N = Z, A = 200 (Z = 100): per-nucleon pieces under the base rules
    x = (200, 100)
    if x in F:
        d = F[x]
        out["per_nucleon_200_100"] = {n: mp.nstr(v / 200, 6) for n, v in (
            ("edges_tf_prod", B0 * (d["tf_pn"] + SL["R_prod_indicator_chain"] * d["tf_like"])),
            ("edges_cap_prod", B0 * (d["cap_pn"] + SL["R_prod_indicator_chain"] * d["cap_like"])),
            ("cells", d["cells"]), ("oct", d["oct"]), ("rest", d["rest"]),
            ("k1_half", Y2 / 2 * B0 * (d["k1_pn"] + SL["R_prod_indicator_chain"] * d["k1_like"])),
            ("k2_half", Y2 / 2 * B0 * (d["k2_pn"] + SL["R_prod_indicator_chain"] * d["k2_like"])))}
        out["counts_200_100"] = {n: d[n] for n in ("k1_pn", "k1_like", "k2_pn", "k2_like")}
    print(json.dumps({k: v for k, v in out.items() if k != "arms"}, indent=1), flush=True)
    json.dump({f"{a},{z}": {n: mp.nstr(T[n][(a, z)], 10) for n in T} for a, z in KEYS}, open(HERE / "binding-by-arm.json", "w"), indent=0)
    wb = WitnessBuilder("strong-fixes-isoscalar", engine="mpmath+flint", output_dir=HERE)
    wb.add_assertion("B0_is_ladder_row", computed=out["arms"]["B0"]["mean_abs_pct"][:4], expected="7.21",
                     source="strong-second-neighbour.witness.json ROW mean 7.21041 %")
    wb.add_assertion("F1_ratio_matches_audit", computed=mp.nstr(SL["R_F1_markov_chain"], 4), expected="0.9356",
                     source="conjecture audit 2026-12-07 N2")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): conjecture-audit fixes F1-F3 on the ladder row and second-neighbour / cell-pair "
                                  "candidates for the heavy isoscalar slope; nothing wired.", **out}))

if __name__ == "__main__":
    main()
