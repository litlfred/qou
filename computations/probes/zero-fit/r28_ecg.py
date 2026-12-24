# R28: H2 BO ground state with explicitly correlated Gaussians; see preregistration-R28-operator-balance-h2.md
import numpy as np
from scipy.special import erf
from scipy.linalg import eigh
rng = np.random.default_rng(12345)
# a basis function: (a 2x2 SPD, c 2-vector of z-centres in units of R); phi = exp(-(x - c R e_z)^T (a (x) I3) (x - c R e_z))
P12 = np.array([[0, 1], [1, 0]])
def transforms(a, c):
    out = []
    for perm in (False, True):
        for inv in (False, True):
            A = P12 @ a @ P12 if perm else a
            C = (P12 @ c) if perm else c.copy()
            if inv: C = -C
            out.append((A, C))
    return out
def pair(ak, ck, al, cl, R):
    # returns (S, T, V) for unsymmetrised Gaussians with z-shifts; x in R^6 = (r1, r2)
    sk = ak @ (ck*R); sl = al @ (cl*R)          # z-component linear terms (others zero)
    a = ak + al; s = sk + sl
    ai = np.linalg.inv(a)
    const = -(ck*R) @ ak @ (ck*R) - (cl*R) @ al @ (cl*R)
    mu = ai @ s                                 # mean z-coords of (r1, r2); x,y means 0
    S = (np.pi**2/np.linalg.det(a))**1.5 * np.exp(s @ mu + const)
    Sig = ai/2
    # kinetic: 1/2 <grad k . grad l> = 2 * S * [ sum_c (ak m_c - sk_c).(al m_c - sl_c) + 3 tr(ak Sig al) ]
    zt = (ak @ mu - sk) @ (al @ mu - sl)
    T = 2*S*(zt + 3*np.trace(ak @ Sig @ al))
    def inv_r(w, C):
        d = abs(w @ mu - C); sig = np.sqrt(w @ Sig @ w)
        return erf(d/(np.sqrt(2)*sig))/d if d > 1e-12 else np.sqrt(2/np.pi)/sig
    V = 0.0
    for w in (np.array([1., 0.]), np.array([0., 1.])):
        V -= inv_r(w, R/2) + inv_r(w, -R/2)
    V += inv_r(np.array([1., -1.]), 0.0)
    return S, T, S*V
def matrices(basis, R):
    n = len(basis); S = np.zeros((n, n)); H = np.zeros((n, n))
    for k in range(n):
        ak, ck = basis[k]
        for l in range(k, n):
            s = h = 0.0
            for al, cl in transforms(*basis[l]):
                s1, t1, v1 = pair(ak, ck, al, cl, R); s += s1; h += t1 + v1
            S[k, l] = S[l, k] = s; H[k, l] = H[l, k] = h
    return S, H
def energy(S, H):
    d = 1/np.sqrt(np.diag(S)); Sn = S*np.outer(d, d); Hn = H*np.outer(d, d)
    w, U = np.linalg.eigh(Sn)
    keep = w > 1e-11
    X = U[:, keep]/np.sqrt(w[keep])
    return np.linalg.eigvalsh(X.T @ Hn @ X)[0] + 0.0
def random_fn():
    al1, al2 = np.exp(rng.uniform(np.log(0.04), np.log(25.0), 2))
    b = np.exp(rng.uniform(np.log(0.005), np.log(3.0)))*rng.choice([-0.3, 1.0])
    a = np.array([[al1 + b, -b], [-b, al2 + b]])
    if np.linalg.eigvalsh(a)[0] <= 0.02: return random_fn()
    c = rng.choice([-0.5, 0.5], 2) + rng.normal(0, 0.25, 2)
    return (a, c)
def svm(R, N, K=25):
    basis = []; S = np.zeros((0, 0)); H = np.zeros((0, 0)); E = 0
    for n in range(N):
        best = None
        for _ in range(K):
            f = random_fn(); b2 = basis + [f]
            # incremental build: new row only
            Sn = np.zeros((n+1, n+1)); Hn = np.zeros((n+1, n+1)); Sn[:n, :n] = S; Hn[:n, :n] = H
            ak, ck = f
            for l in range(n+1):
                s = h = 0.0
                for al, cl in transforms(*b2[l]):
                    s1, t1, v1 = pair(ak, ck, al, cl, R); s += s1; h += t1 + v1
                Sn[n, l] = Sn[l, n] = s; Hn[n, l] = Hn[l, n] = h
            try: e = energy(Sn, Hn)
            except Exception: continue
            if best is None or e < best[0]: best = (e, f, Sn, Hn)
        E, f, S, H = best; basis.append(f)
    return basis, E

def refine(basis, R, sweeps=1, K=20):
    S, H = matrices(basis, R); E = energy(S, H)
    for _ in range(sweeps):
        for k in range(len(basis)):
            for _ in range(K):
                f = random_fn(); b2 = basis[:k] + [f] + basis[k+1:]
                S2, H2 = S.copy(), H.copy(); ak, ck = f
                for l in range(len(b2)):
                    s = h = 0.0
                    for al, cl in transforms(*b2[l]):
                        s1, t1, v1 = pair(ak, ck, al, cl, R); s += s1; h += t1 + v1
                    S2[k, l] = S2[l, k] = s; H2[k, l] = H2[l, k] = h
                try: e = energy(S2, H2)
                except Exception: continue
                if e < E - 1e-12: E, basis, S, H = e, b2, S2, H2
    return basis, E

def params(f):
    a, c = f; b = -a[0, 1]; return np.array([a[0, 0] - b, a[1, 1] - b, b, c[0], c[1]])
def from_params(p):
    al1, al2, b, c1, c2 = p
    a = np.array([[al1 + b, -b], [-b, al2 + b]])
    return (a, np.array([c1, c2]))
def refine_local(basis, R, sweeps=1, K=6, scale=0.15):
    S, H = matrices(basis, R); E = energy(S, H)
    for _ in range(sweeps):
        for k in range(len(basis)):
            p0 = params(basis[k])
            for _ in range(K):
                p = p0.copy()
                p[:3] = p[:3]*np.exp(rng.normal(0, scale, 3)) if p0[2] != 0 else p[:3]
                p[3:] += rng.normal(0, scale*0.3, 2)
                f = from_params(p)
                if p[0] <= 0 or p[1] <= 0 or np.linalg.eigvalsh(f[0])[0] <= 0.01: continue
                b2 = basis[:k] + [f] + basis[k+1:]
                S2, H2 = S.copy(), H.copy(); ak, ck = f
                for l in range(len(b2)):
                    s = h = 0.0
                    for al, cl in transforms(*b2[l]):
                        s1, t1, v1 = pair(ak, ck, al, cl, R); s += s1; h += t1 + v1
                    S2[k, l] = S2[l, k] = s; H2[k, l] = H2[l, k] = h
                try: e = energy(S2, H2)
                except Exception: continue
                if e < E - 1e-12: E, basis, S, H, p0 = e, b2, S2, H2, p
    return basis, E
