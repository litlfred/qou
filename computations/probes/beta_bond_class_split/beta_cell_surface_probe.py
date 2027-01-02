"""Part 15: surface (A^(-1/3)) content of every piece of the committed strong budget; diagnostics only, nothing wired."""
import os, sys, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import _path_bridge  # noqa: F401,E402  (puts computations/substrate on the path; qou-pa02)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.witness import atomic_write_json, q0_stamped, _mpf_strict_json_default, WitnessBuilder as _WB
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
mpf = mp.mpf
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mpf(str(M_E_MEV)), mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()
ce = json.load(open(os.path.join(HERE, "cell-counts-per-nuclide.json"))); ed = json.load(open(os.path.join(HERE, "edge-counts-per-nuclide.json")))
bu, bl = mpf(ed["b_unlike_MeV"]), mpf(ed["b_like_MeV"]); wf, wt, wh = mpf(ce["w_face_MeV"]), mpf(ce["w_tet_MeV"]), mpf(ce["w_hinge_MeV"])
pieces = {}; diffs = []
for k, c in ce["per_nuclide"].items():
    A, Z = map(int, k.split(",")); n = ed["counts"][k]
    p = dict(edges=(bu * n[0] + bl * n[1]) / 2, faces=wf * mpf(c["tri_mixed_cap"]), tets=wt * mpf(c["tet_two_cap"]), hinges=wh * mpf(c["hinge_two_cap"]))
    p["total"] = sum(p.values()); pieces[(A, Z)] = p
    if (A, Z) in ((16, 8), (20, 9), (56, 26), (120, 50), (150, 60), (208, 82)): diffs.append(abs(p["total"] - ev.strong_contact_budget_mev(Z, A - Z)))
assert max(diffs) < mpf("1e-18"), diffs
def ols(xs, ys):
    n = len(xs); mx = sum(xs) / n; my = sum(ys) / n; sxx = sum((x - mx) ** 2 for x in xs)
    b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx; a = my - b * mx
    ss = sum((y - my) ** 2 for y in ys); sr = sum((y - a - b * x) ** 2 for x, y in zip(xs, ys)); return a, b, 1 - sr / ss
sel = sorted(k for k in pieces if k[0] >= 20); xs = [mpf(A) ** (-mpf(1) / 3) for A, Z in sel]
out = dict(n=len(sel), reproduction_max_diff=mp.nstr(max(diffs), 3), fits={})
for name in ("edges", "faces", "tets", "hinges", "total"):
    a, b, r2 = ols(xs, [pieces[k][name] / k[0] for k in sel]); out["fits"][name] = dict(bulk_MeV_per_nucleon=mp.nstr(a, 5), surface_MeV_x_A13=mp.nstr(b, 5), R2=mp.nstr(r2, 5))
x1 = mpf(out["fits"]["total"]["surface_MeV_x_A13"]); r = mpf("4.0928") / abs(x1)
out["r_part13_over_total_surface"] = mp.nstr(r, 5)
out["P58"] = all(mpf(v["R2"]) > mpf("0.95") for v in out["fits"].values())
out["P59"] = mpf("9.15") <= abs(x1) <= mpf("36.6"); out["P60"] = r < mpf("0.3")
out["P61"] = all(mpf(out["fits"][n]["surface_MeV_x_A13"]) < 0 for n in ("edges", "faces", "tets", "hinges")) and x1 < 0
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-cell-surface.witness.json"), _WB.stamp_staleness_metadata(q0_stamped(dict(description="Diagnostic: surface content of the pieces of the committed strong budget; nothing wired.", allPassed=True, checks=dict(n=len(sel) > 0), data=out), "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"))
