"""Reproduces Addendum 3 (q-deformed Casimir [T][T+1] at q0, projected on T(T+1) over AME chains) and Addendum 4(2) (SU(4) q-dimension of
Dynkin (0,T,0) at the band-median T). AME2020 is the data boundary only. Definitions recovered to match the recorded outcomes:
chain = fixed A with >= 4 AME entries (all entries, incl. estimated), T = |N-Z|/2 per member; band T = median over chains of the chain mean T;
Addendum 3 slope per chain = through-origin least squares of [T][T+1] on T(T+1), median per band. mpmath 40 digits, no float64.
Comparison only; scope (a); nothing wired."""
import json, pathlib
from collections import defaultdict
from mpmath import mp, mpf
import qou_substrate.precision as _P; setattr(mp, "dps", _P.COMPUTE_DPS)
HERE = pathlib.Path(__file__).resolve().parent
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at()  # proton pin, full precision (was a truncated literal)
qn = lambda x: (q ** x - q ** -x) / (q - 1 / q)
med = lambda v: (lambda s: s[len(s) // 2] if len(s) % 2 else (s[len(s) // 2 - 1] + s[len(s) // 2]) / 2)(sorted(v))
e = json.loads((HERE.parent.parent / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]
ch = defaultdict(list)
for x in e: ch[x["A"]].append(mpf(abs(x["N"] - x["Z"])) / 2)
bands = [(16, 40), (41, 90), (91, 150), (151, 250)]
gE0 = [mpf(x) for x in json.loads((HERE / "result.json").read_text(), parse_float=str)["T1_g_needed_over_E0_at_band"]]
out = {"label": "comparison only; scope (a); nothing wired"}
m3, Tb = [], []
for lo, hi in bands:
    sl, tm = [], []
    for a, ts in ch.items():
        if lo <= a <= hi and len(ts) >= 4:
            X = [t * (t + 1) for t in ts]; Y = [qn(t) * qn(t + 1) for t in ts]
            sl.append(sum(x * y for x, y in zip(X, Y)) / sum(x * x for x in X)); tm.append(sum(ts) / len(ts))
    m3.append(med(sl)); Tb.append(med(tm))
out["A3_m_band"] = [mp.nstr(x, 5) for x in m3]; g = [a / b for a, b in zip(gE0, m3)]
out["A3_g_over_m_E0"] = [mp.nstr(x, 4) for x in g]; out["A3_spread"] = mp.nstr(max(g) / min(g), 4); out["A3_spread_without"] = mp.nstr(max(gE0) / min(gE0), 4)
dq = [qn(T + 1) * qn(T + 2) ** 2 * qn(T + 3) / (qn(1) * qn(2) ** 2 * qn(3)) for T in Tb]
out["A4_2_T_band"] = [mp.nstr(x, 4) for x in Tb]; out["A4_2_dim_q"] = [mp.nstr(x, 4) for x in dq]
r = [a * b for a, b in zip(gE0, dq)]; out["A4_2_spread_g_times_dimq"] = mp.nstr(max(r) / min(r), 4)
(HERE / "addenda34.result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default)); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
