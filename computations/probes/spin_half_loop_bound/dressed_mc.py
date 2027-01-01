# Dressed one-loop value X_nu (PR 21622) for the Wilson spin-1/2 strand on an A4* torus, by Monte Carlo.
# Comparison only: float64, finite torus, sampled photons; nothing here enters a proof.
# Photon: Gaussian, Feynman gauge, <A_mu(k) A_nu(k)*> = t delta_mu,nu / khat^2, khat^2 = (4/5) sum_a 2(1 - cos theta_a),
#   link phase l_a(x) = e_a . A at the link midpoint. Gauge-invariant expectations do not depend on the gauge term.
# Fermion boundary: antiperiodic, as the midpoint grid of polarisation.py.
# Strand: D = delta_f - sum_e P_e U_e (P_e = (1 + e.gamma)/2), so W(A) = log det D(A) is real (gamma5-hermiticity).
# Background: a plane wave beta on the links at the lowest momentum of the torus.
#   X     = -W''(0)                         one loop (free strand)
#   Xhat  = E_mu[-W''(A)]                   dressed by the free photon only
#   X_nu  = E_nu[-W''(A)],  nu ~ det D(A) mu  (reweighted)
#   P     = X_nu - Var_nu(W'(A))            the response
# Usage: python3 dressed_mc.py L delta_f t samples seed
import numpy as np, sys, itertools, time
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from polarisation import E
L, df, t, S, seed = int(sys.argv[1]), float(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
rng = np.random.default_rng(seed)
s1 = np.array([[0, 1], [1, 0]], complex); s2 = np.array([[0, -1j], [1j, 0]]); s3 = np.diag([1, -1]).astype(complex); I2 = np.eye(2)
G = np.array([np.kron(s1, s) for s in (s1, s2, s3)] + [np.kron(s2, I2)])
eg = np.einsum('am,mij->aij', E, G); I4 = np.eye(4)
Pp = np.array([(I4 + eg[a])/2 for a in range(5)]); Pm = np.array([(I4 - eg[a])/2 for a in range(5)])
V = L**4; n = 4*V
sites = np.array(list(itertools.product(range(L), repeat=4)))          # x = sum_j n_j e_j, j = 0..3
step = np.vstack([np.eye(4, dtype=int), -np.ones((1, 4), dtype=int)])   # e_4 = -(e_0+...+e_3)
lin = lambda m: np.ravel_multi_index((m % L).T, (L,)*4)
nbr = np.array([lin(sites + step[a]) for a in range(5)])               # (5, V)
# antiperiodic in each basis direction: a hop that wraps k times picks up (-1)^k (removes the torus zero mode)
bc = np.array([(-1.0)**np.abs(np.floor_divide(sites + step[a], L)).sum(1) for a in range(5)])
# momentum grid and link-phase propagator
ks = np.array(list(itertools.product(range(L), repeat=4)))*2*np.pi/L
th = np.concatenate([ks, -ks.sum(1, keepdims=True)], 1)                  # theta_a = k.e_a
kh2 = 0.8*(2*(1 - np.cos(th))).sum(1)
def photon():
    eta = rng.standard_normal((4, V)).reshape(4, *(L,)*4)
    Ak = np.fft.fftn(eta, axes=(1, 2, 3, 4)).reshape(4, V)
    amp = np.where(kh2 > 0, np.sqrt(t/np.where(kh2 > 0, kh2, 1)), 0)
    Ak = Ak*amp
    # link a at site x: e_a . A, shifted by half a link
    la = np.einsum('am,mk->ak', E, Ak)*np.exp(1j*th.T/2)
    return np.fft.ifftn(la.reshape(5, *(L,)*4), axes=(1, 2, 3, 4)).reshape(5, V).real
# background: lowest momentum along theta_0, polarisation transverse to it
kb = np.zeros(4); kb_th = np.array([2*np.pi/L, 0, 0, 0, -2*np.pi/L])
# k vector with k.e_a = kb_th[a]; solve on e_0..e_3
kvec = np.linalg.solve(E[:4], kb_th[:4]); pol = np.linalg.svd(kvec[None])[2][1]
phase = sites @ np.array([2*np.pi/L, 0, 0, 0])
beta = np.array([(pol @ E[a])*np.cos(phase + kb_th[a]/2) for a in range(5)])   # (5, V)
beta0 = np.array([(pol @ E[a])*np.ones(V) for a in range(5)])   # constant background: a torus artefact, subtracted
def build(l, bs):
    D = np.zeros((n, n), complex); dD = [np.zeros((n, n), complex) for _ in bs]; d2 = [np.zeros((n, n), complex) for _ in bs]
    idx = np.arange(V)
    for a in range(5):
        u = bc[a]*np.exp(1j*l[a]); y = nbr[a]
        for i in range(4):
            for j in range(4):
                # forward hop x -> x+e_a with P_+ U ; backward x+e_a -> x with P_- U^*
                f = Pp[a][i, j]*u; b = Pm[a][i, j]*u.conj()
                D[4*idx + i, 4*y + j] -= f; D[4*y + i, 4*idx + j] -= b
                for m, bb in enumerate(bs):
                    dD[m][4*idx + i, 4*y + j] -= 1j*bb[a]*f; dD[m][4*y + i, 4*idx + j] += 1j*bb[a]*b
                    d2[m][4*idx + i, 4*y + j] += bb[a]**2*f; d2[m][4*y + i, 4*idx + j] += bb[a]**2*b
    D[np.arange(n), np.arange(n)] += df
    return D, dD, d2
def measure(l):
    D, dD, d2 = build(l, (beta, beta0))
    sign, ld = np.linalg.slogdet(D); Gi = np.linalg.inv(D)
    out = [ld.real, sign.real]
    for m in range(2):
        A1 = Gi @ dD[m]
        W1 = np.trace(A1); W2 = np.trace(Gi @ d2[m]) - np.einsum('ij,ji->', A1, A1)
        out += [W1.real, -W2.real]
    return out   # logdet, sign, W1(k), -W2(k), W1(0), -W2(0)
t0 = time.time()
ld0, s0, _, Xk, _, X0 = measure(np.zeros((5, V)))
print(f'L={L} delta_f={df} t={t} one loop X(k)={Xk:.6g} X(const)={X0:.6g}', flush=True)
rows = []
for k in range(S):
    r = measure(photon()); r[0] -= ld0; rows.append(r)
    if (k + 1) % max(1, S//5) == 0:
        R = np.array(rows); wt = np.exp(R[:, 0] - R[:, 0].max()); wt /= wt.sum(); ess = 1/(wt**2).sum()
        def stats(c1, c2, X):
            Xh = R[:, c2].mean(); Xn = (wt*R[:, c2]).sum(); var = (wt*R[:, c1]**2).sum() - (wt*R[:, c1]).sum()**2
            return Xh, Xn, Xn - var
        hk, nk, pk = stats(2, 3, Xk); h0, n0, p0 = stats(4, 5, X0)
        d = R[:, 3] - R[:, 5]; se = d.std()/np.sqrt(len(R)); Xd = Xk - X0
        sk = R[:, 3].std()/np.sqrt(len(R))/Xk
        print(f'{k+1} raw k: Xhat/X={hk/Xk:.4f}+-{sk:.4f} Xnu/X={nk/Xk:.4f} P/X={pk/Xk:.4f} | raw const: Xnu/X={n0/X0:.4f} P/X={p0/X0:.4f} | subtracted: Xhat/X={(hk-h0)/Xd:.4f}+-{se/abs(Xd):.4f} Xnu/X={(nk-n0)/Xd:.4f} P/X={(pk-p0)/Xd:.4f} | ESS={ess:.0f} sd(logdet)={R[:,0].std():.3f} sign_min={R[:,1].min():.0f} {time.time()-t0:.0f}s', flush=True)
