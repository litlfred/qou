#!/usr/bin/env python3
"""Route B* item (iv), KMO route (bean qou-e81b, parent qou-ff5v): multispecies TAZRP
and the 3-D R (tetrahedron equation) as a candidate stochastic update on a 3-D lattice.

Audit: docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md §11 (pre-registration,
written before this file ran) and §12 (results). Sources: library/arxiv-1511.09168v2 §2.1
(n-TAZRP), library/arxiv-1602.04574v2 eq. (3.7), (3.10), (5.1) (3-D R). Symbolic sympy
and exact rationals only; no floats.

  T1  n-TAZRP per-bond lumpability (n = 2, 3; site occupancy <= 3): keeping the
      classes >= k0 is lumpable onto the 1-species TAZRP; keeping the classes <= k0
      (forgetting the large species) is NOT.
  T1b 1-species TAZRP on a ring (L = 3, 4; N = 1..4): the uniform law on each sector is
      stationary; the geometric site law gives J(rho) = rho + rho^2, J'' = 2 != 0.
  T2  3-D R from (3.7) on the conserved blocks (i+j, j+k) with i+j, j+k <= 2:
      transcription checks R^2 = 1 (eq. 3.10) and q = 0 equals the bijection (5.1);
      then 2-cycle products R_xy R_yx, which are invariant under every diagonal gauge
      (signed or positive) and every scalar normalisation: a negative one rules out
      any stochastic gauge. Outcome: negative only for q > 1 (pre-registered
      prediction fails for 0 < q < 1).
  T2c (post-registration, added after T2b) diagonal entries are gauge invariant up
      to a common scalar; block (1,1) has diagonal (q, -q), so R is stochastic in no
      gauge for any real q != 0.
  T4  3-D L-operator and M-operator (1509.09018 (3.2), (3.5)): transcription checked
      against the tetrahedron equation (3.12) on V^4 (x) F^2; each nontrivial block
      has diagonal (d, -d), d = +-q^s (stochastic in no gauge for real q != 0),
      trace 0 and det -1 (isospectral to the swap), and is monomial at q = 0.
"""
import itertools
import sys
from collections import defaultdict

import sympy as sp

fails = 0


def report(name, ok):
    global fails
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        fails += 1


# ---------------------------------------------------------------- T1
def multisets(n, maxocc):
    out = []
    for r in range(maxocc + 1):
        out += list(itertools.combinations_with_replacement(range(1, n + 1), r))
    return out


def tazrp_moves(alpha, beta):
    """(alpha, beta) -> list of (gamma, delta), each at rate 1: k smallest of beta move left."""
    b = sorted(beta)
    return [(tuple(sorted(alpha + tuple(b[:k]))), tuple(b[k:])) for k in range(1, len(b) + 1)]


def lump_ok(n, maxocc, f):
    """Per-bond lumpability onto the 1-species TAZRP of the counts f(site)."""
    for alpha in multisets(n, maxocc):
        for beta in multisets(n, maxocc):
            A, B = f(alpha), f(beta)
            rates = defaultdict(int)
            for g, d in tazrp_moves(alpha, beta):
                img = (f(g), f(d))
                if img != (A, B):
                    rates[img] += 1
            want = {(A + j, B - j): 1 for j in range(1, B + 1)}
            if dict(rates) != want:
                return False
    return True


ok = True
for n in (2, 3):
    for k0 in range(1, n + 1):
        ok &= lump_ok(n, 3, lambda s, k0=k0: sum(1 for x in s if x >= k0))
bad = True
for n in (2, 3):
    for k0 in range(1, n):
        bad &= not lump_ok(n, 3, lambda s, k0=k0: sum(1 for x in s if x <= k0))
report("T1 n-TAZRP: class >= k0 lumps onto 1-TAZRP (n=2,3, all k0); class <= k0 does not", ok and bad)

# ---------------------------------------------------------------- T1b
ok = True
for L in (3, 4):
    for N in range(1, 5):
        confs = [c for c in itertools.product(range(N + 1), repeat=L) if sum(c) == N]
        idx = {c: i for i, c in enumerate(confs)}
        inflow = [0] * len(confs)
        outflow = [0] * len(confs)
        for c in confs:
            for i in range(L):
                j = (i + 1) % L  # particles hop from site j to site i
                for k in range(1, c[j] + 1):
                    c2 = list(c); c2[j] -= k; c2[i] += k
                    inflow[idx[tuple(c2)]] += 1
                    outflow[idx[c]] += 1
        ok &= inflow == outflow
z = sp.Symbol("z", positive=True)  # fugacity, 0 < z < 1
# geometric site law P(r) = (1 - z) z^r; moments from the closed forms
# sum r z^r = z/(1-z)^2, sum r^2 z^r = z(1+z)/(1-z)^3 (checked by series below)
S1, S2 = z / (1 - z) ** 2, z * (1 + z) / (1 - z) ** 3
rr = sp.Symbol("r", integer=True, nonnegative=True)
ser1 = sp.series(S1, z, 0, 8).removeO() - sum(n * z**n for n in range(8))
ser2 = sp.series(S2, z, 0, 8).removeO() - sum(n * n * z**n for n in range(8))
ok &= sp.expand(ser1) == 0 and sp.expand(ser2) == 0
rho = sp.simplify((1 - z) * S1)
J = sp.simplify((1 - z) * (S2 + S1) / 2)
R_ = sp.Symbol("rho", positive=True)
Jrho = sp.simplify(J.subs(z, R_ / (1 + R_)))
ok &= sp.simplify(rho.subs(z, R_ / (1 + R_)) - R_) == 0
ok &= sp.simplify(Jrho - (R_ + R_**2)) == 0 and sp.diff(Jrho, R_, 2) == 2
report("T1b 1-TAZRP ring: uniform sectors stationary (L=3,4; N<=4); J(rho) = rho + rho^2, J'' = 2", ok)

# ---------------------------------------------------------------- T2
q = sp.Symbol("q")


def qp(m):  # (q^2; q^2)_m
    return sp.prod([1 - q ** (2 * l) for l in range(1, m + 1)]) if m > 0 else sp.Integer(1)


def qbin(m, j):
    if j < 0 or j > m:
        return sp.Integer(0)
    return sp.cancel(qp(m) / (qp(j) * qp(m - j)))


def R3(a, b, c, i, j, k):
    if a + b != i + j or b + c != j + k:
        return sp.Integer(0)
    tot = sp.Integer(0)
    for lam in range(0, j + 1):
        mu = b - lam
        if mu < 0 or mu > i:
            continue
        tot += ((-1) ** lam * q ** (i * (c - j) + (k + 1) * lam + mu * (mu - k))
                * sp.cancel(qp(c + mu) / qp(c)) * qbin(i, mu) * qbin(j, lam))
    return sp.expand(tot)


def block(s, t):
    basis = [(s - j, j, t - j) for j in range(0, min(s, t) + 1)]
    M = sp.Matrix(len(basis), len(basis), lambda x, y: R3(*basis[x], *basis[y]))
    return basis, M


ok_tr = True
neg_found = []
for s in range(0, 3):
    for t in range(0, 3):
        basis, M = block(s, t)
        ok_tr &= sp.simplify(M * M - sp.eye(len(basis))) == sp.zeros(len(basis), len(basis))
        M0 = M.subs(q, 0)
        for y, (i, j, k) in enumerate(basis):
            img = (j + max(i - k, 0), min(i, k), j + max(k - i, 0))
            col = [M0[x, y] for x in range(len(basis))]
            ok_tr &= col == [1 if basis[x] == img else 0 for x in range(len(basis))]
        for x in range(len(basis)):
            for y in range(x + 1, len(basis)):
                prod = sp.factor(M[x, y] * M[y, x])
                for qv in (sp.Rational(1, 2), sp.Integer(2)):
                    v = prod.subs(q, qv)
                    if v < 0:
                        neg_found.append(((s, t), basis[x], basis[y], qv, prod))
report("T2a transcription: R^2 = 1 on blocks (i+j, j+k) <= (2, 2), and R|_{q=0} = bijection (5.1)", ok_tr)
for nf in neg_found[:4]:
    print("   negative 2-cycle:", nf[0], nf[1], "<->", nf[2], "at q =", nf[3], ": R_xy R_yx =", nf[4])
# T2b, as PRE-REGISTERED (prediction: a negative 2-cycle product for generic q).
# Outcome recorded honestly: the products factor as (1 - q^2) * (positive), so they are
# negative for q > 1 (the corpus regime) and POSITIVE for 0 < q < 1. The prediction
# holds for q > 1 and FAILS for 0 < q < 1.
_, M11 = block(1, 1)
p11 = sp.factor(M11[0, 1] * M11[1, 0])
ok = any(n[3] == 2 for n in neg_found) and not any(n[3] == sp.Rational(1, 2) for n in neg_found)
ok &= sp.simplify(p11 - (1 - q**2)) == 0
report("T2b (pre-registered) 2-cycle sign = sign(1 - q^2): negative for q > 1; prediction FAILS for 0 < q < 1", ok)

# T2c, POST-REGISTRATION invariant (added after T2b's partial failure; an exact
# theorem, not a fit): diagonal entries are unchanged by every diagonal gauge
# (D M D^-1)_xx = M_xx, and a scalar c multiplies them all by c. Block (1,1) has
# diagonal entries q and -q, of opposite sign for every real q != 0, so no gauge and
# no scaling makes R nonnegative: R is stochastic in no gauge unless q = 0, where it
# is the permutation (5.1).
ok = sp.simplify(M11[0, 0] - q) == 0 and sp.simplify(M11[1, 1] + q) == 0
report("T2c (post-registration) block (1,1) diagonal = (q, -q): no gauge/scaling makes R stochastic for real q != 0", ok)


# ---------------------------------------------------------------- T4 (3-D L-operator)
# 1509.09018 eqs. (3.2), (3.5): L(z), M(z) on V (x) V (x) F. Built directly from the
# operator definitions; states are (i, j, m). Applied sparsely as dicts.
zz = sp.Symbol("z", nonzero=True)


MSIGN = [-1]  # M^{10}_{10} = -q k~ ; flipped to +1 only for the negative control


def LM_apply(kind, i, j, m):
    """Return {(a, b, m'): coeff} for L or M acting on v_i (x) v_j (x) |m>."""
    kq = (-q) ** m if kind == "L" else q ** m          # k or k~ on |m>
    if (i, j) == (0, 0):
        return {(0, 0, m): sp.Integer(1)}
    if (i, j) == (1, 1):
        return {(1, 1, m): sp.Integer(1)}
    if (i, j) == (1, 0):
        # L^{01}_{10} = z a+ ; L^{10}_{10} = q k  (M: -q k~)
        return {(0, 1, m + 1): zz, (1, 0, m): (q if kind == "L" else MSIGN[0] * q) * kq}
    # (i, j) == (0, 1): L^{10}_{01} = z^-1 a- ; L^{01}_{01} = k (M: k~)
    out = {(0, 1, m): kq}
    if m >= 1:
        out[(1, 0, m - 1)] = (1 - q ** (2 * m)) / zz
    return out


def apply_op(state_vec, kind, v1, v2, f, zval):
    """Apply L/M acting on V-slots v1, v2 and Fock slot f of a sparse vector."""
    out = defaultdict(lambda: sp.Integer(0))
    for st, c in state_vec.items():
        st = list(st)
        for (a, b, m2), w in LM_apply(kind, st[v1], st[v2], st[f]).items():
            new = st.copy(); new[v1], new[v2], new[f] = a, b, m2
            out[tuple(new)] += c * w.subs(zz, zval)
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}


# Tetrahedron equation (3.12) on V^4 (x) F^2, slots: 1,2,3,4 = V; 5,6 = F (0-indexed 0..5)
z1, z2, z3, z4 = sp.symbols("z1:5", nonzero=True)


def tetra_ok():
    ok = True
    for vs in itertools.product((0, 1), repeat=4):
        for m5 in (0, 1):
            for m6 in (0, 1):
                v0 = {tuple(vs) + (m5, m6): sp.Integer(1)}
                l = apply_op(v0, "L", 1, 3, 4, z2 / z4)
                l = apply_op(l, "L", 0, 2, 4, z1 / z3)
                l = apply_op(l, "M", 2, 3, 5, z3 / z4)
                l = apply_op(l, "M", 0, 1, 5, z1 / z2)
                r = apply_op(v0, "M", 0, 1, 5, z1 / z2)
                r = apply_op(r, "M", 2, 3, 5, z3 / z4)
                r = apply_op(r, "L", 0, 2, 4, z1 / z3)
                r = apply_op(r, "L", 1, 3, 4, z2 / z4)
                keys = set(l) | set(r)
                ok &= all(sp.simplify(l.get(k, 0) - r.get(k, 0)) == 0 for k in keys)
    return ok


ok = tetra_ok()
MSIGN[0] = 1
ok &= not tetra_ok()  # negative control: flipping the sign in M breaks (3.12)
MSIGN[0] = -1
report("T4-tr transcription: L, M from (3.2)/(3.5) satisfy the tetrahedron equation (3.12) on V^4 (x) F^2 (Fock inputs <= 1); sign-flip control fails", ok)

# Blocks of L: basis x = (1,0,s-1), y = (0,1,s); column = from-state
ok_a = ok_b = ok_c = True
for kind in ("L", "M"):
    for sblk in range(1, 6):
        x, y = (1, 0, sblk - 1), (0, 1, sblk)
        cx, cy = LM_apply(kind, *x), LM_apply(kind, *y)
        ok_a &= set(cx) <= {x, y} and set(cy) <= {x, y}   # block closure (reading of (3.5))
        B = sp.Matrix([[cx.get(x, 0), cy.get(x, 0)], [cx.get(y, 0), cy.get(y, 0)]])
        d0, d1 = sp.expand(B[0, 0]), sp.expand(B[1, 1])
        ok_a &= sp.simplify(d0 + d1) == 0 and d1 != 0      # diagonal (d, -d), d != 0 for q != 0
        ok_b &= sp.simplify(B.trace()) == 0 and sp.simplify(B.det() + 1) == 0
        B0 = B.subs(q, 0)
        ok_c &= B0[0, 0] == 0 and B0[1, 1] == 0 and B0[0, 1] != 0 and B0[1, 0] != 0
report("T4a L and M blocks (s = 1..5) close on {(1,0,s-1),(0,1,s)} with diagonal entries (d, -d), d = +-q^s != 0: stochastic in no gauge for real q != 0", ok_a)
report("T4b every block has trace 0, det -1 for all q (isospectral to the swap)", ok_b)
report("T4c at q = 0 every block is monomial (zero diagonal): a permutation after the z-gauge", ok_c)

print(f"\n{'ALL PASS' if fails == 0 else str(fails) + ' FAIL'}")
sys.exit(1 if fails else 0)
