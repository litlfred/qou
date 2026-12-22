#!/usr/bin/env python3
"""Brute-force determinant check of the third-order 1/Z energy (small bases only).

Model: Z = 1 hydrogenic H0, V = sum 1/r_ij, Rayleigh-Schrodinger perturbation
theory in the space of Slater determinants built from the eigenstates of h in
a finite monomial basis r^(l+1+p) e^(-z r). With psi1 = sum_D c_D |D>,
c_D = <D|V|Phi0>/(E0 - E_D) over D != Phi0 with E_D != E0,

    E2 = sum_D <Phi0|V|D> c_D,     E3 = <psi1|V - E1|psi1>   (Wigner 2n+1).

Every matrix element is assembled by the Slater-Condon rules from
<pq|rs> = d(m_p+m_q, m_r+m_s) sum_k c^k(p;r) c^k(s;q) R^k(pr;qs). No pair
coupling, spin adaptation or diagram algebra is used, so this is the reference
that the fast coupled engines are checked against on the same basis. The
radial integrals are exact rationals; everything after that is mpmath.

Usage: python3 brute_third_order.py --electrons he|li2s|li2p --N 2 --L 1
"""
import itertools, sys, time
from fractions import Fraction as Fr
from functools import lru_cache

import mpmath as mpm

sys.path.insert(0, __import__("os").path.dirname(__file__))
from he_third_order import K, Channel  # noqa: E402  exact radial kernel, orbitals

sys.path.insert(0, __import__("os").path.join(__import__("os").path.dirname(__file__),
                                               "..", "one_valence_second_order"))
from one_valence_second_order import ck as ck_mp  # noqa: E402

mpm.mp.dps = 110
LOG = lambda *a: print(*a, file=sys.stderr, flush=True)  # noqa: E731


def fq(x):
    return mpm.mpf(int(x.p)) / int(x.q)


class Orbitals:
    def __init__(self, N, L, rates):
        self.ch = [Channel(l, N, rates) for l in range(L + 1)]
        self.L = L
        self.spatial = []  # (l, r, m)
        for l in range(L + 1):
            for r in range(self.ch[l].M):
                for m in range(-l, l + 1):
                    self.spatial.append((l, r, m))
        self.idx = {s: i for i, s in enumerate(self.spatial)}

    def e(self, p):
        l, r, _ = self.spatial[p]
        return self.ch[l].e[r]

    @lru_cache(None)
    def Rk(self, k, la, ra, lc, rc, lb, rb, ld, rd):
        """R^k(ac;bd) over the orbital radials."""
        A, Cc, B, D = self.ch[la], self.ch[lc], self.ch[lb], self.ch[ld]
        s = mpm.mpf(0)
        for i, (pa, za) in enumerate(A.f):
            ca = A.C[i, ra]
            for j, (pc, zc) in enumerate(Cc.f):
                cac = ca * Cc.C[j, rc]
                for u, (pb, zb) in enumerate(B.f):
                    cacb = cac * B.C[u, rb]
                    for v, (pd, zd) in enumerate(D.f):
                        s += cacb * D.C[v, rd] * fq(K(k, pa + pc, za + zc, pb + pd, zb + zd))
        return s

    @lru_cache(None)
    def g(self, p, q, r, s):
        """<pq|rs> (spatial)."""
        lp, rp, mp_ = self.spatial[p]
        lq, rq, mq = self.spatial[q]
        lr, rr, mr = self.spatial[r]
        ls, rs, ms = self.spatial[s]
        if mp_ + mq != mr + ms:
            return mpm.mpf(0)
        out = mpm.mpf(0)
        for k in range(0, 2 * self.L + 1):
            a = ck_mp(k, lp, mp_, lr, mr)
            if a == 0:
                continue
            b = ck_mp(k, ls, ms, lq, mq)
            if b == 0:
                continue
            out += a * b * self.Rk(k, lp, rp, lr, rr, lq, rq, ls, rs)
        return out


def antisym(orb, P, Q, R, S):
    """<PQ||RS> over spin-orbitals (spatial index, spin)."""
    (p, sp), (q, sq), (r, sr), (s, ss) = P, Q, R, S
    v = mpm.mpf(0)
    if sp == sr and sq == ss:
        v += orb.g(p, q, r, s)
    if sp == ss and sq == sr:
        v -= orb.g(p, q, s, r)
    return v


def element(orb, D1, D2):
    """<D1|V|D2> by Slater-Condon; D are sorted tuples of spin-orbitals."""
    s1, s2 = set(D1), set(D2)
    only1 = [x for x in D1 if x not in s2]
    only2 = [x for x in D2 if x not in s1]
    nd = len(only1)
    if nd > 2:
        return mpm.mpf(0)
    # bring D2 into maximal coincidence with D1: sign from permutation
    common = [x for x in D1 if x in s2]
    perm1 = common + only1
    perm2 = common + only2
    sign = parity(D1, perm1) * parity(D2, perm2)
    if nd == 0:
        v = mpm.mpf(0)
        for i in range(len(D1)):
            for j in range(i + 1, len(D1)):
                v += antisym(orb, D1[i], D1[j], D1[i], D1[j])
        return v
    if nd == 1:
        v = mpm.mpf(0)
        for c in common:
            v += antisym(orb, only1[0], c, only2[0], c)
        return sign * v
    return sign * antisym(orb, only1[0], only1[1], only2[0], only2[1])


def parity(ref, perm):
    p = [ref.index(x) for x in perm]
    s, seen = 1, [False] * len(p)
    for i in range(len(p)):
        if seen[i]:
            continue
        j, c = i, 0
        while not seen[j]:
            seen[j] = True
            j = p[j]
            c += 1
        if c % 2 == 0:
            s = -s
    return s


def run(electrons, N, L, rates):
    orb = Orbitals(N, L, rates)
    t0 = time.time()

    def find(l, energy, m):
        for i, (ll, r, mm) in enumerate(orb.spatial):
            if ll == l and mm == m and abs(orb.e(i) - energy) < mpm.mpf(10) ** -60:
                return i
        raise SystemExit(f"exact orbital l={l} e={energy} not in the span")

    s1 = find(0, mpm.mpf(-1) / 2, 0)
    occ = [(s1, 0), (s1, 1)]
    if electrons == "li2s":
        occ.append((find(0, mpm.mpf(-1) / 8, 0), 0))
    elif electrons == "li2p":
        occ.append((find(1, mpm.mpf(-1) / 8, 0), 0))
    Phi0 = tuple(sorted(occ))
    so = [(p, s) for p in range(len(orb.spatial)) for s in (0, 1)]
    ML = sum(orb.spatial[p][2] for p, _ in Phi0)
    MS = sum(1 if s == 0 else -1 for _, s in Phi0)
    E0 = sum(orb.e(p) for p, _ in Phi0)
    virt = [x for x in so if x not in Phi0]
    dets = []
    for nex in (1, 2):
        for holes in itertools.combinations(Phi0, nex):
            for parts in itertools.combinations(virt, nex):
                D = tuple(sorted([x for x in Phi0 if x not in holes] + list(parts)))
                if sum(orb.spatial[p][2] for p, _ in D) != ML:
                    continue
                if sum(1 if s == 0 else -1 for _, s in D) != MS:
                    continue
                dets.append(D)
    LOG(f"{len(dets)} determinants ({time.time()-t0:.0f}s)")
    E1 = element(orb, Phi0, Phi0)
    c = {}
    E2 = mpm.mpf(0)
    for D in dets:
        v = element(orb, D, Phi0)
        ED = sum(orb.e(p) for p, _ in D)
        den = E0 - ED
        if abs(den) < mpm.mpf(10) ** -50:
            assert abs(v) < mpm.mpf(10) ** -40, f"degenerate coupling {D} {v}"
            continue
        if v == 0:
            continue
        c[D] = v / den
        E2 += v * c[D]
    LOG(f"first order: {len(c)} nonzero amplitudes ({time.time()-t0:.0f}s)")
    keys = list(c)
    E3 = mpm.mpf(0)
    for a, Da in enumerate(keys):
        ca = c[Da]
        E3 += ca * ca * (element(orb, Da, Da) - E1)
        for Db in keys[a + 1:]:
            v = element(orb, Da, Db)
            if v != 0:
                E3 += 2 * ca * c[Db] * v
    norm = sum(x * x for x in c.values())
    LOG(f"done ({time.time()-t0:.0f}s)")
    return E1, E2, E3, norm


if __name__ == "__main__":
    a = sys.argv
    el = a[a.index("--electrons") + 1] if "--electrons" in a else "he"
    N = int(a[a.index("--N") + 1]) if "--N" in a else 2
    L = int(a[a.index("--L") + 1]) if "--L" in a else 1
    rates = tuple(Fr(x) for x in (a[a.index("--rates") + 1] if "--rates" in a else "1,2").split(","))
    E1, E2, E3, n = run(el, N, L, rates)
    print(el, "N", N, "L", L, "rates", ",".join(map(str, rates)))
    print("E1", mpm.nstr(E1, 30))
    print("E2", mpm.nstr(E2, 30))
    print("E3", mpm.nstr(E3, 30))
    print("norm", mpm.nstr(n, 30))
