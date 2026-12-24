#!/usr/bin/env python3
"""Stages D and T2 of PREREGISTRATION.md: per-term α-step decomposition of arm_4's Q_α, and the
shared-midpoint α difference. Runs the production producer's own source with read-only hooks
(pattern of shell_well_depth_gap2/bulk_arms_terms.py); only arm_4 is evaluated; the witness is never
written. Diagnostic: nothing is fitted or wired. Output: stage-d-t2.json beside this file."""
import json
import statistics as st
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")

edits = [
    # record every bulk term of arm_4, plus the shape data the T2 midpoint rule needs
    ("            bmap[(zi, ni)] = (\n                am * a_vol_tfcg",
     "            _H.setdefault('t', {})[(zi, ni)] = dict(vol=am * a_vol_tfcg, surf=-a_surf_tfcg * (am ** (two / three)),"
     " sym=e_sym_val, shell=sh_d, defo=db_def, oct=b_oct_v, pair=dpair, pauli=-pauli_blk, coul=-ec_val,"
     " th2=th2_sq, b2=b2_eff, b4c=b4_eff * comp_42, c2=c2_bw, c4=c4_bw,"
     " shraw=((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) if (zi < 215 and ni < 215) else zero))\n"
     "            bmap[(zi, ni)] = (\n                am * a_vol_tfcg"),
    ("                bmap[(zi, ni)] = light_src[(zi, ni)]\n",
     "                bmap[(zi, ni)] = light_src[(zi, ni)]\n                _H.setdefault('light', set()).add((zi, ni))\n"),
    ("        arms_out[arm_name] = {\n",
     "        _H['bmap'] = dict(bmap)\n        _H['elec'] = delta_be_qalpha_tfsd_mev\n"
     "        _H['emit'] = list(emitters_1051)\n        _H['b_alpha_ame'] = b_alpha_ame\n"
     "        _H['y20'] = y20_norm\n        _H['y40'] = y40_norm\n        arms_out[arm_name] = {\n"),
    ('        ("arm_0_w8a5_w8a6_tfsd_baseline_y1", False, False, False, "y1"),\n'
     '        ("arm_1_lipkin_nogami_number_projection_y1", True, False, False, "y1"),\n'
     '        ("arm_2_shared_core_hf_shape_relaxation_y1", False, True, False, "y1"),\n'
     '        ("arm_3_pauli_4n_core_blocking_seniority_y1", False, False, True, "y1"),\n', ""),
    ('        ("arm_5_combined_ln_shared_hf_pauli_dn", True, True, True, "dn"),\n', ""),
    ("    out_path = wb.save()", "    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
]
for a, b in edits:
    assert src.count(a) == 1, a[:80]
    src = src.replace(a, b, 1)
sys.path[:0] = [str(NUC), str(COMP)]
g = {"__name__": "alpha_step_slope_probe", "__file__": str(PROD), "_H": {}}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except Exception as exc:  # the producer's later summary needs all arms; arm_4's data is already captured
    print("producer stopped after arm_4 capture:", type(exc).__name__, exc)
H = g["_H"]
assert "bmap" in H and "t" in H, "arm_4 capture missing"

TERMS = ["vol", "surf", "sym", "coul", "shell", "defo", "oct", "pair", "pauli"]
bmap, T, light = H["bmap"], H["t"], H.get("light", set())
ame = {(e["Z"], e["N"]): e for e in json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]}
b_he_ame = float(H["b_alpha_ame"])
b_he_pred = float(bmap[(2, 2)])


def terms_of(zn):
    if zn in light:
        return {**{t: 0.0 for t in TERMS}, "light": float(bmap[zn])}
    return {**{t: float(T[zn][t]) for t in TERMS}, "light": 0.0}


rows = []
for z, n, a, lbl, qe in H["emit"]:
    tp, td = terms_of((z, n)), terms_of((z - 2, n - 2))
    c = {t: td[t] - tp[t] for t in TERMS + ["light"]}
    c["light"] += b_he_pred
    elec = float(H["elec"](z))
    q_pred = float(bmap[(z - 2, n - 2)] + bmap[(2, 2)] - bmap[(z, n)] + H["elec"](z))
    # D1 identity in exact mpf arithmetic (the float copies above are for reporting only)
    def _mt(zn):
        if zn in light:
            return {t: mp.mpf(0) for t in TERMS} | {"light": bmap[zn]}
        return {t: T[zn][t] for t in TERMS} | {"light": mp.mpf(0)}
    mp_p, mp_d = _mt((z, n)), _mt((z - 2, n - 2))
    ident = float(abs(mp.fsum(mp_d[t] - mp_p[t] for t in TERMS + ["light"]) + bmap[(2, 2)] + H["elec"](z)
                      - (bmap[(z - 2, n - 2)] + bmap[(2, 2)] - bmap[(z, n)] + H["elec"](z))))
    rows.append(dict(z=z, n=n, a=a, lbl=lbl, qe=float(qe), qp=q_pred, elec=elec, c=c, ident=ident))

med = st.median
out = {"D1_max_identity_residual_MeV": max(abs(r["ident"]) for r in rows),
       "D2_dB_alpha_MeV": b_he_pred - b_he_ame, "B_He4_pred_MeV": b_he_pred, "B_He4_AME_MeV": b_he_ame,
       "n_emitters": len(rows)}
err = lambda r, q=None: abs((r["qp"] if q is None else q) - r["qe"]) / r["qe"] * 100  # noqa: E731
out["Q_alpha_median_pct"] = med([err(r) for r in rows])

bands = {"A<150": lambda a: a < 150, "150-209": lambda a: 150 <= a <= 209, "A>=210": lambda a: a >= 210}
D3 = {}
for name, f in bands.items():
    rs = [r for r in rows if f(r["a"])]
    D3[name] = {"n": len(rs), "r": med([r["qp"] - r["qe"] for r in rs]), "Q_AME": med([r["qe"] for r in rs]),
                "Q_pred": med([r["qp"] for r in rs]), "err_pct": med([err(r) for r in rs]),
                **{f"c_{t}": med([r["c"][t] for r in rs]) for t in TERMS + ["light"]}}
out["D3_bands"] = D3


def jump(sel_above, sel_below):
    A = [r for r in rows if sel_above(r)]
    B = [r for r in rows if sel_below(r)]
    res = {"n_above": len(A), "n_below": len(B)}
    for k, f in [("r", lambda r: r["qp"] - r["qe"]), ("Q_AME", lambda r: r["qe"]), ("Q_pred", lambda r: r["qp"])] + \
            [(f"c_{t}", (lambda t: lambda r: r["c"][t])(t)) for t in TERMS + ["light"]]:
        ma, mb = med([f(r) for r in A]), med([f(r) for r in B])
        res[k] = {"above": ma, "below": mb, "jump": ma - mb}
    jm = res["Q_pred"]["jump"]
    res["share_of_model_jump"] = {t: res[f"c_{t}"]["jump"] / jm if jm else None for t in TERMS + ["light"]}
    return res


out["D4_N126"] = jump(lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92,
                      lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92)
out["D4_Z82"] = jump(lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140,
                     lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)

D5 = {}
for t in ["shell", "defo", "oct", "pair", "pauli"]:
    D5[t] = med([err(r, r["qp"] - r["c"][t]) for r in rows])
out["D5_median_pct_with_term_step_removed"] = D5

# ── T2: shared-midpoint α difference (Hellmann–Feynman), arm_4 gain sign and BW cost sign ──
y20, y40 = float(H["y20"]), float(H["y40"])


def t2_delta(zp, zd, sign):
    """Shape-dependent part of B(d) − B(p) by the midpoint rule; None if either nucleus is light."""
    if zp in light or zd in light:
        return None
    P, D = T[zp], T[zd]
    th = 0.5 * (float(P["th2"]) + float(D["th2"]))
    sh = (float(D["shraw"]) - float(P["shraw"])) * mp.e ** (-th)
    out_v = float(sh)
    for y, c, b in ((y20, "c2", "b2"), (y40, "c4", "b4c")):
        cp, cd, bp, bd = float(P[c]), float(D[c]), float(P[b]), float(D[b])
        bm, db = 0.5 * (bp + bd), bd - bp
        out_v += sign * (y / 2) * (cd - cp) * (bm ** 2 + db ** 2 / 4)
    return out_v


T2 = {}
for label, sign in (("gain_sign_arm4", 1.0), ("cost_sign_BW", -1.0)):
    q2 = []
    for r in rows:
        zp, zd = (r["z"], r["n"]), (r["z"] - 2, r["n"] - 2)
        d = t2_delta(zp, zd, sign)
        if d is None:
            q2.append(r["qp"])
            continue
        exact_shape = r["c"]["shell"] + r["c"]["defo"]
        if sign < 0:  # cost sign: flip the exact deformation step first, then replace shape part
            exact_shape = r["c"]["shell"] + r["c"]["defo"]
        q2.append(r["qp"] - exact_shape + d)
    e2 = [abs(q - r["qe"]) / r["qe"] * 100 for q, r in zip(q2, rows)]
    res = {"median_pct": med(e2)}
    for name, f in bands.items():
        res[name] = med([e for e, r in zip(e2, rows) if f(r["a"])])
    for jn, (fa, fb) in {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92,
                                  lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
                         "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140,
                                 lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}.items():
        A = [q - r["qe"] for q, r in zip(q2, rows) if fa(r)]
        B = [q - r["qe"] for q, r in zip(q2, rows) if fb(r)]
        res[f"r_jump_{jn}"] = med(A) - med(B)
    T2[label] = res
out["T2"] = T2

# per-emitter table for the closure windows (for RESULTS.md)
out["window_rows"] = [dict(lbl=r["lbl"], z=r["z"], n=r["n"], qe=r["qe"], qp=r["qp"], **{k: v for k, v in r["c"].items()})
                      for r in rows if (78 <= r["z"] <= 92 and 120 <= r["n"] <= 132)]
(HERE / "stage-d-t2.json").write_text(json.dumps(out, indent=1, default=float))
print(json.dumps({k: v for k, v in out.items() if k != "window_rows"}, indent=1, default=float))
