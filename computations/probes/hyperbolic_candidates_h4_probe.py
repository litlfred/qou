"""Preregistered: docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md sections 19-20."""
from qou_substrate.constants import Q_MP  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
import warnings; warnings.filterwarnings("ignore")
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sys, json, re, itertools, statistics, subprocess
sys.path.insert(0, "computations/probes")
import numpy as np, snappy, spherogram
import knot_floer_homology as kfh
from h4_seminormal import rep
from mpmath import mp, mpf
set_compute_dps(40)
q = Q_MP; qf = float(q)
R = {s: [np.array(m, dtype=float) for m in rep(s, q)] for s in [(3,1),(2,2),(2,1)]}
def blk(s):  # generator + inverse tables
    g = R[s]; return {**{i+1: g[i] for i in range(len(g))}, **{-(i+1): np.linalg.inv(g[i]) for i in range(len(g))}}
B31, B22, B21 = blk((3,1)), blk((2,2)), blk((2,1))
def chi(B, w):
    d = next(iter(B.values())).shape[0]; M = np.eye(d)
    for g in w: M = M @ B[g]
    return float(np.trace(M))
# calibration
rng = np.random.default_rng(0); worst = 0
for _ in range(200):
    w = [int(rng.choice([1,-1,2,-2])) for _ in range(rng.integers(3, 10))]
    worst = max(worst, abs(chi(B31, w) - (chi(B21, w) + (qf**sum(np.sign(g) for g in w)))), abs(chi(B22, w) - chi(B21, w)))
# (3) block has dim 1 with sigma->q ; (2,2) restriction to B3 is the (2,1) rep
print("restriction calibration max error", worst)
assert worst < 1e-8
s1 = np.array(R[(2,1)][0]); 
def tr3(w): return chi(B21, w)
cal = {m: tr3([1, -2]*m) for m in range(1, 7)}
cal_pass = sorted(m for m, t in cal.items() if t >= 0); print("H3 calibration", cal_pass); assert cal_pass == [3, 6]

corp = subprocess.run("grep -rhoE '(^|[^0-9A-Za-z_])[0-9]{1,2}_\\{?[0-9]{1,3}\\}?' folio/quantum-observable-universe --include=*.md --include=*.ts", shell=True, capture_output=True, text=True).stdout
seen = set(re.sub(r"[^0-9_]", "", m) for m in corp.split())
seen_k = set(subprocess.run("grep -rhoE 'K[0-9]+[an][0-9]+' folio/quantum-observable-universe --include=*.md --include=*.ts", shell=True, capture_output=True, text=True).stdout.split())

def comps(w, n):
    p = list(range(n))
    for g in w:
        i = abs(g)-1; p[i], p[i+1] = p[i+1], p[i]
    seen_, c = set(), 0
    for s in range(n):
        if s not in seen_:
            c += 1; x = s
            while x not in seen_: seen_.add(x); x = p[x]
    return c
def reading3_3(w): return chi(B21, w) >= -1e-9
def reading3_4(w): return chi(B31, w) >= -1e-9 and chi(B22, w) >= -1e-9

cands = []   # (family, word)
# Family A
delta2 = [1, 2]*3
ex = [e for e in (-3,-2,-1,1,2,3)]
for k in (1, 2):
    for es in itertools.product(ex, repeat=2*k):
        w0 = []
        for i in range(k):
            w0 += [(1 if es[2*i] > 0 else -1)]*abs(es[2*i]) + [(2 if es[2*i+1] > 0 else -2)]*abs(es[2*i+1])
        for m in range(-2, 3):
            w = w0 + (([1,2]*3) if m > 0 else ([-2,-1]*3))*(2*abs(m)//1 // 1 if False else abs(m)) if m != 0 else w0
            cands.append(("A", tuple(w)))
nA = len(cands); print("family A words", nA)
# Family B (amended: writhe +-1, see doc 21)
LEN = int(sys.argv[1]) if len(sys.argv) > 1 else 9
def gen8():
    def rec(w):
        if len(w) == LEN:
            yield tuple(w); return
        for g in (1,-1,2,-2,3,-3):
            if w and w[-1] == -g: continue
            w.append(g); yield from rec(w); w.pop()
    yield from rec([])
nB = 0
for w in gen8():
    if abs(sum(1 if g > 0 else -1 for g in w)) != 1 or len({abs(g) for g in w}) < 3: continue
    if comps(w, 4) != 1: continue
    cands.append(("B", w)); nB += 1
print("family B words (length LEN, 3 generators, writhe +-1, knot)", nB)

stats = {"A": [0, 0, 0], "B": [0, 0, 0]}  # total, writhe0&knot, reading3
survivors = []
for fam, w in cands:
    n = 3 if fam == "A" else 4
    wr = sum(1 if g > 0 else -1 for g in w)
    if fam == "A":
        stats["A"][0] += 1
        if wr != 0 or comps(w, 3) != 1: continue
        stats["A"][1] += 1
        if not reading3_3(w): continue
    else:
        stats["B"][0] += 1; stats["B"][1] += 1
        if not reading3_4(w): continue
    stats[fam][2] += 1; survivors.append((fam, w))
print("stats [total, neutral knot, reading3 pass]", stats)

def classify(w):
    L = spherogram.Link(braid_closure=list(w)); L.simplify("global")
    if len(L.crossings) == 0: return None
    M = L.exterior(); vols = []
    for _ in range(25):
        N = L.exterior(); N.randomize()
        if N.solution_type() != "all tetrahedra positively oriented": return "nonhyp"
        vols.append(float(N.volume()))
    try: ids = [str(x).split("(")[0] for x in M.identify()]
    except Exception: ids = []
    hfk = kfh.pd_to_hfk(L.PD_code())
    return {"volume": statistics.mean(vols), "ids": ids, "genus": hfk["seifert_genus"], "fibered": bool(hfk["fibered"]), "crossings": len(L.crossings)}
found = {}; nonhyp = 0; trivial = 0
for fam, w in survivors:
    try: c = classify(w)
    except Exception: continue
    if c is None: trivial += 1; continue
    if c == "nonhyp": nonhyp += 1; continue
    key = round(c["volume"], 5)
    if key in found: found[key]["words"].append([fam, list(w)]); continue
    c["words"] = [[fam, list(w)]]; found[key] = c
res = []
for key, r in sorted(found.items()):
    rol = [n for n in r["ids"] if re.match(r"^\d+_\d+$", n)]; kin = [n for n in r["ids"] if re.match(r"^K\d+[an]\d+$", n)]
    r["name"] = (rol or kin or r["ids"] or ["unnamed"])[0]
    r["seen"] = any(re.sub(r"[^0-9_]", "", n) in seen for n in rol) or any(n in seen_k for n in kin)
    r["families"] = sorted({f for f, _ in r["words"]}); r["n_words"] = len(r["words"]); r["words"] = r["words"][:3]
    res.append(r)
out = {"calibration_restriction_error": worst, "h3_cal_pass": cal_pass, "stats": stats, "trivial": trivial, "nonhyperbolic_survivors": nonhyp, "knots": res}
json.dump(out, open("computations/probes/hyperbolic-candidates-h4.json", "w"), indent=1, default=_mpf_strict_json_default)
print("survivor closures: trivial", trivial, "nonhyperbolic", nonhyp, "hyperbolic distinct", len(res))
for r in res:
    print(f'{r["name"]:10s} vol={r["volume"]:.5f} g={r["genus"]} cr={r["crossings"]} seen={r["seen"]} fam={r["families"]} n={r["n_words"]}')
