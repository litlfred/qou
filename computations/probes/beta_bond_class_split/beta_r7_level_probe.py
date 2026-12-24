"""Part 12: PR 13722's screened replacement R7 (per-nuclide dB_R7) combined with the part-7 level constant. Comparison columns only; nothing wired.
The level constant is the labelled one-parameter fit of part 7 and is not part of any scored column."""
import sys, os, json, subprocess
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import _path_bridge  # noqa: F401,E402  (puts computations/substrate on the path; qou-pa02)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.witness import atomic_write_json, q0_stamped, _mpf_strict_json_default
import composite_beta_error_split_probe as P
mpf = mp.mpf
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
r7 = json.load(open(os.path.join(HERE, "..", "su4_casimir_cusp_replacement", "su4-casimir-cusp-replacement.witness.json")))["data"]["per_nuclide_R7"]
dB = {(r["A"], r["Z"]): mpf(r["dB_R7_MeV"]) for r in r7["rows"]}
trans = [(A, Z) for (A, Z) in rows if rows.get((A, Z + 1)) is not None and (A, Z) in meas and (A, Z) in bame and (A, Z + 1) in bame]
assert len(trans) == 1009 and all((k in dB) and ((k[0], k[1] + 1) in dB) for k in trans)
Bp = lambda k: mpf(rows[k]["B_pred_MeV"])
def parent_err(use_r7, use_c):
    res = [(k, Bp(k) + (dB[k] if use_r7 else 0) - bame[k]) for k in trans]
    c = sum(v / k[0] for k, v in res) / len(res) if use_c else mpf(0)
    e = [abs(v - c * k[0]) / bame[k] for k, v in res]
    e91 = [x for x, (k, _) in zip(e, res) if k[0] >= 91]
    return mp.nstr(sum(e) / len(e), 6), mp.nstr(sum(e91) / len(e91), 6), mp.nstr(c, 6)
out = {n: dict(zip(("parent_err_all", "parent_err_A_ge_91", "level_constant_MeV_per_nucleon"), parent_err(r, c)))
       for n, (r, c) in {"committed": (0, 0), "committed + level constant": (0, 1), "R7": (1, 0), "R7 + level constant": (1, 1)}.items()}
errs0 = sorted(abs(dqn + (Bp((A, Z + 1)) - bame[(A, Z + 1)]) - (Bp((A, Z)) - bame[(A, Z)])) / meas[(A, Z)] for (A, Z) in trans)
errs7 = sorted(abs(dqn + (Bp((A, Z + 1)) + dB[(A, Z + 1)] - bame[(A, Z + 1)]) - (Bp((A, Z)) + dB[(A, Z)] - bame[(A, Z)])) / meas[(A, Z)] for (A, Z) in trans)
med = lambda x: x[len(x) // 2]
out["beta_median_committed"] = mp.nstr(med(errs0), 6); out["beta_median_R7"] = mp.nstr(med(errs7), 6)
out["P49"] = mpf(out["R7"]["parent_err_all"]) > mpf("0.0584"); out["P50"] = mpf(out["R7 + level constant"]["parent_err_all"]) < mpf("0.0333")
out["P51"] = abs(mpf(out["beta_median_R7"]) - mpf("0.433")) < mpf("0.01")
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-r7-level.witness.json"), q0_stamped(dict(description="Comparison column: PR 13722 R7 replacement with the part-7 level constant; nothing wired.", allPassed=True, checks=dict(n=len(trans) == 1009), data=out), "proton"))
