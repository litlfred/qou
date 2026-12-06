"""M1..M4 of PREREGISTRATION.md. mpmath only (no float64), scope (a), nothing wired. Needs /tmp/ddhd_levels.json from levels_probe.py and
binding_error_budget/rows_cache.json. Usage: python3 heavy_drift_probe.py"""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, mpmath as mp
import bisect  # stdlib sorted-list search, not a root find
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
F = lambda x: mp.mpf(str(x))
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
b = mp.mpf(3) / 2 * R0_FM
s0 = HBAR_C_MEV_FM ** 2 / (4 * mn * b ** 2)
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
LV = json.load(open("/tmp/ddhd_levels.json"))
out = {"s0_MeV": mp.nstr(s0, 10), "eps_F_MeV": mp.nstr(epsF, 10)}
half = mp.mpf(1) / 2

# ---------------- M1: infinite periodic FCC band ----------------
def band_F(m, Mg, pre):
    """Fraction of the FCC band with mu(k) <= m: exact z-integral (arccos), midpoint rule in (x,y) over [0,pi]^2, symmetric half."""
    tot = mp.mpf(0)
    for u, cc, w in pre:
        t = 3 - cc - m / 4
        if u > 0:
            r = t / u; p = mp.mpf(1) if r <= -1 else (mp.mpf(0) if r >= 1 else mp.acos(r) / mp.pi)
        elif u < 0:
            r = t / u; p = mp.mpf(1) if r >= 1 else (mp.mpf(0) if r <= -1 else 1 - mp.acos(r) / mp.pi)
        else: p = mp.mpf(1) if t <= 0 else mp.mpf(0)
        tot += w * p
    return tot / Mg ** 2
def band_pre(Mg):
    c = [mp.cos((i + half) * mp.pi / Mg) for i in range(Mg)]
    return [(c[i] + c[j], c[i] * c[j], 1 if i == j else 2) for i in range(Mg) for j in range(i, Mg)]
class Band:
    def __init__(s, Mg, mmax=14, dm=mp.mpf("0.05")):
        pre = band_pre(Mg); s.Mg = Mg; s.ms = [mp.mpf(0)]; s.fs = [mp.mpf(0)]; m = dm
        while m <= mmax: s.ms.append(m); s.fs.append(band_F(m, Mg, pre)); m += dm
        s.Gs = [mp.mpf(0)]
        for i in range(1, len(s.fs)): s.Gs.append(s.Gs[-1] + (s.fs[i] - s.fs[i - 1]) * (s.ms[i] + s.ms[i - 1]) / 2)
    def mu(s, f):
        i = max(1, min(len(s.fs) - 1, bisect.bisect_right(s.fs, f)))
        t = (f - s.fs[i - 1]) / (s.fs[i] - s.fs[i - 1]); return s.ms[i - 1] + t * (s.ms[i] - s.ms[i - 1])
    def G(s, f):
        i = max(1, min(len(s.fs) - 1, bisect.bisect_right(s.fs, f)))
        df = f - s.fs[i - 1]; m0 = s.ms[i - 1]; sl = (s.ms[i] - m0) / (s.fs[i] - s.fs[i - 1]); return s.Gs[i - 1] + m0 * df + sl * df ** 2 / 2
def dmu_df_quarter(Mg, dm=mp.mpf("0.2")):
    """mu'(f) at f = 1/4 from F at the root and +-dm (finite grid Mg): mu' = 2 dm / (F(m+dm) - F(m-dm))."""
    pre = band_pre(Mg); lo, hi = mp.mpf(8), mp.mpf(13)
    for _ in range(40):
        mid = (lo + hi) / 2
        if band_F(mid, Mg, pre) < mp.mpf(1) / 4: lo = mid
        else: hi = mid
    m = (lo + hi) / 2; return m, 2 * dm / (band_F(m + dm, Mg, pre) - band_F(m - dm, Mg, pre))
class Cont:
    c = 4 * (3 * mp.pi ** 2) ** (mp.mpf(2) / 3)
    def mu(s, f): return s.c * f ** (mp.mpf(2) / 3)
    def G(s, f): return s.c * mp.mpf(3) / 5 * f ** (mp.mpf(5) / 3)
# a_bulk = s0 f^2 mu'(f) / ... : shift = 2 A s0 [G(f(1+d)) + G(f(1-d)) - 2 G(f)] -> a = 2 s0 f^2 mu'(f) (analytic second difference; checked against the continuum eps_F/3)
cont = Cont()
mu_c_p = (mp.mpf(2) / 3) * cont.mu(mp.mpf(1) / 4) / (mp.mpf(1) / 4)
a_cont = 2 * s0 * (mp.mpf(1) / 4) ** 2 * mu_c_p
print("continuum a_bulk", mp.nstr(a_cont, 8), "eps_F/3 =", mp.nstr(epsF / 3, 8))
assert abs(a_cont / (epsF / 3) - 1) < mp.mpf("0.001"), "continuum bulk coefficient does not return eps_F/3; stop"
out["a_bulk_continuum"] = mp.nstr(a_cont, 8)
for Mg in (150, 300):
    m, dmu = dmu_df_quarter(Mg); a = 2 * s0 * (mp.mpf(1) / 4) ** 2 * dmu
    out["a_bulk_lattice_Mg%d" % Mg] = mp.nstr(a, 8); out["mu_quarter_Mg%d" % Mg] = mp.nstr(m, 8)
    print("lattice Mg=%d: mu(1/4)=%s mu'=%s a_bulk=%s rho=%s" % (Mg, mp.nstr(m, 8), mp.nstr(dmu, 8), mp.nstr(a, 8), mp.nstr(a / a_cont, 6)), flush=True)
Bl = Band(150); out["rho_bulk"] = mp.nstr(mp.mpf(out["a_bulk_lattice_Mg300"]) / a_cont, 6)
def rho(f, h): return (Bl.mu(f + h) - Bl.mu(f - h)) / (cont.mu(f + h) - cont.mu(f - h))
out["rho_f"] = {mp.nstr(f, 4): mp.nstr(rho(f, f / 4), 5) for f in [mp.mpf(x) for x in ("0.002", "0.01", "0.02", "0.05", "0.1", "0.15", "0.2", "0.25", "0.3")]}
f = mp.mpf("0.004")
while rho(f, f / 4) > mp.mpf("0.9") and f < 0.9: f += mp.mpf("0.002")
out["f_rho_0p9"] = mp.nstr(f, 4)
out["mu_lat_at_quarter"] = mp.nstr(Bl.mu(mp.mpf(1) / 4), 8); out["mu_cont_at_quarter"] = mp.nstr(cont.mu(mp.mpf(1) / 4), 8)
print("rho_bulk", out["rho_bulk"], "rho(f)", out["rho_f"], "f at rho=0.9:", out["f_rho_0p9"], "mu(1/4) lat/cont", out["mu_lat_at_quarter"], out["mu_cont_at_quarter"], flush=True)

# ---------------- ladders ----------------
def S_lv(lv, m):
    k = int(mp.floor(m)); fr = m - k
    return mp.fsum(lv[:k]) + (fr * lv[k] if fr != 0 else 0)
def Eq(lv, n): return 2 * S_lv(lv, mp.mpf(n // 2)) + (lv[n // 2] if n % 2 else 0)
def shift_lv(lv, N, Z): A = N + Z; return Eq(lv, N) + Eq(lv, Z) - 4 * S_lv(lv, mp.mpf(A) / 4)
def shift_bulk(B, N, Z):
    A = N + Z
    def E(n): return 2 * A * s0 * B.G(mp.mpf(n // 2) / A) + (s0 * B.mu((mp.mpf(n // 2) + half) / A) if n % 2 else 0)
    return E(N) + E(Z) - 4 * A * s0 * B.G(mp.mpf(1) / 4)
GL = {A: {k: [s0 * mp.mpf(x) for x in LV[str(A)][k]] for k in ("GD", "GN")} for A in sorted({r["Z"] + r["N"] for r in rows})}
Vc = lambda A: A * b ** 3 / mp.sqrt(2)
Fc = b ** 2 * mp.sqrt(2) / 4
out["DEC_checks"] = {"12F(b/2)/3 - Vc": mp.nstr(12 * Fc * (b / 2) / 3 - b ** 3 / mp.sqrt(2), 5), "(F/b)/Vc * 2b^2 - 1": mp.nstr(Fc / b / (b ** 3 / mp.sqrt(2)) * 2 * b ** 2 - 1, 5)}
print("DEC", out["DEC_checks"])
WL = {}
def weyl_levels(A, kind):
    key = (A, kind)
    if key in WL: return WL[key]
    V = Vc(A); ne = LV[str(A)]["ne"]; Sx = (12 * A - 2 * ne) * Fc; sg = {"W0": 0, "W1": -1, "W2": 1}[kind]
    nj = A // 2 + 2; res = []
    for j in range(nj):
        tgt = j + half
        Nf = lambda k: V * k ** 3 / (6 * mp.pi ** 2) + sg * Sx * k ** 2 / (16 * mp.pi)
        k0 = (6 * mp.pi ** 2 * tgt / V) ** (mp.mpf(1) / 3)
        if sg == -1:
            lo = Sx * mp.pi / (4 * V); hi = max(2 * k0, 2 * lo) + 4 * lo
            for _ in range(200):
                mid = (lo + hi) / 2
                if Nf(mid) < tgt: lo = mid
                else: hi = mid
            k = (lo + hi) / 2
        elif sg == 1:
            lo, hi = mp.mpf(0), k0 * 2
            for _ in range(200):
                mid = (lo + hi) / 2
                if Nf(mid) < tgt: lo = mid
                else: hi = mid
            k = (lo + hi) / 2
        else: k = k0
        res.append(HBAR_C_MEV_FM ** 2 * k ** 2 / (2 * mn))
    WL[key] = res; return res

# ---------------- scoring ----------------
MAG = (2, 8, 20, 28, 50, 82, 126)
CL = {"all": lambda r: True, "light A<=20": lambda r: r["Z"] + r["N"] <= 20, "medium 20<A<60": lambda r: 20 < r["Z"] + r["N"] < 60,
      "heavy A>=60": lambda r: r["Z"] + r["N"] >= 60, "A>20": lambda r: r["Z"] + r["N"] > 20}
Ebase = []
SH = {k: [] for k in ("LE", "GD", "GN", "BL", "W0", "W1", "W2", "H1")}
for r in rows:
    N, Z = r["N"], r["Z"]; A = N + Z
    Ebase.append(zD ** (F(r["n_t"]) / F(r["n_e"])) * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"]))
    sle = PL.ladder_shift(N, Z, epsF); SH["LE"].append(sle)
    sgd = shift_lv(GL[A]["GD"], N, Z); SH["GD"].append(sgd); SH["GN"].append(shift_lv(GL[A]["GN"], N, Z))
    sbl = shift_bulk(Bl, N, Z); SH["BL"].append(sbl)
    for kind in ("W0", "W1", "W2"): SH[kind].append(shift_lv(weyl_levels(A, kind), N, Z))
    SH["H1"].append(sle * (sgd / sbl) if abs(sbl) > mp.mpf(10) ** -20 else sle)
Bame = [F(r["Bame"]) for r in rows]
def stats(shift, scale=1):
    o = {}
    for cn, f in CL.items():
        e = []; ep = []; bs = []
        for i, r in enumerate(rows):
            if not f(r): continue
            b_ = Ebase[i] - scale * (shift[i] if shift is not None else 0); e.append(b_ - Bame[i]); ep.append((b_ - Bame[i]) / Bame[i]); bs.append(Bame[i])
        n = len(ep); sp = sorted(ep)
        o[cn] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4), "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4), "median_signed_pct": mp.nstr(100 * sp[n // 2], 4)}
    return o
out["arms"] = {"E": stats(None)}
for k in SH: out["arms"][k] = stats(SH[k]); print(k, {c: (v["mean_abs_pct"], v["weighted_abs_pct"], v["median_signed_pct"]) for c, v in out["arms"][k].items()}, flush=True)
print("E", {c: (v["mean_abs_pct"], v["weighted_abs_pct"]) for c, v in out["arms"]["E"].items()})
assert abs(mp.mpf(out["arms"]["LE"]["all"]["mean_abs_pct"]) - mp.mpf("3.432")) < 0.002 and abs(mp.mpf(out["arms"]["LE"]["all"]["weighted_abs_pct"]) - mp.mpf("1.975")) < 0.002, "LE does not reproduce PR 12275"

# ---------------- M2 ratios ----------------
def med(v): v = sorted(v); return v[len(v) // 2]
def iqr(v): v = sorted(v); n = len(v); return v[(3 * n) // 4] - v[n // 4]
def band_rows(lo, hi): return [i for i, r in enumerate(rows) if lo <= r["N"] + r["Z"] <= hi and abs(r["N"] - r["Z"]) >= 2]
m2 = {}
for lo, hi in ((2, 20), (21, 40), (41, 59), (60, 100), (101, 150), (151, 270)):
    ix = band_rows(lo, hi)
    if not ix: continue
    rG = [SH["GD"][i] / SH["LE"][i] for i in ix if SH["LE"][i] != 0]; rN = [SH["GN"][i] / SH["LE"][i] for i in ix if SH["LE"][i] != 0]
    q = [SH["GD"][i] / SH["BL"][i] for i in ix if abs(SH["BL"][i]) > mp.mpf(10) ** -20]
    rbl = [SH["BL"][i] / SH["LE"][i] for i in ix if SH["LE"][i] != 0]
    al = [SH["GD"][i] * (rows[i]["N"] + rows[i]["Z"]) / (rows[i]["N"] - rows[i]["Z"]) ** 2 for i in ix]
    w2 = [SH["W2"][i] / SH["LE"][i] for i in ix if SH["LE"][i] != 0]; w1 = [SH["W1"][i] / SH["LE"][i] for i in ix if SH["LE"][i] != 0]; w0 = [SH["W0"][i] / SH["LE"][i] for i in ix if SH["LE"][i] != 0]
    m2["%d-%d" % (lo, hi)] = {"n": len(ix), "rGD_med": mp.nstr(med(rG), 5), "rGD_iqr_over_med": mp.nstr(iqr(rG) / med(rG), 4), "rGN_med": mp.nstr(med(rN), 5), "q_GD_over_bulklat_med": mp.nstr(med(q), 5), "rBL_med": mp.nstr(med(rbl), 5),
                              "a_lad_GD_med": mp.nstr(med(al), 5), "W0/LE": mp.nstr(med(w0), 5), "W1/LE": mp.nstr(med(w1), 5), "W2/LE": mp.nstr(med(w2), 5)}
    print("M2", lo, hi, m2["%d-%d" % (lo, hi)], flush=True)
out["M2"] = m2

# ---------------- M4 needed-scale diagnostic ----------------
need = {}
for lo, hi in ((2, 20), (21, 40), (41, 60), (61, 100), (101, 150), (151, 270)):
    ix = [i for i, r in enumerate(rows) if lo <= r["N"] + r["Z"] <= hi]
    den = mp.fsum(Bame[i] for i in ix); best = None
    for t in range(0, 161):
        lam = mp.mpf(t) / 100; w = mp.fsum(abs(Ebase[i] - lam * SH["LE"][i] - Bame[i]) for i in ix) / den
        if best is None or w < best[1]: best = (lam, w)
    need[("%d-%d" % (lo, hi))] = {"lambda_weighted_L1": mp.nstr(best[0], 4), "weighted_pct_at_best": mp.nstr(100 * best[1], 4), "weighted_pct_at_lam1": mp.nstr(100 * mp.fsum(abs(Ebase[i] - SH["LE"][i] - Bame[i]) for i in ix) / den, 4), "n": len(ix)}
    print("need", lo, hi, need["%d-%d" % (lo, hi)], flush=True)
out["needed_scale_diagnostic"] = need
from qou_substrate.witness import q0_stamped
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "heavy-drift.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
