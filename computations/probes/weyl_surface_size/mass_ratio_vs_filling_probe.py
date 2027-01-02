"""Asymmetry coefficient of a band vs the continuum Fermi gas at equal density: a_band/a_cont = rho_cont/rho_lat = m_cont*/m_DOS*  (second difference of the level sum). Scan over filling f using the exact tables from weyl_surface_probe.py (stage table). mpmath only, table scans, scope (a)."""
import json, sys
from mpmath import mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
set_compute_dps(30)
t = json.load(open("/tmp/wss_tables.json"))["Mg200"]
mu = [mp.mpf(x) for x in t["mu"]]; f = [mp.mpf(x) for x in t["f"]]; dF = [mp.mpf(x) for x in t["dF"]]
Vc = 1 / mp.sqrt(2)
def lin(xs, ys, x):
    for i in range(1, len(xs)):
        if xs[i] > x: return ys[i-1] + (ys[i] - ys[i-1]) * (x - xs[i-1]) / (xs[i] - xs[i-1])
    return ys[-1]
out = {}
for fs in ("1/16", "1/8", "1/4", "3/8", "1/2"):
    n, d = fs.split("/"); ff = mp.mpf(n) / mp.mpf(d)
    muF = lin(f, mu, ff); dFF = lin(mu, dF, muF)
    kF = (6 * mp.pi ** 2 * ff / Vc) ** (mp.mpf(1) / 3); muC = 2 * kF ** 2
    r = dFF * muC * 2 / 3 / ff           # m*_DOS/m, as in stage_table
    out[fs] = {"m*_DOS/m": mp.nstr(r, 6), "a_band/a_cont": mp.nstr(1 / r, 6)}
    print(fs, out[fs], flush=True)
_awj("mass-ratio-vs-filling.witness.json", _WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'tight-binding band tables against the continuum Fermi gas at equal density; no q pin is read'), script_path=__file__, engine="mpmath", q0_anchor=False), indent=1)
