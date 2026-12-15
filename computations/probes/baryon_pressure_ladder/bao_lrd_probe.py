"""Exploratory probe, preregistered in PREREG.md (same folder). Exact where possible."""
import sympy as sp
import mpmath as mp

mp.mp.dps = 60
q, x, P = sp.symbols('q x P', positive=True)
h2 = (q - 1/q)**2
Pq = q + 1/q - 2
out = []
pr = lambda *a: (print(*a), out.append(' '.join(str(s) for s in a)))

# D1: x = P(P+4)
pr("D1 x - P(P+4) =", sp.simplify(sp.expand(h2 - Pq*(Pq+4))))
for name, xv in [("phi (x=1)", 1), ("q_N (x=sqrt3-1)", sp.sqrt(3)-1),
                 ("q_D (x=(sqrt19-3)/2)", (sp.sqrt(19)-3)/2), ("sqrt(phi) (x=sqrt5-2)", sp.sqrt(5)-2)]:
    Pv = sp.nsimplify(-2 + sp.sqrt(4 + xv))
    qv = sp.nsimplify((Pv + 2 + sp.sqrt((Pv+2)**2 - 4))/2)
    pr(f"D1 {name}: P = {Pv} = {sp.N(Pv, 20)}, q = {sp.N(qv, 20)}")

# D2: chi_3 and recurrence in baryon number
t = -1 - x
V = sp.Matrix([[0, -1], [1, t]])          # companion: V^2 = tV - 1, tr V = t
W = V**3
c = sp.expand(W.trace())
pr("D2 chi_3 =", sp.factor(c), "=", c)
pr("D2 W^2 - cW + 1 = 0:", sp.simplify(W*W - c*W + sp.eye(2)) == sp.zeros(2))
pr("D2 c - (-2) =", sp.factor(c + 2), "; 2 - c =", sp.factor(2 - c))
pr("D2 elliptic (|c|<2) on x>0 iff x<1: roots of c+2:", sp.solve(sp.Eq(c, -2), x))

# D3: coherence count
def delta(xv):
    return mp.acos(-(1 + xv)/2) - 2*mp.pi/3
def cheb_C(k, tv):   # trace of V^k: C_k(t), C_0=2, C_1=t
    a, b = mp.mpf(2), tv
    if k == 0: return a
    for _ in range(k-1): a, b = b, tv*b - a
    return b
q0 = mp.mpf('1.109978595642739')  # production muon pin, owner-rulings 2026-12-15 (prefix)
pts = {"q_D": mp.sqrt(4 + (mp.sqrt(19)-3)/2) - 2, "sqrt_phi": mp.sqrt(2 + mp.sqrt(5)) - 2}
qs = {}
for k_, Pv in pts.items():
    qs[k_] = ((Pv+2) + mp.sqrt((Pv+2)**2 - 4))/2
qs["q0"] = q0
qs["q0(1+1e-3)"] = q0*(1+mp.mpf('1e-3'))
for name, qv in qs.items():
    xv = (qv - 1/qv)**2
    d = delta(xv)
    NB_formula = int(mp.floor(mp.pi/(6*d)))
    tv = -1 - xv
    conf = [m for m in range(1, 201) if cheb_C(3*m, tv) >= 0]
    run = 0
    while run + 1 in conf: run += 1
    knot_on = min(k for k in range(2, 2000) if k % 3 != 0 and cheb_C(k, tv) >= 0)
    pr(f"D3 {name}: q={mp.nstr(qv,16)} x={mp.nstr(xv,12)} P={mp.nstr(qv+1/qv-2,12)} "
       f"3delta={mp.nstr(3*d,12)} pi/(6delta)={mp.nstr(mp.pi/(6*d),12)} N_B(formula)={NB_formula} "
       f"N_B(direct)={run} Lambda_B={mp.nstr(2*mp.pi/(3*d),12)} first non-nucleon knot k={knot_on}")

# D4: slope
d_sym = sp.acos(-(1 + x)/2) - 2*sp.pi/3
pr("D4 d delta/dx at 0 =", sp.simplify(sp.diff(d_sym, x).subs(x, 0)))

# D5: LRD throat crossings, q_local = q0(1+u)
def q_of_x(xv):  # q>1 with (q-1/q)^2 = xv
    h = mp.sqrt(xv); return (h + mp.sqrt(h*h + 4))/2
def x_of_delta(dv):
    return -1 - 2*mp.cos(2*mp.pi/3 + dv)
d0 = delta((q0 - 1/q0)**2)
pr(f"D5 at q0: delta={mp.nstr(d0,15)}, pi/(6delta)={mp.nstr(mp.pi/(6*d0),15)}")
rows = []
for k in [k for k in range(2, 31) if k % 3 != 0]:
    # cos(k*theta) >= 0 first holds at k*delta = pi/6 (k = 2 mod 3) or 5*pi/6 (k = 1 mod 3)
    qk = q_of_x(x_of_delta((mp.pi if k % 3 == 2 else 5*mp.pi)/(6*k)))
    rows.append((f"knot length {k} onset", qk))
for m in [21, 20, 19]:   # N_B drops below m when pi/(6 delta) < m
    rows.append((f"N_B falls below {m}", q_of_x(x_of_delta(mp.pi/(6*m)))))
for name, xv in [("q_D", (mp.sqrt(19)-3)/2), ("q_N", mp.sqrt(3)-1), ("phi", mp.mpf(1))]:
    rows.append((name, q_of_x(xv)))
for name, qk in sorted(rows, key=lambda r: r[1]):
    u = qk/q0 - 1
    pr(f"D5 {name}: q={mp.nstr(qk,14)} u={mp.nstr(u,8)} crossed_by_u<=1e-3={bool(0 <= u <= mp.mpf('1e-3'))}")

open(__file__.replace('.py', '.out.txt'), 'w').write('\n'.join(out) + '\n')
