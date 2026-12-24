import json, sys
from mpmath import mp, mpf, findroot, nstr
mp.dps = 50
q0 = mpf("1.1099785827513808"); q = 1/q0
def poch(a, n):
    r = mpf(1)
    for i in range(n): r *= 1 - a*q**i
    return r
def F(t, nu, N=400):  # 1phi1(0;q^(nu+1);q,q t), t = x^2
    b = q**(nu+1); s = mpf(0); term = mpf(1); z = q*t
    for n in range(N):
        s += term
        term *= -q**n * z / ((1-q**(n+1))*(1-b*q**n))
    return s
def zeros(nu, K=8):
    out = []; t = mpf("0.05"); prev = F(t, nu)
    step = mpf("1.02")
    while len(out) < K:
        t2 = t*step; cur = F(t2, nu)
        if prev*cur < 0: out.append(findroot(lambda u: F(u, nu), (t, t2), solver="anderson"))
        t, prev = t2, cur
    return out
res = {}
for nu in (mpf(0), mpf(1)/2, mpf(1)):
    z = zeros(nu); r = [z[i+1]/z[i] for i in range(len(z)-1)]
    res[f"nu={nu}"] = {"ratios": [nstr(x, 8) for x in r],
        "dev_from_q0_pct": [nstr(100*(x/q0-1), 4) for x in r], "t2_over_t1": nstr(r[0], 10)}
res["q0"] = nstr(q0, 12); res["q0^2,q0^3,q0^4"] = [nstr(q0**k, 8) for k in (2,3,4)]
print(json.dumps(res, indent=1))
json.dump(res, open("hahn-exton.witness.json", "w"), indent=1)
