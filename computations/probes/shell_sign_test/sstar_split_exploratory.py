import sys
sys.argv.append("--extended")
sys.path.insert(0, "computations/probes/shell_sign_test")
import shell_sign_test_probe as T
from collections import defaultdict
from mpmath import mp
rows = T.load()
acc = defaultdict(list)
for r in rows: acc[r["A"]].append(float(r["Bp"]) / r["A"])
T.K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
dB = T.H.shell_dB_C(rows, 1.2, T.F.LAM / 2, float(-(T.P.Q0 - 1)))
def sstar(idx):
    X = [T.basis(rows[i]) + [dB[i]] for i in idx]
    return T.P.lstsq(X, [rows[i]["Ba"] - rows[i]["B0"] for i in idx])[-1]
allI = range(len(rows))
M = [i for i in allI if min(T.d(rows[i]["Z"]), T.d(rows[i]["N"])) <= 2]
O = [i for i in allI if T.d(rows[i]["Z"]) >= 3 and T.d(rows[i]["N"]) >= 3]
H = [i for i in allI if rows[i]["A"] > 40]
L = [i for i in allI if rows[i]["A"] <= 40]
for n, I in (("all", allI), ("M", M), ("O", O), ("A>40", H), ("A<=40", L)):
    print(n, len(I), mp.nstr(sstar(list(I)), 5))
