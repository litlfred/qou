#!/usr/bin/env python3
"""Discrete quantum pressure on every level of the Hecke tower (issue #10959).

Exact rational arithmetic (fractions.Fraction) throughout; no float, no witness.
Tests the preregistered expectations E1-E5 in
docs/audits/2026-12-03-tower-quantum-pressure/PREREGISTRATION.md.

Graph: Bratteli diagram of H_0 ⊂ H_1 ⊂ ..., up edges λ -> λ+□ (induction),
down edges reversed (restriction). Truncation: at most N rows (U_q(sl_N)).
Pressure Q_A = -(Δa)_A / a_A with unit conductances on the directed edge set.
q is a generic rational test value (not the physical q0): the claims are
identities in q, so any generic value tests them.
"""
from fractions import Fraction as Fr
from math import factorial  # float64-ok: integer factorial only, used as Fraction numerator
import sys

Q = Fr(11, 10)


def qint(n):
    return (Q**n - Q**(-n)) / (Q - 1 / Q)


def partitions(n, maxrows):
    def gen(n, maxpart, rows):
        if n == 0:
            yield ()
            return
        if rows == 0:
            return
        for p in range(min(n, maxpart), 0, -1):
            for rest in gen(n - p, p, rows - 1):
                yield (p,) + rest
    return list(gen(n, n, maxrows))


def boxes(lam):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])] if lam else []
    for i, r in enumerate(lam):
        for j in range(r):
            yield i, j, j - i, (r - j - 1) + (conj[j] - i - 1) + 1


def dimq(lam, N):
    v = Fr(1)
    for _, _, c, h in boxes(lam):
        v *= qint(N + c) / qint(h)
    return v


def fdim(lam):
    n = sum(lam)
    h = 1
    for *_, hk in boxes(lam):
        h *= hk
    return Fr(factorial(n), h)


def up(lam, N):
    out = []
    lam = list(lam)
    for i in range(len(lam) + 1):
        if i == len(lam):
            if len(lam) < N:
                out.append(tuple(lam + [1]))
        elif i == 0 or lam[i - 1] > lam[i]:
            m = lam[:]
            m[i] += 1
            out.append(tuple(m))
    return out


def down(lam):
    out = []
    for i in range(len(lam)):
        if i == len(lam) - 1 or lam[i] > lam[i + 1]:
            m = list(lam)
            m[i] -= 1
            out.append(tuple(r for r in m if r > 0))
    return out


def qp(a_self, a_nbrs):
    return -sum(x - a_self for x in a_nbrs) / a_self


checks = []


def check(name, ok, detail=""):
    checks.append(ok)
    print(("PASS " if ok else "FAIL ") + name + (" : " + detail if detail else ""))


NMAX = 9
for N in (2, 3, 4):
    e1 = e3 = True
    ranges = []
    for n in range(0, NMAX):
        lv = partitions(n, N)
        forces = set()
        for lam in lv:
            ups = up(lam, N)
            # E1: quantum-dimension amplitude, eigenvalue [N]_q
            Qd = qp(dimq(lam, N), [dimq(m, N) for m in ups])
            e1 &= Qd == len(ups) - qint(N)
            # E2/E3: Markov weights omega = dim_q / [N]_q^n, restriction with f
            om = lambda m: dimq(m, N) / qint(N) ** sum(m)
            Qup = qp(om(lam), [om(m) for m in ups])
            if n > 0:
                Qdn = qp(fdim(lam), [fdim(m) for m in down(lam)])
                e3 &= Qup - Qdn == len(ups) - len(down(lam))
            forces.add(Qup)
        ranges.append(max(forces) - min(forces) if forces else 0)
    check(f"E1 sl_{N}: Q_up[dim_q] = deg_up - [N]_q, levels 0..{NMAX-1}", e1)
    check(f"E3 sl_{N}: Q_up[omega] - Q_down[f] = deg_up - deg_down", e3)
    check(f"E4 sl_{N}: intra-level force range bounded by N-1",
          max(ranges) <= N - 1, f"ranges by level {ranges}")

# E3 constant: deg_up - deg_down = 1 in the untruncated lattice
const = all(len(up(l, 99)) - len(down(l)) == 1
            for n in range(1, NMAX) for l in partitions(n, 99))
check("E3 untruncated: deg_up - deg_down = 1 for every nonempty diagram", const)

# E4 sl2. Preregistration said "a single wall step at every level". Measured:
# the wall vertex (two equal rows, spin j = 0) exists only at even n, so the
# force is the wall step at even levels and zero at odd levels. Deviation from
# the preregistration, recorded in the audit.
wall = True
for n in range(1, NMAX):
    vals = sorted({len(up(l, 2)) for l in partitions(n, 2)})
    wall &= vals == ([1, 2] if n % 2 == 0 else [2])
check("E4 sl_2: deg_up {1,2} at even n (wall + bulk), {2} at odd n (bulk only)", wall)

# E3 at the truncation boundary: deg_up - deg_down = 0 when lambda has N rows
bnd = all(len(up(l, N)) - len(down(l)) == (0 if len(l) == N else 1)
          for N in (2, 3, 4) for n in range(1, NMAX) for l in partitions(n, N))
check("E3 truncated: deg_up - deg_down = 1 off the N-row boundary, 0 on it", bnd)

# E4/E5 untruncated: range of the force (removable-corner count) grows
rng = [max(len(down(l)) for l in partitions(n, 99)) for n in range(1, 16)]
check("E4 untruncated: max corner count grows with n (flow)",
      rng[-1] > rng[0], f"max r by n=1..15: {rng}")

# E5: Plancherel mass f*omega conserved across levels (sl_3 weights)
N = 3
mass = [sum(fdim(l) * dimq(l, N) / qint(N) ** n for l in partitions(n, N))
        for n in range(0, NMAX)]
check("E5: Plancherel mass sum f*omega equal at every level", len(set(mass)) == 1,
      f"value {mass[0]}")

ok = all(checks)
print(f"\n{sum(checks)}/{len(checks)} checks pass")
sys.exit(0 if ok else 1)
