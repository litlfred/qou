"""Round 2, P2: Park's G_n (Zograf/Ruelle tail) for 4_1 from SnapPy geodesics vs exact torsion data.
Term per oriented primitive geodesic: log|1 - lambda^{-(2m+1)}|, lambda = larger eigenvalue of the spin lift
(lambda^{-(2m+1)} = eps_gamma q_gamma^{m+1/2}); each unoriented geodesic counted twice (gamma, gamma^{-1})."""
import json, os, sys, itertools
import mpmath as mp, snappy
mp.mp.dps = 50
L = float(sys.argv[1]) if len(sys.argv) > 1 else 6.0
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attackA')
M = snappy.ManifoldHP('4_1'); G = M.fundamental_group()
gens = G.generators(); rels = G.relators()
print("gens", gens, "relators", rels, "peripheral", G.peripheral_curves())
# nontrivial Z/2 character chi
def expsum(w, g): return w.count(g) - w.count(g.upper())
chis = [c for c in itertools.product((1, -1), repeat=len(gens)) if any(x == -1 for x in c)
        and all(all(1 for _ in [0]) and mp.mpf(1) == mp.fprod([c[i]**(expsum(r, g) % 2) for i, g in enumerate(gens)]) for r in rels)]
assert len(chis) == 1, chis; chi = chis[0]
def chiw(w): return mp.fprod([chi[i]**(expsum(w, g) % 2) for i, g in enumerate(gens)])
mer, lon = G.peripheral_curves()[0]
def tr(w):
    A = G.SL2C(w); return complex(A[0,0] + A[1,1])
print("SnapPy lift: tr(meridian) =", tr(mer), " tr(longitude) =", tr(lon), " chi(mer) =", chiw(mer), " chi(lon) =", chiw(lon))
snap_is_plus = tr(mer).real > 0
spec = M.length_spectrum(L, include_words=True)
print("geodesics (unoriented, with multiplicity) up to length", L, ":", sum(int(g['multiplicity']) for g in spec))
geo = []   # (lambda_plus_lift, lambda_minus_lift)
odd_short = []
for g in spec:
    w = g['word']; t = mp.mpc(tr(w)) if False else None
    A = G.SL2C(w); t = mp.mpc(complex(A[0,0])) + mp.mpc(complex(A[1,1]))
    # exact-ish: use HP entries
    t = mp.mpc(str(A[0,0].real()), str(A[0,0].imag())) + mp.mpc(str(A[1,1].real()), str(A[1,1].imag()))
    s = chiw(w)
    tplus = t if snap_is_plus else s*t; tminus = s*tplus
    lam = lambda T: max([(T + mp.sqrt(T*T-4))/2, (T - mp.sqrt(T*T-4))/2], key=abs)
    for _ in range(int(g['multiplicity'])):
        geo.append((lam(tplus), lam(tminus), complex(g['length']), s))
    if s == -1 and complex(g['length']).real < 3.0: odd_short.append((complex(g['length']), w))
print("odd-homology geodesics with length < 3:", odd_short)
def logG(n, which):
    tot = mp.mpf(0)
    for gg in geo:
        lam = gg[which]
        for m in range(n, n + 400):
            term = lam**(-(2*m+1))
            if abs(term) < mp.mpf(10)**-48: break
            tot += 2*mp.log(abs(1 - term))
    return tot
Vol = 2*mp.clsin(2, mp.pi/3); tau = 2*mp.sqrt(3)*1j; qn = mp.exp(mp.pi*1j*tau)
eta = mp.exp(2j*mp.pi*tau/24)*mp.qp(mp.exp(2j*mp.pi*tau))
cpred = {'tp': Vol/(6*mp.pi) + mp.log(abs(mp.jtheta(2,0,qn)/eta)), 'tm': Vol/(6*mp.pi) + mp.log(abs(mp.jtheta(3,0,qn)/eta))}
out = {}
for wi, lift in ((0, 'tp'), (1, 'tm')):
    d = json.load(open(os.path.join(D, lift+'.json')))['data']
    A = {int(k): -mp.mpf(v['L']) for k, v in d.items()}
    print(f"== lift {lift}:  N   eps_data   eps_pred(L={L})   rel.diff")
    worst = 0
    for N in sorted(A):
        ed = A[N] - Vol*(N*N-1)/(4*mp.pi) - cpred[lift]
        ep = logG(N//2, wi)
        rd = abs(ed-ep)/abs(ed)
        if N >= 10: worst = max(worst, rd)
        print(f"   {N:3d}  {mp.nstr(ed,12):>20s}  {mp.nstr(ep,12):>20s}  {mp.nstr(rd,3)}")
    print("   worst rel diff for N>=10:", mp.nstr(worst, 3))
