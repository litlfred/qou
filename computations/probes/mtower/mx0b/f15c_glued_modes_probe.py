"""F15c: one slot per mode on Kron-glued colour ladders (pre-registration f15c_preregistration.md).

Nucleon network M = T_N (diagonal [2], off-diagonal -1). A nucleons on K_A, each pair glued by a
coupler of conductance c from site k of one to site l of the other, symmetrised over orientation
(k = l: same-site glue, control for G1; k != l: cross-site glue, G2).
F(L) = sum over eigenvalues lambda of f(lambda), f(x) = h sum_m ln(1 + x q^-(2m+1)) (production f).
B(A) = F(L_A) - A F(M). mpmath, 50 digits, no float64. AME ratios are comparison only.
"""
import itertools
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[4] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(50, mp.mp.dps))
q = +Q_MP  # proton pin (registry)
h = q - 1 / q
q2 = q ** 2

def f(x):
    """h * sum_m ln(1 + x q^-(2m+1)): direct sum while x eps_m > 1e-3, then the convergent power
    series of the tail in closed form (sum_m eps_m^n is geometric)."""
    tot, m = mp.mpf(0), 0
    eps = 1 / q
    while x * eps > mp.mpf("1e-3"):
        tot += mp.log(1 + x * eps)
        eps /= q2
        m += 1
    # tail: sum_{m'>=m} ln(1 + x eps_{m'}) = sum_n (-1)^{n+1} x^n/n * eps^n / (1 - q^{-2n})
    n, term_tot = 1, mp.mpf(0)
    while True:
        t = (-1) ** (n + 1) * (x * eps) ** n / n / (1 - q2 ** (-n))
        term_tot += t
        if abs(t) < mp.mpf(10) ** (-55):
            break
        n += 1
    return h * (tot + term_tot)

def ladder(N):
    M = mp.zeros(N, N)
    for i in range(N):
        M[i, i] = q + 1 / q
        if i + 1 < N:
            M[i, i + 1] = M[i + 1, i] = -1
    return M

def glued(N, A, k, l, c):
    L = mp.zeros(A * N, A * N)
    Mn = ladder(N)
    for a in range(A):
        for i in range(N):
            for j in range(N):
                L[a * N + i, a * N + j] = Mn[i, j]
    edges = {(k, l), (l, k)}  # symmetrised over orientation; a single edge when k == l
    for a, b in itertools.combinations(range(A), 2):
        for (s, t) in edges:
            u, v = a * N + s, b * N + t
            L[u, u] += c; L[v, v] += c; L[u, v] -= c; L[v, u] -= c
    return L

def F(L):
    ev = mp.eigsy(L, eigvals_only=True)
    return mp.fsum(f(ev[i]) for i in range(L.rows))

AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}  # registry
print(f"q0 = {mp.nstr(q, 25)};  AME 3H/2H = {mp.nstr(AME['3H']/AME['2H'], 6)}, 4He/2H = {mp.nstr(AME['4He']/AME['2H'], 6)}")
print("columns: N, k, l (0-based), c, B2, B3/B2, B4/B2, u3, u4")
best3 = best4 = (mp.mpf(0), None)
rows = []
for N in [2, 3, 4, 6]:
    FM = F(ladder(N))
    for k in range(N):
        for l in range(k, N):
            for e in [-3, -2, -1, 0, 1, 2]:
                c = mp.mpf(10) ** e
                B = {A: F(glued(N, A, k, l, c)) - A * FM for A in (2, 3, 4)}
                r3, r4 = B[3] / B[2], B[4] / B[2]
                u3 = B[3] - 3 * B[2]
                u4 = B[4] - 6 * B[2] - 4 * u3
                tag = "same" if k == l else "cross"
                print(f"  {tag:5s} N={N} k={k} l={l} c=1e{e}: B2={mp.nstr(B[2], 10)}  B3/B2={mp.nstr(r3, 10)}  B4/B2={mp.nstr(r4, 10)}  u3={mp.nstr(u3, 6)}  u4={mp.nstr(u4, 6)}")
                if r3 > best3[0]: best3 = (r3, (tag, N, k, l, e))
                if r4 > best4[0]: best4 = (r4, (tag, N, k, l, e))
print(f"MAX over the pre-registered grid: B3/B2 = {mp.nstr(best3[0], 12)} at {best3[1]};  B4/B2 = {mp.nstr(best4[0], 12)} at {best4[1]}")
print(f"escape (B3/B2 > 3 or B4/B2 > 6): {best3[0] > 3 or best4[0] > 6}")
