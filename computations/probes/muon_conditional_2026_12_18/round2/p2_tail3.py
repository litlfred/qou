"""Round 2, P2 (final; v2 fixes SnapPy generator-wise lift signs): Park's G_n for 4_1 vs exact torsion residuals.
Geodesics individually from SnapPy length_spectrum_alt (one word per primitive closed geodesic, unoriented);
spin sign from SnapPy's SL(2,C) lift of the unsimplified group; the other lift via the Z/2 character chi.
Term: 2*log|1 - lambda^{-(2m+1)}| (gamma and gamma^{-1}), lambda = eps*exp(L/2), m >= N/2 (prereg)."""
import json, os, sys, itertools, cmath
import mpmath as mp, snappy
mp.mp.dps = 50
L = float(sys.argv[1])
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attackA')
M = snappy.Manifold('4_1'); G = M.fundamental_group(simplify_presentation=False)
gens = G.generators(); rels = G.relators()
def es(w, g): return w.count(g) - w.count(g.upper())
chis = [c for c in itertools.product((1,-1), repeat=len(gens)) if -1 in c and
        all(eval('*'.join(str(c[i]**(es(r,g)%2)) for i,g in enumerate(gens))) == 1 for r in rels)]
assert len(chis) == 1, chis; chi = chis[0]
def chiw(w): return eval('*'.join(str(chi[i]**(es(w,g)%2)) for i,g in enumerate(gens)))
# G.SL2C lifts each generator separately; fix generator signs so every relator maps to +I (a true lift).
def trw0(w): A = G.SL2C(w); return complex(A[0,0]+A[1,1])
relsign = [1 if trw0(r).real > 0 else -1 for r in rels]
print("relator traces in SnapPy's generator-wise lift:", [trw0(r) for r in rels])
fix = [c for c in itertools.product((1,-1), repeat=len(gens)) if
       all(eval('*'.join(str(c[i]**(es(r,g)%2)) for i,g in enumerate(gens))) == relsign[k] for k, r in enumerate(rels))]
assert fix, "no sign fix"; fix = fix[0]
def fixw(w): return eval('*'.join(str(fix[i]**(es(w,g)%2)) for i,g in enumerate(gens)))
def trw(w): return fixw(w)*trw0(w)
assert all(trw(r).real > 0 for r in rels)
mer, lon = G.peripheral_curves()[0]
assert abs(trw(lon) + 2) < 1e-9, ("longitude of a knot must have trace -2 in every lift (Calegari)", trw(lon))
snap_plus = trw(mer).real > 0
print("SnapPy lift tr(mer)=%s tr(lon)=%s chi(mer)=%d chi(lon)=%d" % (trw(mer), trw(lon), chiw(mer), chiw(lon)))
geo = []
for g in M.length_spectrum_alt(max_len=L):
    Lc = complex(g.length); w = g.word
    t = trw(w); T = 2*cmath.cosh(Lc/2)
    s = 1 if abs(t-T) < abs(t+T) else -1
    assert min(abs(t-T), abs(t+T)) < 1e-6*abs(T), (w, t, T)
    c = chiw(w)
    s_plus = s if snap_plus else s*c
    lp = s_plus*mp.exp(mp.mpc(Lc.real, Lc.imag)/2)
    geo.append((lp, c*lp, Lc, c, s_plus))
print("primitive geodesics (unoriented) with length <=", L, ":", len(geo))
print("first 12 (complex length, eps_+, chi):", [(round(g[2].real,5), round(g[2].imag,5), g[4], g[3]) for g in geo[:12]])
def logG(n, i):
    tot = mp.mpf(0)
    for g in geo:
        lam = g[i]
        for m in range(n, n+500):
            term = lam**(-(2*m+1))
            if abs(term) < mp.mpf(10)**-45: break
            tot += 2*mp.log(abs(1-term))
    return tot
Vol = 2*mp.clsin(2, mp.pi/3); tau = 2*mp.sqrt(3)*1j; qn = mp.exp(mp.pi*1j*tau)
eta = mp.exp(2j*mp.pi*tau/24)*mp.qp(mp.exp(2j*mp.pi*tau))
cpred = {'tp': Vol/(6*mp.pi)+mp.log(abs(mp.jtheta(2,0,qn)/eta)), 'tm': Vol/(6*mp.pi)+mp.log(abs(mp.jtheta(3,0,qn)/eta))}
res = {}
for i, lift in ((0,'tp'), (1,'tm')):
    d = json.load(open(os.path.join(D, lift+'.json')))['data']
    A = {int(k): -mp.mpf(v['L']) for k,v in d.items()}
    print(f"== lift {lift}:   N            eps_data             eps_pred    rel.diff   trunc.bound e^(-L(N+1)/2)*#geo")
    worst = 0
    for N in sorted(A):
        ed = A[N]-Vol*(N*N-1)/(4*mp.pi)-cpred[lift]; ep = logG(N//2, i); rd = abs(ed-ep)/abs(ed)
        tb = len(geo)*mp.e**(-L*(N+1)/2)
        if N >= 10: worst = max(worst, rd)
        print(f"   {N:3d} {mp.nstr(ed,14):>22s} {mp.nstr(ep,14):>22s} {mp.nstr(rd,3):>10s} {mp.nstr(tb,3):>10s}")
        res.setdefault(lift, {})[N] = [mp.nstr(ed, 20), mp.nstr(ep, 20)]
    print("   worst rel diff N>=10:", mp.nstr(worst,3))
json.dump(res, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), f'p2_tail_L{L}.json'), 'w'), indent=1)
