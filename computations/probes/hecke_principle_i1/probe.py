"""Exact probe: does a Hecke self-braiding (H) force exclusion on the level space (I1)?

See PREREGISTRATION.md (committed before this file first ran). sympy, exact.
"""
import itertools, sys, time
import sympy as sp

q = sp.symbols('q', positive=True)
h = q - 1/q

def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = sp.kronecker_product(out, m)
    return out

def braid_hecke_ok(R, L):
    I = sp.eye(L)
    R12, R23 = kron(R, I), kron(I, R)
    ybe = sp.simplify(R12*R23*R12 - R23*R12*R23) == sp.zeros(L**3, L**3)
    hk = sp.simplify(R*R - h*R - sp.eye(L*L)) == sp.zeros(L*L, L*L)
    return ybe, hk

def idx(i, j, L):
    return i*L + j

def minus_channel(R, L):
    """Basis of the -q^{-1} eigenspace."""
    return (R + sp.eye(L*L)/q).nullspace(simplify=True)

def excluded_levels(R, L):
    ns = minus_channel(R, L)
    res = {}
    for m in range(L):
        res[m] = all(sp.simplify(v[idx(m, m, L)]) == 0 for v in ns)
    return len(ns), res

def standard_super(L, odd):
    """Standard gl(m|n) Hecke symmetry, parity p_i = 1 for i in odd."""
    p = [1 if i in odd else 0 for i in range(L)]
    R = sp.zeros(L*L, L*L)
    for i in range(L):
        for j in range(L):
            col = idx(i, j, L)
            if i == j:
                R[col, col] = q if p[i] == 0 else -1/q
            elif i < j:
                R[idx(j, i, L), col] = (-1)**(p[i]*p[j])
            else:
                R[idx(j, i, L), col] = (-1)**(p[i]*p[j])
                R[col, col] = h
    return R

print("== Q1: standard super Hecke symmetries")
for L, odd in [(2, ()), (2, (1,)), (3, ()), (3, (1,))]:
    R = standard_super(L, set(odd))
    ybe, hk = braid_hecke_ok(R, L)
    rk, exc = excluded_levels(R, L)
    print(f"L={L} odd={odd}: braid={ybe} hecke={hk} rank(-1/q channel)={rk} exclusion per level={exc}")

print("\n== Q2/Q3: L=2, full admissible family (weight-preserving, braid, Hecke)")
a, b, p_, r_, s_, t_ = sp.symbols('a b p r s t')
L = 2
R = sp.zeros(4, 4)
R[idx(0,0,L), idx(0,0,L)] = a
R[idx(1,1,L), idx(1,1,L)] = b
# block on span{v0v1, v1v0}: columns = images
R[idx(0,1,L), idx(0,1,L)] = p_; R[idx(1,0,L), idx(0,1,L)] = s_
R[idx(0,1,L), idx(1,0,L)] = r_; R[idx(1,0,L), idx(1,0,L)] = t_
I = sp.eye(2)
eqs = list((R*R - h*R - sp.eye(4))) + list(kron(R, I)*kron(I, R)*kron(R, I) - kron(I, R)*kron(R, I)*kron(I, R))
eqs = [sp.numer(sp.together(sp.expand(e))) for e in eqs]
eqs = [e for e in eqs if e != 0]
sols = sp.solve(eqs, [a, b, p_, r_, s_, t_], dict=True)
inv = []
for sol in sols:
    Rs = R.subs(sol)
    if sp.simplify(Rs.det()) == 0:
        continue
    rk, exc = excluded_levels(Rs, L)
    print(f"solution {sol}: rank(-1/q)={rk} exclusion={exc}")
    inv.append((rk, exc))
print("Q3 check: every solution with rank(-1/q channel) = 1 has exclusion on both levels:",
      all(all(e.values()) for rk, e in inv if rk == 1))

print("\n== Q4: L=3 multiparameter family (generic c_ij), even levels")
c01, c02, c12 = sp.symbols('c01 c02 c12', nonzero=True)
c = {(0,1): c01, (0,2): c02, (1,2): c12}
L = 3
R = sp.zeros(9, 9)
for i in range(L):
    for j in range(L):
        col = idx(i, j, L)
        if i == j:
            R[col, col] = q
        elif i < j:
            R[idx(j, i, L), col] = c[(i, j)]
        else:
            R[idx(j, i, L), col] = 1/c[(j, i)]
            R[col, col] = h
ybe, hk = braid_hecke_ok(R, L)
rk, exc = excluded_levels(R, L)
print(f"braid={ybe} hecke={hk} rank(-1/q)={rk} exclusion={exc}")

print("\n== Q2 cross-check: Groebner basis of the L=2 system at q = 2 (exact rationals)")
L = 2
a, b, p_, r_, s_, t_, z = sp.symbols('a b p r s t z')
R = sp.zeros(4, 4)
R[idx(0,0,L), idx(0,0,L)] = a; R[idx(1,1,L), idx(1,1,L)] = b
R[idx(0,1,L), idx(0,1,L)] = p_; R[idx(1,0,L), idx(0,1,L)] = s_
R[idx(0,1,L), idx(1,0,L)] = r_; R[idx(1,0,L), idx(1,0,L)] = t_
I = sp.eye(2)
qq = sp.Integer(2); hh = qq - 1/qq
E2 = list(R*R - hh*R - sp.eye(4)) + list(kron(R, I)*kron(I, R)*kron(R, I) - kron(I, R)*kron(R, I)*kron(I, R))
E2 = [sp.expand(e) for e in E2 if sp.expand(e) != 0] + [z*R.det() - 1]
G = sp.groebner(E2, z, s_, r_, t_, p_, a, b, order='lex')
print("Groebner basis (lex, z eliminates det = 0):")
for g in G.exprs:
    if not g.has(z):
        print("  ", sp.factor(g))
