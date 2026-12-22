"""Lattice-site volume, two-knot bond weight, zero-pressure condition (issue 13793). Prereg: docs/audits/diatomic/2026-12-13-lattice-bond-no-go-preregistration.md."""
import itertools, json
from fractions import Fraction as F
def Z2(V, adj, mu):
    s = F(0)
    for i, j in itertools.combinations(range(V), 2):
        s += mu if adj(i, j) else 1
    return s  # unordered distinct sites (hard core)
def W_exact(V, adj, mu):  # Z = V^2 W / 2 up to the hard-core diagonal: Z2 = (V^2 W - V)/2 with W = 1 + (mu-1) z/V
    return (2*Z2(V, adj, mu) + V)/F(V*V)
res = {}; ok1 = True
for V in (5, 8, 12):
    for nm, adj, z in (("cycle", lambda i, j, V=V: (j-i) % V in (1, V-1), 2), ("complete", lambda i, j: True, None)):
        zc = 2 if nm == "cycle" else V-1
        for mu in (F(0), F(3, 10), F(1), F(2), F(-3, 2)):
            ok1 &= W_exact(V, adj, mu) == 1 + (mu-1)*zc/V
# P3 on cycle: mu = 1 - V (N=2, z=2): condition V W' = -2 W, W = 1 + (mu-1)*2/V
P3 = True
for V in (5, 8, 12):
    mu = 1 - F(2*V, 1*2)  # 1 - N V /((N-1) z) with N=2,z=2
    # W(V)=1+(mu-1)*2/V ; V W' = -(mu-1)*2/V
    W = 1 + (mu-1)*2/V; VWp = -(mu-1)*2/V
    P3 &= (VWp == -2*W)
# P2: scan nonnegative mu, any z<=V-1, N in 2..6
P2 = True
for V in range(3, 40):
    for z in range(1, V):
        for N in range(2, 7):
            need = F(N*V, (N-1)*z)  # equals (1-mu)
            P2 &= (1 - need) < 0  # mu = 1-need < 0
print("P1", ok1, "P2", P2, "P3", P3)
json.dump(dict(P1=ok1, P2=P2, P3=P3), open("docs/audits/diatomic/2026-12-13-lattice-bond-output.json", "w"))
