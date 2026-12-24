"""Sector-share (Markov-normalised) symmetry term vs the beta- strong step. See PREREGISTRATION.md.

Scope (a), diagnostic, nothing wired. AME enters only via `need` in per_row.json (comparison target, float64 rows).
alpha = 8 G m_e (Catalan G; m_e the CAL-1 unit literal used by isospin_twist_term_probe.py), not fitted.
"""
import json, os, random, sys
import mpmath as mp
here = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(here, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations"))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped  # noqa: E402
set_compute_dps(80)

import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
M_E = +_CODATA_M_E
ALPHA = M_E * 8 * mp.catalan
rows = json.load(open(os.path.join(ROOT, "computations/probes/g2_twist_isospin_slope/per_row.json")))
f = lambda x: mp.mpf(str(x))

def s1(Z, N): return ALPHA * mp.log(mp.mpf(N) / (Z + 1))
def s3(Z, N):
    A = Z + N; k = Z + 2 * N
    return ALPHA * mp.log(mp.mpf(k) / (3 * A - k + 1))
def classical(Z, N): return (ALPHA / 2) * mp.mpf(4 * (N - Z) - 4) / (Z + N)

r0 = [f(x["need"]) - f(x["model"]) for x in rows]
r1 = [f(x["need"]) - f(x["model"]) - f(x["pauli"]) for x in rows]
S1 = [s1(x["Z"], x["N"]) for x in rows]
S3 = [s3(x["Z"], x["N"]) for x in rows]

# P1: S1 vs classical, A >= 40 (d = 1 rows have both zero: skip exact zeros)
p1 = [S1[i] / classical(x["Z"], x["N"]) for i, x in enumerate(rows) if x["A"] >= 40 and x["N"] - x["Z"] != 1]
P1 = all(mp.mpf("0.95") <= v <= mp.mpf("1.05") for v in p1)
p2 = [S3[i] / S1[i] for i, x in enumerate(rows) if x["A"] >= 40 and x["N"] - x["Z"] >= 3]
P2 = all(mp.mpf("0.28") <= v <= mp.mpf("0.40") for v in p2)

def sse(r, s): return mp.fsum((a - b) ** 2 for a, b in zip(r, s))
def gain(r, s): return sse(r, [0] * len(r)) - sse(r, s)   # SSE reduction (can be negative)
sst0 = sse(r0, [0] * len(r0))
frac_removed_S1 = gain(r0, S1) / sst0
P3 = frac_removed_S1 < mp.mpf("0.2")

def shuffle_null(r, s, n=400, seed=20261207):
    rng = random.Random(seed); byA = {}
    for i, x in enumerate(rows): byA.setdefault(x["A"], []).append(i)
    out = []
    for _ in range(n):
        t = list(s)
        for idx in byA.values():
            vals = [s[i] for i in idx]; rng.shuffle(vals)
            for i, v in zip(idx, vals): t[i] = v
        out.append(gain(r, t))
    return sorted(out)
def pct(real, null): return mp.mpf(sum(1 for v in null if v < real)) / len(null)
null0 = shuffle_null(r0, S1); null1 = shuffle_null(r1, S1)
g0, g1 = gain(r0, S1), gain(r1, S1)
P4 = pct(g0, null0) >= mp.mpf("0.95")
P5 = not (pct(g1, null1) >= mp.mpf("0.95"))
c_fit = mp.fsum(a * b for a, b in zip(S1, r0)) / mp.fsum(a * a for a in S1)
c3_fit = mp.fsum(a * b for a, b in zip(S3, r0)) / mp.fsum(a * a for a in S3)

def band(lo, hi, vals):
    sel = [v for v, x in zip(vals, rows) if lo <= x["A"] <= hi]; return mp.fsum(sel) / len(sel) if sel else None
bands = [(1, 40), (41, 90), (91, 150), (151, 300)]
res = {
    "alpha_MeV": mp.nstr(ALPHA, 20), "a_eff_S1_MeV(alpha/2)": mp.nstr(ALPHA / 2, 12),
    "P1_ratio_range": [mp.nstr(min(p1), 8), mp.nstr(max(p1), 8)],
    "P2_ratio_range": [mp.nstr(min(p2), 8), mp.nstr(max(p2), 8)],
    "frac_SSE_removed_r0": {"S1": mp.nstr(frac_removed_S1, 6), "S3": mp.nstr(gain(r0, S3) / sst0, 6)},
    "frac_SSE_removed_r1": {"S1": mp.nstr(g1 / sse(r1, [0] * len(r1)), 6)},
    "shuffle_pct_r0_S1": mp.nstr(pct(g0, null0), 4), "shuffle_pct_r1_S1": mp.nstr(pct(g1, null1), 4),
    "secondary_fit_scale_through_origin_r0": {"S1_multiple_of_alpha": mp.nstr(c_fit, 6), "S3_multiple_of_alpha": mp.nstr(c3_fit, 6)},
    "band_means": {f"{lo}-{hi}": {k: mp.nstr(band(lo, hi, v), 6) for k, v in
                   (("r0", r0), ("r1", r1), ("S1", S1), ("S3", S3), ("pauli", [f(x["pauli"]) for x in rows]))}
                   for lo, hi in bands},
}
held = {"P1": P1, "P2": P2, "P3": P3, "P4": P4, "P5": P5, "secondary_scale_positive": c_fit > 0}
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); print({k: bool(v) for k, v in held.items()})
json.dump(q0_stamped({"results": res, "predictions_held": {k: bool(v) for k, v in held.items()},
                      "inputs_note": "per_row.json rows are float64 comparison targets (AME via need); terms computed at 80 dps",
                      "scope": "(a) diagnostic; nothing wired; no fitted scale proposed"}, "proton"),
          open(os.path.join(here, "sector-share-symmetry.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)

# ---- addendum, post hoc (written after seeing the graded outcome; not graded) ----
PA = [f(x["pauli"]) for x in rows]
def centred_r2(r, s):
    n = len(r); mr = mp.fsum(r) / n; ms = mp.fsum(s) / n
    sxx = mp.fsum((a - ms) ** 2 for a in s); sxy = mp.fsum((a - ms) * (y - mr) for a, y in zip(s, r))
    syy = mp.fsum((y - mr) ** 2 for y in r); return sxy * sxy / (sxx * syy), sxy / sxx
add = {"frac_SSE_removed_r0_by_pauli_fixed": mp.nstr(gain(r0, PA) / sst0, 6),
       "frac_SSE_removed_r0_by_S1_fixed": mp.nstr(frac_removed_S1, 6),
       "centred_R2_and_slope_on_r0": {k: [mp.nstr(v, 6) for v in centred_r2(r0, s)] for k, s in
                                      (("S1", S1), ("S3", S3), ("pauli", PA))},
       "corr_S1_pauli": mp.nstr(centred_r2(PA, S1)[0] ** mp.mpf("0.5"), 6),
       "fitted_S1_a_eff_MeV": mp.nstr(c_fit * ALPHA / 2, 8)}
print(json.dumps(add, indent=1, default=_mpf_strict_json_default))
w = json.load(open(os.path.join(here, "sector-share-symmetry.witness.json")))
w["addendum_post_hoc"] = add
from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
_WB_prov.stamp_staleness_metadata(w, script_path=__file__, engine=w.get("engine") or "python")
json.dump(w, open(os.path.join(here, "sector-share-symmetry.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
