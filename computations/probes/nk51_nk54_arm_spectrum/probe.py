#!/usr/bin/env python3
"""N51/N54 probe (PREREGISTRATION.md beside this file): the two-level BCS gaps and the N = 126
preformation factor read from arm_4's own Nilsson spectrum (1, C_K(q0), 11/500) instead of the
chamber point C1 and the special case 1/20. Runs the production producer's own source with
read-only hooks; only arm_4 is evaluated; the witness is never written; nothing is wired.
Output: probe.json beside this file."""
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
_QOU_SUB_PY = str(HERE.parents[2] / "tools" / "qou-substrate" / "python")
if _QOU_SUB_PY not in sys.path:
    sys.path.insert(0, _QOU_SUB_PY)
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"

# G0: exact closed form of the two doublet gaps, over Q(C, D, w)
C, D, W = sp.symbols("C D omega")
def eps(n, l, aligned):
    so = 0 if l == 0 else (-l * C if aligned else (l + 1) * C)
    return n * W - D * (l * (l + 1) - sp.Rational(n * (n + 3), 2)) + so
gap_p_sym = sp.expand(eps(5, 5, False) - eps(5, 3, True))
gap_n_sym = sp.expand(eps(6, 6, False) - eps(6, 4, True))
E = sp.symbols("E_TD")
at_c1 = {C: E / 2, D: sp.Rational(10, 26) * E / 2}
G0 = {
    "gap_p_closed_form": str(gap_p_sym), "gap_n_closed_form": str(gap_n_sym),
    "gap_p_is_9(C-2D)": sp.simplify(gap_p_sym - 9 * (C - 2 * D)) == 0,
    "gap_n_is_11(C-2D)": sp.simplify(gap_n_sym - 11 * (C - 2 * D)) == 0,
    "c1_gap_p_over_E_TD": str(sp.nsimplify(gap_p_sym.subs(at_c1) / E)),
    "c1_gap_n_over_E_TD": str(sp.nsimplify(gap_n_sym.subs(at_c1) / E)),
}
assert G0["gap_p_is_9(C-2D)"] and G0["gap_n_is_11(C-2D)"]
assert G0["c1_gap_p_over_E_TD"] == "27/26" and G0["c1_gap_n_over_E_TD"] == "33/26"

HOOK = '''
            kram_gap = kramers_scale / mp.sqrt(mp.mpf(ap))
            _hw = hw_bm_pref * (mp.mpf(ap) ** (-one / three))
            _eu = lambda s: (twice_nilsson_centroid(one, c_kenyon_unit, d_nilsson_unit, s) / two) * _hw
            _gp = (mp.mpf(9) * (c_kenyon_unit - two * d_nilsson_unit)) * _hw
            _gn = (mp.mpf(11) * (c_kenyon_unit - two * d_nilsson_unit)) * _hw
            _gp_chk = _eu((5, 5, False)) - _eu((5, 3, True))
            _gn_chk = _eu((6, 6, False)) - _eu((6, 4, True))
            _ef, _eg = _eu((5, 3, True)), _eu((6, 4, True))
            _p_c1 = p_levels_c1
            _n_c1 = n_levels_c1
            _p_G = [(zero, 4), (_gp, 5)]
            _n_G = [(zero, 5), (_gn, 6)]
            _p_S = [(_eu((5, 5, True)) - _ef, 6), (zero, 4), (_p_c1[1][0], 5)]
            _n_S = [(_eu((5, 1, False)) - _eg, 1), (zero, 5), (_n_c1[1][0], 6)]
            _p_GS = [(_eu((5, 5, True)) - _ef, 6), (zero, 4), (_gp, 5)]
            _n_GS = [(_eu((5, 1, False)) - _eg, 1), (zero, 5), (_gn, 6)]
            _n_G3 = [(zero, 5), (_eu((7, 7, True)) - _eg, 8), (_gn, 6)]
            def _s(pl, nl, zv, nv):
                _, fp, rp = solve_bcs_fermi_pair_amplitude(pl, zv, kram_gap)
                _, fn, rn = solve_bcs_fermi_pair_amplitude(nl, nv, kram_gap)
                return max(fp) * max(fn), max(rp, rn)
            _rec = {"ap": ap, "zp": zp, "np": np_, "hw": _hw, "kram_gap": kram_gap,
                    "gap_p_G": _gp, "gap_n_G": _gn, "gap_id_resid": max(abs(_gp - _gp_chk), abs(_gn - _gn_chk)),
                    "gap_p_c1": _p_c1[1][0], "gap_n_c1": _n_c1[1][0],
                    "hole_p": _p_S[0][0], "hole_n": _n_S[0][0], "j15_minus_g9": _n_G3[1][0],
                    "T_wkb_s": wkb["T_half_prolate_s"], "t_exp_s": t_exp_s}
            _sP0 = one / mp.mpf(20) if np_ == 126 else _s(_p_c1, _n_c1, zp - 82, np_ - 126)[0]
            _sG = one / mp.mpf(20) if np_ == 126 else _s(_p_G, _n_G, zp - 82, np_ - 126)[0]
            _sS, _rS = _s(_p_S, _n_S, zp - 82 + 12, np_ - 126 + 2)
            _sGS, _rGS = _s(_p_GS, _n_GS, zp - 82 + 12, np_ - 126 + 2)
            _sG3 = one / mp.mpf(20) if np_ == 126 else _s(_p_G, _n_G3, zp - 82, np_ - 126)[0]
            _rec.update(s_P0=_sP0, s_G=_sG, s_S=_sS, s_GS=_sGS, s_G3=_sG3, bcs_resid=max(_rS, _rGS))
            _H.setdefault("rows", {})[nm] = _rec
            if np_ == 126:'''
src = PROD.read_text(encoding="utf-8")
edits = [
    ("\n            kram_gap = kramers_scale / mp.sqrt(mp.mpf(ap))\n            if np_ == 126:", HOOK),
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
g = {"__name__": "nk51_nk54_probe", "__file__": str(PROD), "_H": {}}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except Exception as exc:  # the producer's later summary needs all arms; arm_4's rows are captured
    print("producer stopped after arm_4 capture:", type(exc).__name__, exc)
R = g["_H"]["rows"]
assert len(R) == 6, R.keys()

def med(xs):
    xs = sorted(xs); n = len(xs)
    return xs[n // 2] if n % 2 else (xs[n // 2 - 1] + xs[n // 2]) / 2

F = lambda x: mp.nstr(x, 12)
out = {"G0_exact": G0, "arms": {}, "rows": {}}
for arm in ("P0", "G", "S", "GS", "G3"):
    dex = {nm: mp.log10(r["T_wkb_s"] / r[f"s_{arm}"] / r["t_exp_s"]) for nm, r in R.items()}
    out["arms"][arm] = {"dex": {k: F(v) for k, v in dex.items()},
                        "median_abs_dex": F(med([abs(v) for v in dex.values()])),
                        "mean_abs_dex": F(sum(abs(v) for v in dex.values()) / len(dex))}
for nm, r in R.items():
    out["rows"][nm] = {k: (F(v) if isinstance(v, mp.mpf) else v) for k, v in r.items()}
out["max_gap_identity_resid"] = F(max(r["gap_id_resid"] for r in R.values()))
out["max_bcs_resid"] = F(max(r["bcs_resid"] for r in R.values()))
atomic_write_json(HERE / "probe.json", out, indent=1, ensure_ascii=False)
print(json.dumps({a: (v["median_abs_dex"], v["mean_abs_dex"]) for a, v in out["arms"].items()}, indent=1, default=_mpf_strict_json_default))
print("210Po s:", {k: out["rows"]["210Po"][k] for k in ("s_P0", "s_S", "s_GS")})
