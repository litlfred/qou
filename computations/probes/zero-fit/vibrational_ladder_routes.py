"""qou-zf3c comparison script. Measured/reference values live ONLY here."""
from mpmath import mp, mpf, sinh, log, sin, pi, sqrt
mp.dps = 30
q0 = mpf("1.10997858275")

def d2(E, v): return E[v+2] - 2*E[v+1] + E[v]

# R1: BM q-oscillator at real q0
h = log(q0)
qn = lambda x: sinh(x*h)/sinh(h)
R1 = [qn(v)+qn(v+1) for v in range(8)]
# R1b: Lean recurrence c_{n+1} = c_n (q - 1/q) + c_n + c_{n-1}
a = 1 + q0 - 1/q0
c = [mpf(0), mpf(1)]
for _ in range(9): c.append(a*c[-1] + c[-2])
R1b = [c[v+1] for v in range(8)]
print("Chebyshev c_n (Lean recurrence) n=1..8:", [float(x) for x in c[1:9]])
print("U_{n-1}((q-1/q)/2) n=1..4 (doc's claimed closed form):",
      [float(u) for u in (1, (q0-1/q0), (q0-1/q0)**2-1, (q0-1/q0)**3-2*(q0-1/q0))])
for name, E in (("R1 real-q0 BM", R1), ("R1b Chebyshev", R1b)):
    print(f"{name}: D2(0)={float(d2(E,0)):+.4f} (in units of E1-E0={float(E[1]-E[0]):.4f}), S={float(d2(E,1)/d2(E,0)):.4f}")

# R2: unit-circle q = e^{i theta}
print("R2 unit circle: theta, D2(0)/(E1-E0), S")
for k in (10, 20, 40, 100, 1000):
    th = pi/k
    E = [sin((v+mpf(1)/2)*th) for v in range(4)]
    print(f"  theta=pi/{k}: {float(d2(E,0)/(E[1]-E[0])):+.5f}  S={float(d2(E,1)/d2(E,0)):.4f}")
# R3: su(2) finite irrep
for j in (5, 20, 50):
    E = [mpf(j*j - (j-v)**2) for v in range(4)]
    print(f"R3 su(2) j={j}: D2(0)/(E1-E0)={float(d2(E,0)/(E[1]-E[0])):+.5f}  S={float(d2(E,1)/d2(E,0)):.4f}")

# Reference data: Komasa et al. JCTC 7, 3105 (2011) Tables 1-2, D0(v, J=0), cm^-1
D0 = {"H2": [36118.0696, 31956.9034, 28031.0670, 24335.6787, 20867.7039, 17626.1400, 14612.2901],
      "D2": [36748.3634, 33754.7463, 30880.2430, 28122.7615, 25480.6486, 22952.7114, 20538.2479]}
obs = {}
for m, d in D0.items():
    E = [d[0]-x for x in d]
    obs[m] = E
    print(f"OBS {m}: nu1={E[1]:.3f} D2(0)={d2(E,0):+.3f} D2(1)={d2(E,1):+.3f} S={d2(E,1)/d2(E,0):.4f} S(v=2..)={d2(E,2)/d2(E,0):.4f}")

# O3 isotopologue (BO hypothesis). Nuclear masses in units of u (CODATA/AME, comparison only);
# QOU m_p is pinned, m_d differs from AME by deuteron-binding error which is < 1e-3 relative here.
mp_u, md_u = mpf("1.007276466621"), mpf("2.013553212745")
r = mp_u/md_u
pred_anh, pred_nu = r, sqrt(r)
oa = obs["D2"] and d2(obs["D2"],0)/d2(obs["H2"],0)
on = obs["D2"][1]/obs["H2"][1]
print(f"O3 anharm ratio D2/H2: pred {float(pred_anh):.4f} obs {oa:.4f} miss {100*(oa/float(pred_anh)-1):+.2f} %")
print(f"O3 nu1 ratio D2/H2:    pred {float(pred_nu):.4f} obs {on:.4f} miss {100*(on/float(pred_nu)-1):+.2f} %")
# O4 water, R3 local mode, sign only
for j in (5, 20, 50):
    rr = mpf(1)/(2*j+1)
    print(f"O4 R3 local-mode j={j}: (4-20r)/(1-2r) = {float((4-20*rr)/(1-2*rr)):.4f}")

# ---- Addendum A routes (R4) ----
from mpmath import cosh, cos
print("R4 two-row block ladders, level k = second-row length, m = n - 2k")
for n in list(range(4, 13)) + [20, 30, 40]:
    Ea = [-(n-2*k)*(n-2*k+2)/mpf(2) for k in range(3)]
    Eb = [-(q0**(n-2*k+1) + q0**(-(n-2*k+1))) for k in range(3)]
    def row(E):
        dd = E[2]-2*E[1]+E[0]
        return f"D2(0)/(E1-E0)={float(dd/(E[1]-E[0])):+.4f}"
    print(f"  n={n:2d}  R4a {row(Ea)} S=1.0000 | R4b {row(Eb)} S={float(cosh((n-3)*h)/cosh((n-1)*h)):.4f}")
print("R4c unit circle Casimir: E_k = -2cos((n-2k+1)theta) increases with k only when the block sits past the turning point;")
for n, k_th in ((10, 30), (20, 60), (40, 120)):
    th = pi/k_th
    E = [-2*cos((n-2*k+1)*th) for k in range(4)]
    d0 = E[2]-2*E[1]+E[0]; d1 = E[3]-2*E[2]+E[1]
    print(f"  n={n} theta=pi/{k_th}: E1-E0={float(E[1]-E[0]):+.4f} D2(0)={float(d0):+.5f} S={float(d1/d0):.4f}")
