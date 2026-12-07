import sys, json, itertools, warnings
from pathlib import Path
warnings.filterwarnings("ignore")
H = Path(__file__).resolve().parent
C = H.parents[1] / "qbeta"
KAPPA_S = sys.argv[1] if len(sys.argv) > 1 else "0"
WT = Path(sys.argv[2]) if len(sys.argv) > 2 else None
[sys.path.insert(0, str(p)) for p in (C, C.parent, C.parent / "substrate", C.parent.parent / "tools" / "qou-substrate" / "python")]
import qbeta_ecat_block_cost_vector_probe as B
mp = B.mp
mp.mp.dps = 60
KAPPA = mp.mpf(KAPPA_S)
q, h, ZD = B.Q0, B.H0, B.ZD
TOL = mp.mpf(10) ** -30
delta = q + 1/q
def qint(m): return (q**m - q**(-m)) / (q - 1/q)

def syt(shape):
    n = sum(shape); out = []
    def rec(rows, word):
        if len(word) == n: out.append(tuple(word)); return
        for r in range(len(shape)):
            if rows[r] < shape[r] and (r == 0 or rows[r-1] > rows[r]):
                rows[r] += 1; word.append(r); rec(rows, word); word.pop(); rows[r] -= 1
    rec([0]*len(shape), []); return out
def contents(T):
    cnt = [0]*(max(T)+1); c = []
    for r in T: c.append(cnt[r] - r); cnt[r] += 1
    return c
def irrep(shape):
    n = sum(shape); tabs = syt(shape); idx = {T: i for i, T in enumerate(tabs)}; d = len(tabs)
    gens = []
    for g in range(n-1):
        M = mp.zeros(d, d)
        for T in tabs:
            c = contents(T); r = c[g+1] - c[g]; i = idx[T]
            if abs(r) == 1:
                M[i, i] = q if r == 1 else -1/q
            else:
                Tl = list(T); Tl[g], Tl[g+1] = Tl[g+1], Tl[g]; Tp = tuple(Tl); j = idx[Tp]
                a = h / (1 - q**(-2*r)); M[i, i] = a
                if i < j:
                    ap = h - a; x = mp.sqrt(1 + a*ap); M[i, j] = x; M[j, i] = x
        gens.append(M)
    return gens
def check_irreps(n, irs):
    err = mp.mpf(0)
    for gens in irs.values():
        d = gens[0].rows; I = mp.eye(d)
        for g in gens:
            err = max(err, mp.mnorm((g - q*I)*(g + I/q), 1))
        for a in range(len(gens)-1):
            A, Bm = gens[a], gens[a+1]
            err = max(err, mp.mnorm(A*Bm*A - Bm*A*Bm, 1))
        for a in range(len(gens)):
            for b in range(a+2, len(gens)):
                err = max(err, mp.mnorm(gens[a]*gens[b] - gens[b]*gens[a], 1))
    return err
def shapes(n): return [(n-k, k) for k in range(0, n//2+1)]

def setup(n):
    irs = {s: irrep(s) for s in shapes(n)}
    y = {s: qint(n - 2*s[1] + 1) / delta**n for s in irs}
    return irs, y
def dressed(irs, g, d):
    return {s: irs[s][g] + d*h*mp.eye(irs[s][g].rows) for s in irs}
def prod(irs, letters):
    out = {s: mp.eye(irs[s][0].rows) for s in irs}
    for g, d in letters:
        L = dressed(irs, g, d)
        for s in irs: out[s] = out[s] * L[s]
    return out
def tr(irs, y, mats): return mp.fsum(y[s] * sum(mats[s][i, i] for i in range(mats[s].rows)) for s in irs)

def run(n):
    irs, y = setup(n)
    e = check_irreps(n, irs)
    one = prod(irs, [])
    c1 = abs(tr(irs, y, one) - 1)
    # trace property and Markov property
    w1 = [(0, mp.mpf(0)), (1, mp.mpf(-1))]; w2 = [(n-2, mp.mpf(0)), (0, mp.mpf(-1))]
    cyc = abs(tr(irs, y, prod(irs, w1 + w2)) - tr(irs, y, prod(irs, w2 + w1)))
    # Markov: tr(sigma_{n-1} x) = z tr(x) for x in H_{n-1} (gens 0..n-3)
    x = [(0, mp.mpf(0)), (n-3, mp.mpf(0))] if n > 3 else [(0, mp.mpf(0))]
    mk = abs(tr(irs, y, prod(irs, x + [(n-2, mp.mpf(0))])) - ZD * tr(irs, y, prod(irs, x)))
    ctrl = {"irrep_relations": mp.nstr(e, 3), "tr1": mp.nstr(c1, 3), "cyclic": mp.nstr(cyc, 3), "markov_z_D": mp.nstr(mk, 3)}
    print(n, ctrl)
    assert max(e, c1, cyc, mk) < TOL, "control failed; stop"
    letters = {"+": [(g, mp.mpf(0)) for g in range(n-1)], "-": [(g, mp.mpf(-1)) for g in range(n-1)]}
    allL = letters["+"] + letters["-"]
    # cache letter matrices and pair traces
    LM = {l: dressed(irs, *l) for l in allL}
    pair = {}
    for a in allL:
        for b in allL:
            pair[(a, b)] = tr(irs, y, {s: LM[a][s] * LM[b][s] for s in irs})
    def feas(w):
        P = {s: mp.eye(irs[s][0].rows) for s in irs}
        for l in w:
            for s in irs: P[s] = P[s] * LM[l][s]
        return all(sum(P[s][i, i] for i in range(P[s].rows)) >= -TOL for s in irs)
    def sep(i, j, L): dd = abs(j - i); return min(dd, L - dd)
    def E(w):
        L = len(w); return mp.fsum(pair[(w[i], w[j])] / mp.mpf(sep(i, j, L))**2 for i in range(L) for j in range(i+1, L)) + mp.mpf(KAPPA) * mp.fsum(mp.mpf(1) / mp.mpf(sep(i, j, L))**2 for i in range(L) for j in range(i+1, L) if abs(w[i][0] - w[j][0]) == 1)
    def bar(w): return tuple((g, mp.mpf(-1) - d) for g, d in w)
    res = {"control": ctrl}
    for L in (2, 3, 4):
        row = {}
        for tag, alpha in (("A+", letters["+"]), ("A-", letters["-"]), ("A+-", allL)):
            fe = [w for w in itertools.product(alpha, repeat=L) if feas(w)]
            if not fe: row[tag] = {"feasible": 0}; continue
            cs = [(E(w), w) for w in fe]; mn = min(c for c, _ in cs)
            ties = [w for c, w in cs if abs(c - mn) < TOL]
            es = [(( E(w) + E(bar(w))) / 2, w) for w in fe]; mns = min(c for c, _ in es)
            row[tag] = {"words": len(alpha)**L, "feasible": len(fe), "min_E": mp.nstr(mn, 15),
                        "backward_in_ties": any(d != 0 for w in ties for _, d in w), "min_Esym": mp.nstr(mns, 15)}
        res[f"L{L}"] = row; print(n, L, json.dumps(row))
    return res
out = {}
for n in (3, 4, 5):
    out[f"H{n}"] = run(n)
bad_A = []; bad_S1 = []; bad_S2 = []
for n in (4, 5):
    for L in (2, 3, 4):
        r = out[f"H{n}"][f"L{L}"]
        if "min_E" not in r["A+"]: bad_A.append((n, L, "A+ infeasible")); continue
        if mp.mpf(r["A+-"]["min_E"]) < mp.mpf(r["A+"]["min_E"]) - mp.mpf(10)**-12 or r["A+-"]["backward_in_ties"]: bad_A.append((n, L))
for n in (3, 4, 5):
    for L in (2, 3, 4):
        r = out[f"H{n}"][f"L{L}"]
        if not ("min_E" in r["A-"] and "min_E" in r["A+"] and mp.mpf(r["A-"]["min_E"]) < mp.mpf(r["A+"]["min_E"])): bad_S1.append((n, L))
        if "min_E" in r["A+"] and mp.mpf(r["A+-"]["min_Esym"]) < mp.mpf(r["A+"]["min_Esym"]) - mp.mpf(10)**-12: bad_S2.append((n, L))
out["T-A"] = "REFUTED" if bad_A else "SUPPORTED"
out["T-A_refuting_cases"] = [str(b) for b in bad_A]
out["T-S1_A-_lower_than_A+_everywhere"] = not bad_S1
out["T-S1_exceptions"] = [str(b) for b in bad_S1]
out["T-S2_backward_survives_symmetrisation"] = bool(bad_S2)
out["T-S2_cases"] = [str(b) for b in bad_S2]
print({k: v for k, v in out.items() if k.startswith("T-")})
from qou_substrate.witness import q0_stamped
json.dump(q0_stamped(out, "proton"), open(H / ("contact-kappa-%s.witness.json" % KAPPA_S), "w"), indent=1)
