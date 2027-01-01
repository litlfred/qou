# One-loop vacuum polarisation on the A4* lattice, spinless strand and Wilson-type spin-1/2 strand.
# Comparison only: float64 throughout, the integrals are numerical and nothing here enters a proof.
# Usage: python3 polarisation.py s,<delta>,<N> f,<delta_f>,<N> ...
#   s = spinless strand with hop sum delta = 10 + M, M = 2(q + 1/q - 2)
#   f = spin 1/2 with D(p) = delta_f - sum_a cos(theta_a) - i sum_a sin(theta_a) e_a.gamma,
#       hop projectors (1 +- e.gamma)/2 (Wilson r = 1), delta_f = 5 + (5/4) m_s, m_s^2 = 4M/5 (equal physical gap).
# Prints C = 35.967 * Pi(0), the coefficient in the shift of 1/alpha, positive for screening.
# The factor 35.967 matches the heat-kernel C of ../fine_structure_bound/a4star.py to ~5 digits at q = 1.2, 1.3, 1.5, 2.
import numpy as np, sys
V = np.eye(5) - 1/5; _, _, Wt = np.linalg.svd(V); E = V @ Wt[:4].T; E /= np.linalg.norm(E, axis=1)[:, None]
assert np.allclose(E @ E.T, np.where(np.eye(5) > 0, 1, -0.25))   # five unit vectors, mutual dot -1/4
NORM = 35.967
def dot(x, y): return (x*y).sum(-1)
def tr4(a0, a, b0, b, c0, c, d0, d):
    # trace of (a0 + a.g)(b0 + b.g)(c0 + c.g)(d0 + d.g) for 4x4 Euclidean gamma matrices
    return 4*(a0*b0*c0*d0 + a0*b0*dot(c, d) + a0*c0*dot(b, d) + a0*d0*dot(b, c) + b0*c0*dot(a, d)
              + b0*d0*dot(a, c) + c0*d0*dot(a, b) + dot(a, b)*dot(c, d) - dot(a, c)*dot(b, d) + dot(a, d)*dot(b, c))
def grid(N, i):
    g = (np.arange(N) + 0.5)*2*np.pi/N - np.pi
    th = np.stack([g[(i//N**j) % N] for j in range(4)], 1)
    return np.concatenate([th, -th.sum(1, keepdims=True)], 1)   # theta_a = p.e_a, a = 0..4
def KT(kind, delta, N, k, kdir=np.array([1, 0, 0, 0.]), pol=np.array([0, 1, 0, 0.]), chunk=2000000):
    kth = E @ kdir*k; w = E @ pol; tot = 0.0
    for c0 in range(0, N**4, chunk):
        th = grid(N, np.arange(c0, min(c0 + chunk, N**4))); q = th + kth/2
        if kind == 's':
            s0 = 1/(delta - 2*np.cos(th).sum(1)); s1 = 1/(delta - 2*np.cos(th + kth).sum(1))
            v = -2*(np.sin(q)*w).sum(1)
            bub = s0*v*s1*v; tad = -s0*(np.cos(th)*w*w).sum(1)
            tot += (-tad - 0.5*bub).sum()
        else:
            def S(t):
                A = delta - np.cos(t).sum(1); B = np.sin(t) @ E; den = A*A + dot(B, B)
                return A/den, 1j*B/den[:, None]
            s00, s0v = S(th); s10, s1v = S(th + kth)
            v0 = -(np.sin(q)*w).sum(1); vv = 1j*(np.cos(q)*w) @ E
            bub = tr4(s00, s0v, v0, vv, s10, s1v, v0, vv)
            t0 = -0.5*(np.cos(th)*w*w).sum(1); tv = -0.5j*(np.sin(th)*w*w) @ E
            tad = 4*(s00*t0 + dot(s0v, tv))
            tot -= (-tad - 0.5*bub).sum()     # Grassmann loop: opposite sign of the effective action
    return (tot/N**4).real
def C(kind, delta, N, k=0.02):
    k0 = KT(kind, delta, N, 0); k1 = KT(kind, delta, N, k); k2 = KT(kind, delta, N, 2*k)
    return NORM*(16*(k1 - k0) - (k2 - k0))/(12*k*k), k0   # k0 = 0 is gauge invariance
if __name__ == '__main__':
    for a in sys.argv[1:]:
        kind, d, N = a.split(','); c, k0 = C(kind, float(d), int(N))
        print(kind, d, N, 'C =', round(c, 6), 'K(0) =', k0, flush=True)
