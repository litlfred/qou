"""Is R=(B_AME+Cc)/(B_prod+Cc) a function of A^(-1/3)? (beta-thread question, diagnostic, scope a). mpmath only; reads binding_error_budget/rows_cache.json."""
import json, mpmath as mp
mp.mp.dps = 30
d = json.load(open('computations/probes/binding_error_budget/rows_cache.json'))
X, Y, A_ = [], [], []
for r in d['rows']:
    A = r['Z'] + r['N']
    if A < 16: continue
    Cc, B, Ba = mp.mpf(r['Cc']), mp.mpf(r['Bwit']), mp.mpf(r['Bame'])
    X.append(mp.mpf(A) ** (-mp.mpf(1) / 3)); Y.append((Ba + Cc) / (B + Cc)); A_.append(A)
n = len(X); xm = mp.fsum(X) / n; ym = mp.fsum(Y) / n
sxx = mp.fsum((x - xm) ** 2 for x in X); sxy = mp.fsum((x - xm) * (y - ym) for x, y in zip(X, Y)); syy = mp.fsum((y - ym) ** 2 for y in Y)
b = sxy / sxx; a = ym - b * xm
print("n", n, "R =", mp.nstr(a, 5), "+", mp.nstr(b, 5), "A^-1/3; R^2", mp.nstr(sxy ** 2 / (sxx * syy), 4))
for lo, hi, Rm in ((16, 40, "1.09305"), (41, 90, "1.08027"), (91, 150, "1.05083"), (151, 250, "1.02644")):
    s = sorted(A for A in A_ if lo <= A <= hi); Am = s[len(s) // 2]; x = mp.mpf(Am) ** (-mp.mpf(1) / 3)
    print(lo, hi, "medA", Am, "x", mp.nstr(x, 4), "R_band", Rm, "fit", mp.nstr(a + b * x, 5))
