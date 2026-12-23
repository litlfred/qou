"""Split the production binding residual by (N-Z) and by parity (diagnostic only).

Reads computations/mass-table-comprehensive.witness.json (B_pred_MeV = production strong part
minus corpus Coulomb, and the AME2020 B_AME_MeV it is compared with). No fit enters anything:
the measured binding is a comparison boundary. All arithmetic in mpmath at 50 dps from the
witness strings.

D1  residual R = B_AME - B_pred, mean signed % by |N-Z| band and by parity class.
D2  isobar curvature: for each A with >= 3 measured isobars, least squares of R on
    (N-Z)^2/A inside the isobar (removes every A-only term, including the strong deficit).
    Reports the A-averaged coefficient a_A^miss (MeV): what the model lacks per (N-Z)^2/A.
D3  model's own asymmetry: same curvature on the model strong part S = B_pred + C.
D4  three-point odd-even staggering of R along isotope and isotone chains
    Delta3(N) = (-1)^N/2 [R(N-1) - 2R(N) + R(N+1)]  (Satula-Dobaczewski-Nazarewicz filter),
    reported as sqrt(A)*Delta3 medians by centre parity, so pairing missing from the model shows
    as a positive Delta3 at odd centres (the model has no pairing term at all).
"""
import json, os, sys, sys, statistics
from collections import defaultdict
from mpmath import mp, mpf, sqrt, nstr
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps(max(70, mp.dps))  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)

def mmed(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
W = json.load(open(os.path.join(ROOT, "computations", "mass-table-comprehensive.witness.json")))
AME = json.load(open(os.path.join(ROOT, "computations", "data", "ame2020.json")), parse_float=str)["entries"]
ame = {(int(e["Z"]), int(e["N"])): mpf(str(e["binding_energy_total_keV"])) / 1000 for e in AME
       if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
rows = []
for r in W["data"]["rows"]:
    zn = (r["Z"], r["N"])
    if zn not in ame or r["A"] < 4 or not r.get("B_pred_MeV"):
        continue
    ba = ame[zn]
    bp = mpf(r["B_pred_MeV"]); c = mpf(r["E_C_corpus_MeV"])
    rows.append(dict(Z=r["Z"], N=r["N"], A=r["A"], BA=ba, BP=bp, C=c, R=ba - bp, S=bp + c))
key = {(r["Z"], r["N"]): r for r in rows}
out = {"n_rows": len(rows)}

def mean(xs): return sum(xs) / len(xs)
# D1
band = defaultdict(list); par = defaultdict(list)
for r in rows:
    e = 100 * (r["BP"] - r["BA"]) / r["BA"]
    d = abs(r["N"] - r["Z"])
    b = "0" if d == 0 else "1" if d == 1 else "2-4" if d <= 4 else "5-10" if d <= 10 else "11-20" if d <= 20 else ">20"
    band[b].append(e)
    cls = "ee" if r["Z"] % 2 == 0 and r["N"] % 2 == 0 else "oo" if r["Z"] % 2 and r["N"] % 2 else "oA"
    par[cls].append(e)
out["D1_band_mean_signed_pct"] = {k: fmt(mean(v), 6) for k, v in band.items()}
out["D1_band_n"] = {k: len(v) for k, v in band.items()}
out["D1_parity_mean_signed_pct"] = {k: fmt(mean(v), 6) for k, v in par.items()}

# D2/D3 isobar curvature
def isobar_coeff(field):
    byA = defaultdict(list)
    for r in rows: byA[r["A"]].append(r)
    coefs = []; wts = []
    for A, rs in byA.items():
        if len(rs) < 3: continue
        xs = [mpf((r["N"] - r["Z"]) ** 2) / A for r in rs]; ys = [r[field] for r in rs]
        mx = mean(xs); my = mean(ys)
        sxx = sum((x - mx) ** 2 for x in xs)
        if sxx == 0: continue
        coefs.append(sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx); wts.append(len(rs))
    if not wts: return mpf(0), 0
    return sum(c * w for c, w in zip(coefs, wts)) / sum(wts), len(coefs)
cR, nA = isobar_coeff("R"); cS, _ = isobar_coeff("S"); cB, _ = isobar_coeff("BA")
out["D2_missing_asym_coeff_MeV_per_(N-Z)^2/A"] = fmt(cR, 8)
out["D3_model_strong_asym_coeff"] = fmt(cS, 8)
out["D3_needed_strong_asym_coeff(B_AME+C)"] = fmt(cB + (isobar_coeff("C")[0]), 8)
out["D2_isobars_used"] = nA
# by A band
for lo, hi in [(4, 16), (17, 56), (57, 150), (151, 300)]:
    sub = [r for r in rows if lo <= r["A"] <= hi]
    saved = rows[:]; rows[:] = sub
    out[f"D2_missing_asym_A{lo}-{hi}"] = fmt(isobar_coeff("R")[0], 6)
    out[f"D3_model_asym_A{lo}-{hi}"] = fmt(isobar_coeff("S")[0], 6)
    rows[:] = saved

# D4 odd-even staggering of the residual
def d3(chain_get, n):
    a, b, c = chain_get(n - 1), chain_get(n), chain_get(n + 1)
    if None in (a, b, c): return None
    return (-1) ** n * (a - 2 * b + c) / 2
res = {"N_odd": [], "N_even": [], "Z_odd": [], "Z_even": []}
resB = {"N_odd": [], "N_even": [], "Z_odd": [], "Z_even": []}
for r in rows:
    Z, N, A = r["Z"], r["N"], r["A"]
    for lab, get, n in (("N", lambda k: key.get((Z, k)), N), ("Z", lambda k: key.get((k, N)), Z)):
        g = lambda k, f: (get(k)[f] if get(k) else None)
        dR = d3(lambda k: g(k, "R"), n); dB = d3(lambda k: g(k, "BA"), n)
        if dR is None: continue
        tag = lab + ("_odd" if n % 2 else "_even")
        res[tag].append(-dR * sqrt(A)); resB[tag].append(-dB * sqrt(A))
out["D4_sqrtA_Delta3_residual_median"] = {k: fmt(mmed(v), 15) for k, v in res.items()}
out["D4_sqrtA_Delta3_AME_median"] = {k: fmt(mmed(v), 15) for k, v in resB.items()}
out["D4_n"] = {k: len(v) for k, v in res.items()}
for _k, _v in out.items(): print(_k, _v)
out.update(q0Anchor="proton", q0AnchorReason="reads the proton-pinned production mass table; no q0 evaluation of its own")
atomic_write_json(os.path.join(HERE, "residual-split.witness.json"), out)
