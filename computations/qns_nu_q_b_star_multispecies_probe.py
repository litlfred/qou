#!/usr/bin/env python3
"""Route B* item (iv) for nu_q (bean qou-ff5v, parent qou-jvlg): from a 1-D density
to a vector velocity via the multi-species (higher-rank Hecke, U_q(gl_N)
stochastic R-matrix) lifts of the two readings R1, R2 of the crossing.

Audit: docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md
Builds on: docs/audits/2026-11-30-qns-nu-q-route-b-star.md (K1-K15) and the
ASEP child computations/asep_hecke_probe.py (PR #10498), check A6 (the
multi-species sigma satisfies Hecke + braid). Neither is redone here.

All arithmetic symbolic (sympy). No floating point. PASS/FAIL per check;
non-zero exit on any FAIL.

Local states 0 < 1 < ... < m-1 (0 = hole, m-1 particle species; N = m in
U_q(gl_N)). Two-site basis index a*m + b (left a, right b); column = from-state.

  R2 (Hecke-faithful, sigma/q): for a pair {hi, lo}, (hi, lo) -> (lo, hi) with
     prob 1, (lo, hi) -> (hi, lo) with prob q^-2; equal species stay. This is
     the A6 convention of asep_hecke_probe.py.
  R1 (corpus prop:hecke-markov-transition): K = p_+ id + p_- P, P = site swap
     (species-blind stirring).

Checks
  V1  R2 bond T_m is column-stochastic and sigma = q T_m satisfies the corpus
      quadratic relation, m = 2..5 (braid: A6 of PR #10498, not redone).
  V2  Left-right symmetrisation: (T_m + P T_m P)/2 = 1 + s (P - 1),
      s = (1 + q^-2)/2 = [2]_q/(2q): the symmetric part of the Hecke tick is
      species-blind stirring at the R2-Poisson rate of K5. R1 is already
      species-blind: K = 1 + p_- (P - 1).
  V3  Per-bond lumpability (exact, every threshold k = 1..m-1, m = 2..5, R1 and
      R2): with pi_k(a) = [a >= k] and Pi_k the two-site lumping matrix,
      Pi_k T_m = T_2 Pi_k and Pi_k K_m = K_2 Pi_k (control: the non-threshold
      lumping a -> [a == 1], m = 3, fails for R2 and holds for R1). Since it holds per bond, it
      holds for every product and sum of bond operators: every clock
      (Poisson, brickwork, BGK-as-bond-update), every lattice length, open or
      ring. So each cumulative class eta_{>=k} evolves EXACTLY as the 1-D model
      of route B*, and its transport number is the 1-D g(q) of K3-K6.
  V4  Explicit full-chain check of V3: ring L = 4, m = 3 (81 states) and open
      chain L = 3, m = 4 (64 states), Poisson generator G = sum_b (T_b - 1),
      R2: Pi G_m = G_2 Pi for k = 1, 2 (and 3 for m = 4).
  V5  Euler flux. The class >= k is single-species ASEP; on a ring the uniform
      law on each particle-number sector is stationary (checked L = 5, all
      sectors). Translation-invariant ergodic stationary laws of ASEP on Z are
      Bernoulli (Liggett; record only), so J_k = (1 - q^-2) R_k (1 - R_k),
      R_k = sum_{a>=k} rho_a. Species currents j_a = J_a - J_{a+1}. For m = 3, 4
      the Jacobian d j / d rho has eigenvalues (1 - q^-2)(1 - 2 R_k) and the
      cumulative densities R_k are Riemann invariants: the Euler system is
      m - 1 UNCOUPLED Burgers equations. Characteristic speeds are distinct
      and ordered (anisotropic in species space), all along the one axis.
  V6  Linear closure of the symmetric (stirring) part, ring L = 4, m = 3:
      G_stir eta_a(x) = s (eta_a(x+1) + eta_a(x-1) - 2 eta_a(x)) for every
      species a and site x (control: the full R2 generator does not close).
      So the weak-asymmetry diffusion matrix is
      D = (dx^2/dt) s I_{m-1} in rho coordinates, and also in R coordinates
      (D proportional to I is invariant under every linear change). R1:
      D = (dx^2/dt) p_- I_{m-1}. Isotropic in species space, N-independent.
  V7  Fair coin persists: every diagonal entry at q = 1 is p_-(1) = 1/2 (R1)
      and s(1) = 1 (R2), for every m. No entry equals hbar_q/2 identically.
  V8  KPZ coupling of each component: d^2 J_k / d R_k^2 = -2 (1 - q^-2), zero
      iff q = 1. By V3 each class is exactly 1-D ASEP; at fixed q != 1 its
      current variance grows as t^(2/3) (Balazs-Seppalainen 2010; record only),
      so the Green-Kubo diffusivity diverges and no finite viscosity tensor
      exists at fixed q > 1 in 1-D. A finite D exists only in the weakly
      asymmetric scaling, where it is s I (V6).
  V9  Nelson mass per component (owner "Let B* decide"): D = hbar_q/(2m) with
      the V6 diagonal entry reproduces the 1-D m_N of K15 for every component
      and every m: the lift adds no new mass constraint.
  V10 V3 holds as an identity in an arbitrary left-hop probability x, including
      x = 0, the n-species TASEP on a 1-D ring. Kuniba-Maruyama-Okado build that
      model's stationary measures from the 3-D R (tetrahedron equation); this is
      cited from records only, not read. So that model is also N - 1 exact copies
      of 1-D TASEP.
"""
import itertools
import sys

import sympy as sp

fails = 0


def report(name, ok):
    global fails
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        fails += 1


def is_zero_mat(M):
    return all(sp.simplify(e) == 0 for e in M)


q = sp.Symbol("q", positive=True)
hbar = (q - 1) / q
pp, pm = q**2 / (q**2 + 1), 1 / (q**2 + 1)
s = (1 + q**-2) / 2


def T_R2(m):
    T = sp.zeros(m * m, m * m)
    for a in range(m):
        for b in range(m):
            col = a * m + b
            if a == b:
                T[col, col] = 1
            elif a > b:  # (hi, lo): hop to (lo, hi) with prob 1
                T[b * m + a, col] = 1
            else:  # (lo, hi): to (hi, lo) with prob q^-2
                T[b * m + a, col] = q**-2
                T[col, col] = 1 - q**-2
    return T


def swap(m):
    P = sp.zeros(m * m, m * m)
    for a in range(m):
        for b in range(m):
            P[b * m + a, a * m + b] = 1
    return P


def K_R1(m):
    return pp * sp.eye(m * m) + pm * swap(m)


def lump2(m, k):
    Pi = sp.zeros(4, m * m)
    for a in range(m):
        for b in range(m):
            Pi[int(a >= k) * 2 + int(b >= k), a * m + b] = 1
    return Pi


# ---------------------------------------------------------------- V1
ok = True
for m in range(2, 6):
    T = T_R2(m)
    ok &= all(sp.simplify(sum(T[:, j]) - 1) == 0 for j in range(m * m))
    S = q * T
    ok &= is_zero_mat(S * S - (q - 1 / q) * S - sp.eye(m * m))
report("V1 R2 multi-species bond: stochastic, Hecke quadratic, m = 2..5", ok)

# ---------------------------------------------------------------- V2
ok = True
for m in range(2, 6):
    T, P = T_R2(m), swap(m)
    ok &= is_zero_mat((T + P * T * P) / 2 - (sp.eye(m * m) + s * (P - sp.eye(m * m))))
    ok &= is_zero_mat(K_R1(m) - (sp.eye(m * m) + pm * (P - sp.eye(m * m))))
ok &= sp.simplify(s - (q + 1 / q) / (2 * q)) == 0
report("V2 symmetric part of the Hecke tick = species-blind stirring at s = [2]_q/(2q); R1 = stirring at p_-", ok)

# ---------------------------------------------------------------- V3
ok = True
T2, K2 = T_R2(2), K_R1(2)
for m in range(2, 6):
    for k in range(1, m):
        Pi = lump2(m, k)
        ok &= is_zero_mat(Pi * T_R2(m) - T2 * Pi)
        ok &= is_zero_mat(Pi * K_R1(m) - K2 * Pi)
# negative control: a non-threshold lumping (pi(a) = [a == 1], m = 3) is NOT
# lumpable for R2 (species order matters), but IS for species-blind R1.
Pi_bad = sp.zeros(4, 9)
for a in range(3):
    for b in range(3):
        Pi_bad[int(a == 1) * 2 + int(b == 1), a * 3 + b] = 1
ok &= not is_zero_mat(Pi_bad * T_R2(3) - T2 * Pi_bad)
ok &= is_zero_mat(Pi_bad * K_R1(3) - K2 * Pi_bad)
report("V3 per-bond lumpability Pi_k T_m = T_2 Pi_k (R2) and Pi_k K_m = K_2 Pi_k (R1), all k, m = 2..5", ok)


# ---------------------------------------------------------------- V4
def chain_gen(m, L, ring, bond):
    """Poisson generator sum_b (B_b - 1) on m^L states, configs as tuples."""
    confs = list(itertools.product(range(m), repeat=L))
    idx = {c: i for i, c in enumerate(confs)}
    n = len(confs)
    G = sp.zeros(n, n)
    bonds = [(i, (i + 1) % L) for i in range(L if ring else L - 1)]
    for (x, y) in bonds:
        for c in confs:
            a, b = c[x], c[y]
            col = idx[c]
            for a2 in range(m):
                for b2 in range(m):
                    w = bond[a2 * m + b2, a * m + b]
                    if w == 0:
                        continue
                    c2 = list(c); c2[x], c2[y] = a2, b2
                    G[idx[tuple(c2)], col] += w
            G[col, col] -= 1
    return G, confs


def lumpL(m, k, confs, confs2):
    idx2 = {c: i for i, c in enumerate(confs2)}
    Pi = sp.zeros(len(confs2), len(confs))
    for j, c in enumerate(confs):
        Pi[idx2[tuple(int(a >= k) for a in c)], j] = 1
    return Pi


ok = True
for (m, L, ring) in ((3, 4, True), (4, 3, False)):
    Gm, cm = chain_gen(m, L, ring, T_R2(m))
    G2, c2 = chain_gen(2, L, ring, T2)
    for k in range(1, m):
        Pi = lumpL(m, k, cm, c2)
        ok &= is_zero_mat(Pi * Gm - G2 * Pi)
report("V4 full-chain lumpability: ring L=4 m=3, open L=3 m=4, Poisson generator", ok)

# ---------------------------------------------------------------- V5
G2r, c2r = chain_gen(2, 5, True, T2)
ok = True
for n in range(0, 6):
    v = sp.Matrix([1 if sum(c) == n else 0 for c in c2r])
    ok &= is_zero_mat(G2r * v)
for m in (3, 4):
    rho = sp.symbols(f"rho1:{m}", positive=True)
    R = [sum(rho[a - 1] for a in range(k, m)) for k in range(1, m)]  # R_1..R_{m-1}
    J = [(1 - q**-2) * Rk * (1 - Rk) for Rk in R]
    j = [J[a] - (J[a + 1] if a + 1 < m - 1 else 0) for a in range(m - 1)]
    A = sp.Matrix(m - 1, m - 1, lambda i, l: sp.diff(j[i], rho[l]))
    # change to R coordinates: R = M rho
    M = sp.Matrix(m - 1, m - 1, lambda i, l: 1 if l >= i else 0)
    AR = sp.simplify(M * A * M.inv())
    target = sp.diag(*[(1 - q**-2) * (1 - 2 * Rk) for Rk in R])
    ok &= is_zero_mat(AR - target)
report("V5 Euler: uniform sectors stationary (ring L=5); j = J_a - J_{a+1}; Jacobian diagonal in R_k, speeds (1-q^-2)(1-2R_k), m = 3, 4", ok)

# ---------------------------------------------------------------- V6
m, L = 3, 4
P3 = swap(3)
Gs, cs = chain_gen(m, L, True, sp.eye(9) + s * (P3 - sp.eye(9)))
ok = True
for a in range(1, m):
    for x in range(L):
        f = sp.Matrix([1 if c[x] == a else 0 for c in cs])
        lap = sp.Matrix([(1 if c[(x + 1) % L] == a else 0) + (1 if c[(x - 1) % L] == a else 0)
                         - 2 * (1 if c[x] == a else 0) for c in cs])
        # backward generator acts on functions: (G^T f)
        ok &= is_zero_mat(Gs.T * f - s * lap)
Gk, _ = chain_gen(m, L, True, K_R1(3))
for a in range(1, m):
    f = sp.Matrix([1 if c[0] == a else 0 for c in cs])
    lap = sp.Matrix([(1 if c[1] == a else 0) + (1 if c[L - 1] == a else 0) - 2 * (1 if c[0] == a else 0) for c in cs])
    ok &= is_zero_mat(Gk.T * f - pm * lap)
# negative control: the full R2 generator does NOT close linearly (Burgers term)
Gfull, _ = chain_gen(m, L, True, T_R2(3))
f = sp.Matrix([1 if c[0] == 2 else 0 for c in cs])
lap = sp.Matrix([(1 if c[1] == 2 else 0) + (1 if c[L - 1] == 2 else 0) - 2 * (1 if c[0] == 2 else 0) for c in cs])
ok &= not is_zero_mat(Gfull.T * f - s * lap)
report("V6 stirring closes linearly: G eta_a(x) = s Laplacian eta_a(x) (R2 sym. part), p_- Laplacian (R1); D = g I", ok)

# ---------------------------------------------------------------- V7
ok = sp.simplify(pm.subs(q, 1) - sp.Rational(1, 2)) == 0 and sp.simplify(s.subs(q, 1) - 1) == 0
ok &= sp.simplify(pm - hbar / 2) != 0 and sp.simplify(s - hbar / 2) != 0
report("V7 diagonal entries at q=1: 1/2 (R1), 1 (R2) for every m; neither equals hbar_q/2 identically", ok)

# ---------------------------------------------------------------- V8
Rk = sp.Symbol("R", positive=True)
d2 = sp.diff((1 - q**-2) * Rk * (1 - Rk), Rk, 2)
ok = sp.simplify(d2 + 2 * (1 - q**-2)) == 0 and sp.solve(sp.Eq(d2, 0), q) == [1]
report("V8 KPZ coupling d^2J_k/dR_k^2 = -2(1-q^-2), zero iff q = 1", ok)

# ---------------------------------------------------------------- V9
dx, dt, mass = sp.symbols("dx dt m", positive=True)
ok = True
for g in (pm, s):
    mN = sp.solve(sp.Eq(dx**2 / dt * g, hbar / (2 * mass)), mass)[0]
    ok &= sp.simplify(mN - hbar * dt / (2 * dx**2 * g)) == 0
    # consistency with m_PV = T_q dt^2/dx^2, T_q = hbar: dt = 1/(2g), m = hbar/(4 g^2 dx^2)
    sol = sp.solve(sp.Eq(mN, hbar * dt**2 / dx**2), dt)
    ok &= len(sol) == 1 and sp.simplify(sol[0] - 1 / (2 * g)) == 0
report("V9 per-component Nelson mass = 1-D K15 value (m = hbar_q/(4 g^2 dx^2) at consistency); lift adds no constraint", ok)

# ---------------------------------------------------------------- V10
# Lumpability for an ARBITRARY left-hop probability x in [0, 1] (x = q^-2 is R2;
# x = 0 is the totally asymmetric point, the n-species TASEP whose stationary
# measures Kuniba-Maruyama-Okado build from the 3-D R / tetrahedron equation).
x = sp.Symbol("x", nonnegative=True)
ok = True
for m in range(2, 6):
    Tx = T_R2(m).subs(q, 1 / sp.sqrt(x))
    T2x = T_R2(2).subs(q, 1 / sp.sqrt(x))
    ok &= all(sp.simplify(sum(Tx[:, j]) - 1) == 0 for j in range(m * m))
    for k in range(1, m):
        Pi = lump2(m, k)
        ok &= is_zero_mat(Pi * Tx - T2x * Pi)
        ok &= is_zero_mat((Pi * Tx - T2x * Pi).subs(x, 0))
report("V10 lumpability for every left-hop prob x (incl. x = 0, multispecies TASEP), m = 2..5", ok)

print(f"\n{'ALL PASS' if fails == 0 else str(fails) + ' FAIL'}")
sys.exit(1 if fails else 0)
