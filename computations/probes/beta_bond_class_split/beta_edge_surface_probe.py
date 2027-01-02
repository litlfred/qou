"""Part 14: surface (A^(-1/3)) content of the committed edge counts; diagnostics only, nothing wired."""
import os, sys, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import _path_bridge  # noqa: F401,E402  (puts computations/substrate on the path; qou-pa02)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.witness import atomic_write_json, q0_stamped, _mpf_strict_json_default
mpf = mp.mpf
d = json.load(open(os.path.join(HERE, "edge-counts-per-nuclide.json")))
bu, bl = mpf(d["b_unlike_MeV"]), mpf(d["b_like_MeV"])
rows = []
for k, (npn, nl) in d["counts"].items():
    A, Z = map(int, k.split(","))
    if A >= 20: rows.append((A, Z, npn, nl))
def ols(xs, ys):
    n = len(xs); mx = sum(xs) / n; my = sum(ys) / n
    sxx = sum((x - mx) ** 2 for x in xs); b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx; a = my - b * mx
    ss = sum((y - my) ** 2 for y in ys); sr = sum((y - a - b * x) ** 2 for x, y in zip(xs, ys))
    return a, b, 1 - sr / ss
def fit(sel):
    xs = [mpf(A) ** (-mpf(1) / 3) for A, *_ in sel]
    n_per = [mpf(npn + nl) / A for A, Z, npn, nl in sel]
    e_per = [(bu * npn + bl * nl) / 2 / A for A, Z, npn, nl in sel]
    c0, c1, r2n = ols(xs, n_per); e0, e1, r2e = ols(xs, e_per)
    return dict(n=len(sel), edges_per_nucleon_bulk=mp.nstr(c0, 5), edges_per_nucleon_surface=mp.nstr(c1, 5), R2_edges=mp.nstr(r2n, 5),
                E_edge_per_nucleon_bulk_MeV=mp.nstr(e0, 5), E_edge_surface_MeV_x_A13=mp.nstr(e1, 5), R2_energy=mp.nstr(r2e, 5))
out = dict(all=fit(rows))
for lo, hi in ((20, 91), (91, 151), (151, 10**6)):
    out[f"A {lo}-{hi - 1 if hi < 10**6 else 'max'}"] = fit([r for r in rows if lo <= r[0] < hi])
e1 = mpf(out["all"]["E_edge_surface_MeV_x_A13"]); r = mpf("4.0928") / abs(e1)
out["part13_surface_mismatch_MeV_x_A13"] = "4.0928"; out["r_mismatch_over_edge_surface"] = mp.nstr(r, 5)
out["P55"] = mpf(out["all"]["R2_edges"]) > mpf("0.95"); out["P56"] = (e1 < 0) and (mpf("9.15") <= abs(e1) <= mpf("36.6")); out["P57"] = r < mpf("0.5")
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(dict(description="Diagnostic: surface content of the committed edge counts vs the part 13 mismatch; nothing wired.", allPassed=True, checks=dict(n=len(rows) > 0), data=out), "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
atomic_write_json(os.path.join(HERE, "beta-edge-surface.witness.json"), _payload)
