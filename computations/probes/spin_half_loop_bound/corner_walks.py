# Growth rate of the sizes of spin-1/2 walks on A4*: sum over walks of ||product of hop projectors||.
# Comparison only, float64. Each step multiplies by the corner norm sqrt((1 + e.e')/2):
# straight 1, e.e' = -1/4 gives sqrt(3/8), +1/4 gives sqrt(5/8), backtrack 0 (Lean: projector_sandwich).
# The row sum 1 + 4 sqrt(3/8) + 4 sqrt(5/8) = 6.6118 bounds the rate; the sampled rate shows it is reached.
# Also: for closed walks |tr| / ||X|| tends to the Haar SU(2) mean 8/(3 pi), and the signed mean to 0.
import numpy as np, sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from polarisation import E
s1 = np.array([[0, 1], [1, 0]], complex); s2 = np.array([[0, -1j], [1j, 0]]); s3 = np.diag([1, -1]).astype(complex); I2 = np.eye(2)
G = np.array([np.kron(s1, s) for s in (s1, s2, s3)] + [np.kron(s2, I2)])
eg = np.einsum('am,mij->aij', E, G); I = np.eye(4)
P = np.array([(I + eg[a])/2 for a in range(5)] + [(I - eg[a])/2 for a in range(5)])
opp = np.array([5, 6, 7, 8, 9, 0, 1, 2, 3, 4])
print('row sum', 1 + 4*np.sqrt(3/8) + 4*np.sqrt(5/8))
rng = np.random.default_rng(2); S = 200000
d0 = rng.integers(0, 10, S); d = d0.copy(); X = P[d].copy(); logsum = np.zeros(S)
for l in range(1, 41):
    nd = rng.integers(0, 9, S); nd = np.where(nd >= opp[d], nd + 1, nd)   # no backtrack (it gives 0)
    X = np.einsum('sij,sjk->sik', P[nd], X); d = nd
    n = np.linalg.norm(X, axis=(1, 2), ord=2); logsum += np.log(n); X /= n[:, None, None]
    if l % 8 == 0:
        rate = 9*np.mean(np.exp(logsum))**(1/l)
        same = d == d0; tr = np.einsum('sii->s', np.einsum('sij,sjk->sik', P[d0], X))
        print(l, 'rate', round(rate, 4), 'closed |tr|/norm', round(np.abs(tr[same]).mean(), 4),
              'signed', round(tr[same].mean().real, 4), 'Haar', round(8/3/np.pi, 4))
