"""Which nuclides drive the alpha-Q rise under the R3 Casimir replacement. Preregistration beside this file.
Exact Fractions only. Isospin functions copied verbatim from PR 13722 (su4_casimir_cusp_replacement_probe.py). Nothing wired; zero fit."""
import json, os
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
# --- Amendment 3: overlap with the DeltaN=2 per-nuclide minimum (X fixed in the preregistration, commit 7a3b89c) ---
import subprocess
# The stage-3prime witness was retired to fsh-guts on 2026-12-19 (owner card, PR 13543);
# it is read from the Recycle Bin branch (git fetch origin cat/cat-harness/fsh-guts).
dn = json.loads(subprocess.check_output(["git", "show", "origin/cat/cat-harness/fsh-guts:fsh-guts/retired-probes/dn2m-deformed-oscillator/dn2m-stage3prime-full-range-certified.witness.json"], cwd=os.path.join(HERE, "..", "..", "..")))["data"]["per_nuclide_minimum"]
def fr(s): return F(str(s))
X = {(int(r["A"]), int(r["Z"])): abs(fr(r["de_p_star_hw"]) - fr(r["de_p_sph_hw"])) + abs(fr(r["de_n_star_hw"]) - fr(r["de_n_sph_hw"])) for r in dn}
xs = sorted(v for (A, Z), v in X.items() if A >= 150)
thr = xs[(3 * len(xs)) // 4]   # top quartile: X >= xs[floor(3n/4)]
mixed = lambda k: k in X and X[k] >= thr
pop = [t for t in T if t["A"] >= 150 and (t["A"], t["Z"]) in X and (t["A"] - 4, t["Z"] - 2) in X]
for t in pop: t["mix"] = mixed((t["A"], t["Z"])) or mixed((t["A"] - 4, t["Z"] - 2))
tot = sum(t["w"] for t in pop if t["w"] > 0)
mixed_w = sum(t["w"] for t in pop if t["w"] > 0 and t["mix"])
share_w = mixed_w / tot; share_n = F(sum(1 for t in pop if t["mix"]), len(pop))
O1f = share_w / share_n
top15 = sorted(pop, key=lambda t: t["w"], reverse=True)[:15]
O2n = sum(1 for t in top15 if t["mix"])
rho_x = rho([X[(t["A"], t["Z"])] for t in pop], [t["w"] for t in pop])
out = dict(n_nuclides_X=len(X), n_A_ge_150=len(xs), X_threshold=dec(thr, 6), n_population=len(pop), n_mixed=sum(1 for t in pop if t["mix"]),
           share_of_worsening_mixed=dec(share_w, 4), share_of_transitions_mixed=dec(share_n, 4), O1_factor=dec(O1f, 3), O1_holds=O1f > F(3, 2),
           O2_mixed_in_top15=O2n, O2_holds=O2n >= 10, O3_spearman_X_parent_vs_w=str(rho_x)[:8], O3_holds=abs(rho_x) > 0.3)
out["verdict"] = "overlap confirmed" if (out["O1_holds"] and out["O2_holds"]) else ("no overlap" if (not out["O1_holds"] and not out["O3_holds"]) else "mixed: neither rule fires")
print(json.dumps(out, indent=1))
from qou_substrate.witness import atomic_write_json, q0_stamped
atomic_write_json(os.path.join(HERE, "alpha-q-dn2m-overlap.witness.json"),
    dict(q0_stamped(dict(description="Overlap of the alpha-Q worsening under R3 with the DeltaN=2 deformation-plus-mixing shell-correction change; exact rationals; nothing wired.", allPassed=True, checks=dict(n=len(pop) > 0), data=out), "proton"),
         q0AnchorReason="takes q_0-derived B_pred_MeV from mass-table-comprehensive.witness.json, computed at the proton pin q_at(95); reads no q_0 of its own"))
