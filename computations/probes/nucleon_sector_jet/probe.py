import json
from mpmath import mp, mpf, nstr
mp.dps = 50
W = json.load(open("computations/mtower-colour-fidelity.witness.json"))["data"]["pieces"]
Mp = [mpf(s) for s in W["p"]["M_by_K"]]; Mn = [mpf(s) for s in W["n"]["M_by_K"]]
q = mpf("1.1099785827513808075916690956107688798744991218736"); x = (1 - 1/q)**2
inc = lambda M: [M[0]] + [M[i] - M[i-1] for i in range(1, len(M))]
ip, in_ = inc(Mp), inc(Mn); eps = [a - b for a, b in zip(in_, ip)]
T_w = 1/(1 - x); out = {"K": len(eps), "eps": [nstr(e, 12) for e in eps[:8]]}
for name, idx in (("k=n+1 (Reading J)", lambda n: n), ("k=n+2 (shift backup)", lambda n: n+1), ("k=2n+1 (doubled backup)", lambda n: min(2*n, len(eps)-1))):
    base = eps[idx(0)]
    w = [eps[min(idx(n), len(eps)-1)] / base for n in range(len(eps))]
    T = sum(w[n] * x**n for n in range(len(eps)))
    out[name] = {"w1": nstr(w[1], 8), "w2": nstr(w[2], 8), "T": nstr(T, 12), "T/T_wired": nstr(T/T_w, 10)}
    print(name, out[name])
out["T_wired"] = nstr(T_w, 12)
json.dump(out, open("computations/probes/nucleon_sector_jet/result.json", "w"), indent=1)
print(out["eps"])
