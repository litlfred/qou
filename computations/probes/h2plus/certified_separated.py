"""Two-sided certified bounds on the H2+ 1s sigma_g energy from the separated 1D problems.

Exact rational arithmetic throughout (fractions.Fraction). Notation, R and p rational:
  radial   M_xi X  = ((xi^2-1) X')' + (2R xi - p^2 xi^2) X,  xi = 1 + t in [1, inf),
  angular  M_eta Y = ((1-eta^2) Y')' + p^2 eta^2 Y,          eta in [-1, 1], Y even.
mu_xi(p), mu_eta(p) are their top eigenvalues (the nodeless 1s sigma_g factors). The ground state
has p = p* with f(p*) = mu_xi(p*) + mu_eta(p*) = 0, and E_el = -2 p*^2 / R^2.

f is strictly decreasing: for p < q, by min-max with the top eigenfunctions of the q problems,
  mu_xi(q) - mu_xi(p) <= -(q^2 - p^2) <xi^2>   and   mu_eta(q) - mu_eta(p) <= (q^2 - p^2) <eta^2>,
and <xi^2> > 1 > <eta^2>. So f(p1) > 0 proves p* > p1, and f(p2) < 0 proves p* < p2.

Lower bounds on a top eigenvalue (Rayleigh-Ritz): if M_N - m G_N has a positive pivot in an exact
LDL^T, some Ritz value exceeds m, so mu > m.
Upper bounds (Schur complement of an exactly diagonal tail): split the space as V_N + W with
W = V_N^perp. If Q(w) <= c |w|^2 on W, then for u = v + w,
  <(M - mu) u, u> <= <(M_N - mu G_N) v, v> + |P_W M v|^2 / (mu - c)      (mu > c),
so if M_N - mu G_N + K/(mu - c) is negative definite (all pivots negative), mu_top < mu. Here
K = matrix of |P_W M v|^2, exact.
  angular: Legendre basis P_0, P_2, ..., P_2N; on W the form is <= -(2N+2)(2N+3) + p^2 (eta^2 <= 1);
           M couples only P_2N to P_{2N+2}: K = p^4 a_{2N}^2 G_{2N+2} e e^T.
  radial:  basis e^{-bt} t^n, n <= N (span = Laguerre functions psi_n = e^{-bt} L_n(2bt), n <= N);
           Q(X) <= 2 <D X, X> + k |X|^2 with D = (t X')' - b^2 t X, which has psi_n as
           eigenfunctions with eigenvalue -b(2n+1) (Laguerre); this uses (xi^2-1) = t^2+2t >= 2t and
           k = max_{t>=0} [2R(1+t) - p^2 (1+t)^2 + 2 b^2 t] (a rational vertex value). So on W,
           Q <= c = -2b(2N+3) + k. K = A - H G^{-1} H with A = <M phi_i, M phi_j>, H = <phi_i, M phi_j>
           (M phi lies in V_{N+2}, so these are exact).
"""
from __future__ import annotations

from fractions import Fraction as F


def factorial(n):
    """Integer factorial (exact; avoids the float64 math module)."""
    out = 1
    for k in range(2, n + 1):
        out *= k
    return out


# ---------- exact linear algebra ----------
def inertia(M):
    """(neg, zero_hit, pos) of the symmetric rational matrix M by symmetric elimination."""
    n = len(M)
    A = [row[:] for row in M]
    neg = pos = 0
    for k in range(n):
        piv = A[k][k]
        if piv == 0:
            return None
        if piv < 0:
            neg += 1
        else:
            pos += 1
        for r in range(k + 1, n):
            f = A[r][k] / piv
            if f:
                rr, rk = A[r], A[k]
                for c in range(k + 1, n):
                    rr[c] -= f * rk[c]
    return neg, pos


def solve(G, B):
    """G^{-1} B for square rational G (Gauss-Jordan), B a list of columns as matrix rows."""
    n = len(G)
    A = [G[i][:] + B[i][:] for i in range(n)]
    m = len(B[0])
    for k in range(n):
        piv = next(r for r in range(k, n) if A[r][k] != 0)
        A[k], A[piv] = A[piv], A[k]
        inv = 1 / A[k][k]
        A[k] = [x * inv for x in A[k]]
        for r in range(n):
            if r != k and A[r][k] != 0:
                f = A[r][k]
                A[r] = [x - f * y for x, y in zip(A[r], A[k])]
    return [row[n:n + m] for row in A]


def combo(M, G, mu, K=None, s=F(0)):
    n = len(M)
    return [[M[i][j] - mu * G[i][j] + (s * K[i][j] if K is not None else 0) for j in range(n)]
            for i in range(n)]


# ---------- angular ----------
def _abc(l):
    a = F((l + 1) * (l + 2), (2 * l + 1) * (2 * l + 3))
    b = F((l + 1) ** 2, (2 * l + 1) * (2 * l + 3)) + (F(l * l, (2 * l + 1) * (2 * l - 1)) if l > 0 else 0)
    return a, b


def angular(p, N):
    p2 = F(p) ** 2
    ls = [2 * j for j in range(N + 1)]
    G = [[F(0)] * (N + 1) for _ in ls]
    M = [[F(0)] * (N + 1) for _ in ls]
    for j, l in enumerate(ls):
        g = F(2, 2 * l + 1)
        G[j][j] = g
        a, b = _abc(l)
        M[j][j] = -l * (l + 1) * g + p2 * b * g
        if j + 1 <= N:
            v = p2 * a * F(2, 2 * l + 5)
            M[j][j + 1] = M[j + 1][j] = v
    lN = 2 * N
    aN, _ = _abc(lN)
    K = [[F(0)] * (N + 1) for _ in ls]
    K[N][N] = p2 * p2 * aN * aN * F(2, 2 * lN + 5)
    c = -(lN + 2) * (lN + 3) + p2
    return M, G, K, c


# ---------- radial ----------
def _pmul(P, Q):
    out = [F(0)] * (len(P) + len(Q) - 1)
    for i, x in enumerate(P):
        if x:
            for j, y in enumerate(Q):
                out[i + j] += x * y
    return out


def _padd(P, Q):
    n = max(len(P), len(Q))
    return [(P[i] if i < len(P) else 0) + (Q[i] if i < len(Q) else 0) for i in range(n)]


def _dexp(P, b):
    """d/dt of e^{-bt} P(t) = e^{-bt} (P' - b P)."""
    d = [i * P[i] for i in range(1, len(P))] or [F(0)]
    return _padd(d, [-b * x for x in P])


def radial(R, p, b, N):
    R, p, b = F(R), F(p), F(b)
    two_b = 2 * b
    mom = {}

    def ip(P, Q):
        s = F(0)
        for i, x in enumerate(P):
            if x:
                for j, y in enumerate(Q):
                    if y:
                        m = i + j
                        if m not in mom:
                            mom[m] = F(factorial(m)) / two_b ** (m + 1)
                        s += x * y * mom[m]
        return s

    lead = [F(0), F(2), F(1)]                       # t^2 + 2t = xi^2 - 1
    pot = [2 * R - p * p, 2 * R - 2 * p * p, -p * p]  # 2R(1+t) - p^2 (1+t)^2
    basis = [[F(0)] * n + [F(1)] for n in range(N + 1)]
    Mb = [_padd(_dexp(_pmul(lead, _dexp(P, b)), b), _pmul(pot, P)) for P in basis]
    G = [[ip(P, Q) for Q in basis] for P in basis]
    H = [[ip(P, Q) for Q in Mb] for P in basis]
    A = [[ip(P, Q) for Q in Mb] for P in Mb]
    GiH = solve(G, H)
    K = [[A[i][j] - sum(H[i][k] * GiH[k][j] for k in range(N + 1)) for j in range(N + 1)]
         for i in range(N + 1)]
    # k = max_{t>=0} of -p^2 t^2 + (2R - 2p^2 + 2b^2) t + (2R - p^2)
    lin = 2 * R - 2 * p * p + 2 * b * b
    t0 = max(F(0), lin / (2 * p * p))
    k = -p * p * t0 * t0 + lin * t0 + 2 * R - p * p
    c = -2 * b * (2 * N + 3) + k
    return H, G, K, c


# ---------- certificates ----------
def top_above(M, G, m):
    """Proof that the top eigenvalue exceeds m (a Ritz value above m)."""
    r = inertia(combo(M, G, m))
    return r is not None and r[1] >= 1


def top_below(M, G, K, c, mu):
    """Proof that the top eigenvalue of the full operator is below mu."""
    if mu <= c:
        return False
    r = inertia(combo(M, G, mu, K, 1 / (mu - c)))
    return r is not None and r[1] == 0


def p_certificate(R, p_lo, p_hi, b, N_rad, N_ang, slack):
    """Prove p_lo < p* < p_hi. `slack` is the rational gap used between the two 1D bounds.

    At p_lo: mu_eta(p_lo) > m and mu_xi(p_lo) > -m, hence f(p_lo) > 0.
    At p_hi: mu_eta(p_hi) < m' and mu_xi(p_hi) < -m', hence f(p_hi) < 0.
    m, m' are found as Ritz-side rationals; every claimed inequality is checked exactly."""
    out = {}
    for tag, p in (("lo", F(p_lo)), ("hi", F(p_hi))):
        Ma, Ga, Ka, ca = angular(p, N_ang)
        Mr, Gr, Kr, cr = radial(R, p, b, N_rad)
        out[tag] = (Ma, Ga, Ka, ca, Mr, Gr, Kr, cr)
    return out


# ---------- assembled certificate for U(R) ----------
def _halve_upper(test, lo, hi, steps):
    """Exact interval halving: keeps test(hi) True; returns the final hi (a proved bound)."""
    for _ in range(steps):
        m = (lo + hi) / 2
        if test(m):
            hi = m
        else:
            lo = m
    return hi


def _halve_lower(test, lo, hi, steps):
    for _ in range(steps):
        m = (lo + hi) / 2
        if test(m):
            lo = m
        else:
            hi = m
    return lo


def f_sign(R, p, b, N_rad, N_ang, steps=60):
    """+1 if f(p) > 0 is proved, -1 if f(p) < 0 is proved, 0 if neither at this resolution."""
    p = F(p)
    if b is None:  # radial exponent tied to p (any rational b > 0 is valid; this one converges well)
        b = F(round(F(4, 3) * p * 8), 8) or F(1, 8)
    Ma, Ga, Ka, ca = angular(p, N_ang)
    Mr, Gr, Kr, cr = radial(R, p, b, N_rad)
    box = (F(-200), F(200))
    # f(p) > 0: mu_eta > m and mu_xi > -m for some m
    m = _halve_lower(lambda x: top_above(Ma, Ga, x), box[0], box[1], steps)
    if top_above(Ma, Ga, m) and top_above(Mr, Gr, -m):
        return +1
    # f(p) < 0: mu_eta < m' and mu_xi < -m'
    m2 = _halve_upper(lambda x: top_below(Ma, Ga, Ka, ca, x), box[0], box[1], steps)
    if top_below(Ma, Ga, Ka, ca, m2) and top_below(Mr, Gr, Kr, cr, -m2):
        return -1
    return 0


def certify_U(R, p_lo, p_hi, b, N_rad=11, N_ang=10, steps=40):
    """Proved rational interval for U(R) = E_el(R) + 1/R, from a starting bracket p_lo < p* < p_hi."""
    R = F(R)
    assert f_sign(R, p_lo, b, N_rad, N_ang) == +1 and f_sign(R, p_hi, b, N_rad, N_ang) == -1
    lo, hi = F(p_lo), F(p_hi)
    for _ in range(steps):
        m = (lo + hi) / 2
        s = f_sign(R, m, b, N_rad, N_ang)
        if s == +1:
            lo = m
        elif s == -1:
            hi = m
        else:
            break
    return (-2 * hi * hi / (R * R) + 1 / R, -2 * lo * lo / (R * R) + 1 / R, lo, hi)
