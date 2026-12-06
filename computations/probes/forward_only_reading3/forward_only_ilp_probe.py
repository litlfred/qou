from qou_substrate.witness import q0_stamped
import sys, json, itertools, warnings
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
warnings.filterwarnings("ignore")
H = Path(__file__).resolve().parent
C = H.parents[1] / "qbeta"
[sys.path.insert(0, str(p)) for p in (C, C.parent, C.parent / "substrate", C.parent.parent / "tools" / "qou-substrate" / "python")]
import qbeta_ecat_block_cost_vector_probe as B
mp = B.mp
set_compute_dps(60)
q, h, ZD = B.Q0, B.H0, B.ZD
y = B.y_lambda()
TOL = mp.mpf(10) ** -30
s1 = mp.matrix([[q, 0], [0, -1/q]])
s2 = mp.matrix([[-1/(q*(q**2+1)), 1], [(q**2-q+1)*(q**2+q+1)/(q**2+1)**2, q**3/(q**2+1)]])
I2 = mp.eye(2)
def rep(letters):
    """returns (chi_3, chi_21, chi_111) of the product of dressed letters"""
    a, b, M = mp.mpf(1), mp.mpf(1), mp.eye(2)
    for g, d in letters:
        a *= (q + d * h); b *= (-1/q + d * h)
        M = M * ((s1 if g == 0 else s2) + d * h * I2)
    return a, M[0, 0] + M[1, 1], b
def trM(letters):
    a, m, b = rep(letters)
    return y[(3,)] * a + y[(2, 1)] * m + y[(1, 1, 1)] * b
# control
tests = [[(0, mp.mpf(0)), (1, mp.mpf(-1))], [(0, mp.mpf(0))] * 3, [(0, mp.mpf(0)), (1, mp.mpf(0)), (0, mp.mpf(-1))],
         [(1, mp.mpf(-1)), (0, mp.mpf(-1))], [(0, mp.mpf(0)), (1, mp.mpf(0)), (0, mp.mpf(0)), (1, mp.mpf(-1))], [(0, mp.mpf(-1))] * 2]
err = max(abs(trM(w) - B._order.tr_at(B._order.word_nf(list(w)), ZD)) for w in tests)
print("control max err vs native-free tr_at:", mp.nstr(err, 3))
assert err < TOL, "control failed; stop"
def sep(i, j, L): d = abs(j - i); return min(d, L - d)
def E(w):
    L = len(w)
    return mp.fsum(trM([w[i], w[j]]) / mp.mpf(sep(i, j, L)) ** 2 for i in range(L) for j in range(i + 1, L))
def feas(w):
    a, m, b = rep(w)
    return a >= -TOL and m >= -TOL      # y_(3), y_(2,1) > 0 ; y_(1,1,1) = 0
S0, S1, S0i, S1i = (0, mp.mpf(0)), (1, mp.mpf(0)), (0, mp.mpf(-1)), (1, mp.mpf(-1))
names = {id(S0): "s0", id(S1): "s1", id(S0i): "s0i", id(S1i): "s1i"}
res = {"control_err": mp.nstr(err, 3), "y": {str(k): mp.nstr(v, 12) for k, v in y.items()}}
for L in (2, 3, 4):
    row = {}
    for tag, alpha in (("A+", [S0, S1]), ("A+-", [S0, S1, S0i, S1i])):
        feasible = []
        for w in itertools.product(alpha, repeat=L):
            if feas(list(w)): feasible.append(w)
        total = len(alpha) ** L
        if feasible:
            costs = [(E(list(w)), w) for w in feasible]
            mn = min(c for c, _ in costs)
            ties = [w for c, w in costs if abs(c - mn) < TOL]
            row[tag] = {"words": total, "feasible": len(feasible), "min_E": mp.nstr(mn, 15), "n_ties": len(ties),
                        "tie_has_backward": any(l in (S0i, S1i) for w in ties for l in w),
                        "example": ["".join(names[id(l)] for l in w) for w in ties[:2]]}
        else:
            row[tag] = {"words": total, "feasible": 0}
    res[f"L{L}"] = row
    print(L, json.dumps(row))
sup = all("min_E" in res[f"L{L}"]["A+"] and abs(mp.mpf(res[f"L{L}"]["A+-"]["min_E"]) - mp.mpf(res[f"L{L}"]["A+"]["min_E"])) < 1e-12 for L in (2, 3, 4))
ref = any(("min_E" not in res[f"L{L}"]["A+"]) or mp.mpf(res[f"L{L}"]["A+-"]["min_E"]) < mp.mpf(res[f"L{L}"]["A+"]["min_E"]) - 1e-12 for L in (2, 3, 4))
res["outcome"] = "REFUTED" if ref else ("SUPPORTED" if sup else "not decided by the cost")
print(res["outcome"]); (H / "forward-only-ilp.witness.json").write_text(json.dumps(q0_stamped(res, "proton"), indent=1, default=str))
