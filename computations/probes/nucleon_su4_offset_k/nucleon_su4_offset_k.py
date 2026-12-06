from qou_substrate.constants import M_E_MEV_STR, Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
import json, pathlib
from mpmath import mp, mpf, log, sqrt
from qou_substrate.precision import set_compute_dps
set_compute_dps(40)
q = mpf(Q_50_DIGIT_STR); h = q - 1/q
C = {"E0": mpf("4.22748335562903055"), "m_e": mpf(M_E_MEV_STR), "MorseD": mpf("2.32"),
     "Morse_hw_half": mpf("13.865"), "Qb_zD": mpf("0.4447004085"), "Qb_scored": mpf("0.65185631"),
     "Qb_zq": mpf(json.loads((pathlib.Path(__file__).resolve().parent.parent.parent / "qbeta" / "qbeta-ruled-base-affine-solve.witness.json").read_text())["data"]["cells"][1]["published"]), "Qb_retired": mpf("0.783645827375"), "E0_wbar": mpf("4.22748335562903055")*mpf("0.005713020406"),
     "E0_h": mpf("4.22748335562903055")*h}
F = {"1": mpf(1), "1/2": mpf(1)/mpf(2), "1/3": mpf(1)/mpf(3), "1/4": mpf(1)/mpf(4), "1/8": mpf(1)/mpf(8), "h": h, "h2": h*h, "q": q, "1/q": 1/q, "h/2": h/2}
lo, hi = mpf("1.72"), mpf("1.85")
vals = {f"{c}*{f}": cv*fv for c, cv in C.items() for f, fv in F.items()}
hits = {k: str(v) for k, v in vals.items() if lo <= v <= hi}
logs = [log(v) for v in vals.values()]
spread = max(logs) - min(logs)
null = len(vals) * (log(hi) - log(lo)) / spread
res = {"N": len(vals), "hits": hits, "n_hits": len(hits), "null_expected": str(null), "null_2sigma_bound": str(null + 2*sqrt(null)),
       "label": "comparison only; scope (a); nothing wired"}
pathlib.Path(__file__).with_name("result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default)); print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
