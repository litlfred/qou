"""Which nuclides drive the alpha-Q rise under the R3 Casimir replacement. Preregistration beside this file.
Exact Fractions only. Isospin functions copied verbatim from PR 13722 (su4_casimir_cusp_replacement_probe.py). Nothing wired; zero fit."""
import json, os, sys
from fractions import Fraction as F
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
rat = lambda x: F(str(x))
def solve(M, v):
    n = len(M); M = [r[:] + [v[i]] for i, r in enumerate(M)]
    for i in range(n):
        p = next(r for r in range(i, n) if M[r][i] != 0); M[i], M[p] = M[p], M[i]
        for r in range(n):
            if r != i and M[r][i] != 0:
                f = M[r][i] / M[i][i]; M[r] = [a - f * b for a, b in zip(M[r], M[i])]
    return [M[i][n] / M[i][i] for i in range(n)]
def isospin_part(chain):
    pts = [(abs(t), t * t, s) for t, s in chain.values()]
    if len(pts) < 4: return None
    X = [[F(1), a, b] for a, b, _ in pts]; y = [s for *_, s in pts]
    M = [[sum(r[i] * r[j] for r in X) for j in range(3)] for i in range(3)]
    v = [sum(r[i] * yy for r, yy in zip(X, y)) for i in range(3)]
    try: c = solve(M, v)
    except StopIteration: return None
    return c[1], c[2]
def proj(m1, m2, tzs):
    num = den = F(0)
    for t in tzs:
        P = t * t + abs(t); I = m1 * abs(t) + m2 * t * t; num += I * P; den += P * P
    return num / den
def median(xs):
    s = sorted(xs); n = len(s); return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2
def dec(x, d=6):
    neg = x < 0; x = abs(x); n = int(x * 10 ** d + F(1, 2)); s = f"{n // 10**d}.{n % 10**d:0{d}d}"; return ("-" if neg else "") + s
def rank(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [F(0)] * len(v)
    i = 0
    while i < len(o):
        j = i
        while j + 1 < len(o) and v[o[j + 1]] == v[o[i]]: j += 1
        for k in range(i, j + 1): r[o[k]] = F(i + j, 2)
        i = j + 1
    return r
def spearman(a, b):
    ra, rb = rank(a), rank(b); n = len(ra); ma = sum(ra) / n; mb = sum(rb) / n
    num = sum((x - ma) * (y - mb) for x, y in zip(ra, rb)); da = sum((x - ma) ** 2 for x in ra); db = sum((y - mb) ** 2 for y in rb)
    # return rho^2 sign-carrying as exact rational rho^2 and sign; rho = sign*sqrt(rho2)
    return num, da * db
class ExactRho:
    """Spearman rho = num / sqrt(den), kept exact: rho^2 = num^2/den is rational.

    Comparisons use rho^2 exactly; the decimal is the exact truncation of rho to
    30 places (integer square root), so no working precision is set.
    """
    def __init__(self, num, den):
        self.num, self.den = num, den
    def __abs__(self):
        return AbsRho(self.num * self.num / self.den)
    def __str__(self):
        from math import isqrt
        r2 = self.num * self.num / self.den
        k = 30
        t = isqrt(r2.numerator * 10 ** (2 * k) // r2.denominator)  # floor(|rho| * 10^k)
        s = f"{t // 10**k}.{t % 10**k:0{k}d}"
        return ("-" if self.num < 0 else "") + s
    def __float__(self):
        return float(str(self))
class AbsRho:
    def __init__(self, r2):
        self.r2 = r2
    def __gt__(self, x):
        x = F(str(x)); return x < 0 or self.r2 > x * x
def rho(a, b):
    num, den = spearman(a, b)
    return ExactRho(num, den)

w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")), parse_float=str)
rows = {(r["A"], r["Z"]): r for r in w["data"]["rows"] if r.get("B_pred_MeV") is not None}
ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
bame = {}
for e in ame["entries"]:
    Z, A = int(e["Z"]), int(e["A"])
    if e.get("binding_energy_total_keV") is not None: bame[(A, Z)] = rat(e["binding_energy_total_keV"]) / 1000
g = lambda r, k: rat(r[k]) if r.get(k) is not None else F(0)
chains = {}
for (A, Z), r in rows.items():
    chains.setdefault(A, {})[Z] = (F(A - 2 * Z, 2), rat(r["B_pred_MeV"]) + g(r, "E_C_corpus_MeV") - g(r, "B_shell_MeV"))
per = {}
for A, ch in chains.items():
    mm = isospin_part(ch)
    if mm is None: continue
    m1, m2 = mm; per[A] = (m1, m2, proj(m1, m2, [t for t, _ in ch.values()]), len(ch))
def dR3(A, Z):
    if A not in per: return F(0)
    m1, m2, k, _ = per[A]; tz = F(A - 2 * Z, 2); return -(m1 * abs(tz) + m2 * tz * tz) + k * (tz * tz + abs(tz))
def Bm(A, Z): return rat(rows[(A, Z)]["B_pred_MeV"])
ak = sorted((A, Z) for (A, Z) in rows if A >= 20 and (A, Z) in bame and (A - 4, Z - 2) in rows and (A - 4, Z - 2) in bame and (4, 2) in bame
            and bame[(A - 4, Z - 2)] + bame[(4, 2)] - bame[(A, Z)] > 1)
T = []
MAG = (28, 50, 82, 126)
def near(A, Z):
    N = A - Z; return any(abs(x - m) <= 2 for m in MAG for x in (N, Z))
for (A, Z) in ak:
    qe = bame[(A - 4, Z - 2)] + bame[(4, 2)] - bame[(A, Z)]
    s0 = (Bm(A - 4, Z - 2) + bame[(4, 2)] - Bm(A, Z)) - qe
    d = dR3(A - 4, Z - 2) - dR3(A, Z)
    e0 = abs(s0) / qe; e3 = abs(s0 + d) / qe
    nm = near(A, Z) or near(A - 4, Z - 2)
    small = (per.get(A, (0, 0, 0, 0))[3] < 6) or (per.get(A - 4, (0, 0, 0, 0))[3] < 6)
    T.append(dict(A=A, Z=Z, s0=s0, d=d, e0=e0, e3=e3, w=e3 - e0, qe=qe, near=nm, small=small))
# Preregistration 2026-12-25 (FCC site-sum Coulomb rerun): structural reproduction checks R1, R2.
sys.path[:0] = [os.path.join(ROOT, "computations"), os.path.join(ROOT, "computations", "substrate")]
from coulomb_energy import coulomb_energy_mev
used = sorted({k for (A, Z) in ak for k in ((A, Z), (A - 4, Z - 2)) if k[0] >= 5})
r1_bad = [k for k in used if rows[k].get("E_C_corpus_MeV") is None or dec(F(str(coulomb_energy_mev(k[1], k[0]))), 6) != dec(rat(rows[k]["E_C_corpus_MeV"]), 6)]
R1 = not r1_bad; R2 = len(ak) == 1477
n = len(T); med0 = median([t["e0"] for t in T]); med3 = median([t["e3"] for t in T])
repro = (dec(med0, 3) == "1.020") and (dec(med3, 4) == "1.2515")  # amended: the preregistered "1.252" was a rounding slip, see Amendment 1
pos = sorted([t["w"] for t in T if t["w"] > 0], reverse=True); tot = sum(pos)
byw = sorted(T, key=lambda t: t["w"], reverse=True); q = n // 4
top = byw[:q]; top_pos = sum(t["w"] for t in top if t["w"] > 0)
A1 = top_pos / tot
def mband(lo, hi): return median([abs(t["d"]) for t in T if lo <= t["A"] < hi])
m1_, m2_ = mband(20, 150), mband(150, 400)
rho_dA = rho([t["d"] for t in T], [F(t["A"]) for t in T])
sgn0 = F(sum(1 for t in T if t["s0"] > 0), n); sgnd = F(sum(1 for t in T if t["d"] > 0), n)
worse = [t for t in T if t["w"] > 0]
base_near = F(sum(1 for t in T if t["near"]), n); wor_near = F(sum(1 for t in worse if t["near"]), len(worse))
base_small = F(sum(1 for t in T if t["small"]), n); share_small_w = sum(t["w"] for t in worse if t["small"]) / tot
bands = {}
for lo, hi in [(20, 100), (100, 150), (150, 200), (200, 250), (250, 400)]:
    sel = [t for t in T if lo <= t["A"] < hi]
    if sel: bands[f"{lo}-{hi-1}"] = dict(n=len(sel), median_s0=dec(median([t["s0"] for t in sel]), 4), median_d=dec(median([t["d"] for t in sel]), 4),
                                         share_worsened=dec(F(sum(1 for t in sel if t["w"] > 0), len(sel)), 4), sum_w=dec(sum(t["w"] for t in sel), 3))
topl = [dict(A=t["A"], Z=t["Z"], N=t["A"] - t["Z"], s0_MeV=dec(t["s0"], 3), d_MeV=dec(t["d"], 3), w=dec(t["w"], 3)) for t in byw[:15]]
out = dict(n=n, baseline_median=dec(med0, 5), R3_median=dec(med3, 5), reproduction_holds=repro,
           A1_top25pct_share_of_worsening=dec(A1, 4), A1_holds=A1 > F(3, 5),
           A2_median_abs_d_20_149=dec(m1_, 4), A2_median_abs_d_150_399=dec(m2_, 4), A2_holds=m2_ > m1_,
           A3_spearman_d_vs_A=str(rho_dA)[:8], 
           A4_share_s0_positive=dec(sgn0, 4), A4_share_d_positive=dec(sgnd, 4), A4_systematic=(sgn0 > F(3, 5) and sgnd > F(3, 5)) or ((1 - sgn0) > F(3, 5) and (1 - sgnd) > F(3, 5)),
           A5_base_near_magic=dec(base_near, 4), A5_worsened_near_magic=dec(wor_near, 4), A5_enrichment=dec(wor_near / base_near, 3), A5_holds=wor_near / base_near > F(13, 10),
           A6_small_chain_base_share=dec(base_small, 4), A6_small_chain_share_of_worsening=dec(share_small_w, 4),
           A6_factor=dec(share_small_w / base_small, 3) if base_small else None, A6_holds=bool(base_small) and share_small_w / base_small > F(3, 2),
           bands=bands, top15_worsened=topl)
out["A3_holds"] = abs(rho_dA) > 0.3
out["A3_spearman_d_vs_A"] = f"{float(rho_dA):.4f}" if False else str(rho_dA)[:8]
out["fcc_rerun_R1_table_on_production_coulomb"] = R1
out["fcc_rerun_R1_rows_checked"] = len(used)
out["fcc_rerun_R1_mismatches"] = [list(k) for k in r1_bad[:20]]
out["fcc_rerun_R2_n_equals_1477"] = R2
out["mass_table_provenance"] = {k: w.get(k) for k in ("scriptHash", "commitSha", "computedAt")}
out["corpus_object_explains_sign_falsified"] = not (out["A3_holds"] or out["A4_systematic"] or out["A5_holds"])
print(json.dumps(out, indent=1))
from qou_substrate.witness import atomic_write_json, q0_stamped
# 2026-12-25: the old witness (old ball Coulomb) is kept; this run writes the FCC site-sum rerun witness.
atomic_write_json(os.path.join(HERE, "alpha-q-casimir-drivers-fcc.witness.json"),
    dict(q0_stamped(dict(description="Diagnostic: nuclides driving the alpha-Q rise under R3, rerun on the FCC site-sum production Coulomb (PREREGISTRATION.md, Preregistration 2026-12-25); exact rationals; nothing wired.",
                         preregistration="computations/probes/alpha_q_casimir_drivers/PREREGISTRATION.md (Preregistration 2026-12-25, FCC site-sum Coulomb rerun)",
                         allPassed=bool(R1 and R2), checks=dict(R1_table_on_production_coulomb=bool(R1), R2_n_equals_1477=bool(R2), old_numeric_reproduction_2026_12_12=bool(repro)), data=out), "proton"),
         q0AnchorReason="takes q_0-derived B_pred_MeV from mass-table-comprehensive.witness.json, computed at the proton pin q_at(95); reads no q_0 of its own"))
