"""Score the spacing families of PREREGISTRATION.md on the production binding (2542) and composite beta- Q (1009) sets.
mpmath only; scope (a); nothing is wired by this script. Only a(A) varies; ladder, sets and Q frame are those of
computations/pauli_ladder_conditional.py."""
import json, sys
from pathlib import Path
from mpmath import mp, mpf, pi
H = Path(__file__).resolve().parent; REPO = H.parents[2]
sys.path.insert(0, str(REPO / "computations"))
import _path_bridge  # noqa: F401
import pauli_ladder_conditional as P
from fold_level_spacing import fold_L
from q_parameter import q_at
from codata_constants import M_E_MEV
mp.workdps(30).__enter__()  # 30 dps for the whole script
HUND = mpf(100)
mt = json.loads(P.MASS_TABLE.read_text())["data"]; summ = mt["summary"]
m_n = (mpf(summ["m_p_pred_MeV"]) + mpf(summ["m_n_pred_MeV"])) / 2
r0 = (mpf(3) / (4 * pi * mp.sqrt(2))) ** (mpf(1) / 3) * (mpf(3) / 2) * P.R0_FM
EPS = (9 * pi / 8) ** (mpf(2) / 3) * P.HBAR_C_MEV_FM ** 2 / (2 * m_n * r0 ** 2); AKIN = EPS / 3
q = q_at(mp.dps); E0 = mpf(str(M_E_MEV)) / (q * (q - 1)); E03 = E0 * (q ** 2 + 1 + q ** -2)
bp = {(int(r["A"]), int(r["Z"])): mpf(r["B_pred_MeV"]) for r in mt["rows"] if r.get("B_pred_MeV") is not None}
ame = json.loads(P.AME.read_text(), parse_float=str)["entries"]
brow = []
for e in ame:
    z, a = int(e["Z"]), int(e["A"])
    if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    if (a, z) in bp: brow.append((a, z, bp[(a, z)], mpf(str(e["binding_energy_total_keV"])) / 1000))
q_n = mpf(json.loads(P.T3D.read_text())["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
meas = {}; hasb = set()
for e in ame:
    z, a = int(e["Z"]), int(e["A"])
    if e.get("binding_energy_total_keV") is not None: hasb.add((a, z))
    if a < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
    qq = mpf(str(e["beta_decay_energy_keV"])) / 1000
    if qq > mpf("0.01"): meas[(a, z)] = qq
trans = sorted((a, z) for (a, z) in bp if (a, z + 1) in bp and (a, z) in meas and (a, z) in hasb and (a, z + 1) in hasb)
LC = {}
def Lp2(a):
    if a not in LC: LC[a] = fold_L(a) + 2
    return LC[a]
# unit shift per nucleus at a = 1 (shift is linear in a): eps = 3 gives a_kin = 1
UC = {}
def unit(n, z):
    k = (n, z)
    if k not in UC: UC[k] = P.ladder_shift(n, z, mpf(3))
    return UC[k]
def med(v): v = sorted(v); n = len(v); return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2
def mean(v): return sum(v, mpf(0)) / len(v)
BANDS = [("A2-16", 2, 16), ("A17-56", 17, 56), ("A57-150", 57, 150), ("A151+", 151, 10**5)]
def score(coef):
    rb = []; bb = {b[0]: [] for b in BANDS}
    for a, z, b, be in brow:
        c = b - coef(a) * unit(a - z, z); e = abs(c - be) / be; rb.append(e)
        for nm, lo, hi in BANDS:
            if lo <= a <= hi: bb[nm].append(e)
    rq = []; qb = {b[0]: [] for b in BANDS}
    for a, z in trans:
        c = coef(a)
        qc = q_n + bp[(a, z + 1)] - bp[(a, z)] - c * (unit(a - z - 1, z + 1) - unit(a - z, z))
        e = abs(qc - meas[(a, z)]) / meas[(a, z)]; rq.append(e)
        for nm, lo, hi in BANDS:
            if lo <= a <= hi: qb[nm].append(e)
    return {"B_mean": mean(rb) * HUND, "B_med": med(rb) * HUND, "Q_med": med(rq) * HUND, "Q_mean": mean(rq) * HUND,
            "B_band_mean": {k: mean(v) * HUND for k, v in bb.items() if v}, "Q_band_med": {k: med(v) * HUND for k, v in qb.items() if v}}
fam = {"none (no ladder)": lambda a: mpf(0), "R radius law a_kin": lambda a: AKIN}
for nm, w in (("eps_F", EPS), ("E0[3]q", E03), ("a_kin", AKIN), ("E0", E0)):
    fam[f"F({nm}={mp.nstr(w,4)})"] = (lambda w: lambda a: Lp2(a) * w / 12)(w)
    fam[f"M({nm})"] = (lambda w: lambda a: AKIN + Lp2(a) * w / 12)(w)
for nm, ai in (("a_kin", AKIN), ("eps_F", EPS)):
    fam[f"S(a_inf={nm})"] = (lambda ai: lambda a: ai * (1 - 3 / Lp2(a)))(ai)
res = {k: score(f) for k, f in fam.items()}
for k, r in res.items():
    print(f"{k:28s} B mean {mp.nstr(r['B_mean'],5):>8} med {mp.nstr(r['B_med'],5):>8} | Q med {mp.nstr(r['Q_med'],5):>8} mean {mp.nstr(r['Q_mean'],5):>8}")
    print("    B band mean", {a: mp.nstr(b, 4) for a, b in r["B_band_mean"].items()}, " Q band med", {a: mp.nstr(b, 4) for a, b in r["Q_band_med"].items()})
# decoy grid: F(w), w = 10^(-1+2k/199) eps_F
dec = []
for k in range(200):
    w = EPS * mpf(10) ** (-1 + mpf(2) * k / 199)
    r = score(lambda a, w=w: Lp2(a) * w / 12); dec.append((w, r["B_mean"], r["Q_med"]))
bF = res[[k for k in res if k.startswith("F(eps_F")][0]]
rankB = sum(1 for w, b, qm in dec if b < bF["B_mean"]); rankQ = sum(1 for w, b, qm in dec if qm < bF["Q_med"])
best = min(dec, key=lambda t: t[1]); bestq = min(dec, key=lambda t: t[2])
print("decoy: decoys beating F(eps_F) on B mean:", rankB, "/200; on Q med:", rankQ, "/200")
print("decoy best B mean w=", mp.nstr(best[0], 5), mp.nstr(best[1], 5), " best Q med w=", mp.nstr(bestq[0], 5), mp.nstr(bestq[2], 5))
# shape null: flat a (the radius-law SHAPE) with the coefficient drawn from 200 log-grid decoys in [0.1,10] a_kin
flat = []
for k in range(200):
    c = AKIN * mpf(10) ** (-1 + mpf(2) * k / 199)
    r = score(lambda a, c=c: c); flat.append((c, r["B_mean"], r["Q_med"], r))
def rank_vs(lst, key, val): return sum(1 for t in lst if t[key] < val)
cand = {k: res[k] for k in res if k.startswith(("F(", "S(", "R "))}
shape = {}
for k, r in cand.items():
    shape[k] = {"flat_decoys_beating_on_B": rank_vs(flat, 1, r["B_mean"]), "flat_decoys_beating_on_Q": rank_vs(flat, 2, r["Q_med"]),
                "w_decoys_beating_on_B": rank_vs(dec, 1, r["B_mean"]), "w_decoys_beating_on_Q": rank_vs(dec, 2, r["Q_med"])}
    print(k, shape[k])
fb = min(flat, key=lambda t: t[1]); fq = min(flat, key=lambda t: t[2])
print("best flat-a decoy on B mean: a=", mp.nstr(fb[0], 5), mp.nstr(fb[1], 5), " on Q med: a=", mp.nstr(fq[0], 5), mp.nstr(fq[2], 5))
for nm in ("A2-16", "A17-56", "A57-150", "A151+"):
    print(nm, "best flat decoy band B mean", mp.nstr(min(t[3]["B_band_mean"][nm] for t in flat), 5), "Q band med", mp.nstr(min(t[3]["Q_band_med"][nm] for t in flat), 5))
out = {"inputs": {"eps_F": str(EPS), "a_kin": str(AKIN), "E0": str(E0), "E0_3q": str(E03)},
       "families": {k: {"B_mean": mp.nstr(r["B_mean"], 8), "B_med": mp.nstr(r["B_med"], 8), "Q_med": mp.nstr(r["Q_med"], 8), "Q_mean": mp.nstr(r["Q_mean"], 8),
                        "B_band_mean": {a: mp.nstr(b, 6) for a, b in r["B_band_mean"].items()}, "Q_band_med": {a: mp.nstr(b, 6) for a, b in r["Q_band_med"].items()}} for k, r in res.items()},
       "decoy": {"beat_F_eps_B": rankB, "beat_F_eps_Q": rankQ, "best_B_w": mp.nstr(best[0], 8), "best_B": mp.nstr(best[1], 8), "best_Q_w": mp.nstr(bestq[0], 8), "best_Q": mp.nstr(bestq[2], 8)},
       "shape_null": shape, "best_flat": {"B_a": mp.nstr(fb[0],8), "B": mp.nstr(fb[1],8), "Q_a": mp.nstr(fq[0],8), "Q": mp.nstr(fq[2],8)}, "counts": {"binding": len(brow), "qbeta": len(trans)}}
(H / "spacing-radius-law.result.json").write_text(json.dumps(out, indent=1, default=str))
