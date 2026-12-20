#!/usr/bin/env python3
"""ASEP reading of the corpus Hecke algebra: exact probes A1-A8 (bean epic qou-asep).

Owner, 2026-11-30: "epxlore the ASEP too". Audit:
docs/audits/2026-11-30-asep-hecke-exploration.md. Origin: probe C8 in
computations/qns_nu_q_options_probe.py (PR #10495), which showed that the corpus
Hecke relation sigma^2 = (q - q^{-1}) sigma + 1 is the two-site asymmetric simple
exclusion process (ASEP) with hop ratio p/r = q^2, and that T = sigma/q is the only
stochastic normalisation.

All arithmetic is exact (sympy rationals / rational functions of q). The one
numerical check, A2c, evaluates a closed form at the proton pin in mpmath at 50
dps and compares it with the trace-convention registry. No float64 anywhere.

Basis of one site: |0> = hole, |1> = particle. Two sites: 00, 01, 10, 11.
Rates: right hop 10 -> 01 at p = 1, left hop 01 -> 10 at r = q^{-2}.

  A1  Hecke quadratic + braid relation on (C^2)^{x4}; sigma/q column-stochastic.
  A2  Markov forcing: a product weight K^{(x)n}, K = diag(1, t), gives a Markov trace
      on the ASEP representation iff t = q^2; then tr(sigma) = q^3/(q^2+1) = z_D.
      A2b: Markov property for every T_w, w in S_3 and S_4. A2c: tr(beta_Bor) at the
      proton pin equals the registry's convention-D value. A2d: y_(1^3) = 0.
  A3  Reflecting ASEP stationary state = blocking measure prod Q^{x eta_x}, and its
      partition function is the Gaussian binomial (Poincare polynomial of the
      Grassmannian coset), L <= 6, all N.
  A4  Spectral gap of reflecting ASEP is independent of N and equals the one-particle
      gap (1 + q^-2) - 2 q^-1 cos(pi/L) (q = 2 exact char-poly divisibility; L <= 6).
  A5  Self-duality (Schuetz 1997 / Borodin-Corwin-Sasamoto 2014) on a reflecting
      chain, k = 1 and k = 2 dual particles; k = 1 is Gaertner's microscopic Cole-Hopf.
  A6  Multi-species ASEP (3 species) satisfies the same Hecke + braid relations.
      A6b: with m local states the Markov property forces weights Q^k and z_m = q^m/[m]_q.
  A7  One open boundary (injection a, extraction g): type-B relation with sigma_1.
  A8  Symmetric gauge: two-site generator = XXZ with Delta = [2]_q/2.
  A9  The M_tower q-product prod(1 + x q^{-1-2m}) is the grand partition function of the
      A3 blocking measure with sites at half-integers; checked against li_2_q at the pin.
  A10 tr_D is the Bernoulli(rho_D) average of the return amplitude, rho_D = z_D/q.
"""
from __future__ import annotations

import itertools
import sys
from pathlib import Path

import sympy as sp
from sympy import kronecker_product as kp

_REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(_REPO / "tools" / "qou-substrate" / "python"))

fails: list[str] = []


def report(name: str, ok: bool) -> None:
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        fails.append(name)


def is_zero(M) -> bool:
    return all(sp.simplify(x) == 0 for x in M)


q = sp.Symbol("q", positive=True)
Q = q**2
P_R, R_L = sp.Integer(1), q**-2  # right / left hop rates

# ---------------------------------------------------------------- A1
U = sp.zeros(4, 4)  # minus the two-site generator (column convention: d/dt P = -U P)
U[2, 2] = P_R; U[1, 2] = -P_R  # 10 -> 01
U[1, 1] = R_L; U[2, 1] = -R_L  # 01 -> 10
SIG = sp.simplify((Q * sp.eye(4) - (Q + 1) / (P_R + R_L) * U) / q)
I2 = sp.eye(2)


def site_op(M2, i, n):
    """Two-site operator M2 acting on sites (i, i+1) of n sites."""
    out = sp.eye(1)
    j = 0
    while j < n:
        if j == i:
            out = kp(out, M2); j += 2
        else:
            out = kp(out, I2); j += 1
    return out


n4 = [site_op(SIG, i, 4) for i in range(3)]
ok = all(is_zero(s * s - (q - 1 / q) * s - sp.eye(16)) for s in n4)
ok &= is_zero(n4[0] * n4[1] * n4[0] - n4[1] * n4[0] * n4[1])
ok &= is_zero(n4[1] * n4[2] * n4[1] - n4[2] * n4[1] * n4[2])
ok &= is_zero(n4[0] * n4[2] - n4[2] * n4[0])
T = SIG / q
ok &= all(sp.simplify(sum(T[:, j]) - 1) == 0 for j in range(4))
s_ = sp.Symbol("s", positive=True)  # q = 1 + s > 1: every entry of sigma/q is >= 0
ok &= all(sp.factor(sp.together(x.subs(q, 1 + s_))).is_nonnegative for x in T)
report("A1 ASEP rep of H_4: Hecke quadratic, braid, far-commutation; sigma/q stochastic", ok)

# ---------------------------------------------------------------- A2
t = sp.Symbol("t", positive=True)
K = sp.diag(1, t)
Ptr = sp.zeros(2, 2)
for a in range(2):
    for b in range(2):
        Ptr[a, b] = sp.simplify(sum(SIG[2 * a + c, 2 * b + c] * K[c, c] for c in range(2)))
sols = sp.solve([Ptr[0, 1], Ptr[1, 0], Ptr[0, 0] - Ptr[1, 1]], t, dict=True)
ok = len(sols) == 1 and sp.simplify(sols[0][t] - Q) == 0
zD = q**3 / (q**2 + 1)
ok &= sp.simplify(Ptr[1, 1].subs(t, Q) / (1 + Q) - zD) == 0
report("A2 Markov property on ASEP space forces site fugacity t = q^2 = p/r and z = z_D", ok)

KD = sp.diag(1, Q)


def mtrace(M, n):
    W = sp.eye(1)
    for _ in range(n):
        W = kp(W, KD)
    return sp.simplify((W * M).trace() / (1 + Q) ** n)


def word_mat(word, gens, dim):
    M = sp.eye(dim)
    for g in word:
        M = M * gens[g]
    return M


def reduced_words(n):
    """One reduced word per permutation of S_n (bubble-sort words)."""
    out = {}
    for perm in itertools.permutations(range(n)):
        a, w = list(perm), []
        changed = True
        while changed:
            changed = False
            for i in range(n - 1):
                if a[i] > a[i + 1]:
                    a[i], a[i + 1] = a[i + 1], a[i]
                    w.append(i); changed = True
        out[perm] = w[::-1]
    return out


ok = True
for n in (3, 4):
    gens = [site_op(SIG, i, n) for i in range(n - 1)]
    dim = 2**n
    for w in reduced_words(n - 1).values():
        X = word_mat(w, gens, dim)
        ok &= sp.simplify(mtrace(X * gens[n - 2], n) - zD * mtrace(X, n)) == 0
report("A2b Markov property tr(x sigma_{n-1}) = z_D tr(x) for all T_w, w in S_{n-1}, n = 3, 4", ok)

g3 = [site_op(SIG, i, 3) for i in range(2)]
g3inv = [g - (q - 1 / q) * sp.eye(8) for g in g3]
bor = sp.eye(8)
for _ in range(3):
    bor = bor * g3[0] * g3inv[1]
tr_bor = sp.factor(mtrace(bor, 3))
h = q - 1 / q
def _run_a2c(tr_bor, q_sym) -> bool:
    try:
        import mpmath as mp
        from qou_substrate.constants import Q_50_DIGIT_STR

        with mp.workdps(max(80, mp.mp.dps)):
            val = sp.lambdify(q_sym, tr_bor, "mpmath")(mp.mpf(Q_50_DIGIT_STR))
            REG = mp.mpf("0.998562163836787265951")  # trace-convention registry, convention D
            ok_local = abs(val - REG) < mp.mpf(10) ** -20
            print("     tr_D(beta_Bor) closed form:", tr_bor)
            print("     at proton pin:", mp.nstr(val, 30))
            return ok_local
    except ImportError as e:  # pragma: no cover
        print("     skip (", e, ")")
        return False


ok = _run_a2c(tr_bor, q)
report("A2c ASEP grand-canonical trace of beta_Bor = registry convention-D value (1e-20)", ok)

# y_(1^3) = 0: the sign idempotent of H_3 acts as zero on (C^2)^{x3}
sgn = sp.zeros(8, 8)
for w in reduced_words(3).values():
    sgn += (-q) ** (-len(w)) * word_mat(w, g3, 8)
report("A2d q-antisymmetriser of H_3 vanishes on ASEP space (exclusion => y_(1^3) = 0)",
       is_zero(sgn))

# ---------------------------------------------------------------- A3/A4 reflecting chain


def configs(L, N):
    return [c for c in itertools.product((0, 1), repeat=L) if sum(c) == N]


def generator(L, N, pR, rL):
    cs = configs(L, N)
    idx = {c: i for i, c in enumerate(cs)}
    G = sp.zeros(len(cs), len(cs))  # row = from, col = to (row convention, rows sum 0)
    for c in cs:
        for x in range(L - 1):
            if c[x] == 1 and c[x + 1] == 0:
                d = list(c); d[x], d[x + 1] = 0, 1
                G[idx[c], idx[tuple(d)]] += pR; G[idx[c], idx[c]] -= pR
            if c[x] == 0 and c[x + 1] == 1:
                d = list(c); d[x], d[x + 1] = 1, 0
                G[idx[c], idx[tuple(d)]] += rL; G[idx[c], idx[c]] -= rL
    return cs, G


ok = True
for L in range(2, 7):
    for N in range(0, L + 1):
        cs, G = generator(L, N, P_R, R_L)
        pi = sp.Matrix([[Q ** sum(x * e for x, e in enumerate(c)) for c in cs]])
        ok &= is_zero(pi * G)
        Z = sp.expand(sum(pi))
        gb = sp.expand(Q ** (N * (N - 1) // 2) * sp.prod([(1 - Q ** (L - i)) for i in range(N)])
                       / sp.prod([(1 - Q ** (i + 1)) for i in range(N)]))
        ok &= sp.simplify(Z - gb) == 0
report("A3 reflecting ASEP stationary = blocking measure Q^{sum x eta_x}; Z = Q^{N(N-1)/2}[L,N]_Q", ok)

ok = True
lam = sp.Symbol("lam")
qv = sp.Integer(2)
for L in range(3, 7):
    _, G1 = generator(L, 1, 1, qv**-2)
    c1 = sp.Poly((-G1).charpoly(lam).as_expr() / lam, lam)  # nonzero one-particle eigenvalues
    for N in range(1, L):
        _, GN = generator(L, N, 1, qv**-2)
        cN = sp.Poly((-GN).charpoly(lam).as_expr(), lam)
        ok &= sp.rem(cN, c1, lam).is_zero  # one-particle spectrum contained
        import mpmath as mp
        mp.mp.dps = 40
        roots = [r for r in sp.Poly(cN, lam).nroots(n=40) if abs(r) > sp.Float("1e-30", 40)]
        gapN = min(sp.re(r) for r in roots)
        gap1 = 1 + qv**-2 - 2 * qv**-1 * sp.cos(sp.pi / L)
        ok &= abs(gapN - sp.N(gap1, 40)) < sp.Float("1e-30", 40)
hbar_q = (q - 1) / q  # corpus aether Planck quantum
ok &= sp.simplify((1 + q**-2 - 2 / q) - hbar_q**2) == 0  # L -> oo gap = (sqrt p - sqrt r)^2 = hbar_q^2
report("A4 reflecting ASEP gap is N-independent = (1+q^-2) - 2q^-1 cos(pi/L) (q=2, L<=6, 40 dps); L->oo gap = hbar_q^2", ok)

# ---------------------------------------------------------------- A5 duality


def duality_ok(L, k, D):
    cs = [c for N in range(L + 1) for c in configs(L, N)]
    idx = {c: i for i, c in enumerate(cs)}
    G = sp.zeros(len(cs), len(cs))
    for N in range(L + 1):
        cN, GN = generator(L, N, P_R, R_L)
        for i, a in enumerate(cN):
            for j, b in enumerate(cN):
                G[idx[a], idx[b]] = GN[i, j]
    ds, Gd = generator(L, k, R_L, P_R)  # dual: reversed asymmetry
    M = sp.Matrix([[D(e, xi) for xi in ds] for e in cs])
    return is_zero(G * M - M * Gd.T)


def D_bcs(eta, xi):
    """prod over dual positions x of (1 - eta_x) * Q^{-N_{>x}(eta)}, N_{>x} = particles right
    of x. The dual walkers sit on holes and move with the reversed asymmetry; the identity
    checked is G_eta D = D G_xi^T (generators in row convention G[from, to])."""
    out = sp.Integer(1)
    for x, e in enumerate(xi):
        if e:
            out *= (1 - eta[x]) * Q ** (-sum(eta[x + 1:]))
    return out


ok = duality_ok(5, 1, D_bcs) and duality_ok(5, 2, D_bcs) and duality_ok(4, 3, D_bcs)
report("A5 Schuetz/BCS self-duality on reflecting chain (L=5, k=1,2; L=4, k=3); k=1 = Gaertner Cole-Hopf", ok)

# ---------------------------------------------------------------- A6 multi-species


def multi_sigma(m):
    """m local states 0 < 1 < ... < m-1; each unordered pair {hi, lo} on two sites acts as
    the one-particle block of SIG, with (hi, lo) ~ 10 and (lo, hi) ~ 01."""
    S = sp.zeros(m * m, m * m)
    for a in range(m):
        for b in range(m):
            col = a * m + b
            if a == b:
                S[col, col] = SIG[0, 0]
            else:
                hi, lo = max(a, b), min(a, b)
                i10, i01 = hi * m + lo, lo * m + hi
                src = 2 if col == i10 else 1
                S[i01, col] = SIG[1, src]; S[i10, col] = SIG[2, src]
    return S


m = 3
S3 = multi_sigma(m)
I3 = sp.eye(m)
A_ = kp(S3, I3); B_ = kp(I3, S3)
ok = is_zero(S3 * S3 - (q - 1 / q) * S3 - sp.eye(m * m)) and is_zero(A_ * B_ * A_ - B_ * A_ * B_)
ok &= all(sp.simplify(sum((S3 / q)[:, j]) - 1) == 0 for j in range(m * m))
report("A6 3-species ASEP: Hecke + braid on (C^3)^{x3}; sigma/q stochastic", ok)

# A6b Markov forcing for m local states: weights forced to diag(1, Q, ..., Q^{m-1}) and
# z_m = q^m/[m]_q (HOMFLY sl_m point, tr(s^-1)/tr(s) = q^{-2m}); m = 2 is z_D.
ok = True
for m in (2, 3, 4):
    S = multi_sigma(m)
    ts = sp.symbols(f"t1:{m}", positive=True)
    w = [sp.Integer(1), *ts]
    P = sp.zeros(m, m)
    for a in range(m):
        for b in range(m):
            P[a, b] = sp.simplify(sum(S[a * m + c, b * m + c] * w[c] for c in range(m)))
    eqs = [P[i, j] for i in range(m) for j in range(m) if i != j]
    eqs += [P[i, i] - P[i + 1, i + 1] for i in range(m - 1)]
    sol = sp.solve(eqs, list(ts), dict=True)
    ok &= len(sol) == 1 and all(sp.simplify(sol[0][ts[k]] - Q ** (k + 1)) == 0 for k in range(m - 1))
    zm = sp.simplify(P[0, 0].subs(sol[0]) / sum(wi.subs(sol[0]) for wi in w))
    qint = (q**m - q**-m) / (q - 1 / q)
    ok &= sp.simplify(zm - q**m / qint) == 0
    ok &= sp.simplify((zm - (q - 1 / q)) / zm - q ** (-2 * m)) == 0
report("A6b m-state exclusion forces weights Q^k and z_m = q^m/[m]_q (sl_m point), m = 2,3,4; z_2 = z_D", ok)

# ---------------------------------------------------------------- A7 open boundary (type B)
al, ga = sp.symbols("alpha gamma", positive=True)
Bgen = sp.Matrix([[al, -ga], [-al, ga]])  # minus generator at site 0: 0 -> 1 at alpha, 1 -> 0 at gamma
ok_quad = is_zero(Bgen * Bgen - (al + ga) * Bgen)
s1 = SIG
lam0, mu0 = sp.symbols("lambda0 mu0")
s0 = kp(lam0 * sp.eye(2) + mu0 * Bgen, I2)
lhs = s0 * s1 * s0 * s1 - s1 * s0 * s1 * s0
solsB = sp.solve(list(sp.simplify(lhs)), [lam0, mu0], dict=True)
nontriv = [s for s in solsB if s.get(mu0, mu0) != 0]
print("     type-B solutions (lambda0, mu0):", nontriv)
report("A7 boundary generator B^2=(a+g)B; some s0 = l + m B (m != 0) obeys the type-B relation",
       ok_quad and len(nontriv) > 0)

# ---------------------------------------------------------------- A8 XXZ gauge
Dg = sp.diag(1, 1, q, 1)  # similarity on 01/10 to symmetrise (01 <-> 10 off-diagonals)
Us = sp.simplify(Dg * U * Dg.inv())
off = sp.sqrt(P_R * R_L)
ok = sp.simplify(Us[1, 2] - Us[2, 1]) == 0 and sp.simplify(-Us[1, 2] - off) == 0
Delta = sp.simplify((P_R + R_L) / (2 * off))
ok &= sp.simplify(Delta - (q + 1 / q) / 2) == 0
report("A8 symmetric gauge: ASEP pair = XXZ with Delta = (p+r)/(2 sqrt(pr)) = [2]_q/2", ok)

# ---------------------------------------------------------------- A9 tower q-product
# Stationary weights of A3 read from the right wall (y = L-1-x): Q^{sum x eta_x} is
# Q^{N(L-1)} Q^{-sum y eta_y}. With fugacity x per particle and sites at half-integers
# (y + 1/2), the grand partition function is prod_y (1 + x q^{-1-2y}); the M_tower term
# -Li_2^q(-x) = h ln prod_{m>=0} (1 + x q^{-1-2m}) (epic qou-mtwr) is h times its log.
xs = sp.Symbol("x", positive=True)
ok = True
for L in range(1, 7):
    Xi = 0
    for N in range(L + 1):
        cs, G = generator(L, N, P_R, R_L)
        w = [Q ** sum(x * e for x, e in enumerate(c)) for c in cs]
        ok &= is_zero(sp.Matrix([w]) * G)  # A3 again: these are the stationary weights
        Xi += sum(wi * Q ** (-N * (L - 1)) * (xs / q) ** N for wi in w)
    ok &= sp.simplify(Xi - sp.prod([1 + xs * q ** (-1 - 2 * y) for y in range(L)])) == 0
def _run_a9(ok_in: bool) -> bool:
    try:
        import mpmath as mp
        from qou_substrate.constants import Q_50_DIGIT_STR

        sys.path.insert(0, str(_REPO / "computations"))
        from _li_2_q_util import li_2_q

        with mp.workdps(max(80, mp.mp.dps)):
            q0 = mp.mpf(Q_50_DIGIT_STR)
            ok_local = ok_in
            for xv in (mp.mpf(1) / 2, mp.mpf(1) / 10):
                lnXi = mp.fsum(mp.log1p(xv * q0 ** (-1 - 2 * k)) for k in range(4000))
                lhs = -li_2_q(-xv, q0)
                ok_local &= abs(lhs - (q0 - 1 / q0) * lnXi) < mp.mpf(10) ** -45
            return ok_local
    except ImportError as e:  # pragma: no cover
        print("     skip (", e, ")")
        return False


ok = _run_a9(ok)
report("A9 ASEP blocking grand partition fn (half-integer sites) = prod(1+x q^{-1-2m}); "
       "-Li2^q(-x) = h ln Xi at proton pin (1e-45)", ok)

# ---------------------------------------------------------------- A10 trace = Bernoulli average
# K_D/(1+Q) = diag(1 - rho_D, rho_D) with rho_D = Q/(1+Q) = z_D/q, so the convention-D
# Markov trace is tr_D(x) = sum_eta mu_rho_D(eta) <eta|rho(x)|eta>: the average return
# amplitude under the Bernoulli product measure. Bernoulli(rho) is stationary for ASEP
# on a ring for EVERY rho; the Markov property (A2) selects rho_D.
rho = sp.Symbol("rho", positive=True)
rhoD = Q / (1 + Q)
ok = sp.simplify(rhoD - zD / q) == 0
ok &= is_zero(KD / (1 + Q) - sp.diag(1 - rhoD, rhoD))


def ring_generator(L, pR, rL):
    cs = list(itertools.product((0, 1), repeat=L))
    idx = {c: i for i, c in enumerate(cs)}
    G = sp.zeros(len(cs), len(cs))
    for c in cs:
        for x in range(L):
            y = (x + 1) % L
            if c[x] == 1 and c[y] == 0:
                d = list(c); d[x], d[y] = 0, 1
                G[idx[c], idx[tuple(d)]] += pR; G[idx[c], idx[c]] -= pR
            if c[x] == 0 and c[y] == 1:
                d = list(c); d[x], d[y] = 1, 0
                G[idx[c], idx[tuple(d)]] += rL; G[idx[c], idx[c]] -= rL
    return cs, G


for L in (3, 4, 5):
    cs, G = ring_generator(L, P_R, R_L)
    mu = sp.Matrix([[rho ** sum(c) * (1 - rho) ** (L - sum(c)) for c in cs]])
    ok &= is_zero(mu * G)
g3T = [g / q for g in g3]
stay = sp.simplify(mtrace(g3T[0], 3))
ok &= sp.simplify(stay - rhoD) == 0  # tr_D(T) = P_Bern(rho_D)(no move in one tick) = rho_D
report("A10 tr_D = Bernoulli(rho_D) average of return amplitude, rho_D = q^2/(1+q^2) = z_D/q; "
       "Bernoulli(rho) stationary on ring for all rho (L=3,4,5)", ok)

print("\nsummary:", "ALL PASS" if not fails else f"{len(fails)} FAIL: {fails}")
sys.exit(1 if fails else 0)
